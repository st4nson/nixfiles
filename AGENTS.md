# AGENTS.md — nixfiles

Single-user Nix config with self-contained hosts under `hosts/` wired in `flake.nix` (no profile abstraction). See `flake.nix` for active targets and `README.md` for per-host build/switch commands.

## Validation

Validation is a successful build (no test suite). Before committing, verify changed files pass:
- `nixfmt --check` on changed `.nix` files
- `shellcheck` on changed `.sh` files and `zsh_functions`
- `nix flake check` when `.nix` files change

Commit `flake.lock` when inputs change. (In `opencode`, `.opencode/plugin/guardrails.js` enforces these gates automatically.)

## Live-symlinked dotfiles

Neovim (`dotfiles/neovim/`) and Ghostty (`dotfiles/ghostty/`) are wired via `mkOutOfStoreSymlink` — edits apply immediately without rebuilding. Commit `dotfiles/neovim/lazy-lock.json` when plugins change.

## Reference pointers

- **Adding or editing Nix:** read `CODING_STANDARDS.md`.
- **Architecture, terminology, or ADRs:** read `CONTEXT.md`, relevant files in `docs/adr/`, and `docs/agents/domain.md`.
- **Issues, specs, or `/wayfinder` maps:** read `docs/agents/issue-tracker.md` (and `docs/agents/triage-labels.md` when setting triage labels).
