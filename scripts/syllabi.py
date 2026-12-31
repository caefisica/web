"""Fails when a syllabus exposes a personal email in text, links or metadata.

Usage: uvx --with pymupdf python -I scripts/syllabi.py [ROOT]
"""

import pathlib
import re
import sys

import pymupdf

EMAIL = re.compile(r"[\w.+-]+@[\w-]+(?:\.[A-Za-z]{2,})+")
SYLLABUS = re.compile(r"silabo.*\.pdf$", re.IGNORECASE)

# A shared committee address is not one person's contact data.
INSTITUTIONAL = {"comisioneeg.vrap@unmsm.edu.pe"}


def syllabus_pdfs(root):
    return sorted(
        path
        for path in pathlib.Path(root).rglob("*.pdf")
        if SYLLABUS.match(path.name)
    )


def visible_emails(document):
    found = set()
    for page in document:
        found.update(email.lower() for email in EMAIL.findall(page.get_text()))
    return found


def object_emails(document):
    found = set()
    for xref in range(1, document.xref_length()):
        try:
            obj = document.xref_object(xref, compressed=False)
        except Exception:
            continue
        found.update(email.lower() for email in EMAIL.findall(obj))
    return found


def personal_emails(path):
    document = pymupdf.open(path)
    return {
        "visible": sorted(visible_emails(document) - INSTITUTIONAL),
        "hidden": sorted(object_emails(document) - INSTITUTIONAL),
    }


root = sys.argv[1] if len(sys.argv) > 1 else "content/unmsm"
syllabi = syllabus_pdfs(root)
failures = 0
for path in syllabi:
    found = personal_emails(path)
    for kind, emails in found.items():
        for email in emails:
            print(f"{path}: {kind} personal email: {email}")
            failures += 1

if failures:
    noun = "email" if failures == 1 else "emails"
    raise SystemExit(f"{failures} personal {noun} in syllabi")

print(f"No personal emails in {len(syllabi)} syllabi")
