# 教师侧操作手册：用 GitHub Classroom 收作业

面向协会里负责培训的同学（助教/技术负责人）。整体只有三件事：**建组织 → 建 Classroom → 建 Assignment**。
之后每个新成员点一个链接，GitHub 会自动给他生成一个私有仓库，交作业就是 `git push`。

---

## 0. 前置条件（先办这一步，其它都等它）

| 需要的东西 | 说明 |
| --- | --- |
| 个人 GitHub 账号 | 用学校邮箱（`@hit.edu.cn` / `@stu.hit.edu.cn`）注册或绑定，通过率高 |
| GitHub Education 教师认证 | 打开 <https://education.github.com/discount_requests/application>，选 "Teacher"，提交工牌/在职证明或教务处排课截图。通常 1–7 天审核 |
| 一个 Organization | 免费建，例如 `hit-amc`。Classroom 的学生仓库都会落在这个组织下 |

> 没有教师认证能建 Classroom 吗？可以建，但组织必须是 Education 计划，否则创建 assignment 时会被拦。
> 认证是**一次性的**，之后每学期复用。

建组织：头像 → **Your organizations → New organization → Free**，名字用 `hit-amc`（或 `hit-amc-uav`），后续改名会连带仓库地址，尽量一次定好。

---

## 1. 把本仓库变成模板仓库

1. 在组织下新建仓库 `embedded-training`（**Private**）。
2. 把本目录推上去：

   ```bash
   cd hit-amc-training
   git init -b main
   git add .
   git commit -m "feat: 嵌入式培训模板（第1-3周作业 + 自动评分）"
   git remote add origin git@github.com:hit-amc/embedded-training.git
   git push -u origin main
   ```

   没有配 SSH 就走 HTTPS，用 Personal Access Token 当密码。

3. 仓库 **Settings → General → 勾选 Template repository**。

> 为什么要模板仓库：Classroom 的 "Starter code" 只认模板仓库，学员的仓库会**复制一份完整快照**（不是 fork），这样学员之间互相看不到，也不会有人往模板里塞东西。

---

## 2. 建 Classroom

1. 打开 <https://classroom.github.com>，Sign in with GitHub。
2. **New classroom** → 起名（如 `2026-嵌入式软件培训`）→ 选择组织 `hit-amc`。
3. 进 classroom 后 **Students** 页可以：
   - **Add students**：上传 CSV 名单（列名 `identifier,github_username,github_identifier,name,email`），`identifier` 填学号，这样成绩单按学号排；
   - 或直接 **Invite link** 让学员自注册（简单，但成绩单里没有学号，需要人工核对）。

   建议：**用 CSV 名单**。30 人以内的名单 10 分钟就能从报名表整理出来。

---

## 3. 建 Assignment（每份作业一个）

**New assignment** 关键字段填法：

| 字段 | 填什么 |
| --- | --- |
| Assignment name | `lesson01-点灯与串口`（**前缀固定**，方便成绩单排序） |
| Type | **Individual**（分组作业才选 Group） |
| Visibility | Private |
| Starter code | `hit-amc/embedded-training` |
| Deadline | 每周日 23:59。Deadline 只做标记，不会拒收，便于统计迟交 |
| Repository name prefix | 留空即可，Classroom 默认生成 `2026-嵌入式软件培训-lesson01-点灯与串口-zhangsan` |
| Add autograding tests | **Custom** → 上传本仓库的 `.github/classroom/autograding.json` |

### 关于自动评分

本仓库的 `autograding.json` 有 7 个测试、共 100 分，全部是**源码静态检查**（是否有 115200 波特率、心跳格式、非阻塞计时、缓冲区保护、PWM 参数等），不跑编译器，原因：

- Classroom 的 autograding 每次 push 都在干净 runner 上跑，装 ESP32 工具链要 3–5 分钟且约 1GB 流量，容易超时和误判；
- 编译检查放在 `.github/workflows/build.yml`，每次 push 也会跑，学员自己就能看到编译错误——**反馈归 build，分数归 autograding**。

想两者合并成硬性门禁：仓库 **Settings → Branches → 保护 main → Require status checks**，勾上 `build / compile`。

### 邀请学员

Assignment 建好后页面顶部有邀请链接（形如 `https://classroom.github.com/a/xxxxxxxx`）：

- 发给新成员的群公告；
- 点开 → 授权 Classroom → 若名单里还没他，当场创建；仓库瞬间生成；
- 仓库地址在页面右侧 "Your repository"。

**给学员的材料直接转发 [student-guide.md](student-guide.md)。**

---

## 4. 收作业与看成绩

- **Assignment → Download grades**：CSV，包含学号、GitHub 用户名、每项测试通过情况、总分、提交次数、迟交标记。
- 按 Classroom 页面上的 "Submitted / Not submitted" 直接催人。
- 改过 `autograding.json` 想重算历史成绩：教师手动点单仓库 **Actions → GitHub Classroom Workflow → Re-run all jobs**（只能在已被 Classroom 关联的仓库里跑）。
- 想看代码：`hit-amc` 组织 → Repositories → 按 `lesson01` 搜索，助教有 Admin 权限。

---

## 5. 建议加的三件事（成本很低，收益很大）

1. **一个 `office-hours` 议题**：在模板仓库开 Discussions，让学员贴报错截图，避免群里刷屏。
2. **防抄作业**：`grader` 里对注释做抽查；同时把成绩的 40% 放到当面演示（每人 2 分钟，能说出自己代码某一行为什么这么写）。
3. **迟到不收的硬规矩**：Deadline 后提交，autograding 照样跑，但助教在成绩单里手工打 0.7 系数——比口头说管用。

---

## 6. 常见问题

| 现象 | 处理 |
| --- | --- |
| 学员点邀请链接提示 "no more seats" | Classroom 里 Add students 的名单名额用完了，补一行 |
| 学员仓库里 Actions 一直没跑 | 学员从邀请链接进的仓库若是 fork 出来的（有人手工 fork 了模板），Actions 可能被禁用：Settings → Actions → 允许 |
| 学员说 push 需要密码 | 用 Personal Access Token（Classic，勾 `repo`），或者改用 GitHub Desktop 登录 |
| 想换模板内容 | 改 `embedded-training` 后，**只对之后新建的 assignment 生效**，已有学员仓库不会同步；需要同步就让他们手动 `git remote add upstream` + merge（不建议，容易冲突） |
| 学期结束想归档 | 组织 Settings → 把成员降为 Read，或把旧 classroom 改名；仓库别删，方便明年参考 |
