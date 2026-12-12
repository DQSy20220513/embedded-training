# 哈工大航模协会 · 嵌入式软件培训模板

本仓库是**模板仓库（template repository）**，用于给 GitHub Classroom 的每个新成员生成一份**私有作业仓库**。

新成员不需要理解 fork / PR，只需要：点登记链接 → 助教（或一键模板）给他生成私有作业仓库 → 本地写代码 → `git push` → 在浏览器里看自动评分。

## 交作业入口（发给新成员的链接）

| 用途 | 链接 |
| --- | --- |
| 登记（学生只需要点这个） | <https://github.com/HITMA2026/embedded-homework/issues/new?template=submit.yml> |
| 提交台账（助教看这里） | <https://github.com/HITMA2026/embedded-homework/issues?q=is%3Aissue> |
| 自助生成仓库 | <https://github.com/HITMA2026/embedded-training/generate> |

流程：学生填学号/姓名/GitHub 用户名 → Issue 机器人校验并打标签 → 助教跑
`tools\provision-students.ps1` 批量从本模板生成每人私有仓库 + 邀请协作者 + 回评链接 →
学生 clone 后每周 push 即交。

## 目录结构

```
.
├── lesson01_blink/          第 1 周：点灯 + 串口心跳
├── lesson02_serial/         第 2 周：串口命令解析（状态机雏形）
├── lesson03_servo/          第 3 周：PWM 舵机扫掠 + 串口闭环控制
├── grader/                  自动评分脚本（GitHub Classroom 调用）
├── .github/
│   ├── workflows/build.yml     每次 push 编译所有 sketch，给学员即时反馈
│   ├── workflows/classroom.yml 自动评分并回写分数（教师启用）
│   └── classroom/autograding.json  评分项与分值
└── docs/
    ├── classroom-setup.md   教师侧：建组织、建 classroom、建作业的完整步骤
    ├── student-guide.md     学员侧：第一天怎么用（可直接发给新成员）
    ├── curriculum.md        6 周培训大纲与每周作业设计
    ├── announcement.md      群公告文案 + Classroom 每份作业的填写参数
    ├── roster-template.csv  Classroom 学生名单模板（学号 ↔ GitHub 用户名）
    └── assignments/         每周作业说明（粘到 Classroom 的 description 里）
```

**在线地址**：<https://github.com/HITMA2026/embedded-training>（私有，模板仓库已开启）

## 目标硬件与工具链

- 芯片：ESP32（DevKitC / ESP32-WROOM-32 开发板即可）
- 框架：Arduino Core for ESP32（`arduino-esp32`），CI 用 `arduino-cli` 编译
- 本地环境：Arduino IDE 2.x（新手）或 VS Code + PlatformIO（进阶）

> 为什么先走 Arduino 而不是 ESP-IDF：新成员第一次接触嵌入式，CI 只需 `arduino-cli compile` 一条命令就能复现，出问题时错误信息对新手友好。等第 5 周以后要讲 FreeRTOS 任务/队列时，再单独开一个 `idf/` 目录切到 ESP-IDF，模板不用改。

## 教师侧三步走

1. 建一个 GitHub Organization（如 `hit-amc`），把助教拉进来。
2. 本仓库设为 template（Settings → 勾选 Template repository），推送到组织下。
3. 到 <https://classroom.github.com> 建 Classroom → 建 Assignment → Starter code 选本模板 → 把邀请链接发给新成员。

细节见 [docs/classroom-setup.md](docs/classroom-setup.md)。

## 本地验证

**先跑评分脚本自检**（助教改完 grader 后必做，秒级，不需要工具链）：

```bash
bash verify.sh
```

模板本身必须 7 项全 PASS；改过任何 grader 规则后都要重跑，否则学员会被误判。

**再真编译**（需要 arduino-cli + ESP32 核心）：

Windows 一键（自动装 arduino-cli、装 ESP32 核心、编译三个 sketch）：

```powershell
powershell -ExecutionPolicy Bypass -File tools\local-compile.ps1
```

Linux / macOS 手动：

```bash
arduino-cli core install esp32:esp32
arduino-cli lib install "ESP32Servo"
arduino-cli compile --fqbn esp32:esp32:esp32 lesson01_blink
```

> 首次跑 `local-compile.ps1` 会下载约 300MB 的 ESP32 核心，之后每次约 30 秒。
> 也能直接用 GitHub Actions 验证：push 后看 `build` 是否变绿，约 4 分钟。

> 评分脚本对源码做的是**文本规则检查**（去注释后匹配波特率、格式、缓冲保护等），
> 因此能秒出分，但不能证明代码真能编译——编译由 `build.yml` 负责，两者互补。

## 许可

仅用于协会内部培训，代码可自由复制修改。
