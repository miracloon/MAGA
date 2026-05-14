#!/bin/bash
# ============================================================
# sync-to-playbook.sh
# 从 MAGA 仓库同步 skill、prompt、asset 等资源 到分发仓库
#
# 用法:
#   ./sync-to-playbook.sh              # 同步所有映射
#   ./sync-to-playbook.sh --dry-run    # 预览，不实际执行
#   ./sync-to-playbook.sh --push       # 同步后自动 commit + push
#
# 扩展方法:
#   在下方 MAPPINGS 数组中添加一行即可，格式:
#   "源路径 → 目标相对路径"
# ============================================================

# ── 配置 ─────────────────────────────────────────────────────
# 分发仓库根目录（绝对路径）
DIST_ROOT="/home/ry/workspace/ai-meta/MAGA"

# 映射表：每行一条 "源绝对路径 → 分发仓库内的相对路径"
# 添加新 skill 只需加一行
MAPPINGS=(
  # ── 来自 MAGA ──
  "/home/ry/workspace/ai-meta/MAGA/output/skills/ry-handoff                   → skills/ry-handoff"
  "/home/ry/workspace/ai-meta/MAGA/output/skills/ry-design                    → skills/ry-design"
  "/home/ry/workspace/ai-meta/vibecoding-build/docs-runtime/assets             → assets"

  # ── 来自其他工作仓库（示例，取消注释并修改即可）──
  # "/home/ry/workspace/another-project/some-skill  → skills/some-skill"
)
# ── 配置结束 ─────────────────────────────────────────────────

set -euo pipefail

DRY_RUN=false
AUTO_PUSH=false

for arg in "$@"; do
  case "$arg" in
    --dry-run) DRY_RUN=true ;;
    --push)    AUTO_PUSH=true ;;
    *)         echo "未知参数: $arg"; exit 1 ;;
  esac
done

RSYNC_OPTS=(-av --delete)
if $DRY_RUN; then
  RSYNC_OPTS+=(--dry-run)
  echo "🔍 预览模式（不会实际修改文件）"
  echo ""
fi

SUCCESS=0
FAIL=0

for entry in "${MAPPINGS[@]}"; do
  # 解析 "源路径 → 目标路径"（去除多余空格）
  src="$(echo "$entry" | sed 's/ *→.*//' | xargs)"
  dst="$(echo "$entry" | sed 's/.*→ *//' | xargs)"

  dest_full="$DIST_ROOT/$dst"

  if [[ ! -d "$src" ]]; then
    echo "⚠️  源不存在，跳过: $src"
    FAIL=$((FAIL + 1))
    continue
  fi

  # 确保目标目录存在
  mkdir -p "$dest_full"

  echo "── $dst ──"
  rsync "${RSYNC_OPTS[@]}" "$src/" "$dest_full/"
  echo ""
  SUCCESS=$((SUCCESS + 1))
done

echo "✅ 同步完成: $SUCCESS 成功, $FAIL 跳过"

# 可选：自动 commit + push
if $AUTO_PUSH && ! $DRY_RUN; then
  echo ""
  echo "── 自动提交并推送 ──"
  cd "$DIST_ROOT"
  git add -A
  if git diff --cached --quiet; then
    echo "📌 无变更，跳过提交"
  else
    git commit -m "sync: $(date '+%Y-%m-%d %H:%M:%S')"
    git push
    echo "🚀 已推送到远程"
  fi
fi
