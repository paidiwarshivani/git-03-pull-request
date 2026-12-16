# Cheatsheet — pull requests

One page for this repository. Details live in `lessons/`. GitHub buttons are on the website. Git does not store pull requests.

## Daily sequence

```bash
git switch main
git pull
git switch -c feature/short-name
# edit, then:
git diff
bash scripts/sim.sh
git add rtl/regfile.v tb/tb_regfile.v
git commit -m "feat(regfile): subject" -m "Why."
git push -u origin HEAD
```

Then on GitHub: **Pull requests → New pull request**. Base `main`, compare your branch.

## See the prepared labs

```bash
git fetch origin
git branch -a
git log --oneline --graph --decorate --all
git log --oneline main..origin/feature/add-reset-value
git diff main...origin/fix/write-enable-bug -- rtl/regfile.v
```

Three dots (`main...branch`) is the pull request diff.

## Simulate

```bash
bash scripts/sim.sh          # Git Bash, Icarus on PATH
make sim                     # when make is installed
```

`All checks passed.` and exit 0. A failure prints `FATAL` and exits non-zero.

## Commit subjects

`type(scope): subject` — types used here: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`.

## Closing keywords

`close` `closes` `closed` · `fix` `fixes` `fixed` · `resolve` `resolves` `resolved`

```text
Closes #12
```

In the pull request **description**, base branch `main`. Merge is what closes the issue.

## Branch names

`feature/…` `fix/…` `docs/…` `test/…`

## Behind main

```bash
git fetch origin
git switch feature/your-branch
git merge origin/main          # conflict? edit, git add, git commit
bash scripts/sim.sh
git push
```

Website, when there is no conflict: **Update branch**. Prefer that over **Update with rebase** in this course.

Count commits behind (first number) and ahead (second):

```bash
git rev-list --left-right --count origin/main...origin/feature/your-branch
```

## After the merge

```bash
git switch main
git pull
git fetch --prune
git branch -d feature/your-branch     # works after a merge commit
git branch -D feature/your-branch     # after squash or rebase-and-merge
```

## The three buttons

| Button | History on `main` |
| --- | --- |
| Merge pull request / Create a merge commit | All commits, plus a merge commit |
| Squash and merge | One new commit. Delete the branch. Do not reuse it. |
| Rebase and merge | Each commit, new hashes, no merge commit |

Settings → General → Pull Requests turns each button on or off.

## Review

**Files changed → click the blue + → comment or a suggestion fence → Review changes → Comment.**

````markdown
```suggestion
the replacement line
```
````

Authors cannot Approve or Request changes on their own pull request. Comment, push a fix, merge.

## Branch protection

Settings → Branches → **Add classic branch protection rule**. Pattern: `main`.

Turn on **Require a pull request before merging** and **Require approvals**. Leave **Do not allow bypassing the above settings** unchecked while you are the only reviewer. Delete the rule from the same page when the lab is done.

## States

Draft (no merge) → Ready for review → Comment / Approve / Request changes → merge → Delete branch. **Revert** on a merged pull request opens an undo pull request.

## Where files live

| File | Role |
| --- | --- |
| `.github/pull_request_template.md` | Body of every new pull request |
| `.github/ISSUE_TEMPLATE/` | Bug report and feature request |
| `.github/CODEOWNERS` | Who is asked to review which path |
| `CONTRIBUTING.md` | Branch names, commits, RTL checklist |
