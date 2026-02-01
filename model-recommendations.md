# OpenClaw 模型推荐指南

> 基于实际使用体验的模型选择建议

## 🎯 快速推荐

### 最佳体验（预算充足）
**Google Gemini 3 Flash** ⭐⭐⭐⭐⭐
- **响应速度**：极快
- **质量**：优秀
- **多模态**：支持图像输入
- **缺点**：费用较高
- **需要**：VPN（中国大陆）

### 最佳性价比（推荐）
**MiniMax M2.1 Coding Plan** ⭐⭐⭐⭐⭐
- **响应速度**：快
- **质量**：良好
- **价格**：包月制，性价比高
- **优势**：国内直连，无需VPN
- **适合**：日常开发、长期使用

### 预算有限
**Qwen Coder** ⭐⭐⭐⭐
- **价格**：免费或低价
- **质量**：中等偏上
- **优势**：国内访问快
- **适合**：轻度使用、学习测试

## 📊 模型对比详表

| 模型 | 响应速度 | 质量 | 价格 | 需要VPN | 推荐指数 | 适用场景 |
|------|---------|------|------|---------|----------|----------|
| **Gemini 3 Flash** | ⚡⚡⚡⚡⚡ | ⭐⭐⭐⭐⭐ | 💰💰💰 | ✅ 是 | ⭐⭐⭐⭐⭐ | 高频使用、多模态 |
| **MiniMax M2.1** | ⚡⚡⚡⚡ | ⭐⭐⭐⭐ | 💰 | ❌ 否 | ⭐⭐⭐⭐⭐ | 日常开发、国内用户 |
| **Qwen Coder** | ⚡⚡⚡ | ⭐⭐⭐⭐ | 免费 | ❌ 否 | ⭐⭐⭐⭐ | 学习测试、轻度使用 |
| **Moonshot Kimi K2** | ⚡⚡⚡ | ⭐⭐⭐ | 💰 | ❌ 否 | ⭐⭐⭐ | 长文本处理 |
| **OpenAI GPT-4** | ⚡⚡ | ⭐⭐⭐⭐⭐ | 💰💰💰💰 | ✅ 是 | ⭐⭐⭐ | 高质量要求 |
| **Claude** | ⚡⚡⚡ | ⭐⭐⭐⭐⭐ | 💰💰💰 | ✅ 是 | ⭐⭐⭐⭐ | 代码质量、推理 |

## 💡 使用场景推荐

### 场景1：个人开发者（中国大陆）

**推荐配置**：
```
主力模型：MiniMax M2.1 (Coding Plan)
备用模型：Qwen Coder (免费)
```

**理由**：
- ✅ 无需VPN，网络稳定
- ✅ Coding Plan包月制，成本可控
- ✅ 响应速度快，适合高频使用
- ✅ 质量足够日常开发

**预算**：¥68/月（Coding Plan）

### 场景2：高频用户 + 预算充足

**推荐配置**：
```
主力模型：Gemini 3 Flash
备用模型：MiniMax M2.1
```

**理由**：
- ✅ Gemini响应极快，体验最佳
- ✅ 支持图像输入（多模态）
- ✅ MiniMax作为备用，VPN故障时使用

**预算**：看使用量，建议预留 $50-100/月

### 场景3：学习测试、轻度使用

**推荐配置**：
```
主力模型：Qwen Coder (免费)
备用模型：MiniMax M2.1 (按量付费)
```

**理由**：
- ✅ Qwen完全免费
- ✅ MiniMax按量付费，用多少付多少
- ✅ 都不需要VPN

**预算**：基本免费，MiniMax按量 <¥20/月

### 场景4：团队/企业

**推荐配置**：
```
主力模型：Gemini 3 Flash / Claude
备用模型：MiniMax M2.1
监控工具：成本追踪系统
```

**理由**：
- ✅ 高质量输出
- ✅ 国内外双保险
- ✅ 可扩展性强

## 🎁 MiniMax Coding Plan 优惠

### 订阅链接

🎁 **跨年福利**：邀好友享 Coding Plan 双重好礼
- 好友立享：**9折**专属优惠 + Builder权益
- 你赢返利：社区特权

👉 **立即订阅**：https://platform.minimaxi.com/subscribe/coding-plan?code=6F0dF8c3oV&source=link

### Coding Plan 包含什么？

✅ **无限调用** MiniMax M2.1 模型
✅ **Builder 权益**：
   - 优先访问新功能
   - 社区特权
   - 技术支持

✅ **按月订阅**：¥68/月
✅ **随时取消**：无长期绑定

### 如何订阅？

1. 访问订阅链接（使用优惠码）
2. 登录/注册 MiniMax 账号
3. 选择 Coding Plan
4. 支付开通

5. 获取 API Key：
   - 控制台 → API密钥管理
   - 创建新密钥（sk-cp-开头）

6. 配置到 OpenClaw：
   ```json
   "minimax": {
     "baseUrl": "https://api.minimaxi.com/anthropic",
     "apiKey": "sk-cp-...",
     "api": "anthropic-messages",
     "authHeader": true
   }
   ```

详细配置：[minimax-guide.md](minimax-guide.md)

## 🔄 多模型配置策略

### 策略1：主备模式

配置多个模型，主力用一个，备用防故障：

```json
{
  "models": {
    "providers": {
      "google": { /* Gemini配置 */ },
      "minimax": { /* MiniMax配置 */ }
    }
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "google/gemini-3-flash-preview"  // 主力
      },
      "models": {
        "google/gemini-3-flash-preview": {
          "alias": "Gemini (主力)"
        },
        "minimax/MiniMax-M2.1": {
          "alias": "MiniMax (备用)"  // VPN故障时切换
        }
      }
    }
  }
}
```

**切换方法**：修改 `primary` 字段即可

### 策略2：任务分流

不同任务用不同模型：

- **快速问答**：Gemini 3 Flash（速度快）
- **代码生成**：MiniMax M2.1（性价比高）
- **长文分析**：Kimi K2（256k上下文）

**实现方法**：手动切换或使用多Agent配置

### 策略3：成本控制

按预算分配：

```
80%流量 → MiniMax（Coding Plan包月）
20%流量 → Gemini（复杂任务）
```

## 💰 成本预估

### 个人开发者（月均1000次对话）

| 方案 | 月成本 | 说明 |
|------|--------|------|
| 纯Gemini | ~$80-120 | 高频使用费用高 |
| 纯MiniMax Coding Plan | ¥68 | 性价比最高 |
| Gemini + MiniMax | ¥68 + $20 | 体验与成本平衡 |
| 纯Qwen | ¥0 | 免费但质量一般 |

### 团队（月均10000次对话）

| 方案 | 月成本 | 说明 |
|------|--------|------|
| 纯Gemini | ~$500-800 | 适合预算充足 |
| MiniMax多账号 | ¥68 × 人数 | 每人独立Coding Plan |
| 混合方案 | ~$300 + ¥200 | 推荐 |

## 🎯 选择建议

### 如果你是...

**中国大陆用户 + 日常开发**
→ **MiniMax Coding Plan**（首选）

**需要多模态（图像识别）**
→ **Gemini 3 Flash** + VPN

**预算有限/学习测试**
→ **Qwen Coder**（免费）

**追求极致体验**
→ **Gemini 3 Flash**（最快最好）

**长文本处理（>100k tokens）**
→ **Kimi K2**（256k上下文）

**代码质量要求高**
→ **Claude Opus/Sonnet** + VPN

## 📈 实测数据（个人体验）

### Gemini 3 Flash
```
响应速度：0.5-2秒
代码质量：9/10
理解能力：9/10
稳定性：8/10（偶尔需要重试）
月成本：$100左右（高频使用）
```

### MiniMax M2.1 Coding Plan
```
响应速度：1-3秒
代码质量：8/10
理解能力：8/10
稳定性：9/10
月成本：¥68固定
```

### Qwen Coder
```
响应速度：2-4秒
代码质量：7/10
理解能力：7/10
稳定性：9/10
月成本：¥0
```

## 🔧 配置示例

### Gemini 3 Flash 配置

```json
{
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
            "reasoning": false,
            "input": ["text", "image"],
            "cost": {
              "input": 0.5,
              "output": 3,
              "cacheRead": 0.05,
              "cacheWrite": 0
            },
            "contextWindow": 1048576,
            "maxTokens": 65536
          }
        ]
      }
    }
  }
}
```

**需要**：VPN + Google API Key

### MiniMax M2.1 配置

详见：[minimax-guide.md](minimax-guide.md)

### 多模型共存配置

```json
{
  "models": {
    "mode": "merge",
    "providers": {
      "google": { /* Gemini配置 */ },
      "minimax": { /* MiniMax配置 */ },
      "qwen-portal": { /* Qwen配置 */ }
    }
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "minimax/MiniMax-M2.1"  // 默认用MiniMax
      },
      "models": {
        "google/gemini-3-flash-preview": {
          "alias": "Gemini Flash"
        },
        "minimax/MiniMax-M2.1": {
          "alias": "MiniMax"
        },
        "qwen-portal/coder-model": {
          "alias": "Qwen"
        }
      }
    }
  }
}
```

## 📚 相关资源

- [MiniMax Coding Plan订阅](https://platform.minimaxi.com/subscribe/coding-plan?code=6F0dF8c3oV&source=link)
- [Google Gemini API](https://ai.google.dev/)
- [Qwen Portal](https://portal.qwen.ai/)
- [MiniMax完整配置指南](minimax-guide.md)
- [快速参考手册](quick-reference.md)

## 💬 社区反馈

欢迎分享你的使用体验！

- 你最推荐哪个模型？
- 月均成本多少？
- 有什么优化建议？

---

**更新日期**：2026-02-01
**基于实际使用**：Gemini 3 Flash + MiniMax Coding Plan
**推荐度**：⭐⭐⭐⭐⭐
