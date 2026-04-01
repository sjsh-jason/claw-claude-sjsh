# Justfile - 跨平台命令运行器 (Windows MINGW64 / Linux / macOS)
# 安装: https://github.com/casey/just#installation
# 使用: just <command>

set windows-shell := ["bash", "-c"]
set shell := ["bash", "-c"]

# 显示所有可用命令
default:
    @just --list

# ===== Python 工作区 =====

# 运行 Python 工作区摘要
py-summary:
    cd "{{justfile_directory()}}" && python -m src.main summary

# 打印 Python 工作区清单
py-manifest:
    cd "{{justfile_directory()}}" && python -m src.main manifest

# 列出 Python 模块
py-modules limit="16":
    cd "{{justfile_directory()}}" && python -m src.main subsystems --limit {{limit}}

# 运行 Python 单元测试
py-test:
    cd "{{justfile_directory()}}" && python -m unittest discover -s tests -v

# 运行奇偶校验审计
py-parity:
    cd "{{justfile_directory()}}" && python -m src.main parity-audit

# 查看镜像命令
py-commands limit="10":
    cd "{{justfile_directory()}}" && python -m src.main commands --limit {{limit}}

# 查看镜像工具
py-tools limit="10":
    cd "{{justfile_directory()}}" && python -m src.main tools --limit {{limit}}

# ===== Rust 工作区 =====

# 构建 Rust 发布版本
rust-build:
    cd "{{justfile_directory()}}/rust" && cargo build --release

# 格式化 Rust 代码
rust-fmt:
    cd "{{justfile_directory()}}/rust" && cargo fmt

# Rust 代码检查
rust-lint:
    cd "{{justfile_directory()}}/rust" && cargo clippy --workspace --all-targets -- -D warnings

# 运行 Rust 测试
rust-test:
    cd "{{justfile_directory()}}/rust" && cargo test --workspace

# 运行单个 crate 测试 (如: just rust-test-one runtime)
rust-test-one crate:
    cd "{{justfile_directory()}}/rust" && cargo test -p {{crate}}

# 构建并运行 CLI
rust-cli *ARGS:
    cd "{{justfile_directory()}}/rust" && cargo run --bin claw -- {{ARGS}}

# 运行交互式 REPL
rust-repl *ARGS:
    cd "{{justfile_directory()}}/rust" && cargo run --bin claw-cli -- {{ARGS}}

# ===== 组合命令 =====

# 运行所有测试
all-test: py-test rust-test

# 代码格式化
all-fmt: rust-fmt

# 代码检查
all-lint: rust-lint

# 完整构建
all-build: rust-build

# 完整检查 (格式化 + 检查 + 测试)
check: rust-fmt rust-lint all-test

# ===== 环境检查 =====

# 检查开发环境是否就绪
check-env:
    @echo "=== 环境检查 ==="
    @echo "Bash: $(which bash)"
    @echo "Python: $(which python3)"
    @echo "Cargo: $(which cargo)"
    @echo "Node: $(which node)"
    @echo ""
    @echo "=== 版本信息 ==="
    @python3 --version
    @cargo --version
    @node --version
