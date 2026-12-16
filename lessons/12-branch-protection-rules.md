# Lesson 12 — Branch protection rules

## The idea

A **branch protection rule** is a restriction on a branch name. GitHub enforces it. A local `git commit` still works. The push or the merge is what gets rejected or held.

Classic branch protection is available on a **public** repository on the free plan. This repository is public, so you can follow the clicks. Private repositories on the free plan do not include it. Rulesets, the newer version of these rules, are a topic in git-05. This lesson uses classic branch protection only.

The pattern is an `fnmatch` string. `main` protects the branch named `main`. `release*` would protect `release` and `release-1`. A `*` does not match a `/`, so `feature/*` matches `feature/add-reset-value` and does not match `feature/block/reset`. You want the pattern `main` for this lab. Nothing else.

Useful checkboxes for an RTL repo:

| Checkbox | Effect |
| --- | --- |
| **Require a pull request before merging** | Direct pushes to the matching branch are restricted. The change has to arrive through a pull request. |
| **Require approvals** | The pull request needs N approving reviews before merge. Start with 1. |
| **Dismiss stale pull request approvals when new commits are pushed** | A new commit clears old approvals. The reviewer looks again. |
| **Require review from Code Owners** | One code owner of a touched file must approve. See [.github/CODEOWNERS](../.github/CODEOWNERS). |
| **Require status checks to pass before merging** | Named checks, such as a simulator job, must pass. This repository has no Actions yet. That arrives in git-05. Under this checkbox you can also select **Require branches to be up to date before merging**. |
| **Require conversation resolution before merging** | Every review thread is marked resolved first. |
| **Do not allow bypassing the above settings** | Admins have to obey the rule too. |

**Leave "Do not allow bypassing the above settings" unchecked on this solo repository.**

You cannot approve your own pull request. If you require one approval and you also forbid bypass, you cannot merge anything, and you cannot push a repair to `main`. Recovery is still possible: **Settings → Branches → Edit** (or **Delete**) on the rule, uncheck the box or delete the rule, **Save changes**. Do that before you close the tab if you ever turn the strict box on.

With bypass left on, you are an admin, so GitHub still lets you merge and may still let you push. The rule is visible, and it is what will bind a collaborator. In a company the strict box is usually on, and the people with write access are not the only approvers.

**Require review from Code Owners** has the same trap while you are the only owner. You would be waiting for an approval you are not allowed to give. Leave that box off until a second person with write access is listed in CODEOWNERS.

Actors in a bypass list can be added only when an organization owns the repository. On this user-owned repository, ignore that field.

## Commands

There is no `git protect` command. After a rule exists you can *try* a direct push, and you should read the result without assuming it failed. Admins who are allowed to bypass may still push.

```bash
git switch main
git pull
git status
```

Make a scratch branch for any experiment. Do not use a protected-branch experiment as a reason to commit on `main`.

## Expected output

`git status` says you are on `main` and up to date. The protection rule does not change local status.

If a later push is rejected, the remote message says the branch is protected and that the update was declined. The local commit is still on your machine. Fix the rule from the website, or push a branch and open a pull request, which is the path the rule wanted.

## On GitHub

Create the rule:

1. Open the repository.
2. Click **Settings**. If the tab is hidden, open the menu under the repository name and click **Settings**.
3. In the left sidebar, under **Code, planning, and automation**, click **Branches**.
4. Under **Branch protection rules**, click **Add classic branch protection rule**.
5. **Branch name pattern:** type `main`.
6. Check **Require a pull request before merging**.
7. Check **Require approvals**. Leave the required number at **1**.
8. Leave **Require review from Code Owners** unchecked.
9. Leave **Do not allow bypassing the above settings** unchecked.
10. Click **Create**.

Edit it: on the Branches settings page, click **Edit** next to the rule, change the boxes, click **Save changes**.

Delete it: click **Delete** next to the rule.

The exercises ask you to create this rule, look at a pull request's merge box, and then **delete the rule** so the rest of your work is not fighting it. Create it after you have finished the merges you care about, or leave bypass on and remember you are the admin.

## Try it

Create the rule with the clicks above. Open any open pull request, if one is still open, and read the merge box. It may say a review is required. Because you can bypass, you may also see that an admin can still merge. Read the sentence GitHub printed. Then delete the rule: **Settings → Branches → Delete** on that rule.

If you have no open pull request left, the Branches settings page is enough. You should see the rule listed with the pattern `main` before you delete it.

## Common mistakes

- Pattern `main*` or a sentence instead of the branch name. The pattern is `main`.
- Checking **Do not allow bypassing the above settings** and **Require approvals** together, then being unable to merge your own pull request. Uncheck it or delete the rule.
- Checking **Require review from Code Owners** while CODEOWNERS lists only you.
- Turning on **Require status checks** and naming a check this repository does not run. With no matching check, merges stall. Wait for the CI lesson in git-05.
- Protecting `feature/*` by accident and being unable to update a lab branch. Protect `main` only.

## In a real company

`main` on an RTL repository rejects a direct push. The only way in is a pull request with one approval, a code-owner approval when the block has an owner, a green simulation check, and a branch that is up to date. The person who wrote the RTL is not the person who clicks Approve. Admins do not bypass that for a "tiny" reset change, because tiny reset changes are how a chip comes out of reset in the wrong state. The rule is the memory the team does not have at midnight.

Previous: [Lesson 11](11-the-three-merge-buttons.md) · Next: [Lesson 13 — When a pull request is behind](13-when-a-pull-request-is-behind.md)
