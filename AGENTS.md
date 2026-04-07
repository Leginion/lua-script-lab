# Repository Guidelines

## Project Structure & Module Organization

- Core source code lives in `src/core/`.
- Attribute system modules are under `src/core/attr/`.
- All unit tests live in `tests/`.
- Test specs are grouped by topic in `tests/specs/`.

## Build, Test, and Development Commands

- `lua54.exe tests/init.lua`: run the full test suite.
- `lua54.exe -e "print(_VERSION)"`: verify local Lua runtime.

No build step is required; this repository is pure Lua scripts.

## Coding Style & Naming Conventions

- Use 4-space indentation.
- Keep modules small and focused.
- File names use `snake_case.lua`.
- Public functions should be deterministic and side-effect-light where possible.
- Lua scripts should follow LuaLS annotations from https://luals.github.io/wiki/ .
- All public/necessary functions must include `---@param` and `---@return` annotations.
- Module/class-like tables should include `---@class` and `---@field` annotations when applicable.

## Testing Guidelines

- Add tests for every behavioral change in `src/core/`.
- Keep all tests in `tests/specs/` and register via `tests/init.lua`.
- Cover formulas, edge cases, and state transition behavior (for example life-ratio preservation during max-life refresh).

## Commit & Pull Request Guidelines

- Use clear commit messages: `feat:`, `fix:`, `test:`, `docs:`.
- PR should include:
  - purpose and scope,
  - changed modules,
  - test evidence (`lua54.exe tests/init.lua` output summary).

## Notes for Contributors

- This repository intentionally avoids runtime-specific engine dependencies.
- If you need to model runtime behavior, add a pure Lua abstraction first, then test expected state transitions.
