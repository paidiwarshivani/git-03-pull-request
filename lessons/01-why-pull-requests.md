# Lesson 1 — Why pull requests

## The idea

In [git-02-branching-merging](https://github.com/paidiwarshivani/git-02-branching-merging) a branch was a line of commits, and merging joined that line into `main` on your own machine. A team does not merge RTL into the shared `main` that way. The author pushes the branch and opens a **pull request**. The pull request is the page where the team reads the diff, talks about it, and records the decision to merge.

The name is literal. You are requesting that someone pull your commits into their branch. On GitHub the "someone" is the repository, and the button that finishes the job is on the web page.

A pull request is not a Git object. `git log` on your laptop does not show one. GitHub stores the conversation, the reviews, and the merge. The commits themselves stay ordinary Git commits.

This repository's design is a register file:

- 8 registers, 32 bits each
- two combinational read ports, one synchronous write port
- active-high reset clears every register to 0
- `we` must be 1 on the rising edge or the write is ignored
- register 0 always reads as 0

The contract is the comment at the top of [rtl/regfile.v](../rtl/regfile.v). Reviewers compare the diff with that contract.

## Commands

Clone the repository and look at the branches GitHub already has. Use Git Bash on Windows.

```bash
git clone https://github.com/paidiwarshivani/git-03-pull-request.git
cd git-03-pull-request
git fetch origin
git branch -a
```

## Expected output

The clone ends with a line like:

```text
Cloning into 'git-03-pull-request'...
```

`git branch -a` lists `main` and three remote branches:

```text
* main
  remotes/origin/HEAD -> origin/main
  remotes/origin/main
  remotes/origin/feature/add-read-forwarding
  remotes/origin/feature/add-reset-value
  remotes/origin/fix/write-enable-bug
```

The order of the lines can differ. Those three branches are the labs. They are already pushed. You open the pull requests yourself in the later lessons.

Run the design:

```bash
bash scripts/sim.sh
```

You want the PASS lines and a final `All checks passed.` The last line is Icarus reporting where `$finish` ran. If the shell prints `iverilog: command not found`, install Icarus Verilog, open a new Git Bash window, and run the script again. `make` is not part of Git for Windows. `make sim` is the same run when `make` exists.

## Try it

Read the header comment and the `always` block in `rtl/regfile.v`. Write one sentence, in your own words, for each of these:

1. When does a write stick?
2. What does a read of address 0 return?
3. When does a write become visible on a read port?

Keep the sentences. You will compare them with a diff in the exercises.

## Common mistakes

- Merging a feature branch into `main` locally and pushing `main`, because that skips the review. The pull request is the review.
- Treating the yellow "Compare & pull request" banner as the only way to open one. The banner is a shortcut GitHub sometimes shows to the person who just pushed. The **Pull requests** tab works even when the banner is gone.
- Editing `main` directly for a new feature. The feature lives on a branch until the pull request merges.

## In a real company

A chip team treats `main` (or a block-integration branch) as the RTL everyone else simulates against. A register-file change goes through a pull request so a second person checks the reset, the write enable, and the testbench before that RTL reaches the nightly regression. The pull request page is still there after the merge. Months later, that page is how someone answers "why does reset write this value?"

Next: [Lesson 2 — The pull request lifecycle](02-the-pull-request-lifecycle.md)
