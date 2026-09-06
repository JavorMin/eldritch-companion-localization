#!/usr/bin/env python3
"""Snapshot work_merged/ as build/merged.patch (the source of truth for the merged app).

Run from repo root after editing work_merged/. work_orig/ must be a pristine
`apktool d eldritchCompanion.apk`. Excluded from the patch: apktool's build/ cache and
assets/cards.*.xml (copied from build/cards/ at build time). Icons are kept as binary.
Apply (from repo root): git apply -p2 --directory=work_merged build/merged.patch
"""
import re, subprocess, sys

EXCLUDE = re.compile(r"^diff --git a/work_\w+/(build/|assets/cards\.)")

r = subprocess.run(["git", "-c", "core.autocrlf=false", "diff", "--no-index", "--binary",
                    "--no-color", "work_orig", "work_merged"], capture_output=True)
if r.returncode not in (0, 1):
    sys.exit(r.stderr.decode(errors="replace"))
sections = re.split(rb"(?m)^(?=diff --git )", r.stdout)
kept = [s for s in sections if s and not EXCLUDE.match(s.decode("utf-8", "replace"))]
open("build/merged.patch", "wb").write(b"".join(kept))
print(f"wrote build/merged.patch: {len(kept)} files")
