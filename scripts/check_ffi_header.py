#!/usr/bin/env python3
"""Check that rust-core/include/sideinstaller.h declares what rust-core exports.

Swift calls the Rust core through the `si_*` functions, which it knows only
from rust-core/include/sideinstaller.h. That header is written by hand, and
the library links by symbol name alone, so a parameter added, removed or moved
on one side still builds and links: the call then passes its arguments in the
wrong places at run time. Nothing but this check compares the two. It fails on:

  missing      an `extern "C" fn si_*` in rust-core/src with no declaration in
               the header, or a declaration with no function behind it
  duplicate    the same name defined or declared twice
  parameters   a different number of parameters, different names, or the same
               names in another order
  unreadable   a parameter this script can't name, such as a function pointer
               written out in the signature instead of through a typedef

  scripts/check_ffi_header.py

Parameter types aren't compared, only names and their order, so the header has
to use the Rust parameter names. Prints annotations when run on GitHub Actions.
"""

from __future__ import annotations

import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RUST_DIR = ROOT / "rust-core" / "src"
HEADER = ROOT / "rust-core" / "include" / "sideinstaller.h"

COMMENT = re.compile(r"/\*.*?\*/|//[^\n]*", re.S)
RUST_FN = re.compile(r'extern\s+"C"\s+fn\s+(si_\w+)\s*\(([^)]*)\)')
RUST_PARAM = re.compile(r"(?:mut\s+)?(\w+)\s*:.+", re.S)
C_DECL = re.compile(r"\b(si_\w+)\s*\(([^;{]*?)\)\s*;")
C_PARAM = re.compile(r"\w[\w\s*]*?(\w+)", re.S)


class Unreadable(Exception):
    """A signature whose parameters can't be listed."""


def blank_comments(text: str) -> str:
    """`text` with each comment replaced by spaces, so line numbers stay."""
    return COMMENT.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), text)


def split_params(params: str, where: str) -> list[str]:
    """The parameters of one signature. A parenthesis inside them means a
    function pointer written in place, whose own commas would be taken for
    this signature's."""
    if "(" in params or ")" in params:
        raise Unreadable(
            f"{where}: a parameter contains a parenthesis. Give the function "
            "pointer a name (a type alias in Rust, a typedef in the header) "
            "so the parameters can be told apart."
        )
    return [p.strip() for p in params.split(",") if p.strip()]


def param_names(params: str, pattern: re.Pattern[str], where: str) -> list[str]:
    names = []
    for param in split_params(params, where):
        match = pattern.fullmatch(param)
        if not match:
            raise Unreadable(f"{where}: can't read the parameter `{param}`")
        names.append(match.group(1))
    return names


def collect(
    path: Path, signature: re.Pattern[str], param: re.Pattern[str], found: dict, errors: list
) -> None:
    """Adds `name -> (parameter names, "file:line")` for each signature in
    `path` to `found`."""
    text = blank_comments(path.read_text(encoding="utf-8"))
    rel = path.relative_to(ROOT).as_posix()
    for match in signature.finditer(text):
        name, params = match.group(1), match.group(2)
        where = f"{rel}:{text.count(chr(10), 0, match.start(1)) + 1}"
        if name in found:
            errors.append((where, f"{name} is already at {found[name][1]}"))
            continue
        try:
            names = [] if params.strip() == "void" else param_names(params, param, f"{name}")
        except Unreadable as e:
            errors.append((where, str(e)))
            names = None
        found[name] = (names, where)


def main() -> int:
    errors: list[tuple[str, str]] = []
    rust: dict = {}
    header: dict = {}
    for path in sorted(RUST_DIR.rglob("*.rs")):
        collect(path, RUST_FN, RUST_PARAM, rust, errors)
    collect(HEADER, C_DECL, C_PARAM, header, errors)

    header_rel = HEADER.relative_to(ROOT).as_posix()
    for name in sorted(rust.keys() | header.keys()):
        if name not in header:
            errors.append((rust[name][1], f"{name} has no declaration in {header_rel}"))
        elif name not in rust:
            errors.append((header[name][1], f"{name} is declared but rust-core/src has no such function"))
        else:
            ours, theirs = rust[name][0], header[name][0]
            if ours is not None and theirs is not None and ours != theirs:
                errors.append(
                    (
                        header[name][1],
                        f"{name}: the header has ({', '.join(theirs)}), "
                        f"{rust[name][1]} has ({', '.join(ours)})",
                    )
                )

    if not rust or not header:
        errors.append((header_rel, "found no si_* functions to compare"))

    on_github = os.environ.get("GITHUB_ACTIONS") == "true"
    for where, message in errors:
        print(f"{where}: {message}")
        if on_github:
            file, _, line = where.partition(":")
            print(f"::error file={file}" + (f",line={line}" if line else "") + f"::{message}")
    if errors:
        print(f"\n{header_rel} and rust-core/src disagree in {len(errors)} place(s).")
        return 1
    print(f"{len(rust)} si_* functions, declared in {header_rel} as rust-core/src defines them.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
