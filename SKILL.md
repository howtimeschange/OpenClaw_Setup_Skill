---
name: openclaw-config-troubleshooting
description: OpenClaw完整配置指南和故障排除。当用户说"安装OpenClaw"、"一键安装OpenClaw"、"配置OpenClaw"时，自动执行安装和配置流程。包含安装、初始化向导、配置文件诊断和修复。当用户提到OpenClaw安装、onboard初始化、配置错误、gateway启动失败、tailscale报错、通道连接问题、MiniMax配置、VPN网络问题，或openclaw.json配置时使用。提供从安装到故障排除的完整解决方案。
allowed-tools: Read, Edit, Bash
---

# OpenClaw配置踩坑大全

一键安装OpenClaw，快速诊断和修复配置错误。

## 🚀 一键安装OpenClaw

当用户说"安装OpenClaw"、"一键安装OpenClaw"、"帮我安装OpenClaw"时，执行以下流程：

### 步骤1：检测系统环境

```bash
# 检查Node版本（需要>=22）
node --version

# 检查是否已安装OpenClaw
which openclaw || echo "未安装OpenClaw"

# 检查系统类型
uname -s
```

### 步骤2：执行安装命令

**macOS / Linux 用户（推荐）**：
```bash
curl -fsSL https://openclaw.ai/install.sh | bash
```

**或使用npm**：
```bash
npm install -g openclaw@latest
```

**Windows用户**：
```powershell
iwr -useb https://openclaw.ai/install.ps1 | iex
```

### 步骤3：运行初始化向导

安装完成后，立即运行：
```bash
openclaw onboard --install-daemon
```

### 步骤4：模型推荐

**重要**：先询问用户需求和预算，然后推荐模型。

参考：[model-recommendations.md](model-recommendations.md)

**推荐策略**：

1. **中国大陆用户 + 日常开发**：
   - 首选：**MiniMax M2.1 Coding Plan**（¥68/月）
   - 理由：性价比高、无需VPN、速度快
   - 优惠链接：https://platform.minimaxi.com/subscribe/coding-plan?code=6F0dF8c3oV&source=link

2. **追求极致体验 + 预算充足**：
   - 首选：**Gemini 3 Flash**
   - 理由：速度最快、质量最好、支持多模态
   - 需要：VPN + Google API Key

3. **学习测试 + 预算有限**：
   - 首选：**Qwen Coder**（免费）
   - 理由：免费、国内直连

**模型对比表**：
| 模型 | 速度 | 质量 | 价格 | VPN | 推荐度 |
|------|------|------|------|-----|--------|
| Gemini 3 Flash | ⚡⚡⚡⚡⚡ | ⭐⭐⭐⭐⭐ | 💰💰💰 | 是 | ⭐⭐⭐⭐⭐ |
| MiniMax M2.1 | ⚡⚡⚡⚡ | ⭐⭐⭐⭐ | 💰 | 否 | ⭐⭐⭐⭐⭐ |
| Qwen Coder | ⚡⚡⚡ | ⭐⭐⭐⭐ | 免费 | 否 | ⭐⭐⭐⭐ |

### 步骤5：配置引导

**根据选择的模型提供配置指导**：

**MiniMax国内版配置（重要）**：
```bash
# 初始化向导后，必须手动修改配置
open ~/.openclaw/openclaw.json
```

提醒用户修改：
1. baseUrl改为：`https://api.minimaxi.com/anthropic`
2. 添加：`"authHeader": true`

详细步骤参考：[minimax-guide.md](minimax-guide.md)

**iMessage配置**：
```bash
# 1. 安装imsg工具
brew install steipete/tap/imsg

# 2. 引导用户修改配置文件
open ~/.openclaw/openclaw.json
```

提醒添加iMessage配置，详见：[getting-started.md](getting-started.md)

**VPN提醒**：
如果配置Telegram/Discord/Google，提醒：
- ⚠️ 中国大陆需要VPN
- 查看代理配置：[quick-reference.md](quick-reference.md)

### 步骤6：验证安装

```bash
# 检查版本
openclaw --version

# 检查服务状态
openclaw gateway status

# 启动TUI测试
openclaw tui
```

### 步骤7：后续指导

告知用户：
- ✅ 配置文件：`~/.openclaw/openclaw.json`
- ✅ Web控制台：http://127.0.0.1:18789/
- ✅ 遇到问题：说"OpenClaw配置有问题"
- ✅ 查看文档：说"OpenClaw配置指南"

## 专题指南

- **[模型推荐指南](model-recommendations.md)** ⭐ - Gemini/MiniMax/Qwen对比、性价比分析、优惠链接
- **[初始化引导](getting-started.md)** - OpenClaw安装、初始化向导、通道配置完整流程
- **[MiniMax M2.1 配置完整指南](minimax-guide.md)** - MiniMax模型配置、常见问题和故障排除
- **[快速参考手册](quick-reference.md)** - 常见错误速查表和配置模板

## 快速开始

当用户报告OpenClaw启动错误时，立即运行诊断：

```bash
# 检查配置文件是否存在
ls -la ~/.openclaw/openclaw.json

# 查看最近的错误日志（如果有）
tail -n 50 ~/.openclaw/logs/*.log 2>/dev/null || echo "无日志文件"
```

然后读取配置文件并检查常见问题。

## 常见问题诊断流程

### 步骤1：读取配置文件

始终先读取配置文件：
```
Read /Users/xingyicheng/.openclaw/openclaw.json
```

### 步骤2：检查已知问题

按优先级检查以下问题：

#### 问题1：Tailscale Funnel模式要求密码认证

**错误信息**：
```
Gateway failed to start: Error: tailscale funnel requires gateway auth mode=password
```

**诊断**：
- `gateway.tailscale.mode` 设置为 `"funnel"`
- `gateway.auth.mode` 设置为 `"token"` 而不是 `"password"`

**修复**：
如果用户不需要Tailscale，将tailscale模式改为"off"：

```json
"tailscale": {
  "mode": "off",
  "resetOnExit": false
}
```

如果用户需要Tailscale Funnel，需要修改认证模式为password：

```json
"auth": {
  "mode": "password",
  "password": "设置一个安全密码"
}
```

#### 问题2：无效的gateway.bind配置

**错误信息**：
```
Config invalid
Problem:
  - gateway.bind: Invalid input
```

**诊断**：
- `gateway` 对象中存在 `bind` 字段

**修复**：
删除 `gateway.bind` 配置项。OpenClaw不支持该字段。

```json
"gateway": {
  "port": 18789,
  // 删除 "bind": "0.0.0.0",
  "mode": "local",
  ...
}
```

#### 问题3：API密钥格式错误

**诊断**：
- API密钥包含特殊字符但未正确转义
- API密钥为空字符串
- OAuth模式但没有正确的token

**修复**：
- 确保API密钥是有效的字符串
- 对于OAuth模式（如qwen-portal），确保`apiKey`设置为特殊标识符（如"qwen-oauth"）

#### 问题4：模型ID配置错误

**诊断**：
- `agents.defaults.model.primary` 引用不存在的模型
- 模型ID格式错误（应该是 "provider/model-id"）

**修复**：
确保模型ID存在于 `models.providers` 配置中，格式为：
```json
"primary": "google/gemini-3-flash-preview"
```

#### 问题5：端口冲突

**诊断**：
- `gateway.port` 被其他程序占用
- 常见端口：18789

**检查方法**：
```bash
lsof -i :18789
```

**修复**：
- 修改为其他端口，或
- 停止占用该端口的程序

#### 问题6：文件路径错误

**诊断**：
- `channels.imessage.cliPath` 或 `dbPath` 路径不存在
- 路径包含空格但未正确引用

**检查方法**：
```bash
# 检查imsg是否存在
ls -la /opt/homebrew/bin/imsg

# 检查Messages数据库
ls -la ~/Library/Messages/chat.db
```

**修复**：
- 确保路径存在
- 使用正确的绝对路径

#### 问题7：MiniMax模型配置错误（重要！）

**常见症状**：
- API调用失败，返回401 Unauthorized
- 模型无响应或超时
- 提示"invalid API key"或"authentication failed"

**诊断**：
- 使用MiniMax国内版API但配置了海外版地址
- 缺少 `authHeader: true` 字段
- API密钥格式不正确（应以 `sk-cp-` 开头）

**MiniMax配置检查清单**：

1. **确认API版本**：
   - 🌏 国内版：`https://api.minimaxi.com/anthropic`
   - 🌍 海外版：`https://api.minimax.io/anthropic`

2. **确认authHeader字段**（国内版必须！）：
   ```json
   "minimax": {
     "baseUrl": "https://api.minimaxi.com/anthropic",
     "apiKey": "sk-cp-...",
     "api": "anthropic-messages",
     "authHeader": true,  // 🚨 国内版必须设置为true
     "models": [...]
   }
   ```

3. **完整的MiniMax配置示例**（国内版）：
   ```json
   "models": {
     "mode": "merge",
     "providers": {
       "minimax": {
         "baseUrl": "https://api.minimaxi.com/anthropic",
         "apiKey": "sk-cp-wfO_dhM-fLVRAtQHwSXAyz4kL_Ih3XxuEfwLBcU96Si0WQ7pgiDVvTTkTdkDSRoayNtb_cDy862dUGFAu9TnwqOhdS9BzC5gVL0MsOOu0xILMw8hTWnfwBo",
         "api": "anthropic-messages",
         "authHeader": true,
         "models": [
           {
             "id": "MiniMax-M2.1",
             "name": "MiniMax M2.1",
             "reasoning": false,
             "input": ["text"],
             "cost": {
               "input": 15,
               "output": 60,
               "cacheRead": 2,
               "cacheWrite": 10
             },
             "contextWindow": 200000,
             "maxTokens": 8192
           }
         ]
       }
     }
   }
   ```

**修复步骤**：

**方法一：直接修改配置文件**
```bash
# 打开配置文件
open ~/.openclaw/openclaw.json

# 修改以下字段：
# 1. baseUrl: "https://api.minimaxi.com/anthropic" (国内版)
# 2. authHeader: true (必须添加)
# 3. apiKey: 确保是有效的MiniMax API密钥
```

**方法二：通过Web界面修改**
```bash
# 启动网关
openclaw gateway run

# 浏览器访问 http://127.0.0.1:18789
# 进入 Config → models → minimax
# 1. 修改 baseUrl
# 2. 打开 Auth Header 开关
# 3. 点击 Save → Update
```

**验证配置**：
```bash
# 重启网关
openclaw gateway restart

# 测试对话
openclaw tui
```

**MiniMax特有问题排查**：

1. **401 Unauthorized**：
   - ✅ 检查 `authHeader: true` 是否存在
   - ✅ 确认API密钥正确（sk-cp-开头）
   - ✅ 验证baseUrl是否匹配API密钥版本

2. **API调用超时**：
   - ✅ 检查网络连接
   - ✅ 国内用户确认使用 `api.minimaxi.com`
   - ✅ 海外用户确认使用 `api.minimax.io`

3. **模型不可用**：
   - ✅ 确认已订阅 [Coding Plan](https://platform.minimaxi.com/user-center/payment/coding-plan)
   - ✅ 或配置了按量付费 [API Key](https://platform.minimaxi.com/user-center/basic-information/interface-key)
   - ✅ 检查账户余额

#### 问题8：网络连接问题（需要VPN）🌐

**常见症状**：
- Telegram bot无法连接
- Discord bot一直offline
- Google Gemini API超时
- 配置正确但服务无响应
- 提示"connection timeout"、"ECONNREFUSED"、"network unreachable"

**影响的服务**（中国大陆需要VPN）：
- 🤖 **Telegram** - `api.telegram.org` 被墙
- 💬 **Discord** - `discord.com` 被墙
- 🧠 **Google Gemini** - `generativelanguage.googleapis.com` 被墙
- 🌍 **OpenAI** - `api.openai.com` 被墙
- 🐦 **Twitter/X** - 需要VPN访问

**不需要VPN的服务**：
- ✅ **MiniMax** (国内版) - `api.minimaxi.com`
- ✅ **Qwen** - `portal.qwen.ai`
- ✅ **Moonshot/Kimi** - `api.moonshot.cn`
- ✅ **iMessage** - 本地服务

**诊断方法**：

1. **测试网络连通性**：
```bash
# 测试Telegram API
curl -I https://api.telegram.org
# 如果超时或无响应 → 需要VPN

# 测试Discord
curl -I https://discord.com/api
# 如果超时 → 需要VPN

# 测试Google API
curl -I https://generativelanguage.googleapis.com
# 如果超时 → 需要VPN

# 测试MiniMax（国内）
curl -I https://api.minimaxi.com
# 应该正常响应 → 不需要VPN
```

2. **检查DNS解析**：
```bash
# 检查域名是否可以解析
nslookup api.telegram.org
nslookup discord.com
nslookup generativelanguage.googleapis.com
```

3. **查看OpenClaw日志**：
```bash
# 查看连接错误日志
tail -f ~/.openclaw/logs/*.log | grep -i "connection\|timeout\|refused"
```

**解决方案**：

**方案一：启用系统代理（推荐）**

OpenClaw会自动使用系统代理设置：

1. **macOS系统代理**：
```bash
# 系统设置 → 网络 → 高级 → 代理
# 配置HTTP/HTTPS代理
# 常见端口：7890, 1087, 8080

# 验证代理设置
scutil --proxy

# 测试代理是否工作
curl -I -x http://127.0.0.1:7890 https://api.telegram.org
```

2. **确保VPN/代理软件运行**：
   - Clash: 系统代理模式
   - V2rayU: 开启系统代理
   - Surge: Proxy模式
   - Shadowsocks: 开启全局代理

**方案二：为OpenClaw设置环境变量**

```bash
# 在 ~/.zshrc 或 ~/.bashrc 中添加
export HTTP_PROXY=http://127.0.0.1:7890
export HTTPS_PROXY=http://127.0.0.1:7890
export ALL_PROXY=socks5://127.0.0.1:7891

# 重新加载配置
source ~/.zshrc

# 重启OpenClaw
openclaw gateway restart
```

**方案三：配置服务端代理（针对特定服务）**

对于Telegram Bot，可以配置Telegram代理：

```json
"channels": {
  "telegram": {
    "enabled": true,
    "token": "YOUR_BOT_TOKEN",
    "proxy": {
      "host": "127.0.0.1",
      "port": 7890,
      "type": "http"  // 或 "socks5"
    }
  }
}
```

**方案四：仅使用国内可访问的服务**

如果无法使用VPN，建议配置：
- 模型：MiniMax、Qwen、Kimi
- 通道：iMessage（本地）、webhook（自建）
- 避免：Telegram、Discord、Google Gemini

**验证VPN配置**：

```bash
# 1. 开启VPN/代理

# 2. 测试连接
curl -I https://api.telegram.org
curl -I https://discord.com/api
curl -I https://generativelanguage.googleapis.com

# 3. 如果都能正常访问，重启OpenClaw
openclaw gateway restart

# 4. 测试服务
openclaw tui
```

**常见VPN配置错误**：

1. **VPN开启但OpenClaw无法使用**：
   - 检查VPN是否启用了"系统代理"模式
   - 某些VPN只代理浏览器，需要开启"增强模式"

2. **部分服务可用，部分不可用**：
   - 检查VPN的PAC规则或路由规则
   - 使用"全局代理"模式而非"自动代理"

3. **VPN断开后OpenClaw无法使用国内服务**：
   - 清除环境变量中的代理设置
   - 重启OpenClaw

**网络问题诊断清单**：

- [ ] VPN/代理软件正在运行
- [ ] 系统代理已启用（系统设置中检查）
- [ ] 可以通过curl访问被墙服务
- [ ] 环境变量代理设置正确
- [ ] OpenClaw已重启以应用代理设置
- [ ] 防火墙未阻止OpenClaw
- [ ] 代理端口正确（常见：7890, 1087, 8080）

**特殊情况：双栈配置**

如果同时使用国内外服务，建议：

```json
"models": {
  "providers": {
    "minimax": {
      "baseUrl": "https://api.minimaxi.com/anthropic",
      // 国内服务，直连
    },
    "google": {
      "baseUrl": "https://generativelanguage.googleapis.com/v1beta",
      // 需要VPN
    }
  }
}
```

**提示**：
- 💡 优先使用国内可访问的服务（MiniMax、Qwen）
- 💡 如必须使用国外服务，确保VPN稳定
- 💡 使用iMessage作为主要通道（不受墙影响）
- 💡 定期检查VPN连接状态

### 步骤3：自动修复

对于已识别的问题：
1. 使用 `Edit` 工具修改配置文件
2. 修改后重新验证配置
3. 建议用户重启OpenClaw

### 步骤4：验证修复

修复后，建议用户运行：
```bash
# 如果OpenClaw提供配置验证命令
openclaw doctor

# 或尝试启动OpenClaw
openclaw start
```

## 配置文件结构参考

```json
{
  "meta": { ... },
  "wizard": { ... },
  "auth": {
    "profiles": { ... }
  },
  "models": {
    "mode": "merge",
    "providers": { ... }
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "provider/model-id"
      },
      "workspace": "/path/to/workspace"
    }
  },
  "tools": {
    "web": {
      "search": {
        "provider": "brave",
        "apiKey": "..."
      }
    }
  },
  "gateway": {
    "port": 18789,
    "mode": "local",
    "auth": {
      "mode": "token",
      "token": "..."
    },
    "tailscale": {
      "mode": "off",
      "resetOnExit": false
    }
  },
  "channels": { ... },
  "plugins": { ... }
}
```

## 最佳实践

### 1. 备份配置

修改前始终备份：
```bash
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.backup
```

### 2. 逐项修复

一次只修复一个问题，每次修复后测试。

### 3. 保留有效配置

如果某个provider或channel工作正常，不要修改它。

### 4. 安全注意事项

- 不要在公开场合分享包含API密钥的配置文件
- 使用环境变量存储敏感信息
- 定期轮换API密钥

### 5. 验证JSON格式

使用JSON验证工具：
```bash
# 验证JSON语法
python3 -m json.tool ~/.openclaw/openclaw.json > /dev/null && echo "JSON有效" || echo "JSON无效"

# 或使用jq
jq . ~/.openclaw/openclaw.json > /dev/null && echo "JSON有效" || echo "JSON无效"
```

## 故障排除检查清单

当OpenClaw启动失败时，依次检查：

- [ ] 配置文件JSON格式有效
- [ ] 所有API密钥格式正确
- [ ] Gateway端口未被占用
- [ ] Tailscale配置与认证模式匹配
- [ ] 不存在无效的配置字段（如gateway.bind）
- [ ] 模型ID引用存在的provider/model
- [ ] 文件路径存在且可访问
- [ ] 工作目录workspace存在
- [ ] **MiniMax特定检查**：
  - [ ] baseUrl是否匹配API版本（国内/海外）
  - [ ] 国内版是否设置 `authHeader: true`
  - [ ] API密钥格式正确（sk-cp-开头）
  - [ ] 账户有足够余额或已订阅Coding Plan

## 已知问题列表

### ✅ 已解决

1. **Tailscale Funnel认证模式冲突** (2026-02-01)
   - 症状：`tailscale funnel requires gateway auth mode=password`
   - 原因：tailscale.mode="funnel"但auth.mode="token"
   - 解决：设置tailscale.mode="off"或auth.mode="password"

2. **无效的gateway.bind配置** (2026-02-01)
   - 症状：`gateway.bind: Invalid input`
   - 原因：OpenClaw不支持gateway.bind字段
   - 解决：删除该配置项

3. **MiniMax国内版API认证失败** (2026-02-01)
   - 症状：401 Unauthorized, 模型无响应
   - 原因：使用国内API (`api.minimaxi.com`) 但缺少 `authHeader: true`
   - 解决：在minimax provider配置中添加 `"authHeader": true`

4. **MiniMax API地址配置错误** (2026-02-01)
   - 症状：连接超时或API调用失败
   - 原因：国内用户使用了海外API地址，或反之
   - 解决：
     - 国内版：`https://api.minimaxi.com/anthropic`
     - 海外版：`https://api.minimax.io/anthropic`

### 🔍 待补充

在使用过程中遇到新问题时，记录在这里。

## 调试技巧

### 查看详细错误

启用调试模式（如果OpenClaw支持）：
```bash
DEBUG=* openclaw start
# 或
openclaw start --verbose
```

### 最小化配置测试

创建最小配置文件测试：
```json
{
  "gateway": {
    "port": 18789,
    "mode": "local",
    "auth": {
      "mode": "token",
      "token": "test-token"
    }
  }
}
```

### 对比工作配置

如果有备份或其他工作的配置，使用diff对比：
```bash
diff ~/.openclaw/openclaw.json.backup ~/.openclaw/openclaw.json
```

## 获取帮助

如果问题无法解决：

1. 检查OpenClaw官方文档
2. 查看GitHub issues
3. 确保使用最新版本：`openclaw --version`
4. 收集错误信息和配置文件（删除敏感信息）提交issue

## 更新记录

- 2026-02-01: 初始版本，包含Tailscale和gateway.bind问题
