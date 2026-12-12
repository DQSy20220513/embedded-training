/*
 * 第 2 周作业：串口命令解析（遥控指令的雏形）
 *
 * 要求：
 *   1. 从串口按行读取命令，支持三条：
 *        PING            -> 回复 PONG <毫秒数>
 *        LED ON / OFF    -> 控制板载 LED，回复 LED ON / LED OFF
 *        THR <0-100>     -> 设置一个"油门"变量，回复 THR OK <值>；越界回复 THR ERR
 *   2. 未知命令回复 ERR UNKNOWN
 *   3. 解析必须是非阻塞的：不允许 Serial.parseInt() 长时间卡住 loop()；
 *      请在 loop() 里逐字节读、自己拼字符串、遇到 '\n' 再解析。
 *
 * 教学点：字符串协议、状态机、输入校验——航模里 SBUS/CRSF 帧解析是同一套思路。
 */

#include <Arduino.h>

#ifndef LED_BUILTIN
#define LED_BUILTIN 2
#endif

static const size_t kLineMax = 32;
static char   lineBuf[kLineMax];
static size_t lineLen = 0;
static int    throttle = 0;

static void handleLine(char *line) {
  // 去掉行尾 \r
  size_t n = strlen(line);
  while (n > 0 && (line[n - 1] == '\r' || line[n - 1] == ' ')) {
    line[--n] = '\0';
  }
  if (n == 0) return;

  if (strcmp(line, "PING") == 0) {
    Serial.printf("PONG %lu\n", static_cast<unsigned long>(millis()));
    return;
  }
  if (strcmp(line, "LED ON") == 0) {
    digitalWrite(LED_BUILTIN, HIGH);
    Serial.println("LED ON");
    return;
  }
  if (strcmp(line, "LED OFF") == 0) {
    digitalWrite(LED_BUILTIN, LOW);
    Serial.println("LED OFF");
    return;
  }
  if (strncmp(line, "THR ", 4) == 0) {
    const int v = atoi(line + 4);
    if (v < 0 || v > 100) {
      Serial.println("THR ERR");
    } else {
      throttle = v;
      Serial.printf("THR OK %d\n", throttle);
    }
    return;
  }
  Serial.println("ERR UNKNOWN");
}

void setup() {
  Serial.begin(115200);
  pinMode(LED_BUILTIN, OUTPUT);
  // 等待串口打开，最多 2 秒（USB 串口需要时间枚举）
  const uint32_t start = millis();
  while (!Serial && millis() - start < 2000) {
    delay(10);
  }
  Serial.println("BOOT lesson02_serial");
}

void loop() {
  while (Serial.available() > 0) {
    const char c = static_cast<char>(Serial.read());
    if (c == '\n') {
      lineBuf[lineLen] = '\0';
      handleLine(lineBuf);
      lineLen = 0;
    } else if (lineLen + 1 < kLineMax) {
      lineBuf[lineLen++] = c;
    } else {
      // 超长行：丢弃并报错，防止缓冲区溢出
      lineLen = 0;
      Serial.println("ERR TOO_LONG");
    }
  }
}
