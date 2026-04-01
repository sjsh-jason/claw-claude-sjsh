#!/bin/bash
# Windows MINGW64 环境设置脚本
# 在项目根目录运行: source scripts/setup-windows.sh

# 获取项目根目录的绝对路径（MINGW64 格式）
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# 设置环境变量
export CLAW_ROOT="$PROJECT_ROOT"

# 将 Rust 工具添加到 PATH（如果未添加）
if [ -d "$HOME/.cargo/bin" ] && [[ ":$PATH:" != *":$HOME/.cargo/bin:"* ]]; then
    export PATH="$HOME/.cargo/bin:$PATH"
    echo "已添加 Cargo 到 PATH"
fi

# 检查并设置 Anthropic API 密钥
check_api_key() {
    if [ -z "$ANTHROPIC_API_KEY" ]; then
        echo "警告: ANTHROPIC_API_KEY 未设置"
        echo "设置方法:"
        echo "  export ANTHROPIC_API_KEY='your-api-key'"
        return 1
    else
        echo "ANTHROPIC_API_KEY 已设置"
        return 0
    fi
}

# 快捷函数
claw() {
    cd "$CLAW_ROOT/rust" && cargo run --bin claw -- "$@"
}

claw-cli() {
    cd "$CLAW_ROOT/rust" && cargo run --bin claw-cli -- "$@"
}

py-cli() {
    cd "$CLAW_ROOT" && python -m src.main "$@"
}

echo "========================================"
echo "  Claw Code 环境已激活"
echo "========================================"
echo ""
echo "可用快捷函数:"
echo "  claw <args>      - 运行 Rust CLI"
echo "  claw-cli <args>  - 运行交互式 REPL"
echo "  py-cli <args>    - 运行 Python CLI"
echo ""
echo "环境变量:"
echo "  CLAW_ROOT=$CLAW_ROOT"
echo ""
check_api_key
echo "========================================"
