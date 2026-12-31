"""Audit the course without executing any lab instructions."""
from collections import Counter
from configparser import ConfigParser
from pathlib import Path
from subprocess import run
from urllib.parse import unquote
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def read(path):
    return (ROOT / path).read_text(encoding="utf-8")


def ids(pattern, text):
    return re.findall(pattern, text, re.MULTILINE)


files = sorted(p for p in ROOT.rglob("*.md") if ".git" not in p.parts)
pages = {p: p.read_text(encoding="utf-8") for p in files}
links = blocks = 0
for page, source in pages.items():
    require(source.endswith("\n") and source.startswith("# "), page)
    require(not re.search(r"\b(TODO|FIXME|TBD)\b", source), page)
    require(source.count("```") % 2 == 0, page)
    for bash in re.findall(r"```bash\n(.*?)\n```", source, re.S):
        result = run(["bash", "-n"], input=bash, text=True, capture_output=True)
        require(not result.returncode and not result.stderr, f"{page} {result.stderr}")
        blocks += 1
    prose = re.sub(r"```.*?```", "", source, flags=re.S)
    for ref in re.findall(r"\]\(([^)\n]+)\)", prose):
        if ref.startswith("https://"):
            continue
        path, _, fragment = unquote(ref).partition("#")
        target = (page.parent / path).resolve() if path else page
        require(target.is_relative_to(ROOT) and target.is_file(), f"{page} missing {ref}")
        if fragment:
            headings = ids(r"^#{1,6} (.+)$", pages[target])
            anchors = [re.sub(r"[^\w -]", "", h.lower()).replace(" ", "-") for h in headings]
            require(anchors.count(fragment) == 1, f"{page} invalid anchor {ref}")
        links += 1

lessons = {f"{m:02}-{n}" for m in range(1, 13) for n in range(1, 6)}
notes = list((ROOT / "docs").glob("*/README.md"))
labs = list((ROOT / "labs").glob("*.md"))
require(len(notes) == len(labs) == 12, "Module count")
for items, term in [(notes, "Lesson"), (labs, "Lab")]:
    data = "\n".join(pages[p] for p in items)
    found = ids(r"^## " + term + r" (\d\d-\d)$", data)
    require(Counter(found) == Counter(lessons), term)
    for page in items:
        require(len(ids(r"^## " + term + " ", pages[page])) == 5, page)
    for section in (["Knowledge check", "Review point"] if term == "Lesson"
                    else ["Acceptance check", "Rollback", "Failure and safety checks"]):
        require(data.count("**" + section + "**") == 60, section)
scope = {f"{g}{n}" for g, count in zip("ABCDEFGHIJ", [11,4,4,10,6,5,6,4,4,8])
         for n in range(1, count + 1)}
rows = ids(r"^- \[ \] \*\*([A-J]\d+)\*\* (.+)$", read("EXAM-OBJECTIVES.md"))
require(Counter(x for x, _ in rows) == Counter(scope), "Scope mismatch")
for code, row in rows:
    mapped = re.findall(r"#lab-(\d\d-\d)", row)
    require(mapped and set(mapped) <= lessons, code)
    for lesson in mapped:
        module = next(p for p in notes if p.parent.name.startswith(lesson[:2] + "-"))
        paragraph = pages[module].split("## Lesson " + lesson + "\n", 1)[1].split("## Lesson ", 1)[0]
        require(re.search(r"\b"+code+r"\b", paragraph), f"{code} {lesson}")
for bank in ["tasks", "solutions"]:
    tasks = ids(r"\*\*P(\d{3})\*\* · (.+)$", read("practice-exercises/" + bank + ".md"))
    require([int(n) for n, _ in tasks] == list(range(1, 121)), bank)
    require(len(set(q for _, q in tasks)) == 120, "Duplicate practice prompt")
mocks = []
for num in range(1, 6):
    test = read(f"mock-exams/{num:02}.md")
    key = read(f"mock-exams/{num:02}-key.md")
    questions = ids(r"^\d+\. (.*)$", test)
    require(len(questions) == 12 and key.count("## Task ") == 12, num)
    require(all(q in key for q in questions), num)
    mocks.extend(questions)
require(len(set(mocks)) == 60, "Duplicate assessment item")
require(len(ids(r"^## \d\d ·", read("TROUBLESHOOTING.md"))) == 15, "Incident count")
names = ids(r"^\| `(\S+?)(?: |`)", read("CHEAT-SHEET.md"))
require(len(names) == len(set(names)) == 146, "Command index")
ET.fromstring(read("architecture-diagrams/banner.svg"))
cfg = ROOT / "configurations"
require(len(list(cfg.iterdir())) == 10, "Configuration inventory")
for name in ["lab.repo", "journal.conf", "lab-pulse.timer", "lab-pulse.service"]:
    parser = ConfigParser(interpolation=None)
    parser.read_string(read(cfg / name))
    if name == "lab.repo":
        require(set(parser.sections()) == {"lab-baseos", "lab-appstream"}, name)
        for section in parser.sections():
            require(parser[section]["enabled"] == "0" and parser[section]["gpgcheck"] == "1"
                    and parser[section]["baseurl"].startswith("file:///mnt/rhel/"), section)
    elif name == "journal.conf":
        require(parser["Journal"]["Storage"] == "persistent", name)
    elif name.endswith("timer"):
        require(parser["Timer"]["Unit"] == "lab-pulse.service", name)
    else:
        require(parser["Service"]["DynamicUser"] == "yes", name)
require("Require local" in read(cfg / "site.conf") and "Options -Indexes" in read(cfg / "site.conf"), "Apache")
require(read(cfg / "student.cron").splitlines()[-1].startswith("* * * * * /usr/bin/date "), "Cron")
require("192.168.77.11(ro,sync,root_squash,no_subtree_check)" in read(cfg / "lab.exports"), "NFS")
require("/etc/auto.study" in read(cfg / "study.autofs") and
        "ro,nodev,nosuid node2.lab.test:/srv/export" in read(cfg / "auto.study"), "Autofs")
for path in ROOT.rglob("*"):
    if ".git" in path.parts or not path.is_file():
        continue
    require(not path.is_symlink(), path)
    require(not re.search(r"-----BEGIN (?:OPENSSH |RSA |EC )?PRIVATE KEY-----|gh[pousr]_[\w]{30,}|github_pat_[\w]{30,}|AKIA[A-Z0-9]{16}", read(path)), path)
print(f"PASS {len(files)} Markdown files, {links} internal links, {blocks} Bash blocks")
print("PASS 62 scope entries, 60 lessons and labs, 120 prompts, 5 papers, 146 commands, 9 configuration checks")
