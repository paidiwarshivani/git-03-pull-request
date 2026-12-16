# Lesson 9 — Approve, comment, or request changes

## The idea

Submitting a review asks you to pick one of three types.

| Type | What you are saying | Does it block the merge by itself? |
| --- | --- | --- |
| **Comment** | Here is feedback. I am not approving and I am not blocking. | No |
| **Approve** | This can merge. | No. It satisfies a rule that *requires* an approval. |
| **Request changes** | This should not merge until the author fixes what I named. | No, unless branch protection or a ruleset requires a pull request review. Then a request from someone with write access blocks the merge until **that same person** submits an approval. |

Request changes is a decision, not a list of nits. Use it when the RTL is wrong: a latch, an inverted enable, a testbench that was not updated, a reset that drops register 0's rule. Use Comment for a rename or a wording note. Use Approve when the checklist in [CONTRIBUTING.md](../CONTRIBUTING.md) is done and the simulation result is in the pull request.

**Pull request authors cannot approve their own pull request.** GitHub also rejects "request changes" from the author. On your own pull request the only type you can submit is **Comment**. The other two are greyed out, and the API returns an error if something tries anyway.

That is the important constraint on this course. You are the author of the lab pull requests, because they live in your repository and you open them. You can:

- leave line comments and suggestions
- submit a **Comment** review
- push fixes
- merge, because you are an admin and, until lesson 12, nothing requires a second person's approval

You cannot click **Approve** or **Request changes** on those pull requests.

To practice the other two buttons you need a second GitHub user with write access:

1. **Settings → Collaborators** (under Access) → **Add people**.
2. Enter their username. They accept the email invite.
3. They open the pull request, click **Files changed → Review changes**, choose **Request changes** or **Approve**, and submit.

git-04 spends more time on permissions. You do not need a second account to finish the exercises.

Repository admins can still merge when a review is missing, as long as the branch protection rule does not say **Do not allow bypassing the above settings**. Lesson 12 is deliberate about that checkbox.

## Commands

After a review asks for a fix, the author works on the same branch:

```bash
git switch fix/write-enable-bug
git pull
# edit rtl/regfile.v
git diff
bash scripts/sim.sh
git add rtl/regfile.v
git commit -m "fix(regfile): store a write only when we is high"
git push
```

## Expected output

`git push` updates the same pull request. The new commit shows up on **Conversation** and **Files changed**. You do not open another pull request. A suggestion you committed from the website shows up as a commit too. `git pull` before you edit, so you do not overwrite that commit.

When the testbench is happy, the script prints `All checks passed.` and exits 0. When checks fail, Icarus prints `FATAL` and the script exits non-zero. On the prepared `fix/write-enable-bug` branch, a failure is what you are looking for before the fix.

## On GitHub

Submit a review:

1. **Files changed**.
2. **Review changes** (or **Finish your review** if you already started one).
3. Type a summary.
4. Select **Comment**, **Approve**, or **Request changes**.
5. **Submit review**.

Dismiss a review, when you have admin rights and a teammate's review is stale or was left by someone who has gone:

The review shows **Dismiss review**. Dismissing does not delete the text. It clears that review from the "changes requested" state. Use it rarely. The honest path is a new commit and a new approval from the same person.

## Try it

On the write-enable pull request, submit a **Comment** review whose summary is the decision you would have sent as **Request changes**: one sentence on what is wrong, and "simulation fails". Then stop. The exercises tell you when to patch the file and push.

Open **Review changes** once and look at **Approve**. On your own pull request it is not selectable. That is the lesson, not a broken account.

## Common mistakes

- Approving because the title says `fix`. Run the testbench. Read the `+` lines.
- Requesting changes for a comment typo, which blocks the merge the moment branch protection is on. A typo is a Comment.
- Opening a brand-new pull request for the fix. Push to the same branch.
- Turning on required approvals before anyone else can approve. You will get stuck. Lesson 12 shows the safe way to practice that rule.

## In a real company

Approve means "I will stand behind this RTL in the integration regression." Request changes means "do not merge." Teams write that down because a cheerful "LGTM" on an inverted write enable becomes a week of debug. The person who requested changes is the person who clears it, with a new review, after the new commits. Someone else approving does not clear their block while the protection rule is on.

Previous: [Lesson 8](08-review-comments-and-suggestions.md) · Next: [Lesson 10 — Commits and pull request size](10-commits-and-pull-request-size.md)
