#!/usr/bin/env python3
"""Derive a Comparator config from an emitted lean-stan trusted-base file.

Reads the .lean file, never writes it.  Comparator compares every constant a
statement reaches as a full ConstantInfo, values included, EXCEPT names listed
in `theorem_names` or `definition_names`, which it compares on type only
(Comparator/Compare.lean, `Compare.loop`).  A stan skeleton replaces proofs with
`sorry`, so each sorried declaration mismatches unless it is listed.  This emits
that list.

Only sorried declarations are listed: if stan emitted a body unchanged, the
challenge and solution agree on it and it must stay fully checked.
"""
import json, re, sys
from pathlib import Path

DECL = re.compile(
    r'^\s*(?:@\[[^\]]*\]\s*)*(?:private\s+|public\s+|protected\s+)?'
    r'(?:noncomputable\s+)?'
    r'(theorem|lemma|def|abbrev|instance|structure|inductive)\s+([^\s({\[:]+)')
NS = re.compile(r'^\s*namespace\s+(\S+)')
END = re.compile(r'^\s*end\s+(\S+)\s*$')

def parse(path):
    stack, decls, cur = [], [], None
    for line in path.read_text().splitlines():
        if (m := NS.match(line)):
            stack.append(m.group(1)); continue
        if (m := END.match(line)):
            if stack and stack[-1] == m.group(1): stack.pop()
            continue
        if (m := DECL.match(line)):
            if cur: decls.append(cur)
            cur = {"kind": m.group(1), "name": ".".join(stack + [m.group(2)]),
                   "sorried": False}
            continue
        if cur and re.search(r'\bsorry\b', line):
            cur["sorried"] = True
    if cur: decls.append(cur)
    return decls

def main():
    if len(sys.argv) < 2:
        sys.exit("usage: stan_comparator_config.py <trusted_base.lean> [base_config.json]")
    decls = parse(Path(sys.argv[1]))
    thms = sorted({d["name"] for d in decls
                   if d["sorried"] and d["kind"] in ("theorem", "lemma")})
    defs = sorted({d["name"] for d in decls
                   if d["sorried"] and d["kind"] not in ("theorem", "lemma")})
    cfg = {}
    if len(sys.argv) > 2:
        cfg = json.loads(Path(sys.argv[2]).read_text())
    cfg["theorem_names"] = sorted(set(cfg.get("theorem_names", [])) | set(thms))
    if defs:
        cfg["definition_names"] = sorted(set(cfg.get("definition_names", [])) | set(defs))
    json.dump(cfg, sys.stdout, indent=2)
    print()
    print(f"# {len(thms)} sorried theorems, {len(defs)} sorried definitions,"
          f" {len(decls)} declarations scanned", file=sys.stderr)

main()
