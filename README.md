# 学员作品 · Student Works

Frank 的 AI Agent 精英班，各期学员的作品都收在这里。

[中文](#中文) · [English](#english)

## 中文

### 这个班做什么

很多人都有一件想做的事：每周重复整理的表格，家里人老问的问题，工作里一直没人管的麻烦。以前要把它做成一个能用的工具，得先学好几年编程。现在有了 AI Agent，你可以把要做的事讲给 AI 听，让它替你写代码、查资料、一步步把东西搭起来。

精英班是一个小班，教你用 AI Agent 把自己的这件事做出来。四周一期，每位同学带着自己的项目来：

- 每周写周报：做了什么、卡在哪、下周做哪一件事。
- 每周直播，Frank 把全班的问题归成几类，一类一类讲，请同学共享屏幕当场演示。
- 第四周，每个人拿出一个能给别人看的东西。

班级分年级。一年级做出第一个作品，上完可以升二年级、三年级，接着往下做。

这个仓库收的，就是大家做出来的东西。

### 各期作品

| 年级 | 期次 | 作品列表 |
| --- | --- | --- |
| 一年级 | AGENT1101-01 · 第一期 | [查看](cohorts/AGENT1101-01/) |
| 一年级 | AGENT1101-02 · 第二期 | [查看](cohorts/AGENT1101-02/) |
| 二年级 | AGENT2201-01 · 第一期 | [查看](cohorts/AGENT2201-01/) |

期次编号：`AGENT` + 年级（`11` 一年级，`22` 二年级……）+ 两位课程号 + `-` + 两位期次。

### 这里放什么

- **作品链接。** 代码、文档和发布都在你自己的仓库里，这里只放一行链接。本仓库不收代码、图片或附件。
- **演示（能做就做）。** 最好让别人一分钟内就能看到你的作品在干活：一个在线体验的链接，一两分钟的录屏，或者你仓库 README 里的几张截图。做起来麻烦就算了，没有演示也欢迎提交。
- **学员感想（可选）。** 写一页你自己的话：做了什么、学到了什么、最难的一处、感想、想感谢谁、接下来打算做什么。

### 让你的 AI Agent 带你提交（推荐）

把下面这段复制给你常用的 AI Agent，填上两处空白。能在你电脑上执行命令的（Claude Code、Codex、Cursor 等）最好，它可以替你检查、替你提交；只能聊天的 AI 也行，它会一步步教你在网页上点。

```text
请帮我把我的作品提交到 Frank AI Agent 精英班的学员作品墙。
先完整读完这份指南，再按里面的步骤一步一步带我做：
https://raw.githubusercontent.com/Nongfsq/student-works/main/AGENTS.md
我的期次：AGENT____-__
我的作品仓库：（贴上链接）
```

它会做这几件事：

1. 检查你的作品仓库：是不是公开的，README 写清楚没有，里面有没有不小心留下的密钥。
2. 看看能不能很快给作品加一个演示。
3. 一个一个问题地问你，帮你把学员感想写具体。它只用你说过的话，不替你编。
4. 写好作品列表的那一行，给你看，等你点头。
5. 你同意之后再提交 Pull Request，或者教你在网页上提交。

### 自己动手提交

先读 [提交规则](CONTRIBUTING.md)。简单说：

1. Fork 本仓库。
2. 在你那一期的列表 `cohorts/AGENTxxxx-xx/README.md` 里加一行。
3. 想写学员感想，把 [模板](templates/学员感想.md) 复制到同一个文件夹，改名为 `你的GitHub用户名.md`。
4. 提交 Pull Request，标题写 `期次: 作品名`，例如 `AGENT1101-02: 会议纪要助手`。

提交后会自动检查，没通过会告诉你哪里要改。本仓库不开放 Issue，有问题请在课程群里找老师。

## English

### What the course is

Frank's AI Agent 精英班 is a small, Chinese-language class. Each student brings
one thing they want to build and uses AI agents to build it over four weeks:
a weekly progress report, a weekly live session where common problems are
worked through on a shared screen, and in week four, something real to show.
Students move up from year one (一年级) to year two and three as they go.

This repository collects what they built.

### Cohorts

| Year | Cohort | Works |
| --- | --- | --- |
| 1 | AGENT1101-01 | [View](cohorts/AGENT1101-01/) |
| 1 | AGENT1101-02 | [View](cohorts/AGENT1101-02/) |
| 2 | AGENT2201-01 | [View](cohorts/AGENT2201-01/) |

### What goes here

- **Links only.** Every work lives in its author's own repository; this
  repository holds one table row pointing to it, and no code, images or files.
- **A demo, if easy.** A live link, a short screen recording, or screenshots in
  the work's own README.
- **An optional student page** with what they built, what they learned,
  reflections and thanks.

### Submitting

Students: paste the prompt in the Chinese section into your AI agent; it reads
[AGENTS.md](AGENTS.md) and walks you through. To do it by hand, follow
[CONTRIBUTING.md](CONTRIBUTING.md). An automatic check accepts only your own
row in your cohort's list and your own page. Issues are turned off; ask in the
course group.
