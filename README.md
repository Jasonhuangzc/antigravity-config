# Antigravity Config

个人 Google Antigravity 全局规则（Rules）与客户端简体中文免改盘汉化 / CDP 启动配置备份，开箱即用，不含任何账号凭证或硬编码本机路径。

## 目录结构

```text
antigravity-config/
├── install.sh                               # 一键安装脚本
├── rules/
│   ├── response-language.md                 # 全局语言与技术精准度规范（always_on）
│   ├── communication-style.md               # 通用中文沟通偏好（always_on）
│   ├── ai-research-methodology.md           # AI 与具身智能科研方法论（model_decision）
│   └── software-engineering-principles.md   # 软件工程原则（model_decision）
└── localization/
    ├── modules.zh-CN.example.json           # AntigravityContextMeter 简体中文免改盘配置模板
    └── launch-all-plugins.command           # macOS 一键 CDP 重启与 context-viewer watch 启动脚本
```

## 快速安装

### 1. 仅安装全局规则

```bash
git clone https://github.com/Jasonhuangzc/antigravity-config.git
cd antigravity-config
./install.sh
```

规则会复制到 `~/.gemini/config/rules/`，Antigravity 自动发现并生效。

### 2. 同时配置客户端免改盘汉化与一键激活（macOS）

macOS 版 Antigravity 启用了 `ElectronAsarIntegrity (SHA256)` 与官方代码签名，**不建议直接改写 `app.asar`**。推荐使用 `antigravity-context-viewer` 的免改盘 `watch` 模式配合本地 CDP 实现界面汉化与用量看板：

```bash
# 1. 拉取免改盘上下文看板与汉化引擎（如尚未克隆）
git clone https://github.com/YL1N/antigravity-context-viewer.git ~/.gemini/antigravity/scratch/antigravity-context-viewer

# 2. 安装规则 + 写入简体中文汉化配置 + 安装一键启动脚本
./install.sh --with-localization

# 3. 在系统终端执行（或在 Finder 中双击）一键以 CDP 模式启动 Antigravity 并挂载汉化/插件
~/.gemini/antigravity/scratch/antigravity-context-viewer/launch-all-plugins.command
```

## 规则说明

- **`response-language.md`（`always_on`）**：交互、UI 动态状态卡片（`update_focus` / `update_steps` / `toolSummary` / `Artifact`）默认简体中文；标准英文专业术语、代码、日志与英文学术写作保持原文精准度。
- **`communication-style.md`（`always_on`）**：先说结果再解释细节，专业术语首次出现时用白话说明作用，压缩改写时不丢路径、链接与关键限制。
- **`ai-research-methodology.md`（`model_decision`）**：按需加载，覆盖第一性原理与具身物理约束（`Sim2Real`）、顶会核心机制拆解、Idea 价值×可行性漏斗、`Auto-Research` 假设—探针证伪闭环及严格因果消融。
- **`software-engineering-principles.md`（`model_decision`）**：按需加载，覆盖第一性原理、KISS 简洁原则、工程工作流与实测验收。
