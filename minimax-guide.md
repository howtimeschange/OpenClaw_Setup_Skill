# MiniMax 模型配置完整指南

> 基于 [MiniMax官方文档](https://platform.minimaxi.com/docs/llms.txt) 和实际配置经验

## 快速诊断

### 问题1：401 Unauthorized 错误

**症状**：
```
Error: API request failed with status 401
Unauthorized
```

**原因**：国内版API缺少 `authHeader: true`

**解决方案**：
```json
"minimax": {
  "baseUrl": "https://api.minimaxi.com/anthropic",
  "apiKey": "sk-cp-...",
  "api": "anthropic-messages",
  "authHeader": true  // ← 添加这一行！
}
```

### 问题2：连接超时或无响应

**症状**：
```
Error: connect ETIMEDOUT
或长时间无响应
```

**原因**：API地址与密钥版本不匹配

**解决方案**：
- 国内API密钥 → 使用 `https://api.minimaxi.com/anthropic`
- 海外API密钥 → 使用 `https://api.minimax.io/anthropic`

### 问题3：Invalid API key

**症状**：
```
Error: Invalid API key
Authentication failed
```

**检查清单**：
- [ ] API密钥格式正确（以 `sk-cp-` 开头）
- [ ] API密钥已激活（在控制台确认）
- [ ] 账户有余额或已订阅Coding Plan
- [ ] 密钥类型匹配API地址（国内/海外）

## 完整配置示例

### 国内版配置（推荐）

```json
{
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
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "minimax/MiniMax-M2.1"
      },
      "models": {
        "minimax/MiniMax-M2.1": {
          "alias": "Minimax"
        }
      }
    }
  }
}
```

### 海外版配置

```json
{
  "models": {
    "providers": {
      "minimax": {
        "baseUrl": "https://api.minimax.io/anthropic",
        "apiKey": "sk-...",
        "api": "anthropic-messages",
        // 海外版不需要 authHeader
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
}
```

## 配置方法对比

### 方法一：直接编辑配置文件

```bash
# 1. 打开配置文件
open ~/.openclaw/openclaw.json

# 2. 找到 models.providers.minimax 部分
# 3. 修改以下字段：
#    - baseUrl (根据国内/海外选择)
#    - authHeader (国内版设为true)
#    - apiKey (填入你的密钥)

# 4. 保存后重启网关
openclaw gateway restart
```

### 方法二：通过Web界面修改

```bash
# 1. 启动网关
openclaw gateway run

# 2. 浏览器访问
open http://127.0.0.1:18789

# 3. 进入 Config → models → minimax
# 4. 修改配置：
#    - Base URL: https://api.minimaxi.com/anthropic
#    - Auth Header: 开启 (国内版)
#    - API Key: 填入密钥

# 5. 点击 Save → Update
```

### 方法三：重新运行配置向导

```bash
# 重新配置MiniMax
openclaw configure

# 选择：
# 1. Model/auth provider → MiniMax
# 2. MiniMax auth method → MiniMax
# 3. MiniMax API key → 输入你的密钥
```

## 字段详解

### baseUrl (必需)

API服务地址，根据你的密钥类型选择：

- **国内版**：`https://api.minimaxi.com/anthropic`
  - 适用于在中国大陆申请的API密钥
  - 服务器在国内，访问速度快

- **海外版**：`https://api.minimax.io/anthropic`
  - 适用于国际版API密钥
  - 服务器在海外

### apiKey (必需)

你的MiniMax API密钥：

- 格式：`sk-cp-` 开头的长字符串
- 获取方式：
  - [Coding Plan订阅](https://platform.minimaxi.com/user-center/payment/coding-plan)
  - [按量付费密钥](https://platform.minimaxi.com/user-center/basic-information/interface-key)

### api (必需)

API协议类型，MiniMax使用：
```json
"api": "anthropic-messages"
```

不要修改此字段。

### authHeader (国内版必需)

认证头部模式，**国内版必须设置为true**：

```json
"authHeader": true
```

- ✅ 国内版 (`api.minimaxi.com`)：必须为 `true`
- ❌ 海外版 (`api.minimax.io`)：不需要此字段

**这是国内版配置最容易遗漏的地方！**

### models (必需)

模型列表配置：

```json
"models": [
  {
    "id": "MiniMax-M2.1",        // 模型ID，不要修改
    "name": "MiniMax M2.1",       // 显示名称，可自定义
    "reasoning": false,           // 是否支持推理模式
    "input": ["text"],            // 支持的输入类型
    "cost": {                     // 费用配置（仅供参考）
      "input": 15,                // 输入token费用
      "output": 60,               // 输出token费用
      "cacheRead": 2,             // 缓存读取费用
      "cacheWrite": 10            // 缓存写入费用
    },
    "contextWindow": 200000,      // 上下文窗口大小
    "maxTokens": 8192             // 单次最大输出token
  }
]
```

## 验证配置

### 1. 验证JSON格式

```bash
python3 -m json.tool ~/.openclaw/openclaw.json > /dev/null && echo "✅ JSON有效" || echo "❌ JSON无效"
```

### 2. 测试连接

```bash
# 重启网关
openclaw gateway restart

# 启动TUI测试对话
openclaw tui
```

### 3. 检查配置

```bash
# 查看当前配置（去除敏感信息）
jq '.models.providers.minimax | {baseUrl, api, authHeader, modelCount: (.models | length)}' ~/.openclaw/openclaw.json
```

预期输出（国内版）：
```json
{
  "baseUrl": "https://api.minimaxi.com/anthropic",
  "api": "anthropic-messages",
  "authHeader": true,
  "modelCount": 1
}
```

## 常见错误排查

### 错误1: "provider not found"

```
Error: Model provider 'minimax' not found
```

**原因**：配置文件中没有minimax provider

**解决**：确保 `models.providers` 中存在 `minimax` 配置

### 错误2: "model not found"

```
Error: Model 'minimax/MiniMax-M2.1' not found
```

**原因**：模型ID配置错误或未设置为默认模型

**解决**：
```json
"agents": {
  "defaults": {
    "model": {
      "primary": "minimax/MiniMax-M2.1"  // 格式：provider/model-id
    }
  }
}
```

### 错误3: 响应格式错误

```
Error: Invalid response format
Unexpected token < in JSON
```

**可能原因**：
1. API地址错误（返回HTML错误页）
2. authHeader设置不正确
3. 网络被墙或限制

**排查步骤**：
```bash
# 测试API连通性
curl -I https://api.minimaxi.com/anthropic

# 检查DNS解析
nslookup api.minimaxi.com

# 检查防火墙/代理设置
```

## 最佳实践

### 1. 安全管理API密钥

```bash
# 使用环境变量（推荐）
export MINIMAX_API_KEY="sk-cp-..."

# 配置文件中引用
"apiKey": "${MINIMAX_API_KEY}"
```

### 2. 监控使用量

在 [MiniMax控制台](https://platform.minimaxi.com/user-center/basic-information) 定期检查：
- API调用次数
- Token使用量
- 账户余额

### 3. 备份配置

```bash
# 每次修改前备份
cp ~/.openclaw/openclaw.json ~/.openclaw/openclaw.json.backup.$(date +%Y%m%d_%H%M%S)

# 查看历史备份
ls -lht ~/.openclaw/*.backup.* | head -5
```

### 4. 版本控制

如果团队共享配置，使用git管理（注意保护密钥）：

```bash
# .gitignore
.openclaw/openclaw.json
*.backup.*

# 创建模板
cp openclaw.json openclaw.json.template
# 在模板中用占位符替换密钥
sed 's/sk-cp-[^"]*/"YOUR_MINIMAX_API_KEY"/g' openclaw.json.template
```

## 性能优化

### 1. 启用缓存

MiniMax M2.1支持prompt caching，配置已包含缓存费率：

```json
"cost": {
  "cacheRead": 2,    // 缓存命中成本低
  "cacheWrite": 10   // 缓存写入成本
}
```

### 2. 调整并发数

```json
"agents": {
  "defaults": {
    "maxConcurrent": 4,        // 最大并发任务
    "subagents": {
      "maxConcurrent": 8       // 子任务并发数
    }
  }
}
```

### 3. 设置超时

```json
"models": {
  "providers": {
    "minimax": {
      "timeout": 60000  // 60秒超时
    }
  }
}
```

## 故障排除流程图

```
MiniMax配置问题
    ↓
检查错误类型
    ↓
├─ 401 Unauthorized
│   ↓
│   检查 authHeader: true (国内版)
│   检查 API密钥有效性
│   检查账户余额
│
├─ 连接超时
│   ↓
│   检查 baseUrl 是否正确
│   检查网络连接
│   尝试切换国内/海外API
│
├─ 模型不存在
│   ↓
│   检查 models[].id = "MiniMax-M2.1"
│   检查 primary = "minimax/MiniMax-M2.1"
│
└─ 其他错误
    ↓
    查看完整错误日志
    openclaw gateway run --verbose
```

## 相关资源

- [MiniMax M2.1 模型介绍](https://minimaxi.com/news/minimax-m21)
- [MiniMax 开放平台](https://platform.minimaxi.com)
- [OpenClaw 官方文档](https://docs.openclaw.ai)
- [Coding Plan 订阅](https://platform.minimaxi.com/user-center/payment/coding-plan)
- [API密钥管理](https://platform.minimaxi.com/user-center/basic-information/interface-key)

## 获取帮助

如果问题仍未解决：

1. 查看 OpenClaw 日志：
   ```bash
   tail -f ~/.openclaw/logs/*.log
   ```

2. 运行诊断：
   ```bash
   openclaw doctor
   ```

3. 提交Issue：
   - [OpenClaw GitHub](https://github.com/openclaw/openclaw/issues)
   - [MiniMax 技术支持](https://platform.minimaxi.com)

4. 社区求助：
   - OpenClaw Discord
   - MiniMax 开发者社区
