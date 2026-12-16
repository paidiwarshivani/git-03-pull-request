# Exercises

Do these on your own Windows PC, in Git Bash, signed in to GitHub in the browser. The lessons explain each idea. This file is the lab. Finish the lessons first, or keep them open beside you.

The three branches are already pushed. You open the pull requests. If a lesson's **Try it** already opened one, do not open a second pull request for the same branch. Use the one that exists.

You are the author of every pull request you open here. GitHub will not let you **Approve** your own pull request, and it will not let you **Request changes** on it. You can comment, suggest, push a fix, and merge. That is the solo path. A second GitHub account is optional and is described in [lesson 9](lessons/09-approve-comment-or-request-changes.md).

## 0. Setup

```bash
git clone https://github.com/paidiwarshivani/git-03-pull-request.git
cd git-03-pull-request
git fetch origin
git branch -a
```

If you already cloned, `git fetch origin` and `git switch main` then `git pull`.

- [ ] `git branch -a` lists `main`, `feature/add-reset-value`, `feature/add-read-forwarding`, and `fix/write-enable-bug`
- [ ] `iverilog -V` prints a version, or you have decided to review diffs first and install Icarus before exercise 6

## 1. Prove main is green

```bash
git switch main
bash scripts/sim.sh
```

If `make` is installed, `make sim` is the same run.

**You are done when**

- [ ] The output contains `All checks passed.`
- [ ] The command's exit code is 0. In Git Bash the next prompt returning is enough. `echo $?` prints `0` if you want to see it.
- [ ] You can point at the write condition in `rtl/regfile.v` and say when a write is stored

`iverilog: command not found` means Icarus is not on PATH in this window. Install it, close Git Bash, open it again, and retry. The rest of the lab can start without it. Exercise 6 cannot finish without it.

## 2. Read the three diffs before you merge anything

```bash
git log --oneline main..origin/feature/add-reset-value
git diff --stat main...origin/feature/add-reset-value
git log --oneline main..origin/feature/add-read-forwarding
git diff --stat main...origin/feature/add-read-forwarding
git log --oneline main..origin/fix/write-enable-bug
git diff main...origin/fix/write-enable-bug -- rtl/regfile.v
```

**You are done when**

- [ ] You know which files each branch changes
- [ ] The reset-value and forwarding diffs touch the testbench
- [ ] You have looked at the write-enable diff and written down whether the new condition matches the contract. Do not merge it in this exercise.

## 3. File two issues

On GitHub: **Issues → New issue**.

1. **Feature request**. Title: `feat: reset registers 1-7 to a parameter, keep r0 at 0`. Fill **Proposed behavior**: registers 1–7 take `RESET_VALUE` on reset, register 0 stays 0. **Testbench idea**: a PASS line after reset. Submit.
2. Leave the bug issue for exercise 5, after the testbench has failed in your hands. You may open the template now and stop, so you have seen it.

**You are done when**

- [ ] The feature issue has a number, like `#1`. Write it down.
- [ ] The right sidebar shows the `enhancement` label
- [ ] You assigned yourself (**Assignees** in the right sidebar)

## 4. Open the three pull requests

**Pull requests → New pull request**. Base: `main`. Compare: the branch. The yellow banner is optional and will usually be missing.

| Compare | How to create it | Title |
| --- | --- | --- |
| `feature/add-read-forwarding` | Arrow on the green button → **Create draft pull request** → **Draft pull request** | `feat(regfile): forward a same-cycle write to the read ports` |
| `feature/add-reset-value` | **Create pull request** | `feat(regfile): reset registers 1-7 to RESET_VALUE` |
| `fix/write-enable-bug` | **Create pull request** | Use the subject GitHub shows from the commit |

On each description, fill **Summary** with one sentence of why. On the reset-value pull request, add a visible line:

```text
Closes #N
```

`N` is the feature issue's number. On every pull request, click **Assignees** and assign yourself.

Open the forwarding pull request and confirm the merge box has no merge button while it is a **Draft**. Click **Ready for review**.

**You are done when**

- [ ] Three pull requests are **Open** (the forwarding one was a draft first)
- [ ] The feature issue's timeline mentions the reset-value pull request
- [ ] The issue is still **Open**. Merge closes it, not the act of linking
- [ ] Each pull request lists you as assignee

## 5. Review the write-enable pull request

Check the branch out and run the bench:

```bash
git switch fix/write-enable-bug
bash scripts/sim.sh
echo $?
```

Read the FAIL lines. They name the check. Then read the diff again:

```bash
git diff main -- rtl/regfile.v
```

On GitHub, open that pull request → **Files changed**. On the changed write condition, leave a line comment that says what the contract requires and what the testbench did. If you know the replacement line, add a suggestion block (lesson 8). **Start a review**, then **Review changes**, type a summary, leave the type as **Comment**, and **Submit review**.

You cannot select **Request changes** on your own pull request. The summary is the request, written as a comment. That is the solo version of the same decision.

File the bug now that you have the FAIL text: **Issues → New issue → Bug report**. Paste a FAIL line into **What happened**. Submit. Edit the write-enable pull request description and add a visible `Closes #N` line with this new number.

**You are done when**

- [ ] `bash scripts/sim.sh` on `fix/write-enable-bug` exits non-zero, and the output contains `FAIL`
- [ ] The pull request has your line comment on `rtl/regfile.v`
- [ ] A bug issue exists, and the pull request description links it with `Closes #N`
- [ ] You have not merged this pull request

Hint, if the diff will not sit still: compare the Boolean in the write `if` with `main`. One operator is different. The commit message is not evidence.

## 6. Fix the write-enable branch and push

Stay on `fix/write-enable-bug`. If you clicked **Commit suggestion** on the website, pull that commit first:

```bash
git pull
```

Otherwise edit `rtl/regfile.v` so a write is stored only when `we` is high, register 0 is still ignored, and reset still clears the file. Do not change the other two features in this commit. Those branches have their own pull requests.

```bash
git diff
bash scripts/sim.sh
git add rtl/regfile.v
git commit -m "fix(regfile): store a write only when we is high" -m "A low we must leave the register unchanged. The prepared change stored on the wrong polarity."
git push
```

Refresh the pull request. The new commit is on the same page.

**You are done when**

- [ ] `bash scripts/sim.sh` prints `All checks passed.` on `fix/write-enable-bug`
- [ ] `echo $?` prints `0`
- [ ] The pull request's **Commits** tab shows your fix
- [ ] You replied on the review thread with the passing line

Paste `All checks passed.` into the pull request body as well.

## 7. Squash-merge the reset-value pull request

Do this before the other merges, so the other two pull requests become behind `main` on purpose.

Open the reset-value pull request. In the merge box, open the dropdown and choose **Squash and merge**. Edit the message so the subject is a Conventional Commit, and keep the pull request number:

```text
feat(regfile): reset registers 1-7 to RESET_VALUE (#N)
```

**Confirm squash and merge**. Click **Delete branch**.

Open the feature issue. It should be **Closed**.

```bash
git switch main
git pull
git log --oneline -5
```

**You are done when**

- [ ] The reset-value pull request says **Merged**
- [ ] The feature issue says **Closed**
- [ ] `git log` on `main` shows one new commit for that work, not the two branch commits
- [ ] Local cleanup: `git branch -d feature/add-reset-value` may refuse. That refusal is expected after a squash. `git fetch --prune` and `git branch -D feature/add-reset-value` remove the local branch

## 8. Update the forwarding pull request, then merge it with a merge commit

Open the read-forwarding pull request. It should report that the branch is behind `main` or out of date.

Use one of these. Prefer the first if the button is there.

Website: **Update branch** (the merge, not **Update with rebase**).

Or locally:

```bash
git fetch origin
git switch feature/add-read-forwarding
git merge origin/main
bash scripts/sim.sh
git push
```

If Git stops with a conflict, open the file, keep both behaviors (the reset parameter and the forwarding assigns, `we` still gating the write, register 0 still hardwired to 0), delete the `<<<<<<<` markers, then `git add`, `git commit`, `bash scripts/sim.sh`, and `git push`.

If **Update branch** is missing and there is no conflict note: **Settings → General → Pull Requests**, check **Always suggest updating pull request branches**, then look at the pull request again. The local `git merge origin/main` path works either way.

When the bench passes, on the pull request choose **Create a merge commit** (the **Merge pull request** button). Confirm. **Delete branch**.

```bash
git switch main
git pull
git log --oneline --graph -15
```

**You are done when**

- [ ] The forwarding testbench passed after the update, before you merged
- [ ] The pull request says **Merged**
- [ ] `git log --graph` shows a merge commit for this pull request
- [ ] `bash scripts/sim.sh` on `main` still prints `All checks passed.`

## 9. Bring the fix forward, then rebase-and-merge it

The write-enable branch is behind `main` as well, and it now contains your fix.

```bash
git fetch origin
git switch fix/write-enable-bug
git pull
git merge origin/main
bash scripts/sim.sh
git push
```

Resolve conflicts the same way as exercise 8 if Git asks. The write condition that lands on the branch has to be the fixed one: store when `we` is 1.

On the pull request, choose **Rebase and merge**, confirm, and delete the head branch.

```bash
git switch main
git pull
bash scripts/sim.sh
git log --oneline --graph --decorate -20
```

**You are done when**

- [ ] The bug issue is **Closed**
- [ ] The write-enable pull request says **Merged**
- [ ] `bash scripts/sim.sh` on `main` prints `All checks passed.`
- [ ] The graph shows three different arrivals: one squash commit, one merge commit, and the rebased fix commit with a new hash
- [ ] You did not reuse `fix/write-enable-bug` for a new change after the squash-style delete. This one was rebase-and-merge. Delete it anyway.

## 10. Branch protection, then remove it

Do this after exercise 9 so a required approval cannot sit on a pull request you still need to merge. Lesson 12 has the longer warning. The short version: you cannot approve yourself. Leave **Do not allow bypassing the above settings** unchecked, and delete the rule before you stop.

1. **Settings**. If you do not see it, open the menu under the repository name and click **Settings**.
2. **Code, planning, and automation → Branches**.
3. **Add classic branch protection rule**.
4. Branch name pattern: `main`
5. Check **Require a pull request before merging**.
6. Check **Require approvals**. Leave the number at 1.
7. Leave **Require review from Code Owners** unchecked.
8. Leave **Do not allow bypassing the above settings** unchecked.
9. **Create**.

Look at the Branches page. The rule is listed with pattern `main`. Then **Delete** that rule.

**You are done when**

- [ ] You saw the rule listed
- [ ] The rule is gone before you close the settings tab
- [ ] You did not check the bypass box. If you did, **Edit**, uncheck it, **Save changes**, or **Delete** the rule, before you do anything else

## 11. Read your own pull request as a reviewer

Open the merged reset-value pull request from **Pull requests → Closed**. Check it against [lesson 14](lessons/14-pull-request-etiquette.md):

- [ ] The title matches the diff
- [ ] The body says why, and register 0 is mentioned
- [ ] `Closes #N` is visible
- [ ] The checklist is not sitting there with every box empty if you had a result to report

Edit the description if a box is wrong. A merged pull request's description can still be edited. The history of the RTL does not change when you edit words.

## Verify the whole lab

```bash
git switch main
git pull
bash scripts/sim.sh
git log --oneline --graph --all
git branch -a
```

- [ ] Simulation on `main` passes
- [ ] The three pull requests are **Merged**
- [ ] Both issues are **Closed**
- [ ] Branch protection on `main` is deleted, or bypass is still allowed and you know that you are the admin
- [ ] You can explain, without notes, when your team would squash and when it would keep a merge commit

## If you get stuck

| What you see | What to do |
| --- | --- |
| Approve is greyed out | You opened the pull request. Use **Comment**. |
| Update branch is missing, no conflict text | Settings → General → Pull Requests → **Always suggest updating pull request branches**, or `git merge origin/main` on the feature branch and push. |
| Conflict markers in a file | Keep both features, delete the markers, `git add`, `git commit`, run the bench, push. |
| `git branch -d` refuses after squash | Expected. `git branch -D <branch>` once the pull request is merged. |
| The merge button wants an approval and you cannot give one | Settings → Branches → **Delete** the protection rule. You turned on a rule that needs a second person. |
| `bash scripts/sim.sh` fails on `main` after the merges | `git log --oneline -5` and the pull request diffs. The write condition, the reset parameter, and forwarding should all be present. Re-run the bench on the branch that failed before you merged it. |
| You merged the write-enable pull request before the fix | The bench on `main` fails. On the merged pull request, click **Revert**. That opens a new pull request which undoes the merge. Merge the revert, then do exercise 6 on a fresh branch cut from the repaired `main`. |
