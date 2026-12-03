---
name: test-changes
description: List every test file a change touches, as a nested bullet list of the tests added, removed and renamed in each. Use when asked what tests a change adds or removes, to read the tests before a review, or for a test changelog.
---

Show what a change does to the tests, file by file, so the reader can review the tests by name.

## Which change

The staged diff against HEAD, unless the user names something else: a branch or commit range (`<base>...HEAD`), the working tree, or a PR. Say in one line which one you read.

## Finding the tests

1. List the changed test files with `git diff --name-status` over the chosen range. Added and deleted files count too.
2. For each one, read the `def test_` and `class Test` lines added and removed (`git diff -U0`, grepping lines that start with `+` or `-`). For pytest, also check `@pytest.mark.parametrize` on new or changed tests. Use the matching pattern for other frameworks (`it(`, `test(`, `func Test`).
3. A removed test plus an added one with the same body or purpose is a **rename**. Read the hunk to decide. Don't pair them by position alone.
4. Leave out files whose only changes are fixtures, helpers or call arguments. Say in one line that they exist.

## Output

A nested bullet list. The path is relative to the test root's package folder (`spec_bot/chat/test_chat_turn.py`, not the full path). Under each file:

* spec_bot/chat/test_chat_turn.py
   * added test_a
   * test_old_name -> test_new_name
   * deleted test_b

- A new file says "(new file, every test is added)". Its tests go under their classes, nested one level deeper.
- Add a short note in parentheses only when the name hides something: a test now parametrized, a test's meaning turned round, or the number of parametrized cases.
- Order: changed files first, then new files, then deleted files.
- After the list, one line for anything the diff can't show, for example tests added and deleted again before this change.

No intro paragraph and no summary table. The list is the answer.
