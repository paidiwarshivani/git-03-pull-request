# Lesson 10 — Commits and pull request size

## The idea

Reviewers read two things before the diff: the pull request title, and the commit subjects. Both should say what changed. [CONTRIBUTING.md](../CONTRIBUTING.md) fixes the shape so a team does not invent a new style every week.

Conventional Commits is a text convention. Git will accept a subject of `asdf`. GitHub will not reject it. Your reviewer will.

```text
type(scope): subject

Why the change exists.
```

| Type | RTL example |
| --- | --- |
| `feat` | `feat(regfile): add a RESET_VALUE parameter` |
| `fix` | `fix(regfile): store a write only when we is high` |
| `test` | `test(regfile): expect RESET_VALUE after reset` |
| `docs` | `docs: add the pull request template` |
| `refactor` | `refactor(regfile): name the write condition` |
| `chore` | `chore: ignore Vivado and Icarus output` |

The subject is a command ("add", "ignore"), not a past-tense diary ("added"). No period at the end. The optional body is the why.

A pull request should be one logical change, with the testbench in the same pull request. Aim for a diff you can review in one sitting, under about 200 changed lines. That number is a team rule from CONTRIBUTING, not a GitHub limit. GitHub will happily open a 5,000-line pull request. Reviewers will miss the inverted enable inside it.

`git log --oneline` on `main` is the sample. The subjects already use this convention.

## Commands

Read the sample history, then stage a tiny imaginary commit message without creating a commit. `--allow-empty` is not required. You are only checking the message you would use:

```bash
git switch main
git log --oneline
```

When you do make a commit during the lab:

```bash
git add rtl/regfile.v tb/tb_regfile.v
git commit -m "fix(regfile): store a write only when we is high" -m "we low must leave the register unchanged. The testbench covers that case."
git status
git log -1
```

The second `-m` is the body. In Git Bash you can also open the editor:

```bash
git commit
```

That uses the editor in `GIT_EDITOR` or `core.editor`. If you have not set one, Git for Windows often opens Vim. `:wq` writes the message and quits Vim. Closing the window without saving aborts the commit and leaves your files staged.

## Expected output

`git log --oneline` on `main` shows subjects like:

```text
docs: add the course guide, exercises, and cheatsheet
docs: add lessons on merging, protection, and etiquette
feat(regfile): add an 8x32 register file
chore: ignore simulator and Vivado output
```

Your hashes differ. The words `feat`, `test`, `docs`, and `chore` should be there. An extra line at the bottom, `Initial commit`, is the repository's first snapshot.

`git log -1` after your own commit prints the subject you passed to `-m`, then the body.

`git status` after a successful commit says `nothing to commit, working tree clean` when you added everything you meant to add.

## Try it

Rewrite these subjects so they match the convention. Do this on paper or in a scratch note. Do not change the history of `main`.

| Weak subject | What actually happened |
| --- | --- |
| `update` | The testbench now checks register 0 |
| `fix stuff` | Writes with `we` low were stored |
| `WIP` | You are still editing and the bench fails |

The third one should not be a pull request yet. It can be a draft, or it can stay unpushed.

## Common mistakes

- A subject that restates the diff (`change we`) and a body that is empty. The diff shows the what. The message shows the why.
- One pull request that resets the register file, adds forwarding, and renames the testbench. Split them. The prepared branches are already split that way.
- Amending a commit you have already pushed, then discovering the pull request still shows the old commit. Amending after a push rewrites history. This course does not need `git commit --amend` on a shared branch. Add a new commit. git-04 covers rewriting history and the safe force-push.
- A 1-line RTL fix with no testbench change, and a checklist box ticked anyway.

## In a real company

The integration branch is read with `git log` during debug. A subject like `feat(regfile): add a RESET_VALUE parameter` tells the person running bisect what they just landed on. A subject like `WIP` tells them nothing, and it lands in the silicon history forever if it was squash-merged under that title. Small pull requests are how a block owner reviews RTL between other tasks. A 2,000-line "cleanup" is where the accidental latch hides.

Previous: [Lesson 9](09-approve-comment-or-request-changes.md) · Next: [Lesson 11 — The three merge buttons](11-the-three-merge-buttons.md)
