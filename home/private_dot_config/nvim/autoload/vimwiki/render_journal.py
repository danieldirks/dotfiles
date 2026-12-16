#!/usr/bin/env python3
"""Render the Jinja journal template for a new vimwiki diary entry.

Usage: render_journal.py [target-file] [notes-dir]

The entry date is parsed from the target filename (YYYY-MM-DD); anything else
falls back to the current time.  Renders <notes-dir>/journals/template.md.j2 to
stdout.

Requires: python-jinja
"""

import re
import subprocess
import sys
from datetime import datetime, timedelta
from pathlib import Path

from jinja2 import Environment, FileSystemLoader

def journal_template(notes: Path) -> Path:
    return notes / "journals" / "template.md.j2"


def entry_datetime(target: str) -> datetime:
    try:
        return datetime.strptime(Path(target).stem, "%Y-%m-%d")
    except ValueError:
        return datetime.now()


def khal_events(day: datetime) -> list[str]:
    """Events of the given day from khal, one per line; empty if khal fails."""
    start = day.strftime("%Y-%m-%d 00:00")
    end = (day + timedelta(days=1)).strftime("%Y-%m-%d 00:00")
    try:
        out = subprocess.run(
            ["khal", "list", start, end, "--format", "{start-time}-{end-time} {title}"],
            capture_output=True, text=True, check=True, timeout=10,
        ).stdout
    except (OSError, subprocess.CalledProcessError):
        return []
    events = []
    for line in out.splitlines():
        line = line.strip()
        if re.match(r"^\w+, \d{4}-\d{2}-\d{2}$", line):  # day header
            continue
        if line.startswith("- "):  # all-day event: no times rendered
            line = line[2:]
        if line:
            events.append(line)
    return events


def main() -> None:
    target = sys.argv[1] if len(sys.argv) > 1 else ""
    notes = Path(sys.argv[2]) if len(sys.argv) > 2 else Path.home() / "notes"
    template = journal_template(notes)
    now = entry_datetime(target)
    env = Environment(
        loader=FileSystemLoader(template.parent),
        trim_blocks=True,
        lstrip_blocks=True,
        keep_trailing_newline=True,
    )
    print(env.get_template(template.name).render(
        title=Path(target).stem if target else now.strftime("%Y-%m-%d"),
        weekday=now.strftime("%A"),
        events=khal_events(now),
    ))


if __name__ == "__main__":
    main()
