#!/bin/bash
# 环境检查脚本 - 用于验证 Windows MINGW64 环境配置

set -e

echo "========================================"
echo "    Claw Code 开发环境检查"
echo "========================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

check_command() {
    if command -v "$1" &> /dev/null; then
        echo -e "${GREEN}✓${NC} $1: $(which "$1")"
        return 0
    else
        echo -e "${RED}✗${NC} $1: 未找到"
        return 1
    fi
}

check_version() {
    echo "  版本: $1"
}

echo "【Shell 环境】"
echo "  当前 Shell: $SHELL"
echo "  平台: $(uname -s)"
echo ""

echo "【核心工具检查】"
ALL_OK=true

if check_command python3; then
    check_version "$(python3 --version 2>&1)"
else
    ALL_OK=false
    echo "  建议: 安装 Python 3.x https://python.org"
fi

if check_command cargo; then
    check_version "$(cargo --version 2>&1)"
else
    ALL_OK=false
    echo "  建议: 安装 Rust https://rustup.rs"
fi

if check_command node; then
    check_version "$(node --version 2>&1)"
else
    echo "  警告: Node.js 未安装 (可选)"
fi

echo ""
echo "【可选工具检查】"

if check_command just; then
    echo "  just 命令运行器已安装"
else
    echo -e "${YELLOW}!${NC} just: 未安装 (推荐安装)"
    echo "  安装: cargo install just"
fi

if check_command jq; then
    echo "  jq JSON 处理器已安装"
else
    echo -e "${YELLOW}!${NC} jq: 未安装 (可选)"
fi

echo ""
echo "【路径检查】"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
echo "  脚本目录: $SCRIPT_DIR"
echo "  项目根目录: $PROJECT_ROOT"

# 检查关键目录
if [ -d "$PROJECT_ROOT/src" ]; then
    echo -e "${GREEN}✓${NC} Python 工作区 (src/) 存在"
else
    echo -e "${RED}✗${NC} Python 工作区 (src/) 不存在"
fi

if [ -d "$PROJECT_ROOT/rust" ]; then
    echo -e "${GREEN}✓${NC} Rust 工作区 (rust/) 存在"
else
    echo -e "${RED}✗${NC} Rust 工作区 (rust/) 不存在"
fi

echo ""
echo "========================================"
if [ "$ALL_OK" = true ]; then
    echo -e "${GREEN}环境检查通过！${NC}"
else
    echo -e "${RED}环境检查失败，请安装缺失的工具${NC}"
    exit 1
fi
echo "========================================"
