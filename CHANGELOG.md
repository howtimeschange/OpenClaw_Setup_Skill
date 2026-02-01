# Changelog

All notable changes to this project will be documented in this file.

## [1.1.0] - 2026-02-01

### 🎁 Added

#### model-recommendations.md - 模型推荐指南
- **Gemini 3 Flash vs MiniMax M2.1 详细对比**
  - 基于实际使用体验
  - Gemini速度最快但费用较高
  - MiniMax性价比最佳（Coding Plan ¥68/月）
- **多场景推荐**
  - 个人开发者、团队、学习测试
  - 包含成本预估和配置示例
- **MiniMax Coding Plan 优惠**
  - 9折专属优惠链接
  - 订阅指南和配置教程
- **多模型配置策略**
  - 主备模式、任务分流、成本控制

#### 功能增强
- ✅ 一键安装OpenClaw时提供模型推荐
- ✅ 根据用户需求智能推荐模型
- ✅ 模型对比表格（速度/质量/价格/VPN）

### 📝 Changed
- README添加模型推荐指南入口（置顶）
- SKILL.md集成模型推荐流程
- 安装流程优化：先推荐模型，再配置

---

## [1.0.0] - 2026-02-01

### 🎉 Initial Release

#### Added
- **Complete OpenClaw configuration guide** covering installation to troubleshooting
- **SKILL.md**: Auto-diagnostic script for Claude Code with 8 common issues
- **getting-started.md**: Step-by-step initialization guide based on official docs
- **minimax-guide.md**: Comprehensive MiniMax M2.1 configuration (CN/Global)
- **quick-reference.md**: Quick reference with error lookup table and VPN guide
- **README.md**: Navigation hub for all documentation
- **example-config.json**: Clean configuration template

#### Features
- ✅ 14+ common issues documented with solutions
- ✅ Automatic configuration file diagnosis and repair
- ✅ China-specific optimizations (MiniMax, VPN/proxy)
- ✅ Complete channel setup guides (iMessage, Telegram, Discord)
- ✅ Network troubleshooting (VPN requirements, proxy setup)
- ✅ Multi-language support (Chinese/English mix)

#### Documentation Coverage
- Installation (3 methods: script, npm, source)
- Initialization wizard walkthrough
- Model configuration (MiniMax, Google, OpenAI, etc.)
- Channel setup (iMessage, Telegram, Discord, WhatsApp)
- Common errors and fixes
- VPN/proxy configuration for GFW
- Command reference
- Troubleshooting checklist

#### Known Issues Covered
1. Tailscale Funnel auth mode conflict
2. Invalid gateway.bind configuration
3. MiniMax CN version missing authHeader
4. MiniMax API URL misconfiguration
5. VPN requirements for Telegram/Discord/Google
6. Node version compatibility
7. iMessage permission issues
8. Port conflicts

---

## Roadmap

### Future Enhancements
- [ ] English-only version
- [ ] More provider guides (OpenAI, Anthropic, Qwen)
- [ ] Video tutorials
- [ ] Interactive troubleshooting tool
- [ ] Docker deployment guide
- [ ] CI/CD setup examples

### Contributing
Found a new issue? Please open an issue or submit a PR!

---

**Maintained by**: xingyicheng & Claude
**License**: MIT
