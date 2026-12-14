# xv-implementation feature workflow

The repo facts that `/shape`, `/kickoff`, `/dispatch` and `/land` read. The loop: `/shape` (grill, spec, tickets, commit), later `/kickoff`, `/dispatch`, then per ticket review and `/land`.

## Branches

- Base branch: `develop`. Pull it before cutting a feature branch.
- Feature branch: `feat/<feature>`, where `<feature>` is the `.scratch/<feature>/` folder name.
- Nothing is pushed by these skills. The user pushes and opens the PR.

## Planning docs

`.scratch/**` is gitignored here. Commit a feature's spec and tickets with `git add -f .scratch/<feature>/`.

## Tests

Run from the repo (or worktree) root with the venv's Python. `pdm` and Git Bash can be blocked by the corporate access gate:

```powershell
& ".venv\Scripts\python.exe" -m pytest test/ -q
```

- Airflow isn't installed in `.venv`; the suite stubs it. DAG import checks run on the local compose stack (`airflow dags list-import-errors`).
- There's no working linter or type checker, and black reformats unrelated files. Don't run it.
