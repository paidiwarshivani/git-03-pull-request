# Lesson 8 — Review comments and suggestions

## The idea

A review talks about the diff, line by line. There are three places a sentence can go:

| Place | Use it for |
| --- | --- |
| **Conversation** tab | The whole change: "sim passes", "this needs a test for r0" |
| A line on **Files changed** | One specific line |
| A **suggestion** on a line | A replacement the author can commit in one click |

Line comments can be a single comment, published immediately, or part of a review you submit later. Batching is kinder. Each single comment sends a notification. A review sends one.

A suggestion is a fenced block. The author sees **Commit suggestion** on that comment. Committing applies the replacement as a new commit on the pull request branch. **Add suggestion to batch** stacks several suggestions into one commit.

If the line has changed since the comment, GitHub marks the comment outdated. The comment stays on the conversation. Outdated does not mean resolved. The author still replies.

This lesson uses a made-up line so the lab bug stays yours to find.

```verilog
assign data_out = regs[raddr];
```

A reviewer who wants register 0 to stay zero writes:

````markdown
r0 has to read as 0 even if the array holds something else.

```suggestion
assign data_out = (raddr == 3'd0) ? 32'h0000_0000 : regs[raddr];
```
````

The `suggestion` tag is required. Ordinary code fences do not get a **Commit suggestion** button. The block replaces the lines you selected, so select the lines you mean to replace.

## Commands

Produce the diff you are about to comment on. This does not change any file:

```bash
git fetch origin
git diff main...origin/fix/write-enable-bug -- rtl/regfile.v
```

Three dots, `main...branch`, is the merge-base diff: the same change GitHub shows. Two dots, `main..branch`, is also fine when the branch was cut from the current `main` and `main` has not moved.

## Expected output

A short unified diff. Lines that start with `-` are the old version. Lines that start with `+` are the proposed version. The commit message on that branch claims a write-enable fix. Your job in the exercises is to decide whether the `+` line matches the contract. Do that on the website, on the line, not only here.

## On GitHub

1. Open the pull request for `fix/write-enable-bug`.
2. Click **Files changed**.
3. Hover the line you want. Click the blue **+** that appears.
4. To cover several lines, click the first line number, hold Shift, and click the last. Then click the blue **+**.
5. Type the comment.
6. To suggest a replacement, click the toolbar button that inserts a suggestion (the icon is a diff with a plus and minus). You can also paste the `suggestion` fence yourself.
7. Click **Start a review** if you have more lines to mark. Click **Add single comment** if this is the only note.
8. When a review is in progress, click **Finish your review** or **Review changes** at the top of **Files changed**.
9. Write a summary. Leave the type as **Comment** when you are the author. Lesson 9 explains why Approve and Request changes are missing.
10. Click **Submit review**.

Reply to a line comment from the **Conversation** tab or from **Files changed**. Type in the box under the comment.

The author of a suggestion clicks **Commit suggestion**, checks the commit message GitHub filled in, and confirms. Then, locally:

```bash
git switch fix/write-enable-bug
git pull
```

## Try it

On `fix/write-enable-bug`, leave one line comment on the write condition in `rtl/regfile.v`. Say whether the new condition matches this sentence from the contract: a write is stored when `we` is 1. If you know the line you want instead, add a suggestion block. Submit the review as **Comment**.

Do not merge. The exercises walk through the fix and the testbench.

## Common mistakes

- Commenting "looks good" on a 400-line diff you did not read. Name the signal.
- A suggestion fence with no `suggestion` tag. GitHub treats it as a picture of code, not a commit the author can apply.
- Selecting the wrong lines, so **Commit suggestion** replaces a neighbor and breaks the file. If the button says the suggestion is outdated or cannot be applied, edit the file locally and push.
- Reviewing a diff where every line changed. That is often line endings. This repository forces LF in `.gitattributes`. Fix the endings and look again.

## In a real company

Review comments are how a senior designer teaches. "This infers a latch, here is the else" is a suggestion, and the author commits it or explains why the hold is intended. The comment stays after the merge, attached to the pull request, which is why "because the wave was wrong at 140ns" belongs on the line and not only in chat.

Previous: [Lesson 7](07-reviewers-assignees-and-codeowners.md) · Next: [Lesson 9 — Approve, comment, or request changes](09-approve-comment-or-request-changes.md)
