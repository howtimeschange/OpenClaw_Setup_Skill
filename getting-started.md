# OpenClaw 初始化引导

> 基于 [OpenClaw 官方文档](https://docs.openclaw.ai/start/getting-started) 整理

## 系统要求

- **Node.js**: ≥ 22 版本（必需）
- **可选**: pnpm 包管理器
- **推荐**: Brave Search API key（用于网络搜索）
- **平台**: macOS、Linux、Windows

## 一键安装

### 方法一：一键安装脚本（推荐）

**macOS / Linux**:
```bash
curl -fsSL https://openclaw.ai/install.sh | bash
```

**Windows**:
```powershell
iwr -useb https://openclaw.ai/install.ps1 | iex
```

### 方法二：npm/pnpm 全局安装

```bash
# 使用 npm
npm install -g openclaw@latest

# 使用 pnpm（推荐）
pnpm add -g openclaw@latest
```

### 方法三：源码安装（开发用）

```bash
git clone https://github.com/openclaw/openclaw.git
cd openclaw
pnpm install
pnpm ui:build
pnpm build
```

## 快速开始（3步）

### 步骤1: 运行初始化向导

```bash
openclaw onboard --install-daemon
```

**这个命令会：**
- 注册为系统服务（macOS: launchd / Linux: systemd）
- 启动配置向导
- 创建配置文件 `~/.openclaw/openclaw.json`

### 步骤2: 配置向导选项

#### 2.1 同意服务条款
```
Do you agree to the terms? → Yes
```

#### 2.2 选择配置模式
```
Onboarding Mode:
  → QuickStart (推荐新手)
  → Custom (高级用户)
```

**QuickStart 模式**：快速配置基本功能
**Custom 模式**：完全自定义所有选项

#### 2.3 配置模型认证

**选择模型提供商**：
```
Model/auth provider:
  → MiniMax (推荐国内用户)
  → Google (需要VPN)
  → OpenAI (需要VPN)
  → Anthropic
  → 其他...
```

**以 MiniMax 为例**：
```
MiniMax auth method: → MiniMax
MiniMax API key: → 输入你的 sk-cp-... 密钥
```

**⚠️ 重要**：国内用户选择MiniMax后，需要后续手动配置：
- 修改 baseUrl 为 `https://api.minimaxi.com/anthropic`
- 添加 `"authHeader": true`

参考：[minimax-guide.md](minimax-guide.md)

#### 2.4 配置通道（Channels）

**可选通道**：
- ✅ iMessage (macOS本地，推荐)
- 🤖 Telegram (需要VPN)
- 💬 Discord (需要VPN)
- 📱 WhatsApp
- 💼 Mattermost

**iMessage 配置**（推荐）：
```
Select a channel to configure → iMessage Local
Configure iMessage Local? → Configure now
DM Access → Pairing (需要配对码)
```

**Telegram 配置**（需要VPN）：
```
Select a channel → Telegram
Bot Token → 输入你的 Telegram Bot Token
```

#### 2.5 配置 Skills（可选）

```
Select skills to enable:
  → planning-with-files
  → pdf
  → 其他按需选择...
```

#### 2.6 配置 Hooks（可选）

```
Enable hooks?
  → 💾 session-memory (保存会话)
  → 📝 command-logger (记录命令)
  → 🚀 boot-md (启动脚本)
```

### 步骤3: 验证安装

#### 3.1 检查服务状态

```bash
# 查看网关状态
openclaw gateway status

# 查看所有服务状态
openclaw status --all

# 健康检查
openclaw health
```

#### 3.2 访问控制面板

浏览器访问：
```
http://127.0.0.1:18789/
```

**控制面板功能**：
- 💬 聊天界面
- ⚙️ 配置管理
- 🔍 节点管理
- 📊 会话管理

#### 3.3 测试对话

**方法一：TUI测试**
```bash
openclaw tui
```

**方法二：发送测试消息**
```bash
openclaw message send --target +15555550123 --message "Hello from OpenClaw"
```

## 连接通道

### iMessage 配置（macOS）

**前置条件**：
- Mac电脑 + iPhone
- Mac端「信息」应用已登录
- 已添加邮箱到Apple ID

**配置步骤**：

1. **安装 imsg 工具**：
```bash
brew install steipete/tap/imsg

# 验证安装
imsg chats --limit 1
```

2. **获取路径信息**：
```bash
# imsg 路径
which imsg

# Messages 数据库路径
# Finder → 前往 → 资源库 → Messages → chat.db
# 通常是：~/Library/Messages/chat.db
```

3. **修改配置文件**：
```bash
open ~/.openclaw/openclaw.json
```

添加或修改：
```json
"channels": {
  "imessage": {
    "enabled": true,
    "cliPath": "/opt/homebrew/bin/imsg",
    "dbPath": "/Users/你的用户名/Library/Messages/chat.db",
    "dmPolicy": "pairing",
    "groupPolicy": "allowlist"
  }
}
```

4. **授权完全磁盘访问**：
   - 系统设置 → 隐私与安全性 → 完全磁盘访问权限
   - 添加 `imsg` 和 `Terminal.app`

5. **配对连接**：
```bash
# 手机发消息给邮箱账号，会收到配对码
openclaw pairing approve imessage <配对码>
```

### Telegram 配置（需要VPN）

**前置条件**：
- Telegram Bot Token (从 @BotFather 获取)
- VPN已开启（中国大陆）

**配置步骤**：

1. **创建Bot**：
   - 在Telegram找到 @BotFather
   - 发送 `/newbot`
   - 按提示设置名称和用户名
   - 获取 Bot Token

2. **配置OpenClaw**：
```bash
openclaw configure
# 选择 channels → Telegram
# 输入 Bot Token
```

或直接修改配置文件：
```json
"channels": {
  "telegram": {
    "enabled": true,
    "token": "你的Bot Token",
    "proxy": {
      "host": "127.0.0.1",
      "port": 7890,
      "type": "http"
    }
  }
}
```

3. **重启网关**：
```bash
openclaw gateway restart
```

### Discord 配置（需要VPN）

**前置条件**：
- Discord Bot Token
- VPN已开启（中国大陆）

**配置步骤**：

1. **创建Discord Bot**：
   - 访问 https://discord.com/developers/applications
   - New Application → 创建应用
   - Bot → Add Bot → 获取 Token
   - OAuth2 → URL Generator → 选择权限 → 复制邀请链接

2. **邀请Bot到服务器**：
   - 使用生成的邀请链接
   - 授权Bot权限

3. **配置OpenClaw**：
```json
"channels": {
  "discord": {
    "enabled": true,
    "token": "你的Discord Bot Token",
    "groupPolicy": "allowlist"
  }
}
```

### WhatsApp 配置

```bash
# 登录 WhatsApp Web
openclaw channels login

# 扫描二维码配对
```

**注意**：不要使用 Bun 运行时，WhatsApp在Bun下有已知问题。

## 配置文件详解

### 配置文件位置

```
~/.openclaw/
├── openclaw.json           # 主配置文件
├── agents/
│   └── <agentId>/
│       └── agent/
│           └── auth-profiles.json  # API认证信息
├── credentials/
│   └── oauth.json          # OAuth配置（旧版）
├── logs/                   # 日志文件
└── workspace/              # 工作空间
```

### 基础配置结构

```json
{
  "meta": {
    "lastTouchedVersion": "版本号",
    "lastTouchedAt": "时间戳"
  },
  "models": {
    "mode": "merge",
    "providers": {
      "minimax": { /* provider配置 */ }
    }
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "minimax/MiniMax-M2.1"
      }
    }
  },
  "gateway": {
    "port": 18789,
    "mode": "local",
    "auth": {
      "mode": "token",
      "token": "自动生成"
    }
  },
  "channels": {
    "imessage": { /* channel配置 */ }
  }
}
```

## 常用命令

### 服务管理

```bash
# 启动网关
openclaw gateway run

# 停止网关
openclaw gateway stop

# 重启网关
openclaw gateway restart

# 查看状态
openclaw gateway status
```

### 配置管理

```bash
# 重新配置
openclaw configure

# 运行配置向导
openclaw onboard

# 配置检查
openclaw doctor
```

### 通道管理

```bash
# 登录通道（WhatsApp）
openclaw channels login

# 查看通道状态
openclaw channels status

# 配对管理
openclaw pairing list
openclaw pairing approve <channel> <code>
```

### 调试命令

```bash
# TUI对话测试
openclaw tui

# 查看日志
tail -f ~/.openclaw/logs/*.log

# 健康检查
openclaw health

# 详细状态
openclaw status --all
```

## 多实例配置

如果需要运行多个独立的OpenClaw实例：

```bash
# 实例A
OPENCLAW_CONFIG_PATH=~/.openclaw/instance-a.json \
OPENCLAW_STATE_DIR=~/.openclaw-a \
openclaw gateway --port 19001

# 实例B
OPENCLAW_CONFIG_PATH=~/.openclaw/instance-b.json \
OPENCLAW_STATE_DIR=~/.openclaw-b \
openclaw gateway --port 19002
```

## 初始化常见问题

### 问题1: Node版本过低

**症状**：
```
Error: OpenClaw requires Node.js ≥22
```

**解决**：
```bash
# 安装 nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# 安装 Node 22
nvm install 22
nvm use 22
nvm alias default 22
```

### 问题2: 初始化向导卡住

**症状**：配置向导无响应

**解决**：
```bash
# 删除未完成的配置
rm ~/.openclaw/openclaw.json

# 重新运行向导
openclaw onboard --install-daemon
```

### 问题3: 网关无法启动

**检查清单**：
```bash
# 1. 检查端口占用
lsof -i :18789

# 2. 查看日志
tail -f ~/.openclaw/logs/*.log

# 3. 验证配置
python3 -m json.tool ~/.openclaw/openclaw.json

# 4. 运行诊断
openclaw doctor
```

### 问题4: iMessage权限问题

**症状**：无法访问Messages数据库

**解决**：
1. 系统设置 → 隐私与安全性 → 完全磁盘访问权限
2. 添加：
   - `/opt/homebrew/bin/imsg`
   - `/Applications/Utilities/Terminal.app`
3. 重启终端

### 问题5: Telegram/Discord无法连接（中国大陆）

**症状**：Connection timeout

**解决**：参考 [quick-reference.md](quick-reference.md) 的VPN配置章节

```bash
# 1. 开启VPN
# 2. 配置系统代理
# 3. 重启OpenClaw
openclaw gateway restart
```

## 配置后检查清单

安装配置完成后，依次检查：

- [ ] Node版本 ≥ 22 (`node --version`)
- [ ] OpenClaw已安装 (`openclaw --version`)
- [ ] 配置文件存在 (`ls ~/.openclaw/openclaw.json`)
- [ ] 配置文件有效 (`python3 -m json.tool ~/.openclaw/openclaw.json`)
- [ ] 网关运行正常 (`openclaw gateway status`)
- [ ] 控制面板可访问 (http://127.0.0.1:18789/)
- [ ] 模型配置正确（MiniMax需要authHeader）
- [ ] 通道配置完成（iMessage/Telegram等）
- [ ] TUI测试成功 (`openclaw tui`)
- [ ] 如使用国外服务，VPN已开启

## 下一步

配置完成后，建议：

1. **阅读专题指南**：
   - [MiniMax配置指南](minimax-guide.md)
   - [快速参考手册](quick-reference.md)

2. **启用更多功能**：
   - 配置Skills
   - 启用Hooks
   - 添加更多通道

3. **安全设置**：
   - 备份配置文件
   - 保护API密钥
   - 设置访问控制

4. **参考官方文档**：
   - [OpenClaw官方文档](https://docs.openclaw.ai/)
   - [GitHub仓库](https://github.com/openclaw/openclaw)

## 获取帮助

遇到问题时：

1. 运行诊断：`openclaw doctor`
2. 查看日志：`tail -f ~/.openclaw/logs/*.log`
3. 搜索Issues：https://github.com/openclaw/openclaw/issues
4. 提交问题：提供日志和配置（删除敏感信息）
5. 使用这个skill：直接问Claude关于OpenClaw配置问题

## 相关资源

- 📚 [官方文档](https://docs.openclaw.ai/)
- 💻 [GitHub仓库](https://github.com/openclaw/openclaw)
- 🐛 [问题追踪](https://github.com/openclaw/openclaw/issues)
- 💬 [社区讨论](https://github.com/openclaw/openclaw/discussions)
