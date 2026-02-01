# OpenClaw配置快速参考

## 常见错误速查表

| 错误信息 | 原因 | 快速修复 |
|---------|------|---------|
| `tailscale funnel requires gateway auth mode=password` | tailscale开启funnel但auth不是password | 设置`tailscale.mode: "off"`或`auth.mode: "password"` |
| `gateway.bind: Invalid input` | 使用了不支持的配置项 | 删除`gateway.bind`字段 |
| `Config invalid` | JSON格式错误或字段无效 | 使用`python3 -m json.tool`验证 |
| 端口已被占用 | gateway.port冲突 | `lsof -i :18789`检查占用 |
| API密钥无效 | 密钥格式错误或过期 | 检查provider文档更新密钥 |
| MiniMax 401 Unauthorized | 国内版缺少authHeader | 添加`"authHeader": true` |
| MiniMax连接超时 | API地址不匹配 | 国内用`api.minimaxi.com`，海外用`api.minimax.io` |
| Telegram/Discord连接失败 | 需要VPN但未开启 | 开启VPN系统代理 |
| Google Gemini超时 | GCP服务被墙 | 开启VPN或使用国内模型 |
| Connection timeout/refused | 网络不通或防火墙 | 检查VPN、代理设置、防火墙 |

## 一键诊断命令

```bash
# 备份配置
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.backup.$(date +%Y%m%d_%H%M%S)

# 验证JSON格式
python3 -m json.tool ~/.openclaw/openclaw.json > /dev/null && echo "✅ JSON有效" || echo "❌ JSON无效"

# 检查端口占用
lsof -i :18789

# 查看配置文件（去除敏感信息）
jq 'del(.models.providers[].apiKey, .gateway.auth.token, .channels[].token)' ~/.openclaw/openclaw.json

# 网络连接测试
curl -I https://api.telegram.org          # Telegram (需要VPN)
curl -I https://discord.com/api           # Discord (需要VPN)
curl -I https://generativelanguage.googleapis.com  # Google (需要VPN)
curl -I https://api.minimaxi.com          # MiniMax国内 (不需要VPN)

# 检查系统代理设置
scutil --proxy

# 测试代理是否工作
curl -I -x http://127.0.0.1:7890 https://api.telegram.org
```

## 常用配置模板

### 1. 禁用Tailscale（本地使用）

```json
"gateway": {
  "port": 18789,
  "mode": "local",
  "auth": {
    "mode": "token",
    "token": "your-secure-token"
  },
  "tailscale": {
    "mode": "off",
    "resetOnExit": false
  }
}
```

### 2. 启用Tailscale Funnel（远程访问）

```json
"gateway": {
  "port": 18789,
  "mode": "local",
  "auth": {
    "mode": "password",
    "password": "your-secure-password"
  },
  "tailscale": {
    "mode": "funnel",
    "resetOnExit": false
  }
}
```

### 3. 配置Google Gemini

```json
"models": {
  "providers": {
    "google": {
      "baseUrl": "https://generativelanguage.googleapis.com/v1beta",
      "apiKey": "AIzaSy...",
      "api": "google-generative-ai",
      "models": [
        {
          "id": "gemini-3-flash-preview",
          "name": "Gemini 3 Flash",
          ...
        }
      ]
    }
  }
}
```

### 4. 配置iMessage集成

```json
"channels": {
  "imessage": {
    "enabled": true,
    "cliPath": "/opt/homebrew/bin/imsg",
    "dbPath": "/Users/YOUR_USERNAME/Library/Messages/chat.db",
    "dmPolicy": "pairing",
    "groupPolicy": "allowlist"
  }
}
```

### 5. 配置MiniMax M2.1（国内版）⭐

```json
"models": {
  "mode": "merge",
  "providers": {
    "minimax": {
      "baseUrl": "https://api.minimaxi.com/anthropic",
      "apiKey": "sk-cp-...",
      "api": "anthropic-messages",
      "authHeader": true,  // 🚨 国内版必须设置！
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

**重要提示**：
- ✅ 国内版必须添加 `"authHeader": true`
- ✅ baseUrl使用 `https://api.minimaxi.com/anthropic`
- ✅ API密钥格式：`sk-cp-` 开头
- ⚠️ 海外版使用 `https://api.minimax.io/anthropic`，不需要authHeader

**设置为默认模型**：
```json
"agents": {
  "defaults": {
    "model": {
      "primary": "minimax/MiniMax-M2.1"
    }
  }
}
```

## 配置字段说明

### Gateway配置

```json
"gateway": {
  "port": 18789,           // 监听端口，默认18789
  "mode": "local",         // 模式：local 或 remote
  "auth": {
    "mode": "token",       // 认证模式：token 或 password
    "token": "..."         // token模式时使用
    // "password": "..."   // password模式时使用
  },
  "tailscale": {
    "mode": "off",         // off、serve、funnel
    "resetOnExit": false   // 退出时是否重置
  }
}
```

**注意**：
- `mode: "funnel"` 必须配合 `auth.mode: "password"`
- `mode: "off"` 可以使用 `auth.mode: "token"`

### Models配置

```json
"agents": {
  "defaults": {
    "model": {
      "primary": "provider/model-id"  // 格式必须是 "provider/model-id"
    },
    "models": {
      "provider/model-id": {
        "alias": "显示名称"  // 可选的别名
      }
    }
  }
}
```

**注意**：
- `primary`必须引用存在的模型
- 模型ID格式：`provider/model-id`
- provider必须在`models.providers`中定义

### Channels配置

```json
"channels": {
  "imessage": {
    "enabled": true,                           // 是否启用
    "cliPath": "/opt/homebrew/bin/imsg",      // imsg工具路径
    "dbPath": "~/Library/Messages/chat.db",   // Messages数据库路径
    "dmPolicy": "pairing",                     // 私聊策略
    "groupPolicy": "allowlist"                 // 群组策略
  },
  "discord": {
    "enabled": true,
    "token": "MTQ2...",                        // Discord bot token
    "groupPolicy": "allowlist"
  }
}
```

## 环境变量

可以使用环境变量覆盖配置：

```bash
# 设置gateway密码
export OPENCLAW_GATEWAY_PASSWORD="your-password"

# 设置API密钥
export GOOGLE_API_KEY="your-api-key"
export OPENAI_API_KEY="your-api-key"

# 设置代理（用于访问Telegram/Discord/Google等被墙服务）
export HTTP_PROXY=http://127.0.0.1:7890
export HTTPS_PROXY=http://127.0.0.1:7890
export ALL_PROXY=socks5://127.0.0.1:7891

# 设置不使用代理的域名（国内服务）
export NO_PROXY=localhost,127.0.0.1,api.minimaxi.com,portal.qwen.ai,api.moonshot.cn
```

## VPN/代理配置（重要！🌐）

### 需要VPN的服务（中国大陆）

| 服务 | 域名 | 说明 |
|-----|------|------|
| 🤖 Telegram | api.telegram.org | Bot API被墙 |
| 💬 Discord | discord.com | 完全被墙 |
| 🧠 Google Gemini | generativelanguage.googleapis.com | GCP服务被墙 |
| 🤖 OpenAI | api.openai.com | 被墙 |

### 不需要VPN的服务

| 服务 | 域名 | 说明 |
|-----|------|------|
| ✅ MiniMax | api.minimaxi.com | 国内服务 |
| ✅ Qwen | portal.qwen.ai | 阿里云服务 |
| ✅ Kimi | api.moonshot.cn | 国内服务 |
| ✅ iMessage | - | 本地服务 |

### 快速VPN检查

```bash
# 测试是否需要VPN
curl -m 5 -I https://api.telegram.org && echo "✅ 可访问" || echo "❌ 需要VPN"
curl -m 5 -I https://discord.com/api && echo "✅ 可访问" || echo "❌ 需要VPN"
curl -m 5 -I https://generativelanguage.googleapis.com && echo "✅ 可访问" || echo "❌ 需要VPN"

# 测试国内服务（应该不需要VPN）
curl -m 5 -I https://api.minimaxi.com && echo "✅ 可访问" || echo "❌ 网络问题"
```

### 配置系统代理

**macOS**：
1. 系统设置 → 网络 → Wi-Fi → 详细信息 → 代理
2. 勾选"网页代理(HTTP)"和"安全网页代理(HTTPS)"
3. 填写：`127.0.0.1` 端口 `7890`（根据你的代理软件调整）

**常见代理端口**：
- Clash: 7890
- V2rayU: 1087
- Surge: 6152
- Shadowsocks: 1080

### Telegram专用代理配置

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

## 故障排除流程图

```
OpenClaw启动失败/服务无响应
    ↓
检查错误信息
    ↓
├─ JSON格式错误      → 使用json.tool验证
├─ tailscale相关     → 检查auth.mode和tailscale.mode是否匹配
├─ 端口冲突          → 检查端口占用或更换端口
├─ API密钥错误       → 验证密钥有效性
├─ 路径不存在        → 检查文件路径
├─ 配置字段无效      → 删除不支持的字段（如gateway.bind）
├─ Connection timeout → 检查网络/VPN ⬇️
└─ Service unreachable → 检查网络/VPN ⬇️
    ↓
网络问题诊断：
    ↓
是否使用Telegram/Discord/Google?
    ├─ 是 → 在中国大陆?
    │       ├─ 是 → 需要开VPN！
    │       │       ├─ 检查VPN是否运行
    │       │       ├─ 检查系统代理设置
    │       │       ├─ curl测试连接
    │       │       └─ 重启OpenClaw
    │       └─ 否 → 检查防火墙/网络
    └─ 否 → 使用国内服务(MiniMax/Qwen)
            └─ 检查API地址是否正确
    ↓
修复配置
    ↓
重新验证JSON
    ↓
重启OpenClaw
```

## 有用的命令

```bash
# 查看OpenClaw版本
openclaw --version

# 运行配置检查（如果支持）
openclaw doctor

# 查看帮助
openclaw --help

# 查看日志
tail -f ~/.openclaw/logs/*.log

# 重置配置（谨慎使用）
mv ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.old
openclaw configure
```

## 配置优先级

1. 环境变量
2. 命令行参数
3. ~/.openclaw/openclaw.json
4. 默认值

## 安全提示

⚠️ **重要**：配置文件包含敏感信息

- 不要提交到git
- 不要公开分享
- 定期轮换密钥
- 使用强密码
- 考虑使用环境变量存储密钥

添加到 `.gitignore`：
```
.openclaw/
*.json.backup*
```
