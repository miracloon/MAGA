# 设计对象分类体系

> **适用范围**：本文档聚焦 **local/cli 语境**——面向对话端 Web UI 和 Code CLI 工具的设计方法论。multi-agent 平台（OpenClaw/Hermes）的设计方法论见 `runtime/`。

「构建 XX 助手」背后存在不同的设计对象，它们的区别在于**复杂度**、**生效环境**和**生命周期**的不同。明确设计对象才能对齐交付预期。

## 三层设计对象

| 层级 | 设计对象 | 复杂度 | 说明 |
|------|---------|--------|------|
| **重** | Agent | 结构化、多文档 | 为项目设计 AI 的协作体系（角色、认知、导航、规则） |
| **中** | Skill | 标准化、可复用 | 正式封装的技能单元，AI 可发现并触发 |
| **轻** | System-prompt | 单文本 | 塑造 AI 在对话中的整体行为；含 Quick-command 作为轻量变体 |

> 三层不是严格的层级依赖——它们反映的是设计复杂度的梯度。同一个意图可能在不同阶段采用不同对象（如从 system-prompt 演化为 skill），但这种演化是自然发生的，不需要提前规划。

---

### Agent 蓝图（Agent Blueprint）

- **定义**：为项目设计 AI 的协作体系——角色、认知结构、导航方式、协作规则
- **定位**：Code CLI 项目级别。AI 拥有项目管理视角，可介入文件系统。以 AGENTS.md 为入口，结构化、层次化、按需加载
- **交付物**：以 AGENTS.md 为入口的一组文档及其组织方式
- **详细文档**：[agent/guide.md](agent/guide.md)（占位，待展开）

### Skill

- **定义**：正式封装的、标准化的可复用技能单元
- **定位**：AI 可发现并触发（也可限制为手动触发）。解决相对复杂的问题，有规定格式
- **交付物**：skill 目录（SKILL.md + references/），存放在 `works/skills/{name}/`
- **详细文档**：[skill/guide.md](skill/guide.md)

### System-prompt（系统提示词）

- **定义**：塑造 AI 在对话中整体行为的提示文本
- **定位**：对话端（ChatGPT、Gemini 等 Web UI）始终生效。核心价值是**纠偏**——矫正 AI 的原生偏好中不符合用户意愿的部分
- **交付物**：一段文本，存放在 `works/system-prompts/{name}.md`
- **详细文档**：[system-prompt/guide.md](system-prompt/guide.md)

#### Quick-command（快捷指令）

- **定义**：用户预定义的、可复用的指令片段，按需注入对话
- **定位**：system-prompt 的轻量变体。用户完全控制，AI 不会自主发现或触发
- **交付物**：一段可复用的指令文本，存放在 `works/commands/{name}.md`
- **详细文档**：[system-prompt/quick-command.md](system-prompt/quick-command.md)

---

## 路由指南

当用户提出「构建 XX」类需求时，先判断目标环境：

```
用户需求: "我想让 AI 做 XX"
        │
        ▼
  目标是 multi-agent 平台吗？
        │
    ┌───┴───┐
    是      否
    │       │
    ▼       ▼
  → runtime/   继续判断 ↓

  需要 AI 介入文件系统 / 管理多文档吗？
        │
    ┌───┴───┐
    是      否
    │       │
    ▼       ▼
  Agent    复杂度？
  蓝图         │
           ┌───┴───┐
           高      低
           │       │
           ▼       ▼
         Skill   System-prompt
                 （或 Quick-command）
```

> 路由不是非此即彼的——同一个意图可能在不同阶段采用不同设计对象，但这种演化是自然发生的，不需要提前规划。

---

## 与 multi-agent 语境的关系

| 维度 | local/cli（本文档） | multi-agent（见 runtime/） |
|------|-------------------|-------------------------|
| 基底环境 | 对话端 Web UI、Code CLI 工具 | OpenClaw / Hermes 平台 |
| Agent 生命周期 | 会话期间存在 | 始终在线 |
| Agent 配置入口 | AGENTS.md | SOUL.md / AGENTS.md（平台定义） |
| 创建方式 | 用户/AI 在对话或项目中构建 | 通过 manager agent 协助创建 |
| 共享哲学 | prompt-principles.md 是共享基线 | 同左 |

**路由规则**：目标在哪里运行，就归哪个语境管。

---

## 描述维度

每个设计对象的详细文档采用统一维度，便于横向对比：

| 维度 | 说明 |
|------|------|
| 定义 | 是什么 |
| 定位 | 预期使用场景，解决什么问题 |
| 交付物 | 具体产出的形态和构成 |
| 设计要点 | 创建时的关键考量（区分于其他设计对象） |
| 创建流程 | 对齐 → 设计 → 创建 → 验证 |
| 自检清单 | 交付前的验收标准（视复杂度决定是否需要） |
| 示例 | 真实案例引用 |

---

## 目录结构

```
methodology/
├── prompt-principles.md       # 提示词设计哲学（全局共享基线）
├── overview.md                # 本文件：设计对象分类、路由指南
├── framework.md               # 架构框架：三层关系、构建流程、分区策略
├── agent/                     # Agent 设计（local/cli）
│   └── guide.md               # 设计指南（占位，待展开）
├── skill/                     # Skill 设计
│   └── guide.md               # 设计指南
└── system-prompt/             # System-prompt 设计
    ├── guide.md               # 设计指南
    └── quick-command.md       # Quick-command（system-prompt 的轻量变体）
```
