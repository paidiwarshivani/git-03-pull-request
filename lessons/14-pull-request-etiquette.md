# Lesson 14 — Pull request etiquette

## The idea

The tools do not make a review kind or useful. Habits do. These are the habits this course expects. None of them is a GitHub feature. All of them are what a teammate feels.

### As the author

- One change per pull request. RTL and testbench travel together.
- The title says the change. The body says why. The template is filled in, not deleted.
- Paste the simulation result. `All checks passed.` or the FAIL lines.
- Link the issue with `Closes #N` when there is an issue.
- Open a draft while the bench is red. Mark it ready when a reviewer can actually review.
- Keep the diff small enough to read in one sitting.
- Reply to every comment. Push the fix onto the same branch.
- If you disagree, say why in the thread. Silence looks like a missed comment.
- After a squash merge, delete the branch. Do not reuse it.
- You merge your own pull request on this practice repository because you are the only person. In a team, you wait for the approval the policy asks for.

### As the reviewer

- Read the diff and the contract in `rtl/regfile.v`. A correct title can hide a wrong operator.
- Talk about the line, the signal, and the test. "This stores when `we` is low; the contract says the opposite; test `we low` will fail."
- Use **Request changes** for wrong behavior. Use **Comment** for a nit.
- Use a suggestion when you know the exact line. It saves a round trip.
- Approve when you would be willing to debug this RTL in the integration regression.
- Do not approve a red testbench.
- A huge diff gets a comment that asks for a split, not a tired LGTM.

### What a good comment looks like

```text
The write condition is inverted relative to the contract at the top
of rtl/regfile.v: a store happens when we is 1. Please add the
testbench line that fails today to the pull request body after the fix.
```

### What a weak comment looks like

```text
fix this
```

```text
LGTM
```

on a diff you did not run.

## Commands

Etiquette is visible in the pull request body you already wrote. Print your local view of a branch before you decide it is ready:

```bash
git fetch origin
git log --oneline main..origin/feature/add-reset-value
git diff --stat main...origin/feature/add-reset-value
```

## Expected output

`git log` lists the commits the reviewer will see. `git diff --stat` prints a short table: files, insertions, deletions. A stat that touches `rtl/regfile.v` and not `tb/tb_regfile.v` is a question, not an automatic failure. Ask where the new PASS line is.

Your line counts will match the prepared branches until you add the fix commit.

## On GitHub

Before you click a merge button, read your own pull request once, as if you were the reviewer:

1. Does the title match the diff?
2. Is the checklist honest?
3. Is the simulation result in the body?
4. Is there a `Closes #N` line when an issue exists, outside an HTML comment?
5. Are review comments answered?

Resolve a conversation when the fix is in and the point is settled: on the comment thread, click **Resolve conversation**. Do this after the fix, not instead of the fix. With **Require conversation resolution before merging** turned on, an unresolved thread blocks the merge. Leave that rule off until you have seen **Resolve conversation** once, or turn it on only after your threads are settled.

## Try it

Pick the reset-value pull request. Rewrite the summary in one sentence that contains the behavior and register 0. Example shape: "Registers 1 to 7 reset to `RESET_VALUE`. Register 0 still resets to 0 and still ignores writes." Save it. That is the sentence a teammate can trust without opening the diff.

Then read [EXERCISES.md](../EXERCISES.md) and do the lab from the start if you have only sampled the lessons. The exercises are the part where the three prepared branches become pull requests, a review, a fix, and three different merges.

## Common mistakes

- Merging because you are bored of the page. The checklist is short on purpose.
- Arguing in the pull request about something the issue already decided. Link the issue. Change the issue if the decision changed.
- A reviewer rewrite of the whole file in one suggestion. Suggest the line that is wrong.
- Force-pushing the branch a teammate is reviewing, so their comments mark outdated all at once. Add a commit. Force-push safety is git-04.

## In a real company

Pull request etiquette is how a design review stays about the RTL. The record is public inside the company for years. "Stores when `we` is low" is a sentence you can defend in a bug scrub. "fix this" is not. Chip teams are blunt about the circuit and careful about the person: the comment names the signal, the author gets the next commit, and the approval means the block owner saw it.

Previous: [Lesson 13](13-when-a-pull-request-is-behind.md)

Next course: [git-04-team-collab](https://github.com/paidiwarshivani/git-04-team-collab) (private). The lab is [EXERCISES.md](../EXERCISES.md). The one-page command list is [CHEATSHEET.md](../CHEATSHEET.md).
