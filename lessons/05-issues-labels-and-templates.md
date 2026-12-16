# Lesson 5 — Issues, labels, and templates

## The idea

An **issue** is a tracked piece of work: a bug, a feature, or a question. It is not a commit and it is not a pull request. The issue describes the problem. The pull request contains the change. Linking them is lesson 6.

This repository has two issue templates in [.github/ISSUE_TEMPLATE/](../.github/ISSUE_TEMPLATE/):

| File | Chooser entry | Label it applies |
| --- | --- | --- |
| `bug_report.md` | Bug report | `bug` |
| `feature_request.md` | Feature request | `enhancement` |

GitHub shows those templates only when the files are on the **default branch**. They are on `main`. A template on a feature branch does not appear in the chooser.

`config.yml` in the same folder keeps a blank issue available and adds a link to the contributing guide. `blank_issues_enabled: true` means **Open a blank issue** still shows up. Set it to `false` only when every issue should use a template.

A new GitHub repository already has labels: `bug`, `enhancement`, `documentation`, `question`, `help wanted`, `good first issue`, `duplicate`, `invalid`, and `wontfix`. The templates use `bug` and `enhancement`, which already exist. You do not have to create them.

Labels are colored tags for filtering. They are not priorities by themselves. A team agrees on what each name means.

## Commands

Issues live on GitHub. Locally, the templates are just files:

```bash
git switch main
ls .github/ISSUE_TEMPLATE
```

## Expected output

```text
bug_report.md
config.yml
feature_request.md
```

## On GitHub

Open a feature request:

1. Open the repository.
2. Click **Issues**.
3. Click **New issue**.
4. Next to **Feature request**, click **Get started**.
5. Fill **Problem**, **Proposed behavior**, and **Testbench idea**. Leave the other sections if you have nothing to say, or write "None".
6. A useful title for the lab: `feat: reset registers 1-7 to a parameter, keep r0 at 0`.
7. Click **Submit new issue**.

The new page is the issue. The number in the heading, `#1` or whatever GitHub assigns, is the number you will type in a pull request later. Labels in the right sidebar should include `enhancement`, because the template asked for it.

Open a bug report the same way, choosing **Bug report**. You will do that in the exercises after you have looked at the write-enable diff, so the report describes a real failure.

Apply or remove a label:

1. Open the issue.
2. In the right sidebar, click **Labels**.
3. Click a label name to toggle it. Click outside the box when you are done.

Create a label the repository does not have, for example `rtl`:

1. Click **Issues**.
2. Click **Labels**.
3. Click **New label**.
4. Name: `rtl`. Description: `Register-file RTL`. Pick a color.
5. Click **Create label**.

Add `rtl` to your feature issue with the sidebar. This part is optional. `enhancement` is enough for the rest of the lab.

Assign yourself:

1. On the issue, in the right sidebar, click **Assignees**.
2. Click your username.

An assignee is the person doing the work. You can assign yourself, anyone who has commented, or anyone with write access. An issue can have up to 10 assignees.

## Try it

File the feature-request issue described above. Copy the issue number into a text file on your machine. You need the number in lesson 6. Do not close the issue by hand. A merged pull request will close it.

## Common mistakes

- Writing the whole design discussion in a commit message and never filing an issue. The issue is where the bug stays visible after the branch is deleted.
- Expecting a template you added on a feature branch to show up before that branch is merged. The chooser reads the default branch.
- Inventing a second `bug` label because you did not scroll the existing list. Check **Labels** first.

## In a real company

A failing simulation becomes an issue before anyone writes RTL. The issue names the block, the test, and the expected wave. The pull request that fixes it links the issue, so the bug tracker moves from "open" to "done" when the fix reaches `main`. Labels such as `rtl` and `verification` are how a lead filters a milestone. The template exists so "it doesn't work" cannot be filed with an empty body.

Previous: [Lesson 4](04-draft-pull-requests.md) · Next: [Lesson 6 — Link a pull request to an issue](06-link-a-pull-request-to-an-issue.md)
