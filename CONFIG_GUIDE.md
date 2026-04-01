# 环境配置说明

## 快速开始

### 1. 配置文件位置

项目中有两个 `.env` 配置文件：
- `rust/.env` - Rust CLI 配置
- `.env` - Python 工作区配置（根目录）

### 2. 设置环境变量

在对应的 `.env` 文件中填入你的 Anthropic API 凭证：

#### 方式 A：使用 API Key（推荐）
```bash
ANTHROPIC_API_KEY=sk-ant-your-api-key-here
```

#### 方式 B：使用 Bearer Token（OAuth）
```bash
ANTHROPIC_AUTH_TOKEN=your-bearer-token-here
```

#### 方式 C：两者都用
```bash
ANTHROPIC_API_KEY=sk-ant-your-api-key-here
ANTHROPIC_AUTH_TOKEN=your-bearer-token-here
```

#### 可选：自定义 API 代理
```bash
ANTHROPIC_BASE_URL=https://your-proxy.com
```

### 3. Windows 环境变量设置

如果需要系统全局环境变量而不是 `.env` 文件：

**PowerShell:**
```powershell
$env:ANTHROPIC_API_KEY="sk-ant-..."
$env:ANTHROPIC_AUTH_TOKEN="your-token"
$env:ANTHROPIC_BASE_URL="https://your-proxy.com"
```

**命令行 (CMD):**
```cmd
set ANTHROPIC_API_KEY=sk-ant-...
set ANTHROPIC_AUTH_TOKEN=your-token
set ANTHROPIC_BASE_URL=https://your-proxy.com
```

**永久设置（系统环境变量）:**
- 控制面板 → 系统和安全 → 系统 → 高级系统设置 → 环境变量
- 点击"新建"添加三个变量

### 4. 使用程序

#### Rust CLI
```bash
cd rust
cargo run --bin claw -- prompt "你的问题"
```

#### Python 工作区
```bash
python -m src.main summary
```

### 5. 验证配置

检查环境变量是否正确加载：

**Rust:**
```bash
cd rust
cargo run --bin claw -- --help
# 如果显示帮助而不是凭证错误，说明配置正确
```

**Python:**
```bash
python -c "import os; print(f'API Key: {os.getenv(\"ANTHROPIC_API_KEY\", \"未设置\")}')"
```

## 常见问题

### Q: 我应该使用 API Key 还是 Bearer Token？
**A:** 
- **API Key**: 用于直接 API 调用，适合测试和开发
- **Bearer Token**: 用于 OAuth 认证，适合生产环境和企业集成

### Q: `.env` 文件会被提交到 Git 吗？
**A:** 不会。`.gitignore` 已配置为忽略 `.env` 文件。`.env.example` 包含示例配置，可以安全提交。

### Q: 我在 Windows 上运行时看到环境变量未加载
**A:** 
1. 确保 `.env` 文件与可执行文件在同一目录（或父目录）
2. 重启你的 IDE 或终端，使新变量生效
3. 检查 `.env` 文件没有被 `.gitignore` 过滤

### Q: 可以使用系统环境变量而不是 `.env` 文件吗？
**A:** 可以！程序会自动读取系统环境变量。`.env` 文件只是为了方便开发。

## 关键文件

- `.env` - 项目根目录的环境配置（本地专用，不提交）
- `.env.example` - 环境配置示例（可提交到 Git）
- `rust/.env` - Rust CLI 的环境配置（本地专用，不提交）
- `rust/.env.example` - Rust 配置示例
- `rust/.gitignore` - 已更新以忽略 `.env` 文件
