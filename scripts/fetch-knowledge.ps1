# 拉取可选深度知识库（knowledge/ + practical/），来自上游 goutoujunshi（MIT）
# 用法：powershell -ExecutionPolicy Bypass -File scripts\fetch-knowledge.ps1
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$tmp  = Join-Path $env:TEMP ("gjs-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null

$url = "https://codeload.github.com/shengjidaguai-china/goutoujunshi/tar.gz/refs/heads/main"
Write-Host "下载上游知识库 ..."
Invoke-WebRequest -Uri $url -OutFile (Join-Path $tmp "src.tar.gz")
tar -xzf (Join-Path $tmp "src.tar.gz") -C $tmp

$src = Get-ChildItem $tmp -Directory | Select-Object -First 1
foreach ($name in @("knowledge", "practical")) {
    $from = Join-Path $src.FullName ("references\" + $name)
    $to   = Join-Path $root ("references\" + $name)
    if (Test-Path $to) { Remove-Item -Recurse -Force $to }
    Copy-Item -Recurse -Force $from $to
    Write-Host ("已写入 references\{0}" -f $name)
}

Remove-Item -Recurse -Force $tmp
Write-Host "完成。SKILL.md 里引用的深度资料现在可用了。"