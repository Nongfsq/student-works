#!/usr/bin/env bash
# Checks that a PR only adds links and the author's own page.
# Inputs (env): BASE (base sha), HEAD (PR head ref), TITLE, AUTHOR (PR author login).
# The PR's files are only read with git, never executed.
set -euo pipefail
fail() { echo "::error::$1"; exit 1; }

HEAD=${HEAD:-pr-head}
login=${AUTHOR,,}
[[ "$login" =~ ^[a-z0-9-]+$ ]] || fail "读不出 PR 作者的 GitHub 用户名。"

mapfile -t changes < <(git diff --name-status --no-renames "$BASE"...$HEAD)
n=${#changes[@]}
[ "$n" -ge 1 ] || fail "这个 PR 没有改动任何文件。"
[ "$n" -le 2 ] || fail "一个 PR 最多改两个文件（作品列表和你的学员感想）。这次改了 $n 个：${changes[*]}"

# Text only: git numstat prints "-" for binary files.
if git diff --numstat "$BASE"...$HEAD | grep -q '^-'; then
  fail "只能提交文字，不能上传图片或其他文件。"
fi

cohort="" list_file=""
for change in "${changes[@]}"; do
  status=$(cut -f1 <<<"$change")
  file=$(cut -f2 <<<"$change")
  [[ "$file" =~ ^cohorts/(AGENT[0-9]{4}-[0-9]{2})/([^/]+)$ ]] || fail "只能改 cohorts/期次/ 下的文件，不能改 $file。"
  c=${BASH_REMATCH[1]} name=${BASH_REMATCH[2]}
  [ -z "$cohort" ] || [ "$cohort" = "$c" ] || fail "两个文件要在同一期的文件夹里。"
  cohort=$c
  git cat-file -e "$BASE:cohorts/$c/README.md" 2>/dev/null || fail "没有 $c 这一期。期次文件夹由老师建，学员不能新建。"

  if [ "$name" = "README.md" ]; then
    [ "$status" = "M" ] || fail "作品列表只能修改，不能删除。"
    list_file=$file
  else
    [ "${name,,}" = "$login.md" ] || fail "学员感想的文件名必须是你的 GitHub 用户名：$AUTHOR.md（现在是 $name）。不能改别人的学员感想。"
    [[ "$status" =~ ^[AM]$ ]] || fail "不能删除学员感想。要删请在课程群里找老师。"
    size=$(git cat-file -s "$HEAD:$file")
    [ "$size" -le 30000 ] || fail "学员感想太长了（$size 字节），请控制在 30000 字节以内。"
  fi
done

[[ "$TITLE" == "$cohort: "* ]] || fail "PR 标题要以 \"$cohort: \" 开头，后面写作品名，例如 \"$cohort: 会议纪要助手\"。"

if [ -n "$list_file" ]; then
  me="\[@$login\]\(https://github\.com/$login/?\)"
  page_link='^\[读一读\]\(([A-Za-z0-9-]+\.md)\)$'
  tmp=$(mktemp)
  git diff -U0 "$BASE"...$HEAD -- "$list_file" | grep -E '^[+-]' | grep -vE '^(\+\+\+|---) ' > "$tmp" || true
  [ -s "$tmp" ] || fail "作品列表没有改动任何行。"
  while IFS= read -r line; do
    row="${line:1}"
    [[ "$row" == "| "* ]] || fail "作品列表里只能改表格的行，不能改说明文字：$row"
    [[ "$row" != "| 作品 |"* && "$row" != "| --- |"* ]] || fail "不能改表头。"
    grep -qiE "$me" <<<"$row" || fail "只能改作者一格里有你自己（[@$AUTHOR](https://github.com/$AUTHOR)）的行：$row"
    if [[ "$line" == +* ]]; then
      cols=$(awk -F'|' '{print NF-2}' <<<"$row")
      [ "$cols" -eq 6 ] || fail "每行要正好 6 列（作品 | 作者 | 简介 | 仓库 | 演示 | 学员感想），这一行有 $cols 列：$row"
      repo=$(awk -F'|' '{print $5}' <<<"$row")
      grep -qE '\[仓库\]\(https?://[^)]+\)' <<<"$repo" || fail "仓库一格要写成 [仓库](链接)：$row"
      page=$(awk -F'|' '{gsub(/^ +| +$/, "", $7); print $7}' <<<"$row")
      if [[ "$page" != "—" && "$page" != "-" ]]; then
        [[ "$page" =~ $page_link ]] || fail "学员感想一格要写成 [读一读](你的GitHub用户名.md)，没写学员感想就写 —：$row"
        page=${BASH_REMATCH[1]}
        grep -qiE "\[@${page%.md}\]\(" <<<"$row" || fail "学员感想一格只能链接到这件作品作者自己的那一篇，$page 的主人不在作者一格里：$row"
        git cat-file -e "$HEAD:cohorts/$cohort/$page" 2>/dev/null || fail "学员感想一格链接的 $page 不存在。先在同一个 PR 里加上它，或者改成 —：$row"
      fi
    fi
  done < "$tmp"
fi

echo "通过：$cohort，改动：${changes[*]}"
