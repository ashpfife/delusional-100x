#!/usr/bin/env python3
"""Structural checks for the plugin. Standard library only. Exit 1 on any failure."""
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKILL_DIR = ROOT / "skills" / "delusional-100x"
SKILL = SKILL_DIR / "SKILL.md"
errors = []


def check(cond, msg):
    if not cond:
        errors.append(msg)


def frontmatter(path):
    text = path.read_text(encoding="utf-8")
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not m:
        return None, text
    fields = {}
    for line in m.group(1).splitlines():
        if ":" in line and not line.startswith((" ", "\t")):
            k, v = line.split(":", 1)
            fields[k.strip()] = v.strip().strip('"')
    return fields, text[m.end():]


# Skill file
check(SKILL.exists(), f"missing {SKILL.relative_to(ROOT)}")
if SKILL.exists():
    fm, body = frontmatter(SKILL)
    check(fm is not None, "SKILL.md has no frontmatter")
    fm = fm or {}
    check(fm.get("name") == "delusional-100x", "SKILL.md name must be delusional-100x")
    desc = fm.get("description", "")
    check(50 <= len(desc) <= 1024, f"SKILL.md description length {len(desc)} not in 50..1024")
    lines = body.count("\n")
    check(lines <= 500, f"SKILL.md body is {lines} lines; keep it under 500")
    # Portability: the skill text must not depend on one vendor's runtime
    skill_text = "\n".join(p.read_text(encoding="utf-8") for p in [SKILL, *(SKILL_DIR / "references").glob("*.md")])
    for token in ("$ARGUMENTS", "${CLAUDE", "subagent", "Claude", "slash command"):
        check(token not in skill_text, f"skill text contains platform-specific term {token!r}")
    check(re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", fm.get("name", "")) and len(fm.get("name", "")) <= 64,
          "SKILL.md name must be lowercase letters, digits and single hyphens, at most 64 chars")
    check(fm.get("name") == SKILL_DIR.name, "SKILL.md name must equal its directory name")
    allowed = {"name", "description", "license", "compatibility", "metadata", "allowed-tools"}
    extra = set(fm) - allowed
    check(not extra, f"SKILL.md frontmatter has fields outside the Agent Skills spec: {sorted(extra)}")

    # Every references/ or scripts/ path mentioned anywhere in the skill must exist
    for md in [SKILL, *sorted((SKILL_DIR / "references").glob("*.md"))]:
        for ref in set(re.findall(r"`((?:references|scripts)/[\w/-]+\.\w+)`", md.read_text(encoding="utf-8"))):
            ref = ref.split(" ")[0]
            check((SKILL_DIR / ref).exists(), f"{md.name} points at missing file {ref}")

    # Every playbook must be reachable from SKILL.md
    for ref in sorted((SKILL_DIR / "references").glob("*.md")):
        check(f"references/{ref.name}" in body, f"references/{ref.name} is not linked from SKILL.md")

    # Playbooks share a skeleton (ledger.md is a format spec, not a playbook)
    for ref in sorted((SKILL_DIR / "references").glob("*.md")):
        if ref.name == "ledger.md":
            continue
        t = ref.read_text(encoding="utf-8")
        for heading in ("## Lenses, translated", "## Attack questions", "## Cheap experiments"):
            check(heading in t, f"{ref.name} lacks section '{heading}'")
        check("split" in t.lower(), f"{ref.name} does not state an artifact/field split")

# Manifests
try:
    plugin = json.loads((ROOT / ".claude-plugin" / "plugin.json").read_text())
    check(plugin.get("name") == "delusional-100x", "plugin.json name mismatch")
    check(re.fullmatch(r"\d+\.\d+\.\d+", plugin.get("version", "")), "plugin.json version must be semver")
except Exception as e:  # noqa: BLE001
    errors.append(f"plugin.json: {e}")
try:
    market = json.loads((ROOT / ".claude-plugin" / "marketplace.json").read_text())
    check(any(p.get("name") == "delusional-100x" for p in market.get("plugins", [])),
          "marketplace.json does not list delusional-100x")
except Exception as e:  # noqa: BLE001
    errors.append(f"marketplace.json: {e}")

# Other tools' manifests agree with the plugin version
for rel in ("gemini-extension.json", ".cursor-plugin/plugin.json", ".codex-plugin/plugin.json"):
    try:
        m = json.loads((ROOT / rel).read_text())
        check(m.get("name") == "delusional-100x", f"{rel} name mismatch")
        check(m.get("version") == plugin.get("version"), f"{rel} version differs from .claude-plugin/plugin.json")
    except Exception as e:  # noqa: BLE001
        errors.append(f"{rel}: {e}")
check(f'version: "{plugin.get("version")}"' in SKILL.read_text(encoding="utf-8"),
      "SKILL.md metadata.version differs from plugin.json")
check((ROOT / "install.sh").exists(), "install.sh missing")

# Single-file bundle is current
r = subprocess.run([sys.executable, str(ROOT / "scripts" / "build_bundle.py"), "--check"], capture_output=True, text=True)
check(r.returncode == 0, r.stdout.strip() or r.stderr.strip())

# Scripts parse
for sh in [*sorted((SKILL_DIR / "scripts").glob("*.sh")), *sorted(ROOT.glob("*.sh"))]:
    r = subprocess.run(["bash", "-n", str(sh)], capture_output=True, text=True)
    check(r.returncode == 0, f"{sh.name}: {r.stderr.strip()}")

# Eval cases are complete
cases = [p for p in sorted((ROOT / "evals").iterdir()) if p.is_dir() and p.name != "results"] \
    if (ROOT / "evals").exists() else []
check(cases, "no eval cases found")
for case in cases:
    check((case / "prompt.md").exists(), f"evals/{case.name} has no prompt.md")
    graders = list((case / "graders").glob("*.md")) if (case / "graders").exists() else []
    check(graders, f"evals/{case.name} has no graders")
    for g in [case / "prompt.md", *graders]:
        if g.exists():
            check("TODO" not in g.read_text(encoding="utf-8"), f"{g.relative_to(ROOT)} still contains TODO")

if errors:
    print("FAIL")
    for e in errors:
        print(" -", e)
    sys.exit(1)
print(f"OK: skill, {len(list((SKILL_DIR / 'references').glob('*.md')))} reference files, "
      f"{len(cases)} eval cases, manifests")
