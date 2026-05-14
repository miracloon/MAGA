# Manager 交付物创建 TODO

> **目的**：追踪 manager profile 的交付物（output）创建进度。
> **方法论来源**：`methodology/harness-beta/hermes/manager-design.talk.md`
> **交付物位置**：`output/hermes/manager/`

---

## 已完成

- [x] SOUL.md → `output/hermes/manager/soul.md`

## 核心 Skills（阻塞部署）

- [ ] **Agent Design** — 创建 agent 的对齐协议 + 配置阶段方法
  - 内容来源：`manager-design.talk.md` 第三节（创建 Agent 完整流程）
  - 包含：对齐话题清单、交互原则（节奏/复述/信噪比）、场景展示、权限基线、skill 选型、哲学传递策略、配置阶段（渠道/模型/env）
  - 交付位置：`output/hermes/manager/skills/agent-design.md`

- [ ] **Hermes Operations** — 平台操作规范和 SOP
  - 内容来源：`manager-design.talk.md` 第四节（Hermes 配置管理）
  - 包含：命名规范(hermes-xxx)、CLI优先、git工作流、Profile 创建/修改/删除 SOP、doctor 诊断
  - 交付位置：`output/hermes/manager/skills/hermes-operations.md`

- [ ] **API Channel Maintenance** — 渠道维护
  - 内容来源：`manager-design.talk.md` 第三节（配置阶段 - 渠道+模型基础设施）
  - 包含：custom-provider-registry.yaml 维护、provider_sync.py 广播、日常维护流程
  - 交付位置：`output/hermes/manager/skills/api-channel-maintenance.md`

- [ ] **Philosophy Reference** — 完整哲学方法论
  - 内容来源：`philosophy.md` + `governance.md` 的展开版
  - 包含：SOUL.md 压缩版的详细展开，供深度设计决策时加载
  - 交付位置：`output/hermes/manager/skills/philosophy-reference.md`

## 非阻塞 Skills（可后补）

- [ ] **Skill Explorer**（共享 skill）— 搜索社区/市场推荐 skill
  - 交付位置：`output/hermes/shared-skills/skill-explorer.md`

- [ ] **Exploration Mode** — 用户意图不明确时协助挖掘
  - 交付位置：`output/hermes/manager/skills/exploration-mode.md`

## 部署

- [ ] 将 soul.md 和 skills 复制到 `~/.hermes/profiles/hermes-manager/`
- [ ] 创建 AGENTS.md（含 agent registry）在 workspace 下
- [ ] 执行 Hermes Operations SOP 完成部署

---

## 关键参考文件

| 文件 | 用途 |
|------|------|
| `methodology/harness-beta/hermes/manager-design.talk.md` | **主参考**——所有设计决策的详细讨论记录 |
| `output/hermes/manager/soul.md` | 已完成的 SOUL.md 交付物 |
| `methodology/harness-beta/hermes/platform-context.md` | Hermes 平台机制（AGENTS.md/SOUL.md 分工） |
| `methodology/harness-beta/hermes/strategy.md` | Hermes 管理策略（架构蓝图、权限矩阵） |
| `methodology/harness-beta/governance.md` | 元治理原则 |
| `philosophy.md` | 设计哲学 |
| `references/hermes/默认权限.md` | Hermes 默认权限详细分析 |
| `methodology/system-prompt/guide.md` | System prompt 设计方法（SOUL.md 参考） |
