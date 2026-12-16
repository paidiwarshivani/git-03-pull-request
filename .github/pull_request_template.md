## Summary

<!-- What changed, and why. One short paragraph is enough. -->

## Linked issue

<!--
If this pull request closes an issue, add one visible line: a closing
keyword from lesson 6, a space, and the issue number with a hash
in front. GitHub closes that issue when this pull request merges
into the default branch (main). Keywords in a pull request that
targets any other branch do nothing. Delete this section if there
is no issue.
-->

## RTL

<!-- File, ports, and the behavior a reviewer should check. -->

## Testbench

<!-- What you ran. Paste the "All checks passed." line, or the FAIL lines. -->

## Checklist

- [ ] `bash scripts/sim.sh` or `make sim` passes
- [ ] The testbench was updated, and the new behavior has a PASS line
- [ ] No new latches
- [ ] Reset, write enable, and register 0 still match the contract at the top of `rtl/regfile.v`
- [ ] The diff is one logical change

## Notes for the reviewer

<!-- Polarity, a parameter default, or which clock edge makes the write visible. -->
