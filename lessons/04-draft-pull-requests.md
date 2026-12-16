# Lesson 4 — Draft pull requests

## The idea

A **draft** pull request is a real pull request that is not ready for review. Use it when the branch is on GitHub and you want a link to share, and you are still changing the RTL or the testbench is still red.

While it is a draft:

- GitHub will not merge it.
- Code owners are not requested for review yet.
- The page is labeled **Draft**.

When you mark it ready, code owners get the review request, and the merge box can be used if the branch rules allow it.

People who were already notified about the pull request stay subscribed if you convert a ready pull request back into a draft.

## Commands

Draft is a GitHub state. Git has no draft flag. The local commands are the same push you already know:

```bash
git switch feature/add-read-forwarding
git status
```

If you later add a commit, `git push` updates the draft. You do not need a new pull request.

Optional GitHub CLI:

```bash
gh pr create --draft --base main --head feature/add-read-forwarding
gh pr ready
```

## Expected output

`git status` says you are on `feature/add-read-forwarding` and up to date with the remote. No local output changes when the web page becomes a draft.

On the pull request page the title is prefixed with **Draft** and the merge box says the pull request is still a draft. The green merge button is absent until you mark it ready.

## On GitHub

Create a draft from the start:

1. Follow lesson 3 until you are on the "Open a pull request" form, with compare set to `feature/add-read-forwarding`.
2. Click the arrow on the green **Create pull request** button.
3. Click **Create draft pull request**.
4. Click **Draft pull request**.

Convert an open pull request into a draft:

1. Open the pull request.
2. In the right sidebar, under **Reviewers**, click **Convert to draft**.
3. Click **Convert to draft**.

Mark a draft ready:

1. Open the draft pull request.
2. In the merge box near the bottom, click **Ready for review**.

## Try it

Make the read-forwarding pull request a draft if it is not one already. Open the merge box and confirm there is no merge button. Click **Ready for review**. The state becomes **Open**. Leave it open. You will merge it later, on purpose, in the exercises.

## Common mistakes

- Asking for a detailed review of a draft. The draft exists so you can say "not yet."
- Marking it ready while `bash scripts/sim.sh` still fails. Ready means the checklist in [CONTRIBUTING.md](../CONTRIBUTING.md) is something a reviewer can actually check.
- Opening a second, non-draft pull request because the first was a draft. Mark the same one ready.

## In a real company

Designers push a draft when the block compiles and they want a URL in the ticket, before the testbench covers the new corner. Verification can see the direction without a review request landing at 6pm. The author clicks **Ready for review** when the bench is green. That click is the request.

Previous: [Lesson 3](03-open-a-pull-request.md) · Next: [Lesson 5 — Issues, labels, and templates](05-issues-labels-and-templates.md)
