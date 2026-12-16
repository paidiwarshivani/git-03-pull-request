# Lesson 13 — When a pull request is behind

## The idea

`main` moves every time a pull request merges. A pull request you opened earlier is then **behind**: its base has commits that the head branch does not.

GitHub writes this on the pull request. The wording is "out-of-date" or a count of commits behind `main`. The diff is still valid against the old base. It has not been tested against the new one. For RTL that matters. Your forwarding change might be fine alone and wrong once the reset value has landed.

Two different situations:

| What GitHub shows | What you do |
| --- | --- |
| Behind, and GitHub can merge cleanly | Update the branch. No conflict. |
| **This branch has conflicts that must be resolved** | Update locally, edit the conflict markers, push. The web button will not invent the RTL for you. |

### The web button

When the branch is behind and there is **no** conflict, the merge box offers **Update branch**.

- **Update branch** merges `main` into your head branch. One merge commit appears on the pull request. History is not rewritten. A later `git pull` on your laptop is a normal pull.
- The arrow next to that button has **Update with rebase**, then **Rebase branch**. That replays your commits on the new `main` and **rewrites** the head branch. Hashes change. A plain `git push` from an old local copy is rejected. Prefer **Update branch** (the merge) in this course. Rewriting a published branch, and `--force-with-lease`, are git-04.

You may not see **Update branch** in two cases the docs call out:

- The head branch itself is protected. Do not protect your feature branches.
- The repository is not offering the button yet. Turn it on: **Settings → General → Pull Requests → Always suggest updating pull request branches**.

**Require branches to be up to date before merging** (nested under **Require status checks to pass before merging** on a classic protection rule) both shows the need to update and blocks the merge until you do. This repository has no status checks yet. Use the local commands below. They work whether or not the button is on the page.

The button is absent when there are conflicts. Resolve those locally.

### The local update (always works)

```bash
git fetch origin
git switch feature/add-read-forwarding
git merge origin/main
```

When Git says it is already up to date, there is nothing behind. When Git opens a merge and finishes, push:

```bash
git push
```

The open pull request grows a merge commit. That is the same result as **Update branch**.

### When there is a conflict

Git stops and lists the files. Open each one. The markers from git-02 are:

```text
<<<<<<< HEAD
your branch
=======
main
>>>>>>> origin/main
```

Keep the RTL that preserves both behaviors. For this lab that means: the `RESET_VALUE` parameter still exists, the read ports still forward a same-cycle write, `we` still gates the write, and register 0 still reads as 0. Delete the marker lines. Then:

```bash
git add rtl/regfile.v tb/tb_regfile.v
git commit
git push
```

The merge commit message Git prepared is fine. `git commit` with no `-m` accepts it.

Run the testbench after the merge, before you merge the pull request into `main`:

```bash
bash scripts/sim.sh
```

## Commands

See whether a branch is behind without merging:

```bash
git fetch origin
git rev-list --left-right --count origin/main...origin/feature/add-read-forwarding
```

## Expected output

Two integers. The first is how many commits `main` has that the feature branch does not (behind). The second is how many commits the feature has that `main` does not (the pull request). Before any lab merge, the first number is `0` if your local `origin/main` is the course main. After you squash-merge another pull request, the first number becomes `1` or more.

Example after one squash has landed and this branch has two commits of its own:

```text
1	2
```

Your numbers depend on how many pull requests you have merged.

A clean `git merge origin/main` ends with `Merge made by the 'ort' strategy` (or an older Git printing `recursive`). A conflict ends with `Automatic merge failed; fix conflicts and then commit the result.`

## On GitHub

1. Open the pull request.
2. Read the merge box.
3. If it offers **Update branch**, click it.
4. If you intentionally want a rebase, use the arrow, **Update with rebase**, then **Rebase branch**. Then on your laptop, because the remote was rewritten:

```bash
git fetch origin
git switch feature/add-read-forwarding
git reset --hard origin/feature/add-read-forwarding
```

`git reset --hard` throws away uncommitted local edits on that branch. Do it only when the remote is the copy you want. If you have local commits you have not pushed, skip the hard reset and ask before you discard them. The merge-style **Update branch** avoids this step.

5. If the page says there are conflicts, use the local merge steps above. Push. The conflict notice clears when the merge commit is on the remote.

## Try it

Merge one lab pull request first (the exercises use squash on `feature/add-reset-value`). Then open the read-forwarding pull request and look for the behind notice. Update it with **Update branch** or with `git merge origin/main`, run `bash scripts/sim.sh` on that branch, and only then merge the pull request.

The prepared branches touch different parts of the register file on purpose: reset, the read assigns, and the write condition. A merge of the first into the second is often clean. If it is not, the conflict markers are the work. Do not delete a behavior to make the markers go away.

## Common mistakes

- Merging a behind pull request into `main` without running the testbench on the updated branch. Each feature passed alone. The combination is a new netlist.
- Clicking **Update with rebase**, then `git push` from the old local branch, and reading the rejection as a mystery. The remote history moved. Prefer the merge update.
- Resolving a conflict by picking one side and dropping the other feature. Read both sides.
- Updating by merging the feature into `main` locally and pushing `main`. That skips the pull request. Merge `origin/main` **into the feature**, push the feature, and let the pull request page merge it.

## In a real company

The block integration branch moves all day. A pull request opened on Monday is behind by Friday. Teams require the branch to be up to date so the simulator runs the change on top of everyone else's RTL, not on top of last week's. The author updates, reruns the testbench, and only then asks for the final approval. "It passed on my branch" is not the same statement as "it passed on current main."

Previous: [Lesson 12](12-branch-protection-rules.md) · Next: [Lesson 14 — Pull request etiquette](14-pull-request-etiquette.md)
