#!/bin/bash

# OpenClaw配置踩坑大全 - 一键安装脚本
# https://github.com/howtimeschange/OpenClaw_Setup_Skill

set -e

SKILL_NAME="openclaw-config-troubleshooting"
SKILL_DIR="$HOME/.claude/skills/$SKILL_NAME"
REPO_URL="https://github.com/howtimeschange/OpenClaw_Setup_Skill.git"

echo "📦 安装 OpenClaw配置踩坑大全 Skill..."
echo ""

# 检查 ~/.claude/skills 目录
if [ ! -d "$HOME/.claude/skills" ]; then
    echo "⚠️  ~/.claude/skills 目录不存在，正在创建..."
    mkdir -p "$HOME/.claude/skills"
fi

# 检查是否已安装
if [ -d "$SKILL_DIR" ]; then
    echo "⚠️  检测到已安装，正在更新..."
    cd "$SKILL_DIR"
    git pull origin main
    echo "✅ 更新成功！"
else
    echo "📥 正在下载 skill..."
    git clone "$REPO_URL" "$SKILL_DIR"
    echo "✅ 安装成功！"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 OpenClaw配置踩坑大全 Skill 已安装！"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📍 安装位置: $SKILL_DIR"
echo ""
echo "📚 功能说明:"
echo "  • 一键安装OpenClaw"
echo "  • 自动诊断配置错误"
echo "  • MiniMax模型配置指导"
echo "  • VPN/网络问题排查"
echo "  • 14+常见问题解决"
echo ""
echo "🚀 快速开始:"
echo "  1. 重启 Claude Code（如果正在运行）"
echo "  2. 对 Claude 说："安装 OpenClaw""
echo "  3. Claude 会自动帮你完成安装和配置！"
echo ""
echo "💡 更多帮助:"
echo "  • 查看文档: cat $SKILL_DIR/README.md"
echo "  • 快速参考: cat $SKILL_DIR/quick-reference.md"
echo "  • 初始化指南: cat $SKILL_DIR/getting-started.md"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
