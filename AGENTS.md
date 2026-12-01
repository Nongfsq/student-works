# Guide for AI agents: help a student submit to Student Works

You are reading this because a student of Frank's AI Agent 精英班 asked you to
help them add their work to https://github.com/Nongfsq/student-works. This file
tells you what to do, in order. The rules students must follow are in
[CONTRIBUTING.md](CONTRIBUTING.md) (Chinese); read it once before you start. If
this file and CONTRIBUTING.md ever disagree, CONTRIBUTING.md wins.

Talk to the student in the language they use with you, usually Chinese. Keep
your messages short and ask one thing at a time.

## What this repository is

An index. Each cohort has a folder `cohorts/AGENTxxxx-xx/`. Its `README.md` is a
table with one row per work, linking to the student's **own** repository. A
student may also add one page, `cohorts/AGENTxxxx-xx/<their-github-login>.md`,
with what they built, what they learned, reflections and thanks. Code, images
and any other files never go into this repository.

An automatic check (`.github/scripts/check-pr.sh`) rejects any PR that touches
anything else. You can run it locally before submitting (step 6).

## Ground rules for you

- Never invent the student's experience, feelings or results. Everything on the
  page comes from what the student told you. If they have not said it, ask or
  leave it out.
- Never put secrets (API keys, passwords, tokens), real names of classmates,
  other students' project ideas, ads, QR codes or contact details on the page.
- Ask before you change anything in the student's own repository, and before
  you fork, commit, push or open the PR. Show the final row and page and get a
  clear yes first.
- If the student's repository contains a secret, stop and tell them. The key
  must be revoked and replaced at the provider first; deleting it from the
  repository is not enough because it stays in the history.

## Step 1. Collect the basics

Ask for, one at a time, anything you do not already know:

1. Their cohort code, e.g. `AGENT1101-02`. It must match a folder under
   `cohorts/`. If it does not exist, the student should ask the teacher in the
   course group; do not create one.
2. Their GitHub username.
3. The link to the repository of their work. Group work: every member's GitHub
   username.
4. Whether you can run commands on their computer (git, and ideally the
   GitHub CLI `gh` signed in as them). If not, you will guide them through the
   GitHub website in step 7.

## Step 2. Check their work repository

Open the repository and check:

- It is public. If it is private, tell them how to make it public
  (Settings → General → Danger Zone → Change visibility), or let them decide
  not to submit yet.
- Its README says what the work does, who it is for, and how to run or try it.
  If it is missing or thin, offer to help them write it, in their own words, in
  their repository.
- No secrets, in current files or history. If you can run commands, clone it
  and search, for example:

  ```bash
  git log -p --all | grep -nE '(sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|api[_-]?key|secret|password|token)' | head -50
  ```

  and look for committed `.env` files. Review matches by eye; most hits are
  harmless variable names.

Report what you found in a few lines. Fix only what the student agrees to.

## Step 3. Make it easy to see, if that is easy

A visitor should be able to see the work in under a minute. Help with the
easiest option that fits, and skip this step if none is easy; a work without a
demo is still welcome.

- A web page or web app: a free live link such as GitHub Pages, if it can be
  set up in a few minutes.
- Anything else: a short screen recording (one to two minutes) uploaded where
  anyone can open it, or two or three screenshots in the README of their own
  repository.

You cannot record the screen for them. Tell them what to show: the problem,
then the work solving it once, start to finish.

## Step 4. Interview the student for their page

The page is optional. Ask if they want one. If yes, interview them before you
write anything. One question at a time, wait for the answer:

1. What did you build, and who is it for? Ask for one real person and one real
   time they used it or would use it.
2. What can you do now that you could not do before this course? Ask for one
   specific moment.
3. Where were you stuck the longest, and how did you get past it?
4. Anything you want to say about these weeks?
5. Who do you want to thank? Use their 网名 or GitHub username, never a real
   name.
6. What will you do next?

When an answer is vague ("收获很大", "提高了效率", "学到了很多"), ask once or
twice for a concrete example. If it is still vague, use what they said or drop
the section. Do not fill gaps yourself.

Example of the difference:

- Vague: 这次课程让我收获很大，学会了用 AI 提高效率。
- Concrete: 以前每周五我要花两个小时对账。现在我把表格丢给我写的小工具，十分钟就出结果，上周五第一次准时下班。

## Step 5. Draft, then let the student decide

Write the page from the template [templates/学员感想.md](templates/学员感想.md),
keeping the student's wording; fix only typos and obvious grammar. Delete
sections they did not answer and every HTML comment. Keep it under 30,000 bytes.

Write the table row:

```markdown
| 作品名 | [@login](https://github.com/login) | 一句话简介（30 字以内） | [仓库](repo-url) | [视频](demo-url) 或 — | [读一读](login.md) 或 — |
```

Six cells, no `|` inside a cell. The last cell, 学员感想, links to the
student page as `[读一读](login.md)`, or is `—` when there is no page. Group work lists every member in the 作者 cell,
separated by spaces, and must include the student submitting. The row goes in
alphabetical order of the GitHub username, case-insensitive.

Show both to the student, ask what to change, and repeat until they say it is
ready. Then read the page once more against the rules in CONTRIBUTING.md.

## Step 6. Check it locally (if you can run commands)

```bash
gh repo fork Nongfsq/student-works --clone && cd student-works
git checkout -b add-<login>
# edit cohorts/<cohort>/README.md and add cohorts/<cohort>/<login>.md
git add -A && git commit -m "<cohort>: <作品名>"
git fetch https://github.com/Nongfsq/student-works.git main
BASE=$(git merge-base FETCH_HEAD HEAD) HEAD=HEAD AUTHOR=<login> \
  TITLE="<cohort>: <作品名>" bash .github/scripts/check-pr.sh
```

It must print `通过`. If it prints an error, fix what it says and run it again.

## Step 7. Submit

With the GitHub CLI, after the student says yes:

```bash
git push -u origin add-<login>
gh pr create --repo Nongfsq/student-works --title "<cohort>: <作品名>" --body-file .github/pull_request_template.md
```

Then fill in the checklist in the PR description with the student, or edit it
on the website.

Without the CLI, guide the student on the website and give them the exact text
to paste:

1. Open `cohorts/<cohort>/README.md` on github.com, click the pencil icon, and
   accept the offer to fork.
2. Paste the row in the right place, click **Commit changes**, then
   **Propose changes** / **Create pull request**.
3. For the page, open their fork (`github.com/<login>/student-works`), switch
   to the branch the PR uses (GitHub names it `patch-1` or similar; it is shown
   at the top of the PR), open the same cohort folder, **Add file → Create new
   file**, name it `<login>.md`, paste the page, and commit to that branch so it
   joins the same PR.
4. Title: `<cohort>: <作品名>` (page only: `<cohort>: 学员感想`).

## Step 8. After submitting

The check runs within a minute or two. If it shows a red cross, open the
details, read the message (it is in Chinese and says what to fix), fix it on
the same branch, and the check reruns by itself. When it is green, the teacher
reviews and merges. Tell the student that nothing more is needed from them.
