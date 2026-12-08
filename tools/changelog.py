"""Keep CHANGELOG.md (English) and CHANGELOG.de.md (German) in step for automatic changes.

  changelog.py add "English line" "Deutsche Zeile"
      Adds the line under "## Unreleased" at the top (creates the section),
      unless it is already there.
  changelog.py release 1.2.3
      Renames "## Unreleased" to "## 1.2.3". Exit code 0 also when there is none.

Releaseline reads "## Unreleased" as "changes waiting for the next release".
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FILES = (ROOT / "CHANGELOG.md", ROOT / "CHANGELOG.de.md")
UNRELEASED = "## Unreleased"


def add(text, line):
    line = line if line.startswith("- ") else "- " + line
    lines = text.splitlines()
    first = next((i for i, l in enumerate(lines) if l.startswith("## ")), len(lines))
    if first < len(lines) and lines[first].strip() == UNRELEASED:
        end = next((i for i in range(first + 1, len(lines)) if lines[i].startswith("## ")), len(lines))
        if line in lines[first + 1:end]:
            return text
        body_end = end
        while body_end > first + 1 and not lines[body_end - 1].strip():
            body_end -= 1
        lines[body_end:body_end] = [line]
    else:
        lines[first:first] = [UNRELEASED, line, ""]
    return "\n".join(lines) + "\n"


def release(text, version):
    version = version.lstrip("vV")
    return re.sub(r"^## Unreleased\s*$", "## " + version, text, count=1, flags=re.M)


def main(argv):
    if len(argv) == 4 and argv[1] == "add":
        for path, line in zip(FILES, argv[2:]):
            if path.exists():
                path.write_text(add(path.read_text(encoding="utf-8"), line), encoding="utf-8")
        return 0
    if len(argv) == 3 and argv[1] == "release":
        for path in FILES:
            if path.exists():
                path.write_text(release(path.read_text(encoding="utf-8"), argv[2]), encoding="utf-8")
        return 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
