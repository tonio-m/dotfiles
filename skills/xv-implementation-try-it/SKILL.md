---
name: xv-implementation-try-it
description: Bring up xv-implementation's local Airflow stack from a worktree and run DAGs end to end, or put the main checkout's stack back with "down".
disable-model-invocation: true
argument-hint: "[down | <dag_id>...]"
---

Run in an xv-implementation worktree session, only when the user wants to try a change on the running stack. One stack runs at a time: Airflow on port 8080, TimescaleDB as compose service `xylem-timescale` (container `xv-implementation-xylem-timescale-1`).

Paths: **worktree** is this session's working directory. **Main checkout** is the first entry of `git worktree list`. Every compose command runs from the worktree root with `-p xv-implementation`, so the stack keeps the main checkout's volumes (Airflow metadata DB, Timescale data) while mounting the worktree's `dags/`, `plugins/` and `packages/xylem_connectors/`. **State dir** is the worktree's `.scratch/try-it/` (gitignored). It holds `state.json`, which records what this skill changed so `down` undoes exactly that, and `fixtures.yaml`. Don't put either under `$(git rev-parse --git-dir)`: in a worktree that's inside the main checkout's `.git`, and the worktree guard hook refuses the write.

## Up

1. **Claim the stack.** `docker compose ls --format json` shows project `xv-implementation` and its config files.
   - Running from the main checkout: record `restore: main` and carry on (step 5 recreates it from here).
   - Running from another worktree: stop and ask the user which one to keep. A sibling session may be mid-checkpoint.
   - Not running: record `restore: none`.
2. **Copy the local files** from the main checkout, recording each copied path in the state file as `copied`:
   - `.env`, then compare its keys with `.env.example` and ask the user for any missing or blank one. Set `AIRFLOW__CELERY__WORKER_CONCURRENCY=2`, or the worker can exhaust Docker memory.
   - Every file in the main checkout's `data/` that the worktree lacks (the gitignored fixtures: SCADA CSVs, `*.jsonl`, `Traces_*.csv`).
3. **Pick the fixtures.** The root `docker-compose.yaml` comments out the source fixtures. Pick `compose/<fixture>.yaml` for each one the DAGs under test read from: `s3` → `minio`, `sftp` → `sftp`, `mysql` → `mysql`, the SCADA HTTP API → `http_api`, IoT Core → `iotcore_mock`. Read the DAG files or specs to tell. Write them to `.scratch/try-it/fixtures.yaml` as an `include:` list. The `include:` paths are relative to the worktree root (the project directory), not to that file:
   ```yaml
   include:
     - compose/http_api.yaml
   ```
   Never pass a fixture as `-f compose/<fixture>.yaml`. With `-f`, Compose resolves that file's relative paths (`../data/...` bind mounts, build contexts) from the worktree root, not from `compose/`. The mount then points outside the worktree, Docker creates an empty directory there, and the fixture fails at request time (the SCADA API 500s with `IsADirectoryError`). An included file's own relative paths resolve from that file's directory. Check with `docker compose -p xv-implementation -f docker-compose.yaml -f .scratch/try-it/fixtures.yaml config`: every bind-mount `source` must be inside the worktree. Record the list as `fixtures`.
4. **Check the env** for the DAGs under test: every `${VAR}` in their destination, source and secrets has a value in `.env` (or `connectors.env` for specs that name it). Ask for any missing one.
5. **Start it**: `docker compose -p xv-implementation -f docker-compose.yaml -f .scratch/try-it/fixtures.yaml up -d` (leave out the second `-f` when no fixture is needed). Airflow pip-installs the library editable on start, so the first health check takes a minute or two. Done when `airflow-apiserver` is healthy and `docker compose -p xv-implementation exec airflow-scheduler airflow dags list-import-errors` shows no error for the DAGs under test.
6. **Run the DAGs** named in the arguments, if any: `airflow dags unpause <dag_id>`, then `airflow dags trigger <dag_id>` (both through `exec airflow-scheduler`). Poll `airflow tasks states-for-dag-run <dag_id> <run_id>` until every task is in a final state, from a background Bash `until` loop, not foreground sleeps. For a failed task, read its log under `/opt/airflow/logs/dag_id=<dag_id>/run_id=<run_id>/task_id=<task>/`; the exception is in the `"Task failed with exception"` JSON line. For a connector DAG, also read its `connector_runs` row. Take the user and database from the container's env, and run it from the Bash tool, because PowerShell mangles the nested quotes:
   `docker exec xv-implementation-xylem-timescale-1 sh -c 'psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "$0"' "SELECT job_id, state, rows_loaded_sa, failed_task FROM meta.connector_runs ORDER BY started_at DESC LIMIT 5;"`
7. **Open it** in the built-in browser at `http://localhost:8080` (login `airflow` / `airflow` unless `.env` overrides `_AIRFLOW_WWW_USER_*`).

Report the URL in one line, then each DAG run's task states and row counts, and what was moved to make room.

## Down

Undo only what Up did, using the state file:

1. If `restore: main`, recreate the stack from the main checkout: `docker compose -p xv-implementation up -d` run there, with only the main checkout's own includes. Otherwise `docker compose -p xv-implementation stop`.
2. Stop and remove the fixture services Up added (`docker compose -p xv-implementation -f docker-compose.yaml -f .scratch/try-it/fixtures.yaml rm -sf <their services>`), keeping their volumes.
3. Delete the `copied` files from the worktree.
4. Delete `.scratch/try-it/`.

Never `down -v`: the volumes are the main checkout's. Done when `docker compose ls` shows `xv-implementation` running from the main checkout (or nothing, if it wasn't before). Report in one line what was removed and what was restarted.
