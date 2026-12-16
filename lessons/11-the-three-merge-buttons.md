# Lesson 11 — The three merge buttons

## The idea

GitHub can merge a pull request in three ways. All three put the change on the base branch. They write different history. The dropdown at the bottom of an open pull request is where you choose. A new repository allows all three until an admin turns one off.

| Button | What lands on `main` | When a team uses it |
| --- | --- | --- |
| **Create a merge commit** (the default **Merge pull request**) | Every commit from the pull request, plus a merge commit. GitHub merges with `--no-ff`, so the merge commit exists even when a fast-forward was possible. | The individual commits are worth keeping, or the team wants an explicit merge point. A long feature branch often uses this. |
| **Squash and merge** | One new commit that contains the whole diff. GitHub fast-forwards that commit onto the base. | The pull request is one logical change and the branch commits are fixups ("oops, width", "typo"). Many RTL teams squash so each pull request is one commit on the integration branch. |
| **Rebase and merge** | Each commit replayed onto `main`, with **new** hashes. No merge commit. | The team wants a straight line, and the commits are already clean. |

### Rebase and merge is not your local `git rebase`

GitHub's **Rebase and merge** always writes new commit hashes and updates the committer. A local `git rebase` onto an ancestor can keep the committer. GitHub also **drops commits that were empty to begin with** (for example `git commit --allow-empty`). Local `git rebase` keeps those by default. Do not be surprised when the hash on `main` differs from the hash on the branch.

If GitHub cannot rebase the pull request cleanly, the button is unavailable. Rebase locally, push, and try again. Lesson 13 is the "behind main" case. Conflict handling was lesson material in git-02.

### Squash and a reused branch

Squash merge is a poor fit for a branch you mean to keep using. The squashed commit on `main` is new. The old commits are still on the head branch. The next pull request from that same branch tries to bring those commits again, and conflicts get repeated. Delete the branch after a squash. Start the next idea from a fresh `main`.

### The squash message

GitHub fills in a commit message. Edit it before you confirm. Make it a Conventional Commit:

```text
feat(regfile): reset registers 1-7 to RESET_VALUE (#3)
```

The `(#3)` is the pull request number. GitHub's default often includes it. Keep it. People search by that number.

### After the merge

GitHub shows **Delete branch**. That deletes the remote head branch. The pull request page stays under **Pull requests → Closed**, with the state **Merged**. The commits that were merged are still reachable.

On a merged pull request, **Revert** opens a new pull request that undoes the merge. Use it when the merged RTL fails the bench and you want the undo reviewed too.

Local cleanup:

```bash
git switch main
git pull
git fetch --prune
git branch -d feature/add-reset-value
```

After a **squash**, `git branch -d` often refuses:

```text
error: the branch 'feature/add-reset-value' is not fully merged
```

That message is expected. Squash created a different commit on `main`, so Git does not see the branch commits as ancestors. When the pull request is merged and you are done with the branch:

```bash
git branch -D feature/add-reset-value
```

Capital `-D` skips the "is it merged?" check. Use it only when you mean to throw the local branch away.

After a **merge commit**, `git branch -d` succeeds, because the branch commits are ancestors of `main`.

After **rebase and merge**, the hashes changed, so `-d` often refuses for the same reason squash does. `-D` is appropriate once the pull request is merged.

## Commands

Which buttons exist is a repository setting, not a Git command. Inspect history after you merge one pull request:

```bash
git switch main
git pull
git log --oneline --graph --decorate -15
```

## Expected output

After a squash of a two-commit pull request, `main` has **one** new commit, not two. `git log` does not show the branch's original hashes.

After a merge commit, `git log --graph` shows a join: a commit whose subject starts with `Merge pull request #` unless you edited the message.

After rebase and merge, the graph stays a straight line. `git log` shows one commit per original commit, with new hashes.

## On GitHub

Turn a method off or on (you can leave all three on for the lab):

1. **Settings**. If you do not see the tab, open the repository menu and click **Settings**.
2. In the left sidebar, **General**.
3. Scroll to **Pull Requests**.
4. Check or uncheck **Allow merge commits**, **Allow squash merging**, and **Allow rebase merging**.

Merge one pull request:

1. **Pull requests**, then the pull request.
2. Scroll to the merge box.
3. Choose the method:
   - **Merge pull request** merges with a merge commit. If the button has a different label, open the dropdown and click **Create a merge commit**.
   - Open the dropdown, click **Squash and merge**, then click the **Squash and merge** button.
   - Open the dropdown, click **Rebase and merge**, then click the **Rebase and merge** button.
4. Edit the message if you want to.
5. Click **Confirm merge**, **Confirm squash and merge**, or **Confirm rebase and merge**.
6. Click **Delete branch**.

The exercises assign a method to each pull request so your history contains all three shapes.

## Try it

Do not invent a fourth pull request. When the exercises reach the merge steps, do them in this order so the graph is easy to read:

1. Squash-merge `feature/add-reset-value`.
2. Merge `feature/add-read-forwarding` with a merge commit, after you update it (lesson 13) if GitHub says it is behind.
3. Rebase-and-merge `fix/write-enable-bug` only after the testbench passes.

Then run the `git log --graph` command and point at each shape.

## Common mistakes

- Squash-merging, then committing more work on the same branch for a second pull request. Delete the branch. Branch again from `main`.
- Leaving the squash message as a dump of every "WIP" subject. Edit it.
- Expecting rebase-and-merge to keep the same hashes. It does not.
- Deleting `main` with the **Delete branch** button. That button deletes the head branch, the feature branch. Read the name before you click. It should not say `main`.

## In a real company

The three buttons are a policy, written down next to the branch protection rule.

- Squash is the default for block-level RTL fixes. Bisect stops on one pull request, and the message cites the issue number.
- A merge commit is how a release branch comes back to `main`, because the team needs the merge point and the original commits.
- Rebase and merge is how a team that already rebases every branch keeps `main` as a straight line of finished commits.

The button is a team choice made on each pull request, inside the methods the repository still allows. An admin who turns off merge commits is saying "we do not want merge bubbles on `main`."

Previous: [Lesson 10](10-commits-and-pull-request-size.md) · Next: [Lesson 12 — Branch protection rules](12-branch-protection-rules.md)
