# Lesson 3 — Open a pull request

## The idea

Opening a pull request is a website action. The commits must already be on GitHub. The prepared branches are. A pull request always has two branches:

| Role | This repository |
| --- | --- |
| base | `main`. The branch that will receive the commits. |
| compare (head) | Your feature branch, for example `feature/add-reset-value`. |

Both branches are in this repository. The base and head dropdowns should show `paidiwarshivani/git-03-pull-request`, not a fork. Forks are a topic in git-04.

GitHub fills the description from [.github/pull_request_template.md](../.github/pull_request_template.md) when that file is on the default branch. It is. Leave the headings. Replace the HTML comments with your own sentences.

## Commands

You do not need a new commit. Check that the branch is on the remote:

```bash
git fetch origin
git ls-remote --heads origin feature/add-reset-value
```

## Expected output

`git ls-remote` prints one line: a commit hash, then `refs/heads/feature/add-reset-value`. A hash is enough. An empty response means the branch is not on GitHub, so there is nothing to open. Push it first:

```bash
git push -u origin feature/add-reset-value
```

You do not need that push for the prepared branches.

## On GitHub

1. Open https://github.com/paidiwarshivani/git-03-pull-request
2. Click **Pull requests**.
3. Click **New pull request**.
4. Set **base** to `main`.
5. Set **compare** to `feature/add-reset-value`.
6. Read the diff GitHub shows on this page. This is the same diff the reviewers will get.
7. Click **Create pull request**.
8. Write a title. A title that matches the commit subject is a good default: `feat(regfile): reset registers 1-7 to RESET_VALUE`.
9. The body already contains the template. Fill **Summary** with why a reset value is useful. You can leave the linked-issue section until lesson 6.
10. Click **Create pull request**.

The page that opens is the pull request. The number in the title, like `#3`, is the number you will use forever. It is not reused.

A yellow **Compare & pull request** banner on the **Code** tab is a shortcut to step 7. It shows up for a branch that was pushed recently, and it is easy to miss. **New pull request** is the path that always works. Use it for these prepared branches. The banner will usually be absent because you did not push them today.

Optional, if you have installed [GitHub CLI](https://cli.github.com/):

```bash
gh pr create --base main --head feature/add-reset-value --title "feat(regfile): reset registers 1-7 to RESET_VALUE" --body "Describe why."
```

The exercises use the website so you can see the template.

## Try it

Open the pull request for `feature/add-reset-value` with the clicks above. Then open two more:

| compare branch | Title to start from | Kind |
| --- | --- | --- |
| `feature/add-read-forwarding` | `feat(regfile): forward a same-cycle write to the read ports` | Make this one a draft. Lesson 4 shows the dropdown. |
| `fix/write-enable-bug` | Use the commit subject you see on the compare page | A normal pull request |

Stop before any merge button. Three open pull requests is the right end state for this lesson.

## Common mistakes

- Swapping base and compare, so GitHub offers to merge `main` into the feature branch. Base is `main`. Compare is the feature.
- Creating the pull request with an empty body. The template is there so the reviewer gets a why, a test result, and a checklist.
- Opening a second pull request for the same branch. One open pull request per head branch is the rule you want. Pushing more commits updates the existing one.

## In a real company

The author opens the pull request, fills the template, and pastes the simulation result in the body. Reviewers should not have to guess which test was run. On a chip team the body also names the spec section: "reset value, register 0 stays zero, see the contract in rtl/regfile.v."

Previous: [Lesson 2](02-the-pull-request-lifecycle.md) · Next: [Lesson 4 — Draft pull requests](04-draft-pull-requests.md)
