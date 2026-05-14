# Hermes 平台上下文

> **定位**：Hermes 平台的事实性信息——能力、机制、约束。供设计时参考，不是策略文档。

---

## 核心控制文档

### SOUL.md

- **绑定对象**：Profile（Agent 级）
- **加载机制**：始终加载，跟着 profile 走
- **本质**：Agent 的身份文档——"我是谁"。定义行为基线、原则、风格
- **与 system prompt 的关系**：本质上是结构化文档形态的 system prompt

### AGENTS.md

- **绑定对象**：目录 / 项目（Workspace 级）
- **加载机制**：
  - Agent 的默认 workspace（通过 `{profile-name} config set terminal.cwd /path/to/workspace` 设置）下如果有 AGENTS.md，自动加载
  - Agent 当前工作的目录（基于用户该轮指令）如果有 AGENTS.md，也会自动加载
  - 两者都有时，叠加
  - 没有也不影响工作
- **本质**：目录/项目的说明书——"这个目录是什么、怎么用"
- **必要性**：可选。Hermes 不强制创建。当 agent 有显式设置的默认 workspace 时，是否在其中创建 AGENTS.md 是一个可讨论的设计选择

### Workspace 设置

- 创建 agent 后，应立即执行 `{agent_name} config set terminal.cwd /home/ry/.hermes/profiles/{agent_name}/workspace` 显式指定默认工作路径
- 此操作可能会封装在"创建 agent"的 skill 中

### 分工

| | AGENTS.md | SOUL.md |
|--|-----------|---------|
| 面向 | 空间（目录/项目） | 角色（Profile） |
| 回答 | "我在哪、这里有什么" | "我是谁、我怎么做事" |
| 生命周期 | 随目录存在 | 随 profile 存在 |

### 与 OpenClaw 的差异

Hermes 的 AGENTS.md 是可选的、轻量的，更接近通用的项目说明书哲学。OpenClaw 中 AGENTS.md 是强制的、作为 workspace 入口文件，更重。详见 `openclaw/platform-context.md`。
