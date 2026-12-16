# Lesson 6 — Link a pull request to an issue

## The idea

A closing keyword in a pull request description links the pull request to an issue. When the pull request **merges into the default branch**, GitHub closes the issue.

The keywords are:

| Keyword | Also accepted |
| --- | --- |
| `close` | `closes`, `closed` |
| `fix` | `fixes`, `fixed` |
| `resolve` | `resolves`, `resolved` |

Write the keyword, then the issue reference. Case does not matter. A colon is optional.

| Where the issue lives | What you write |
| --- | --- |
| This repository | `Closes #12` |
| Another repository | `Fixes paidiwarshivani/git-01-basics#4` |
| Several issues | `Resolves #10, resolves #12` |

`Closes: #12` and `CLOSES #12` work too.

Two rules decide whether anything happens:

1. The keyword is read from the pull request **description** (the first comment) or from a **commit message**.
2. The pull request's base branch must be the repository's **default branch**. Here that is `main`. A pull request into any other branch ignores the keywords. GitHub does not create the link, and the merge does not close the issue.

Prefer the pull request description. A keyword that appears only in a commit message still closes the issue when that commit reaches `main`, and GitHub does **not** list the pull request in the issue's linked-pull-request list. The description is the line your teammates will click.

Closing is not instant. The issue stays open while the pull request is open. Merge is what closes it. If you close the pull request without merging, the issue stays open.

The repository setting that allows this is on by default: **Settings → General → Issues → Auto-close issues with merged linked pull requests**. Leave it on.

## Commands

Find the issue number from lesson 5. Edit is done on the website. Locally you only need the branch name:

```bash
git log --oneline main..origin/feature/add-reset-value
```

## Expected output

Two commit subjects, for the RTL change and the testbench. You do not need a new commit to link an issue.

## On GitHub

1. Open the pull request whose compare branch is `feature/add-reset-value`.
2. At the top of the **Conversation** tab, click the **...** menu on the description, then **Edit**.
3. In the **Linked issue** section, add a line by itself:

```text
Closes #N
```

Replace `N` with your feature issue's number. The line has to be visible text in the description. A keyword that exists only inside the template's HTML comment is easy to miss, and your teammates will not see it. Delete the template's instruction comment once the real line is in place.

4. Click **Save**.
5. Open the issue. A link to the pull request shows in the conversation timeline, and the right sidebar lists the development link.

After you merge that pull request into `main` (lesson 11 and the exercises), refresh the issue. The state is **Closed**, and the timeline says a commit or pull request closed it.

To undo a keyword link, edit the description and delete the keyword line. Only a link you made by hand, without a keyword, can be removed from the sidebar without editing the text.

## Try it

Add `Closes #N` to the reset-value pull request. Open the issue and confirm the pull request is mentioned. Do not merge yet. Merging is a later lesson, and the exercises choose which button to use.

If you already filed a bug issue for the write-enable pull request, add `Closes #N` there too, with that issue's number.

## Common mistakes

- Writing "this closes the reset issue" with no `#` and no number. The keyword needs a reference: `Closes #12`.
- Putting the keyword only inside the template's HTML comment. Comments are not read.
- Targeting a branch other than `main` and waiting for the issue to close. Keywords apply when the base is the default branch.
- Closing the issue by hand the moment the pull request opens. Let the merge close it, so the timeline shows the commit that fixed it.

## In a real company

The bug tracker is the list of open silicon and RTL problems. A pull request that says `Fixes #842` is how that list shrinks, and how a status meeting knows the fix is the one that merged, not a branch that is still in review. Teams write the keyword in the description every time so the link survives a squash merge. Squash creates a new commit message, and a keyword that lived only in a branch commit can be left behind if the squash message drops it. The description is still there.

Previous: [Lesson 5](05-issues-labels-and-templates.md) · Next: [Lesson 7 — Reviewers, assignees, and CODEOWNERS](07-reviewers-assignees-and-codeowners.md)
