# OpenClaw 配置踩坑大全

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub stars](https://img.shields.io/github/stars/howtimeschange/OpenClaw_Setup_Skill.svg)](https://github.com/howtimeschange/OpenClaw_Setup_Skill/stargazers)
[![Version](https://img.shields.io/badge/version-1.1.0-blue.svg)](https://github.com/howtimeschange/OpenClaw_Setup_Skill/releases)

> 🚀 一站式OpenClaw安装、配置、故障排除指南
>
> 📦 安装这个skill后，Claude可以帮你一键安装和配置OpenClaw！

## 🌟 核心亮点

<table>
<tr>
<td width="50%">

### 🎯 模型推荐指南
基于**实际使用体验**的专业推荐

✅ **真实数据**：实测Gemini/MiniMax性能对比
✅ **详细对比**：速度/质量/价格/VPN全方位评估
✅ **成本预估**：个人/团队不同场景精准预算
✅ **优惠链接**：MiniMax Coding Plan 9折邀请码
✅ **配置示例**：多模型共存策略
✅ **场景推荐**：智能匹配你的需求

👉 **查看详情**：[model-recommendations.md](model-recommendations.md)

</td>
<td width="50%">

### ⚡ 一键安装
对Claude说："**安装OpenClaw**"

✅ 自动检测系统环境
✅ 智能推荐最佳模型
✅ 执行安装命令
✅ 配置向导引导
✅ MiniMax/iMessage/VPN提醒
✅ 验证安装成功

**就这么简单！** 🎉

</td>
</tr>
</table>

---

## 🚀 一键安装此Skill

```bash
# 方法一：直接克隆（推荐）
git clone https://github.com/howtimeschange/OpenClaw_Setup_Skill.git \
  ~/.claude/skills/openclaw-config-troubleshooting

# 方法二：使用curl下载
curl -fsSL https://raw.githubusercontent.com/howtimeschange/OpenClaw_Setup_Skill/main/install.sh | bash
```

安装后重启Claude Code，skill会自动生效！

## 🎯 使用方法

安装skill后，直接对Claude说：

```
安装 OpenClaw
```

或者

```
一键安装 OpenClaw
```

Claude会自动：
1. ✅ 检测系统环境
2. ✅ 执行安装命令
3. ✅ 运行初始化向导
4. ✅ 提供配置指导（MiniMax/iMessage/VPN等）
5. ✅ 验证安装结果
6. ✅ 提供后续帮助

就这么简单！🎉

## 📚 文档目录

### 🏆 1. [模型推荐指南](model-recommendations.md) - 必读！

> **基于实际使用体验的专业推荐**

**6大核心优势**：

✅ **真实数据**
- Gemini 3 Flash：响应0.5-2秒，体验最佳但月均$100
- MiniMax Coding Plan：响应1-3秒，性价比王仅¥68/月
- Qwen Coder：免费选择，适合学习测试

✅ **详细对比**
- 速度/质量/价格/VPN全方位评估
- 5+模型实测数据对比表

✅ **成本预估**
- 个人开发者：¥68/月 vs $100/月
- 团队使用：详细预算方案

✅ **优惠链接**
- 🎁 MiniMax Coding Plan 9折专属邀请码
- Builder权益 + 返利特权

✅ **配置示例**
- 单模型配置
- 多模型主备模式
- 任务分流策略

✅ **场景推荐**
- 中国大陆用户 → MiniMax
- 追求极致 → Gemini 3 Flash
- 预算有限 → Qwen Coder

**💡 直接问Claude**："推荐一个OpenClaw模型"

### 2. [初始化引导](getting-started.md) - 新手必读
从零开始安装和配置OpenClaw
- ✅ 系统要求检查
- ✅ 一键安装（3种方法）
- ✅ 初始化向导详解
- ✅ 通道配置（iMessage/Telegram/Discord）
- ✅ 初始化常见问题

**适用场景**：
- 第一次安装OpenClaw
- 需要配置新通道
- 初始化向导遇到问题

### 3. [MiniMax 配置指南](minimax-guide.md) - 国内用户重点
MiniMax M2.1模型完整配置
- ✅ 国内/海外版区别
- ✅ authHeader配置详解
- ✅ 401错误快速修复
- ✅ 三种配置方法对比
- ✅ 性能优化建议

**适用场景**：
- 配置MiniMax模型
- MiniMax返回401错误
- API连接超时

### 4. [快速参考手册](quick-reference.md) - 随时查阅
常见问题速查表
- ✅ 错误信息速查（10+种）
- ✅ 配置模板（5种常用场景）
- ✅ VPN/代理配置指南
- ✅ 一键诊断命令
- ✅ 故障排除流程图

**适用场景**：
- 快速查找错误解决方案
- 需要配置模板
- 检查VPN设置

### 5. [SKILL.md](SKILL.md) - 自动诊断工具
Claude自动执行的诊断脚本
- ✅ 8大常见问题自动检测
- ✅ 配置文件自动修复
- ✅ 完整故障排除清单
- ✅ 最佳实践建议

**触发方式**：
- 说"OpenClaw配置出问题了"
- 任何OpenClaw相关错误

### 6. [示例配置](example-config.json)
干净的配置文件模板，可直接参考使用

## 🎯 快速导航

### 不知道选哪个模型？
👉 阅读 [模型推荐指南](model-recommendations.md) ⭐

### 我是新手，想安装OpenClaw
👉 阅读 [初始化引导](getting-started.md)

### 配置MiniMax遇到问题
👉 阅读 [MiniMax配置指南](minimax-guide.md)

### Telegram/Discord连接不上
👉 阅读 [快速参考手册](quick-reference.md) 的VPN章节

### OpenClaw启动失败
👉 直接问Claude："OpenClaw启动失败了，帮我诊断"

### 想查特定错误
👉 查看 [快速参考手册](quick-reference.md) 的错误速查表

## 📋 已记录的问题清单

### 配置类问题
1. ✅ Tailscale Funnel认证模式冲突
2. ✅ gateway.bind无效配置
3. ✅ 模型ID配置错误
4. ✅ 文件路径错误

### MiniMax专项
5. ✅ MiniMax国内版缺少authHeader
6. ✅ MiniMax API地址配置错误
7. ✅ API密钥格式错误

### 网络类问题
8. ✅ Telegram/Discord需要VPN
9. ✅ Google Gemini连接超时
10. ✅ 系统代理设置错误

### 初始化问题
11. ✅ Node版本过低
12. ✅ 初始化向导卡住
13. ✅ iMessage权限问题
14. ✅ 端口冲突

## 🔧 常用工具命令

```bash
# 诊断配置
openclaw doctor

# 查看日志
tail -f ~/.openclaw/logs/*.log

# 验证JSON
python3 -m json.tool ~/.openclaw/openclaw.json

# 测试VPN
curl -I https://api.telegram.org

# 重启服务
openclaw gateway restart
```

## 🚀 使用方法

### 方式一：直接问Claude

当遇到OpenClaw问题时，直接问：

```
OpenClaw启动失败了
```

```
怎么配置MiniMax模型？
```

```
Telegram bot连接不上
```

Claude会自动使用这个skill诊断和修复。

### 方式二：自行查阅文档

根据问题类型选择对应文档阅读。

## 📊 技能覆盖范围

```
OpenClaw配置踩坑大全
├── 安装阶段
│   ├── 系统要求检查
│   ├── 安装方法选择
│   └── Node版本问题
├── 初始化阶段
│   ├── onboard向导
│   ├── 模型配置
│   ├── 通道配置
│   └── 权限设置
├── 配置阶段
│   ├── 配置文件语法
│   ├── 字段验证
│   ├── MiniMax专项
│   └── 多实例配置
├── 网络阶段
│   ├── VPN要求判断
│   ├── 代理配置
│   └── 连接测试
└── 故障排除
    ├── 错误诊断
    ├── 自动修复
    └── 验证测试
```

## 🌟 核心亮点

1. **全生命周期覆盖**：从安装到故障排除
2. **自动化诊断**：Claude自动检测和修复
3. **国内优化**：专门针对中国大陆网络环境
4. **MiniMax专项**：深度解决authHeader等问题
5. **实战经验**：基于真实踩坑总结
6. **持续更新**：遇到新问题随时补充

## 📝 贡献建议

遇到新问题？欢迎补充到对应文档：

- 初始化问题 → `getting-started.md`
- MiniMax问题 → `minimax-guide.md`
- 其他配置问题 → `SKILL.md`
- 快速参考 → `quick-reference.md`

## 🔗 相关资源

- [OpenClaw 官方文档](https://docs.openclaw.ai/)
- [GitHub 仓库](https://github.com/openclaw/openclaw)
- [MiniMax 开放平台](https://platform.minimaxi.com)

---

**最后更新**：2026-02-01
**版本**：v1.0
**维护者**：Claude + xingyicheng
