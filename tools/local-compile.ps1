# 本地真编译校验（Windows，助教改完模板后跑一次）
# 首次运行会下载 ESP32 核心（约 300MB），之后每次编译约 30 秒。
# 用法：powershell -ExecutionPolicy Bypass -File tools\local-compile.ps1

param([string]$Repo)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

if (-not $Repo) {
  if ($PSScriptRoot) { $Repo = Split-Path -Parent $PSScriptRoot } else { $Repo = (Get-Location).Path }
}
Set-Location $Repo

function Find-ArduinoCli {
  $c = Get-Command arduino-cli -ErrorAction SilentlyContinue
  if ($c) { return $c.Source }
  foreach ($p in @(
      "$env:ProgramFiles\Arduino CLI\arduino-cli.exe",
      "$env:LOCALAPPDATA\Microsoft\WinGet\Links\arduino-cli.exe",
      "${env:ProgramFiles(x86)}\Arduino CLI\arduino-cli.exe"
    )) {
    if (Test-Path $p) { return $p }
  }
  $candidates = Get-ChildItem "$env:LOCALAPPDATA\Microsoft\WinGet\Packages" -Recurse -Filter arduino-cli.exe -ErrorAction SilentlyContinue |
    Select-Object -First 1
  if ($candidates) { return $candidates.FullName }
  return $null
}

$cli = Find-ArduinoCli
if (-not $cli) {
  Write-Host '未找到 arduino-cli，正在通过 winget 安装…'
  winget install --id ArduinoSA.CLI --silent --accept-package-agreements --accept-source-agreements
  $cli = Find-ArduinoCli
}
if (-not $cli) { throw 'arduino-cli 安装失败，请手动安装后重试' }
Write-Host "arduino-cli: $cli"

& $cli config init --overwrite | Out-Null
& $cli config set board_manager.additional_urls https://espressif.github.io/arduino-esp32/package_esp32_index.json
& $cli core update-index
if (-not (& $cli core list | Select-String 'esp32:esp32')) {
  Write-Host '安装 ESP32 核心（首次约 300MB，请耐心等待）…'
  & $cli core install esp32:esp32
}
& $cli lib install "ESP32Servo"

$failed = 0
foreach ($s in @('lesson01_blink', 'lesson02_serial', 'lesson03_servo')) {
  Write-Host ''
  Write-Host "===== 编译 $s"
  & $cli compile --fqbn esp32:esp32:esp32 --warnings all --output-dir "build/$s" $s
  if ($LASTEXITCODE -ne 0) { Write-Host "  [FAIL] $s"; $failed++ } else { Write-Host "  [OK]   $s" }
}

Write-Host ''
if ($failed -eq 0) { Write-Host '全部 sketch 编译通过'; exit 0 }
Write-Host "$failed 个 sketch 编译失败"; exit 1
