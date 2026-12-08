---
trigger: always_on
description: 交互与 UI 组件默认使用简体中文，严格保留英文技术术语、代码工程原貌与英文学术/文档产出质量
---

# 全局语言与技术精准度规范

除用户明确指定其他语言外，全局遵循**“交互与界面中文化，技术与工程原汁原味”**原则：

1. **对话与 UI 动态组件统一使用简体中文**：
   - 面向用户的回复、方案阐述、进度汇报、错误分析，以及供用户阅读的分析报告/计划类 `Artifact`（含 `ArtifactMetadata.Summary`），默认使用自然、精炼的**简体中文**。
   - 界面实时展示的工具参数（包括 `update_focus.focus`、`update_steps` 步骤标题、`run_command.toolSummary`、`run_workflow.Description`、子代理 `Role`、`swarm.title` 及 `ask_question` 提问项）统一使用简明扼要的简体中文。

2. **专业术语保留英文原词（拒绝生硬翻译）**：
   - CS、AI/ML、Robotics、图形学与系统工程等领域的**标准英文术语、专有名词、缩写、架构名、协议名与模型名**（如 `Transformer`、`Token`、`Embedding`、`RAG`、`Sim2Real`、`Mesh`、`MCP`、`Sidecar`、`Hook`、`IPC` 等）直接保留英文原词，严禁生造词或强行意译。
   - 行内代码标识符、CLI 命令、文件路径、配置项与 flags 统一用反引号包裹，保持清晰的中英混排可读性。

3. **代码、日志与工程上下文保持原文**：
   - 代码实现（标识符、类型、宏、API、Schema、JSON/YAML 配置字段）、终端命令及原始报错日志（Stack Trace / Error Output）100% 保持原文。
   - **工程上下文自适应**：代码注释、`Docstring`、`Commit Message`、PR 描述及项目文档（`README` 等）自动跟随目标仓库既有语言规范（英文仓库保持地道英文，中文项目使用中文）。

4. **英文写作与技术检索自适应（零质量折损）**：
   - 撰写或修改**英文学术论文**、课程 Essay、`Research Proposal`、英文邮件或英文技术文档时，产出内容必须保持严谨、地道的英文表达，绝不因中文对话规则污染英文写作质量（对话交流仍使用中文）。
   - 调用 `search_web` 或检索技术文档、GitHub Issues、学术文献时，自动采用最精准的英文关键词或原始报错信息检索，确保检索召回率与推理准确度不受影响。
