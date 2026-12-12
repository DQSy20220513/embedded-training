# 发布用的文案（复制即用）

## 一、群里发这一段就行

> **【嵌入式培训 · 交作业】**
>
> 1️⃣ 点这个链接，名字填 `embedded-2026-学号`，勾 Private，创建你自己的作业仓库：
> https://github.com/DQSy20220513/embedded-training/generate
>
> 2️⃣ 到这个页面登记（学号 / 姓名 / GitHub 用户名 / 仓库链接）：
> https://github.com/DQSy20220513/embedded-training/issues/new?template=submit.yml
>
> 3️⃣ `git clone` 你的仓库 → 改 `lesson01_blink/lesson01_blink.ino` → `push` → 打开仓库 **Actions** 看分数
>
> 另外：在你仓库 **Settings → Collaborators** 里加 `DQSy20220513`（Read），不然助教看不到你的自动评分。
>
> 规矩：不改目录名 / 不提交 `build/` / 每周至少 push 3 次。第一周截止 **周日 23:59**。
> 环境安装见仓库 `docs/student-guide.md`。

## 二、为什么要学生加协作者

作业仓库在**学生自己的账号**下，默认助教没有读取权限。两条路：

| 方案 | 学生操作 | 你看到 | 风险 |
| --- | --- | --- | --- |
| **加协作者（推荐）** | Settings → Collaborators → 加 `DQSy20220513`，Read | 代码 + Actions 分数 | 每人一次点击，你会收到邀请邮件 |
| 仓库设为 Public | 建仓库时不勾 Private | 代码 + 分数都能看 | 同学之间互相能看到，容易抄 |

## 三、助教每周看的三个地方

1. **Issues 列表**（带 `已登记` 标签）= 谁交了、谁没交；按学号排序一目了然
   <https://github.com/DQSy20220513/embedded-training/issues>
2. **学生仓库的 Actions** = 编译是否通过、自动评分多少分（需要你是该仓库协作者）
3. **Deadline 之后**：手动记迟交，成绩 ×0.7

## 四、学生常见问题（可以直接贴回去）

| 学生说 | 回他 |
| --- | --- |
| 生成仓库时提示没有权限 | 模板是公开的，确认登录了自己的账号；链接里的 `DQSy20220513` 不要改 |
| `git push` 要密码 | 用 Personal Access Token 当密码（Settings → Developer settings → Tokens (classic)，勾 `repo`），或用 GitHub Desktop |
| Actions 一直不动 | 仓库 Settings → Actions → 允许；Private 仓库在免费额度内每月有 2000 分钟，够用 |
| 评分脚本说找不到文件 | 目录名被改了。恢复成 `lesson01_blink/lesson01_blink.ino` 这种同名的结构 |
| 编译过了但分数低 | 看 Autograding 里哪一项 ✗，逐条对着 `docs/assignments/` 里的验收标准改 |
