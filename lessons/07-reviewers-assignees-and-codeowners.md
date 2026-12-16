# Lesson 7 — Reviewers, assignees, and CODEOWNERS

## The idea

Two fields on a pull request get confused. They answer different questions.

| Field | Question it answers | Who you put there |
| --- | --- | --- |
| **Assignees** | Who is doing the work? | Often the author. You can assign yourself. |
| **Reviewers** | Who is judging the diff? | Someone else. |

Up to 10 people can be assigned. A reviewer is requested. They get a notification. Their review is the Approve, Comment, or Request changes action in lesson 9.

You cannot review your own pull request. On this solo repository the **Reviewers** box stays empty when you are the only person with write access. That is GitHub working as designed. Assign yourself so the assignee field is not blank, and do the review comments in lesson 8 as the author. A second GitHub account, invited as a collaborator, is the way to see a real reviewer request. Inviting people is covered more fully in git-04. The short path is **Settings → Collaborators → Add people**, then they accept the invite.

### CODEOWNERS

[.github/CODEOWNERS](../.github/CODEOWNERS) tells GitHub who owns which paths. The comments in that file are the syntax reference. The short version:

- GitHub reads the file from the pull request's **base** branch.
- Search order is `.github/CODEOWNERS`, then `/CODEOWNERS`, then `/docs/CODEOWNERS`. The first file found wins.
- Each line is a pattern and one or more `@users` or `@org/team` names. Owners of the same pattern share a line.
- The last matching pattern wins.
- Owners need write access. A line with a bad pattern is skipped.
- `!` negation does not work here, even though it works in `.gitignore`.

When someone **else** opens a pull request that touches a matching file, GitHub requests the code owner as a reviewer. Drafts do not send that request until **Ready for review**.

A branch protection rule can also **require** a code-owner review before merge. That checkbox is separate from the automatic request. Lesson 12 says when to leave it off on a solo repository. If you are the only code owner, you can never satisfy "a code owner approved," because you cannot approve yourself.

Every line in this repository names `@paidiwarshivani`. A company file would put the block owner on `/rtl/` and a verification owner on `/tb/`, on the later lines, so those lines override the `*` default.

## Commands

Show the file you are about to rely on:

```bash
git switch main
sed -n '1,80p' .github/CODEOWNERS
```

## Expected output

The comment header, then four rules: `*`, `/rtl/`, `/tb/`, and the process paths, each with `@paidiwarshivani`.

## On GitHub

Assign yourself on a pull request:

1. Open the pull request.
2. In the right sidebar, click **Assignees**.
3. Click your username.

Request a reviewer, when another person has write access:

1. In the right sidebar, click **Reviewers**.
2. If a suggested person is listed, click **Request** next to their name.
3. Otherwise click **Reviewers**, type the username, and click it.

After you push new commits, you can request the same person again from that sidebar. The click is next to their name.

Suggested reviewers are guessed from `git blame`. On a young repository the list may be empty. Type the username.

## Try it

On all three lab pull requests, assign yourself. Open `.github/CODEOWNERS` on the web (the file on `main`) and read the header comment once. Say out loud which line would win for a change that only touches `tb/tb_regfile.v`. The answer is the `/tb/` line, because it matches and it comes after `*`.

## Common mistakes

- Putting yourself in **Reviewers** and waiting for a notification. GitHub will not ask you to review your own pull request.
- Thinking CODEOWNERS blocks pushes. It routes reviews. Branch protection is what blocks a push or a merge.
- Adding a second CODEOWNERS file in the repository root and editing that one. GitHub never reads it while `.github/CODEOWNERS` exists.
- Listing two owners on two lines with the same pattern. The second line replaces the first. Put both names on one line.

## In a real company

The register-file owner should not have to watch every pull request in the SoC repository. CODEOWNERS requests them when `rtl/regfile.v` changes, and requests verification when the testbench changes. "Require review from Code Owners" on `main` means the merge waits for one of those people. The author is often not the code owner of the block they are editing. That split is the whole point.

Previous: [Lesson 6](06-link-a-pull-request-to-an-issue.md) · Next: [Lesson 8 — Review comments and suggestions](08-review-comments-and-suggestions.md)
