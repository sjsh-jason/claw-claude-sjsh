@echo off
chcp 65001 >nul
echo ========================================
echo     Claw Code Windows 环境初始化
echo ========================================
echo.

REM 检查 Git Bash
where bash >nul 2>&1
if %errorlevel% neq 0 (
    echo [错误] 未找到 bash。请安装 Git for Windows:
    echo   https://git-scm.com/download/win
    exit /b 1
)

echo [1/3] 运行环境检查...
bash scripts\check-env.sh
if %errorlevel% neq 0 (
    echo [警告] 环境检查未完全通过
)

echo.
echo [2/3] 配置 Git Hooks...
if exist .git (
    bash -c "if [ -d scripts/hooks ]; then cp scripts/hooks/* .git/hooks/ 2>/dev/null; fi"
    echo       Git hooks 已配置
) else (
    echo       不是 git 仓库，跳过 hooks 配置
)

echo.
echo [3/3] 构建 Rust 项目...
cd rust
cargo build --release 2>nul
if %errorlevel% equ 0 (
    echo       Rust 项目构建成功
) else (
    echo       Rust 构建可能需要依赖安装
)
cd ..

echo.
echo ========================================
echo   初始化完成！
echo.
echo 快速开始:
echo   1. 在 CMD 中使用: scripts\init.bat
echo   2. 在 Git Bash 中使用: source scripts/setup-windows.sh
echo   3. 使用 just 命令: just (如果已安装)
echo ========================================
