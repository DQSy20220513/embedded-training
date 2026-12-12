/*
 * 第 1 周作业：点灯 + 串口心跳
 *
 * 要求：
 *   1. 板载 LED 以 2 Hz（亮 250ms / 灭 250ms）闪烁；
 *   2. 每 500 ms 通过 USB 串口打印一行心跳，格式严格为：
 *        HEARTBEAT <序号> <运行毫秒数>
 *      例：HEARTBEAT 3 1500
 *   3. 波特率必须是 115200；
 *   4. 不允许在 loop() 里出现 delay(1000) 及以上的阻塞延时。
 *
 * 教学点：GPIO 输出、millis() 非阻塞计时、Serial.printf 格式化输出。
 * 这三个东西是后面所有航模代码的基础，务必自己手敲，不要复制。
 */

#include <Arduino.h>

#ifndef LED_BUILTIN
#define LED_BUILTIN 2  // 大多数 ESP32 DevKit 板载 LED 在 GPIO2
#endif

static const uint32_t kBlinkIntervalMs  = 250;
static const uint32_t kHeartbeatMs      = 500;

static uint32_t lastBlinkAt  = 0;
static uint32_t lastBeatAt   = 0;
static uint32_t beatCount    = 0;
static bool     ledOn        = false;

void setup() {
  Serial.begin(115200);
  pinMode(LED_BUILTIN, OUTPUT);
  Serial.println("BOOT lesson01_blink");
}

void loop() {
  const uint32_t now = millis();

  // 非阻塞闪烁
  if (now - lastBlinkAt >= kBlinkIntervalMs) {
    lastBlinkAt = now;
    ledOn = !ledOn;
    digitalWrite(LED_BUILTIN, ledOn ? HIGH : LOW);
  }

  // 非阻塞心跳
  if (now - lastBeatAt >= kHeartbeatMs) {
    lastBeatAt = now;
    ++beatCount;
    Serial.printf("HEARTBEAT %lu %lu\n",
                  static_cast<unsigned long>(beatCount),
                  static_cast<unsigned long>(now));
  }
}
