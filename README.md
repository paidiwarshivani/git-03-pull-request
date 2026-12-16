# git-03-pull-request

Learn pull requests and code review the way a team uses them. You will open real pull requests on a small Verilog register file, review a diff, catch a bad change, and merge with each of GitHub's three merge buttons.

## Previously

This is repository 3 of 5. Earlier repositories:

1. [git-01-basics](https://github.com/paidiwarshivani/git-01-basics) — clone, status, add, commit, log, diff, `.gitignore`, undo, push, pull, and fetch. The design there is `rtl/counter.v` and its testbench.
2. [git-02-branching-merging](https://github.com/paidiwarshivani/git-02-branching-merging) — branches, `git switch`, fast-forward and 3-way merge, conflicts, stash, tags, and reading a history graph.

You can start here if you can already commit, branch, merge, and read a diff. The lessons use those commands without re-teaching them.

## Goals

- Explain what a pull request is, and walk the path from branch to merge.
- Open a pull request, including a draft, using the GitHub website.
- File an issue from a template and close it with `Closes #N`.
- Ask for review with assignees, reviewers, and `CODEOWNERS`.
- Leave a line comment and a suggestion. Know what Approve, Comment, and Request changes each do.
- Write Conventional Commits and keep a pull request small.
- Choose a merge commit, a squash, or a rebase merge on purpose.
- Turn on a classic branch protection rule, and know how not to lock yourself out.
- Update a pull request that has fallen behind `main`.
- Review RTL the way a chip team does: lint-clean, testbench updated, no latches.

## Prerequisites

- Git for Windows, and the **Git Bash** window. The commands in the lessons are typed there. Command Prompt and PowerShell can work, and the examples assume Bash.
- A browser signed in to GitHub as a user who can push to this repository.
- Optional: [Icarus Verilog](https://steveicarus.github.io/iverilog/) so `iverilog` and `vvp` run in Git Bash. The testbench is the way you check a change. Vivado is not required for this repository.

## The design

`rtl/regfile.v` is an 8 x 32-bit register file.

- Two combinational read ports, one write port.
- Synchronous active-high `rst` clears every register to 0.
- A write is stored on the rising clock edge when `we` is 1 and the address is not 0.
- Register 0 always reads as 0. Writes to it are ignored.
- There is no same-cycle bypass on `main`. A prepared branch adds one.

`tb/tb_regfile.v` is self-checking. `bash scripts/sim.sh` compiles with Icarus Verilog (`-g2012 -Wall`) and runs the bench. `make sim` does the same thing when you have `make`. Git for Windows does not include `make`.

A passing run ends with `All checks passed.` The following line is Icarus reporting the `$finish`. A failing run calls `$fatal` and the script exits non-zero.

## Prepared branches

Three branches are already on this repository. They exist so you can open pull requests without inventing a design first. Leave them in place until [EXERCISES.md](EXERCISES.md) tells you to merge.

| Branch | What is on it |
| --- | --- |
| `feature/add-reset-value` | Registers 1–7 can reset to a `RESET_VALUE` parameter. Register 0 still resets to 0. The testbench is updated. Simulation passes. |
| `feature/add-read-forwarding` | A read of the register being written returns the new data in that same cycle. The testbench covers it. Simulation passes. |
| `fix/write-enable-bug` | A small RTL change. The commit message says the write enable is fixed. Review the diff and run the testbench before you believe the message. |

`main` is the known-good design until you merge those pull requests yourself. That merge is the lab, not a mistake.

## How to work through it

1. Read this file, then [CONTRIBUTING.md](CONTRIBUTING.md). That file is the team agreement the later lessons keep pointing at.
2. Work through the lessons in order. Each one has a short explanation, commands, the output to expect, a **Try it**, common mistakes, and an **In a real company** note.
3. Do [EXERCISES.md](EXERCISES.md) on your own machine. The exercises open the pull requests, review the write-enable branch, fix it, and merge. Checklists at the end of each exercise are the "done" test.
4. Keep [CHEATSHEET.md](CHEATSHEET.md) open for the commands.

Anything that can only happen on the website (issues, reviews, merge buttons, branch protection) is written as clicks. Optional `gh` commands show up only where they match the GitHub CLI, and you can ignore them.

`git log --oneline` on `main` is part of the lesson. The subjects use Conventional Commits so the history is a sample, not only the README.

## Lesson index

| # | Lesson | You will learn |
| --- | --- | --- |
| 1 | [Why pull requests](lessons/01-why-pull-requests.md) | A branch is not yet a review |
| 2 | [The pull request lifecycle](lessons/02-the-pull-request-lifecycle.md) | Draft, open, merged, closed |
| 3 | [Open a pull request](lessons/03-open-a-pull-request.md) | Base, compare, and the template |
| 4 | [Draft pull requests](lessons/04-draft-pull-requests.md) | Not ready for review yet |
| 5 | [Issues, labels, and templates](lessons/05-issues-labels-and-templates.md) | Bug report and feature request |
| 6 | [Link a pull request to an issue](lessons/06-link-a-pull-request-to-an-issue.md) | `Closes #N` |
| 7 | [Reviewers, assignees, and CODEOWNERS](lessons/07-reviewers-assignees-and-codeowners.md) | Who does the work, who judges it |
| 8 | [Review comments and suggestions](lessons/08-review-comments-and-suggestions.md) | Line comments the author can apply |
| 9 | [Approve, comment, or request changes](lessons/09-approve-comment-or-request-changes.md) | The three review decisions |
| 10 | [Commits and pull request size](lessons/10-commits-and-pull-request-size.md) | Conventional Commits, small diffs |
| 11 | [The three merge buttons](lessons/11-the-three-merge-buttons.md) | Merge commit, squash, rebase |
| 12 | [Branch protection rules](lessons/12-branch-protection-rules.md) | Click-path, and the lockout trap |
| 13 | [When a pull request is behind](lessons/13-when-a-pull-request-is-behind.md) | Update branch, conflicts |
| 14 | [Pull request etiquette](lessons/14-pull-request-etiquette.md) | How a review should read |

## Repository map

```text
rtl/regfile.v                         the design
tb/tb_regfile.v                       self-checking testbench
scripts/sim.sh                        Icarus compile and run
Makefile                              same run, if you have make
CONTRIBUTING.md                       branch names, commits, RTL checklist
CHEATSHEET.md                         one-page command reference
EXERCISES.md                          the lab
.github/pull_request_template.md      default pull request body
.github/ISSUE_TEMPLATE/               bug report and feature request
.github/CODEOWNERS                    review routing, with comments
lessons/                              lessons 1–14
```

## In a real company

An RTL group does not push a register-file edit straight to the integration branch. The author pushes a `feature/` or `fix/` branch, opens a pull request, and a second person reads the diff against the block contract: reset, write enable, register 0, and a testbench that fails if those rules break. `CODEOWNERS` requests the block owner. Branch protection refuses the merge until that review exists and the simulator is green. The three merge buttons are a written policy, usually squash for a single fix, a merge commit when a long branch should stay visible, and rebase when the team wants a straight history of already-clean commits. This repository is the small version of that loop. The next repository is how several people share it without stepping on each other's pushes.

## Next

[git-04-team-collab](https://github.com/paidiwarshivani/git-04-team-collab) is private. It covers SSH keys on Windows, private repositories, collaborators and permissions, forks and upstream, fetch versus pull, rebase versus merge, interactive rebase and squash, cherry-pick, team conflicts, and `--force-with-lease`.

The page opens once your GitHub user can see that repository. The name to remember is `git-04-team-collab`.
