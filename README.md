# 嵌入式软件培训 · 作业模板（ESP32）

哈工大航模协会 · 嵌入式软件培训用。这个仓库是**模板**：点一下生成你自己的私有仓库，然后在里面写作业，自动编译和自动评分都跟着走。

> 仓库归属个人账号，和协会组织无关。

## 第一步：生成你自己的作业仓库

👉 **<https://github.com/DQSy20220513/embedded-training/generate>**

- Repository name 填 `embedded-2026-学号`（例 `embedded-2026-2023000001`），**必须带学号**；
- 勾 **Private**；
- 点 **Create repository from template**。

## 第二步：登记（让助教知道你交了）

👉 **<https://github.com/DQSy20220513/embedded-training/issues/new?template=submit.yml>**

填：学号、姓名、GitHub 用户名、**你仓库的链接**。机器人会立刻校验并回执。

然后到你的仓库 → **Settings → Collaborators → Add people**，加 `DQSy20220513`，权限选 **Read**。
（不加也能交，但助教看不到你的自动评分，只能按你贴的截图算分。）

## 第三步：写作业 + push

```bash
git clone https://github.com/<你的用户名>/embedded-2026-学号.git
cd embedded-2026-学号
# 改 lesson01_blink/lesson01_blink.ino
git add .
git commit -m "完成第1周：点灯与心跳"
git push
```

push 后 1–2 分钟，打开你仓库的 **Actions**：

- `build`：编译检查（红了就是编译不过，点进去看错误行）
- `GitHub Classroom Workflow`：**自动评分**，点 `Autograding` 看每项 ✓/✗ 和总分

分数不满意就改，改完再 push，可以反复刷。**每周不用重新登记**。

## 仓库里有什么

```
lesson01_blink/    第 1 周：点灯 + 串口心跳（GPIO、millis 非阻塞）
lesson02_serial/   第 2 周：串口命令解析（PING / LED / THR，缓冲保护）
lesson03_servo/    第 3 周：舵机 PWM 与 STOP/START 状态机
grader/            自动评分脚本（7 项，100 分）
docs/assignments/  每周作业的详细要求与验收标准
docs/curriculum.md 6 周培训大纲
docs/student-guide.md 环境安装、Git 操作、常见报错
verify.sh          本地秒级自检评分规则
tools/local-compile.ps1  Windows 一键装工具链并编译三个 sketch
```

## 提交规矩

| 规矩 | 后果 |
| --- | --- |
| 仓库名必须含学号 | 助教找不到 → 按未提交处理 |
| `.ino` 文件名和文件夹同名，不要改目录名 | 评分脚本按目录找文件，改名直接 0 分 |
| 不要提交 `build/`、`.pio/`、`*.bin` | 仓库会爆，助教拉不下来 |
| 每周至少 push 3 次 | 提交历史占 10%，也是你找 bug 的证据 |
| 不允许整段粘贴网上的代码 | 查出来本次 0 分 |

## 环境

1. Arduino IDE 2.x：<https://www.arduino.cc/en/software>
2. Preferences → Additional boards manager URLs 填 `https://espressif.github.io/arduino-esp32/package_esp32_index.json`
3. Boards Manager 装 **esp32 by Espressif**（约 300MB，提前装）
4. Library Manager 装 **ESP32Servo**
5. 板子选 **ESP32 Dev Module**，端口选你的 COM 口

完整步骤见 [docs/student-guide.md](docs/student-guide.md)。
