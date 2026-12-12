# 新成员第一天：交作业怎么弄（可直接转发）

我们的作业全部在 GitHub 上，每个同学有一个**自己的私有仓库**，交作业 = 改文件 + `git push`。
下面从零开始，步骤按顺序做完大概 20 分钟。

---

## 1. 注册 GitHub（已有账号跳到第 2 步）

1. 打开 <https://github.com/signup>，邮箱**尽量用 `@stu.hit.edu.cn`**（能申请学生福利，Actions 额度更多）。
2. 用户名建议 `hitamc-名字拼音`，别用纯数字或火星文，助教看成绩单要对得上人。
3. 注册完到邮箱点验证链接。

## 2. 点作业邀请链接

助教发的链接形如 `https://classroom.github.com/a/abcd1234`：

1. 浏览器打开 → **Authorize** 授权 GitHub Classroom 读你的账号；
2. 如果页面让你从名单里找自己的名字（学号），选自己；
3. 稍等 10 秒，页面右侧出现 **Your repository** 链接——这就是你的作业仓库，**收藏它**。

> 你的仓库是私有的，别的同学看不到，只有你和助教能看。

## 3. 装环境（二选一）

**A. 最省事：GitHub Desktop（推荐第一次用）**

1. 下载 <https://desktop.github.com> 安装；
2. 登录 GitHub 账号；
3. `File → Clone repository` → 找到你的仓库名（例如 `2026-嵌入式软件培训-lesson01-点灯与串口-zhangsan`）→ Clone。

**B. 命令行**

```bash
git clone https://github.com/hit-amc/<你的仓库名>.git
```

第一次 push 要密码时，**填 Personal Access Token 不是账号密码**：
GitHub 头像 → Settings → Developer settings → Personal access tokens → Tokens (classic) → Generate new token，勾 `repo`，生成后复制保存（只显示一次）。

然后配置身份（只需一次）：

```bash
git config --global user.name "张三"
git config --global user.email "zhangsan@stu.hit.edu.cn"
```

## 4. 装 Arduino 环境

1. 装 **Arduino IDE 2.x**：<https://www.arduino.cc/en/software>；
2. `File → Preferences → Additional boards manager URLs` 填：
   `https://espressif.github.io/arduino-esp32/package_esp32_index.json`
3. `Tools → Board → Boards Manager` 搜 `esp32`，安装 **esp32 by Espressif**（约 300MB，慢，先去泡杯水）；
4. 第 3 周要用舵机库：`Sketch → Include Library → Manage Libraries` 搜 `ESP32Servo`，安装；
5. 插上板子，`Tools → Board` 选 **ESP32 Dev Module**，`Tools → Port` 选出现的 COM 口。
   - Windows 没看到 COM 口：装 CP210x 或 CH340 驱动（板子上 USB 芯片型号不同，看芯片丝印）。

## 5. 写作业 & 交作业

1. 打开仓库里的 `lesson01_blink/lesson01_blink.ino`，在模板基础上改（模板是**能跑的完整例子**，别删了重写）；
2. Arduino IDE 里 `Verify`（打勾按钮）确认能编译，再 `Upload`（右箭头）看板子上的实际效果；
3. 保存后回 GitHub Desktop：左下角填一句说明（例：`完成第1周：心跳格式改成两字段`）→ `Commit to main` → `Push origin`；
   - 命令行：`git add . && git commit -m "完成第1周" && git push`

## 6. 看分数

push 之后 1–2 分钟，打开你的仓库页面 → **Actions** 标签：

- **build**：编译检查，红了就是编译不过，点进去看错误行（这个不扣分但必须绿）；
- **GitHub Classroom Workflow**：自动评分，点进去 → `Autograding` → 看每一步 ✓/✗ 和总分。

常见失败提示的含义，脚本里都写了中文，直接照着改。

---

## 提交规矩（重要）

| 规矩 | 原因 |
| --- | --- |
| 不要新建文件夹、不要改目录名 | 评分脚本按目录找文件，改名直接 0 分 |
| `.ino` 文件名要和文件夹同名 | Arduino IDE 打开会报错 |
| 不要把 `build/`、`.pio/`、`*.bin` 提交上去 | 仓库会爆，助教拉不下来 |
| 一次作业至少 push 3 次（写完、调通、改完） | GitHub 记录提交历史，占总评 10%，也是你以后找 bug 的证据 |
| 不许直接粘贴网上整段代码 | 会用：注释改成自己的话、变量名改成自己的命名。查出来本次 0 分 |

## 卡住了怎么办

1. 先看 Actions 里红色那一步的中文报错；
2. 群里发**截图 + 报错原文**，别只说"编译不过"；
3. 每周固定一次线下答疑，带上板子和线。
