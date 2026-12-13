#!/usr/bin/env python3
"""Rename the Java package in a tree: reynier.eldritchcompanion -> io.github.javormin.eldritchcompanion.

    python build/rename_package.py <tree>

The English APK is the original 8.0 and keeps its author's package name, so every fresh
decompile of it goes through here before merged.patch is applied. Idempotent.
"""
import re
import sys
from pathlib import Path

OLD = ("reynier", "eldritchcompanion")
NEW = ("io", "github", "javormin", "eldritchcompanion")
# the separator is kept as found: '.' in Java and XML, '/' in smali and paths, '\\.' in a regex
PATTERN = re.compile(OLD[0].encode() + rb"(\\?[./])" + OLD[1].encode())
TEXT = {".xml", ".yml", ".smali", ".java", ".py", ".ps1", ".patch"}


def rename(data: bytes) -> bytes:
    return PATTERN.sub(lambda m: m[1].join(p.encode() for p in NEW), data)


def main(tree: Path) -> None:
    if not tree.is_dir():
        sys.exit(f"{tree}: no such directory")
    changed = 0
    for f in tree.rglob("*"):
        if f.is_file() and f.suffix in TEXT and f.resolve() != Path(__file__).resolve():
            old = f.read_bytes()
            new = rename(old)
            if new != old:
                f.write_bytes(new)
                changed += 1
    for src in [d for d in tree.rglob("/".join(OLD)) if d.is_dir()]:
        root = src.parent.parent
        dst = root.joinpath(*NEW)
        dst.parent.mkdir(parents=True, exist_ok=True)
        src.rename(dst)
        src.parent.rmdir()
    print(f"{tree}: {changed} files renamed to {'.'.join(NEW)}")


if __name__ == "__main__":
    assert rename(b"Lreynier/eldritchcompanion/Card;") == b"Lio/github/javormin/eldritchcompanion/Card;"
    assert rename(rb'"reynier\.eldritchcompanion\.(\w+)"') == rb'"io\.github\.javormin\.eldritchcompanion\.(\w+)"'
    main(Path(sys.argv[1]))
