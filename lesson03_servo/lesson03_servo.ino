/*
 * 第 3 周作业：舵机 PWM 扫掠 + 串口闭环控制
 *
 * 要求：
 *   1. 舵机信号脚接 GPIO13，PWM 频率 50 Hz，脉宽 500–2500 us；
 *   2. 上电后舵机从 0° 扫到 180° 再扫回，周期 4 秒，重复；
 *   3. 串口支持命令：
 *        SERVO <0-180>   立即把舵机打到指定角度并回复 SERVO OK <角度>
 *        STOP            停止自动扫掠，只接受 SERVO 命令，回复 STOPPED
 *        START           恢复扫掠，回复 STARTED
 *   4. 角度越小脉宽越小，线性映射，回复里回显实际角度。
 *
 * 教学点：PWM 占空比与舵机物理量映射、状态开关、ESP32 的 LEDC 定时器。
 * 依赖库：ESP32Servo（CI 与本地都需要 `arduino-cli lib install "ESP32Servo"`）。
 */

#include <Arduino.h>
#include <ESP32Servo.h>

#ifndef LED_BUILTIN
#define LED_BUILTIN 2  // 通用 esp32:esp32:esp32 板型不定义它，必须自己兜底
#endif

static const int      kServoPin     = 13;
static const uint32_t kSweepPeriod  = 2000;  // 单程 2s，往返 4s
static const int      kAngleMin     = 0;
static const int      kAngleMax     = 180;

static Servo    servo;
static bool     sweeping = true;
static uint32_t lastSweepAt = 0;
static uint32_t sweepStartAt = 0;
static bool     ledState = false;
static uint32_t tickCount = 0;

static int angleFromElapsed(uint32_t elapsed) {
  const uint32_t phase = elapsed % (2 * kSweepPeriod);
  float t = (phase < kSweepPeriod)
                ? static_cast<float>(phase) / kSweepPeriod                 // 0 -> 1
                : 2.0f - static_cast<float>(phase) / kSweepPeriod;         // 1 -> 0
  return kAngleMin + static_cast<int>((kAngleMax - kAngleMin) * t);
}

static void applyAngle(int deg) {
  if (deg < kAngleMin) deg = kAngleMin;
  if (deg > kAngleMax) deg = kAngleMax;
  servo.write(deg);
  Serial.printf("SERVO OK %d\n", deg);
}

void setup() {
  Serial.begin(115200);
  pinMode(LED_BUILTIN, OUTPUT);
  servo.setPeriodHertz(50);
  servo.attach(kServoPin, 500, 2500);
  servo.write(kAngleMin);
  sweepStartAt = lastSweepAt = millis();
  Serial.println("BOOT lesson03_servo");
}

void loop() {
  const uint32_t now = millis();

  if (sweeping && now - lastSweepAt >= 20) {  // 50 Hz 更新率，足够平滑
    lastSweepAt = now;
    servo.write(angleFromElapsed(now - sweepStartAt));
    if (++tickCount % 25 == 0) {  // 约 2 Hz 翻转一次板载 LED
      ledState = !ledState;
      digitalWrite(LED_BUILTIN, ledState ? HIGH : LOW);
    }
  }

  while (Serial.available() > 0) {
    String line = Serial.readStringUntil('\n');
    line.trim();
    if (line.length() == 0) continue;

    if (line.startsWith("SERVO ")) {
      const int deg = line.substring(6).toInt();
      applyAngle(deg);
    } else if (line == "STOP") {
      sweeping = false;
      Serial.printf("STOPPED %d\n", sweeping ? 1 : 0);
    } else if (line == "START") {
      sweeping = true;
      sweepStartAt = millis();
      Serial.printf("STARTED %d\n", sweeping ? 1 : 0);
    } else {
      Serial.println("ERR UNKNOWN");
    }
  }
}
