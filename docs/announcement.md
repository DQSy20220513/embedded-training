# 群公告 & Classroom 填写用文案

## 一、发给新成员的群公告（可直接复制）

> **【嵌入式培训 · 交作业指南】**
>
> 我们的作业在 GitHub 上，每人一个自己的私有仓库，交作业 = 改代码 + `git push`。
>
> **第 0 步（本周三前完成）**：注册 GitHub（用学号邮箱），然后把 GitHub 用户名 + 学号发到群里，我拉你进组织。
> **第 1 步**：点我发你的作业邀请链接 → 授权 → 页面右侧会出现"your repository"，收藏它。
> **第 2 步**：装 Arduino IDE 2.x + ESP32 开发板包（300MB，提前装，别等到课上）。
> **第 3 步**：clone 仓库 → 改 `lesson01_blink.ino` → push → 在仓库 Actions 页面看分数。
>
> 详细图文步骤：仓库里的 `docs/student-guide.md`。
> 报错别只发"编译不过"，发**截图 + 报错原文**，谢谢配合。
>
> 第一周截止：**本周日 23:59**。

## 二、Classroom 里每份 Assignment 的填写参数

### Assignment 1

| 字段 | 值 |
| --- | --- |
| Assignment name | `lesson01-点灯与串口心跳` |
| Type | Individual |
| Visibility | Private |
| Starter code | `HITMA2026/embedded-training` |
| Deadline | 第一个周日 23:59 |
| Autograding | Custom → 上传 `.github/classroom/autograding.json` |
| Description | 把 `docs/assignments/lesson01.md` 全文粘进去 |

### Assignment 2

| 字段 | 值 |
| --- | --- |
| Assignment name | `lesson02-串口命令解析` |
| Starter code | `HITMA2026/embedded-training`（同一模板，学员只改第 2 周目录） |
| Description | `docs/assignments/lesson02.md` 全文 |

### Assignment 3

| 字段 | 值 |
| --- | --- |
| Assignment name | `lesson03-舵机PWM与状态机` |
| Description | `docs/assignments/lesson03.md` 全文 |

> **为什么三份作业共用同一个模板**：仓库里三周目录都在，学员每周只改自己那一周的文件。
> 好处是进度快的人可以提前往后写，助教也只需要维护一个模板；坏处是迟交/补交的界线靠 Deadline 和成绩单判断，不靠仓库内容。
> 如果你希望"每周从干净状态开始"，把模板改成只含当周目录，三份 assignment 用三个模板仓库即可。

## 三、把学生拉进组织（不用 Classroom 也能收作业的兜底方案）

如果 Education 教师认证还没批下来，先用这个办法，一样能跑自动评分：

1. 组织 `HITMA2026` → **People → Invite people**，输入学生 GitHub 用户名，角色选 **Member**；
2. 手动给每人建仓库：仓库页 **Use this template → Create a new repository**，名字 `lesson01-学号-姓名`，Owner 选 `HITMA2026`，Private；
3. 把仓库 **Settings → Collaborators** 里加学生为 **Write**；
4. 学生 push 后，`Actions` 会自动跑 `build` 和 `GitHub Classroom Workflow`（后者需要一个随机 `classroom.yml`？——不需要，本仓库已有），分数看 Actions 里的 Autograding 日志。

缺点：没有统一成绩单、没有邀请链接、作业要一个个点。**只作为临时方案**，30 人以上还是走 Classroom。

## 四、每周操作清单（助教）

- [ ] 周一：导出成绩单 → 群里发"未提交名单"
- [ ] 周二课头 5 分钟讲共性错误（从 Actions 失败最多的那条测试里挑）
- [ ] 周日 23:59 后：迟交的记下来，成绩 ×0.7
- [ ] 每月：把 `HITMA2026/embedded-training` 的模板更新同步给下一届（新建 classroom 即可自动带最新模板）
