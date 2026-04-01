# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

这是一个 Claw Code 的重写项目，包含 Python 和 Rust 实现。Python 工作区 (`src/`) 提供端口清单、命令/工具镜像和运行时模拟；Rust 工作区 (`rust/`) 包含实际的 CLI、运行时和 API 实现。

## Windows Bash 环境使用指南

本项目针对 Windows + Git Bash (MINGW64) 环境做了优化，支持以下使用方式：

### 快速启动

```bash
# 方式1: 使用 npm 脚本 (无需额外安装，推荐)
npm run env:check       # 检查环境
npm run py:summary      # Python 工作区摘要
npm run rust:build      # 构建 Rust 项目
npm run check           # 完整检查

# 方式2: 使用 just 命令运行器 (更强大)
just                    # 查看所有可用命令
just check-env          # 检查环境
just py-summary         # Python 工作区摘要
just rust-build         # 构建 Rust 项目

# 方式3: 使用初始化脚本
scripts/init.bat        # CMD 窗口运行
source scripts/setup-windows.sh  # Git Bash 中激活环境

# 方式4: 直接运行 (查看下方详细命令)
```

### 路径处理说明

Windows MINGW64 会自动转换路径：
- Windows 格式: `G:\AI-St\claude code\codeTest\claw-code-main`
- MINGW64 格式: `/g/AI-St/claude code/codeTest/claw-code-main`

在 Bash 中始终使用 MINGW64 格式（正斜杠）。

### 快捷函数 (source scripts/setup-windows.sh 后可用)

```bash
claw <args>      # 运行 Rust CLI (相当于 cd rust && cargo run --bin claw -- <args>)
claw-cli <args>  # 运行交互式 REPL
py-cli <args>    # 运行 Python CLI (相当于 python -m src.main <args>)
```

## 常用命令

### Python 工作区
```bash
# 渲染 Python 移植工作区摘要
python -m src.main summary

# 打印当前 Python 工作区清单
python -m src.main manifest

# 列出 Python 模块（默认显示前32个）
python -m src.main subsystems --limit 16

# 运行单元测试
python -m unittest discover -s tests -v

# 运行奇偶校验审计（对比本地忽略的 TypeScript 归档）
python -m src.main parity-audit

# 查看镜像命令和工具清单
python -m src.main commands --limit 10
python -m src.main tools --limit 10
```

### Rust 工作区
```bash
cd rust

# 构建发布版本
cargo build --release

# 格式化代码
cargo fmt

# 代码检查
cargo clippy --workspace --all-targets -- -D warnings

# 运行所有测试
cargo test --workspace

# 运行单个 crate 的测试（例如 runtime）
cargo test -p runtime

# 构建并运行 CLI
cargo run --bin claw

# 运行交互式 REPL
cargo run --bin claw-cli -- prompt "解释此代码库"

# 使用特定模型
cargo run --bin claw-cli -- --model sonnet prompt "修复 main.rs 中的 bug"

# 查看 CLI 帮助
cargo run --bin claw-cli -- --help
```

## 环境配置

运行 Rust CLI 需要设置 Anthropic API 密钥：
```bash
export ANTHROPIC_API_KEY="sk-ant-..."
# 或使用代理 ：1）mac用
export ANTHROPIC_BASE_URL="https://your-proxy.com"
# 2）windows用这个
$env:ANTHROPIC_BASE_URL="https://your-proxy.com"
```

或通过 OAuth 登录：
```bash
cargo run --bin claw-cli -- login
```

## 高级架构

### 代码库结构
- `src/` – Python 移植工作区，包含端口清单生成、命令/工具镜像、运行时模拟和查询引擎。
- `rust/` – Rust workspace，包含以下核心 crate：
  - `crates/api` – API 客户端，提供程序抽象、OAuth 和流式支持
  - `crates/runtime` – 会话状态、压缩、MCP 编排、提示构建
  - `crates/tools` – 工具清单定义和执行框架
  - `crates/commands` – 斜杠命令、技能发现和配置检查
  - `crates/plugins` – 插件模型、钩子管道和捆绑插件
  - `crates/compat-harness` – 上游编辑器集成兼容层
  - `crates/claw-cli` – 交互式 REPL、Markdown 渲染和项目引导/初始化流程
  - `crates/server` – HTTP/SSE 服务器 (axum)
  - `crates/lsp` – LSP 客户端集成
- `tests/` – Python 验证测试
- `assets/` – 图片和截图资源

### Python 工作区关键模块
- `port_manifest.py` – 生成工作区清单，统计 Python 文件和模块
- `models.py` – 子系统、移植模块、权限拒绝等数据类
- `main.py` – CLI 入口点，提供多个子命令用于工作区查询和模拟
- `query_engine.py` – 移植摘要渲染层
- `commands.py` / `tools.py` – 镜像命令和工具的后备元数据
- `runtime.py` – 端口运行时，支持提示路由、会话引导和轮次循环
- `parity_audit.py` – 与原始 TypeScript 代码库的奇偶校验审计

### Rust 工作区设计
- **模块化架构**：每个 crate 职责单一，通过 workspace 共享依赖。
- **安全优先**：禁止 unsafe 代码，启用 Clippy 严格检查。
- **兼容性层**：提供与上游编辑器集成的兼容性接口。
- **插件系统**：支持预执行和后执行钩子，可捆绑示例插件。

### npm 脚本清单 (package.json)

| 命令 | 说明 |
|------|------|
| `npm run env:check` | 检查开发环境 |
| `npm run env:setup` | 激活环境设置 |
| `npm run py:summary` | Python 工作区摘要 |
| `npm run py:manifest` | Python 工作区清单 |
| `npm run py:modules` | 列出 Python 模块 |
| `npm run py:test` | 运行 Python 单元测试 |
| `npm run py:parity` | 运行奇偶校验审计 |
| `npm run rust:build` | 构建 Rust 发布版本 |
| `npm run rust:fmt` | 格式化 Rust 代码 |
| `npm run rust:lint` | Rust 代码检查 |
| `npm run rust:test` | 运行 Rust 测试 |
| `npm run rust:cli` | 构建并运行 CLI |
| `npm run rust:repl` | 运行交互式 REPL |
| `npm run build` | 构建项目 |
| `npm run test` | 运行所有测试 |
| `npm run check` | 完整检查 |

### Just 命令清单 (justfile) - 需安装 just

| 命令 | 说明 |
|------|------|
| `just default` | 显示所有可用命令 |
| `just py-summary` | Python 工作区摘要 |
| `just py-manifest` | Python 工作区清单 |
| `just py-modules` | 列出 Python 模块 |
| `just py-test` | 运行 Python 单元测试 |
| `just py-parity` | 运行奇偶校验审计 |
| `just rust-build` | 构建 Rust 发布版本 |
| `just rust-fmt` | 格式化 Rust 代码 |
| `just rust-lint` | Rust 代码检查 |
| `just rust-test` | 运行 Rust 测试 |
| `just rust-cli [args]` | 构建并运行 CLI |
| `just rust-repl [args]` | 运行交互式 REPL |
| `just all-test` | 运行所有测试 |
| `just check` | 完整检查 (格式+检查+测试) |
| `just check-env` | 检查开发环境 |

安装 just: `cargo install just`

## 开发注意事项
- Python 和 Rust 代码库应同步维护，`src/` 和 `tests/` 需保持一致。
- 修改 Rust 代码后需运行 `cargo fmt` 和 `cargo clippy` 确保代码质量。
- Python 测试使用标准 `unittest` 框架，位于 `tests/` 目录。
- 项目使用 Conventional Commits 规范，提交信息前缀如 `feat:`、`fix:`、`docs:`、`refactor:`。
- 重要配置存储在 `.claw.json`，本地覆盖使用 `.claw/settings.local.json`。