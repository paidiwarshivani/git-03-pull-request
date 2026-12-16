# Contributing

This file is the team agreement for `git-03-pull-request`. Git does not enforce it. People do, by reading it before they open a pull request, and by pointing at it during review. GitHub shows [.github/pull_request_template.md](.github/pull_request_template.md) in the pull request body so the checklist is hard to skip.

The design under review is an 8 x 32-bit register file: [rtl/regfile.v](rtl/regfile.v) and [tb/tb_regfile.v](tb/tb_regfile.v).

## Branch names

Start from an up-to-date `main`.

```bash
git switch main
git pull
git switch -c feature/short-name
```

| Prefix | Use it for | Example |
| --- | --- | --- |
| `feature/` | New behavior | `feature/add-reset-value` |
| `fix/` | A defect | `fix/write-enable-bug` |
| `docs/` | Lessons or comments only | `docs/regfile-contract` |
| `test/` | Testbench only | `test/cover-r0` |

Use lowercase letters and hyphens. Keep the name short enough to read in `git branch`. One branch holds one change.

## Commits

Use [Conventional Commits](https://www.conventionalcommits.org/). That is a writing convention, not a Git command.

```text
type(scope): subject

Why this change exists, in one or two sentences.
```

| Type | When |
| --- | --- |
| `feat` | New behavior |
| `fix` | A defect repair |
| `docs` | Documentation only |
| `test` | Testbench only |
| `refactor` | Behavior stays the same |
| `chore` | Tooling, ignore files, scripts |

The subject is imperative and has no final period: `add a RESET_VALUE parameter`. The scope is the block or area: `regfile`, `tb`, `docs`.

Look at `git log --oneline` on `main`. Those subjects follow this rule so the history itself is a sample.

Put `Closes #N` in the pull request description, not only in a commit message. Both can close an issue when they reach `main`. A keyword in the pull request description is what makes GitHub list the pull request on the issue. Lesson 6 has the exact keywords.

## Pull request size

One pull request is one logical change. Include the RTL and the testbench update together. A reviewer should be able to read the diff in one sitting. Aim for under about 200 changed lines. Split a larger idea into a stack of pull requests instead of one huge one.

A one-line RTL change with no testbench change is a review question: how do we know it works?

## RTL review checklist

Use this on every pull request that touches `rtl/` or `tb/`.

- [ ] `bash scripts/sim.sh` or `make sim` passes with no Icarus warnings
- [ ] The testbench was updated, and the new behavior prints a PASS line
- [ ] No new latches
- [ ] Reset matches the contract at the top of `rtl/regfile.v`, and a test checks it
- [ ] `we` high stores on the rising edge. `we` low leaves the register alone
- [ ] Register 0 reads as 0 on both ports, and a write to it is ignored
- [ ] Data paths are 32 bits and addresses are 3 bits
- [ ] The description says why, and links the issue with `Closes #N` when there is one

### What "no latches" means

State in this block belongs in a `posedge clk` always block. That is a flip-flop. A combinational `always @*` with a branch that does not assign a signal infers a latch: the signal keeps its old value. Reviewers in a chip team reject an accidental latch.

```verilog
// Latch: y is not assigned when en is 0.
always @* begin
    if (en)
        y = d;
end
```

```verilog
// Flip-flop: the clock edge is the only time q changes.
always @(posedge clk) begin
    if (rst)
        q <= 32'h0;
    else if (we)
        q <= d;
end
```

The `else if` with no final `else` is safe inside a clocked block. The flip-flop holds `q` when the condition is false. That hold is the point of a register. The same shape in combinational logic is a latch.

## Review rules

- Read the diff. The title can be wrong.
- A failing check blocks an approval.
- Comment on the line that is wrong. Use a suggestion block when you know the replacement.
- Approve when the checklist is done. Request changes when behavior is wrong. A nit (naming, a comment) can be a plain comment.
- The author replies to every comment, then pushes the fix onto the same branch. The pull request updates itself.

You cannot approve your own pull request, and you cannot request changes on it. Lesson 9 explains what to do on this solo repository.

## Merge

`main` is the integration branch. Changes arrive through a pull request. Lesson 11 explains the three merge buttons. After a squash merge, delete the head branch. Do not add new commits to a branch that was already squash-merged.

## Line endings

[.gitattributes](.gitattributes) stores Verilog and Markdown as LF. That keeps a Windows checkout from turning a one-line fix into a 200-line diff. If Git says every line changed, the patch is probably line endings. Fix the line endings and review the real change.
