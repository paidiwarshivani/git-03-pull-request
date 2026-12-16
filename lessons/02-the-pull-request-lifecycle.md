# Lesson 2 — The pull request lifecycle

## The idea

A pull request moves through a few states. The work moves with it. Memorize the path. The later lessons are one stop each.

```text
issue (optional)
    → branch and commits
    → push
    → pull request (draft, or ready)
    → review comments
    → more commits on the same branch
    → approve, or request changes
    → merge into main
    → delete the head branch
```

GitHub labels the pull request with one of these states:

| State | Meaning |
| --- | --- |
| Draft | The author is still working. GitHub will not merge it. |
| Open | Ready for review. The merge box is available if the rules allow it. |
| Merged | The commits are on the base branch. The page stays as the record. |
| Closed | Shut without merging. **Reopen** puts it back to Open. |

Draft is covered in lesson 4. Closing without merging is how you abandon an idea without deleting the discussion.

Each new commit you push to the head branch appears on the open pull request. You do not open a second pull request to answer a review comment.

## Commands

Nothing on the GitHub website yet. From your clone, see how a prepared branch sits relative to `main`:

```bash
git fetch origin
git log --oneline --decorate --graph --all
```

Switch to a prepared branch. Modern Git creates the local branch and sets it to track the remote when the names match:

```bash
git switch feature/add-reset-value
git status
git log --oneline main..HEAD
```

`main..HEAD` means "commits reachable from HEAD that are not reachable from main". That is the list the pull request will contain.

Go back when you are done looking:

```bash
git switch main
```

If `git switch` says the branch name is unknown:

```bash
git switch -c feature/add-reset-value origin/feature/add-reset-value
```

`git checkout feature/add-reset-value` is the older command for the same switch.

## Expected output

`git status` on the feature branch looks like:

```text
On branch feature/add-reset-value
Your branch is up to date with 'origin/feature/add-reset-value'.

nothing to commit, working tree clean
```

`git log --oneline main..HEAD` prints the commits that `main` does not have. On `feature/add-reset-value` that is the reset-value work, two commits, subjects starting with `feat(regfile):` and `test(regfile):`. The hashes differ from a classmate's only if the repository history changed. The subjects should match.

`git switch main` prints `Switched to branch 'main'`.

## Try it

Repeat the log command for the other two branches:

```bash
git log --oneline main..origin/feature/add-read-forwarding
git log --oneline main..origin/fix/write-enable-bug
```

You are building a picture of three future pull requests. Write down, for each branch, how many commits it would add. You will open the pull requests in lesson 3 and the exercises. Do not merge yet.

## Common mistakes

- Opening the pull request from an old local `main` and thinking the diff is empty. `git fetch` first.
- Committing the review fix on `main` instead of on the head branch. The pull request only tracks the head branch.
- Deleting the remote branch before the pull request is merged. The page loses the branch it was going to merge. Delete after the merge, when GitHub offers the button.

## In a real company

The lifecycle is the team's clock. A draft means "do not review me yet." An open pull request means "this is waiting on a person." A requested change means the author owes a new commit. A merged pull request means the nightly simulation will see the RTL tomorrow. Standup is often just a walk down the open list.

Previous: [Lesson 1](01-why-pull-requests.md) · Next: [Lesson 3 — Open a pull request](03-open-a-pull-request.md)
