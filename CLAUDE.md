# turbo-pancake

2D platformer (Godot **4.7.2**, one unfinished level). Pure GDScript; the old C++ GDExtension was removed.

## Layout
- `project/` — Godot project (open this in the editor). `scripts/`, `scenes/`, `assets/`, `addons/touch_joypad/` (mobile joystick).

## Commands
- Godot binary: `/Applications/Godot.app/Contents/MacOS/Godot`
- Reimport / smoke-load: `Godot --headless --import --path project`, then `Godot --headless --quit-after 60 --path project`
- Success = no `SCRIPT ERROR`/`ERROR` lines.

## Conventions
- Typed GDScript; warnings for untyped/unsafe access are enabled in `project.godot`.
- Don't hand-edit `*.import` / `.godot/`. Commit `*.uid` files Godot generates.
- Asset paths are case-sensitive on Linux/Web; a few existing refs mismatch case (`traps/fan/off.png`, `trampoline/idle.png`).
- Don't name a `class_name` after a Godot built-in (4.7 added `VirtualJoystick`).

## Agent skills

Installed via `bunx skills@latest add mattpocock/skills` into `.agents/skills/`.

### Issue tracker

Issues live in GitHub Issues (`GreatTusk/turbo-pancake`, via `gh`). See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`). See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` + `docs/adr/` at the root. See `docs/agents/domain.md`.

### Which skill when
Bugs: `diagnosing-bugs`. Test-first work: `tdd` (no test harness yet). Review: `code-review`. Plans: `grilling`. PR text: `pr`.

## Godot API docs
Local, authoritative for 4.7.2: `Godot --headless --doctool <scratch-dir>` writes `doc/classes/<Class>.xml`. Prefer it over web lookups.
