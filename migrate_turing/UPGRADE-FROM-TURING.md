# Upgrading from turing

turing is now way. To switch, uninstall turing with the script below, then install way.

## 1. Uninstall turing

From the `migrate_turing` folder of the way release zip, for every repository under the folder you installed turing in:

```bash
./uninstall-turing.sh ~/code            # macOS, Linux, Git Bash
```

```powershell
.\uninstall-turing.ps1 -Path ~\code     # Windows PowerShell
```

The script uses turing's own commands, so it removes only what turing installed:

- turing's lines in each repository's git hooks, and its data in `.git/turing/`
- turing's hooks in every agent's config, its OpenCode plugin and its Copilot hooks file
- the OTel settings turing wrote
- `~/.waydev/turing.js` and `~/.waydev/turing/`
- the `@waydev/turing` npm package, if it is installed

way's own files and hooks are left alone, so the script is safe to run after way is installed.

Prompts still in turing's queue and AI lines not yet committed are deleted. Commit or finish your agent sessions before you run it.

## 2. Install way

```bash
npx @waydev/way install ~/code
```

Run it after the uninstall: it puts back the OTel settings the uninstall removed.

## What changes

| turing | way |
|---|---|
| `turing` command, `@waydev/turing` package | `way` command, `@waydev/way` package |
| `~/.waydev/turing.js`, `~/.waydev/turing/` | `~/.waydev/way.js`, `~/.waydev/way/` |
| `.git/turing/` | `.git/way/` |
| `TURING_*` environment variables | `WAY_*` environment variables |
| `Turing-Checkpoint:` trailer | `way-Checkpoint:` trailer |
| `WD-Turing:` trailer (compare mode) | `WD-way:` trailer (compare mode) |

The `WD:` trailer doesn't change. Waydev still reads the trailers of commits made with turing.

Rename any `TURING_*` variable you set yourself, for example `TURING_AUTO_ENABLE=1` in the `env` block of `~/.claude/settings.json`: way only reads `WAY_*`.

Codex asks you to approve its hooks again after the switch: open `codex` and run `/hooks`.
