#!/usr/bin/env bash
# 拉取可选深度知识库（knowledge/ + practical/），来自上游 goutoujunshi（MIT）
# 用法：bash scripts/fetch-knowledge.sh
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

url="https://codeload.github.com/shengjidaguai-china/goutoujunshi/tar.gz/refs/heads/main"
echo "下载上游知识库 ..."
curl -fsSL "$url" -o "$tmp/src.tar.gz"
tar -xzf "$tmp/src.tar.gz" -C "$tmp"

src="$(ls -d "$tmp"/goutoujunshi-* | head -1)"
for name in knowledge practical; do
  rm -rf "$root/references/$name"
  cp -R "$src/references/$name" "$root/references/$name"
  echo "已写入 references/$name"
done

echo "完成。SKILL.md 里引用的深度资料现在可用了。"