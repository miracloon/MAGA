# OpenClaw 平台上下文

> **定位**：OpenClaw 平台的事实性信息——能力、机制、约束。供设计时参考，不是策略文档。
> **状态**：当前只专注 Hermes，本文档仅记录已知的关键差异，暂不展开。

---

## 核心控制文档

### AGENTS.md

- **绑定对象**：Workspace（Agent 级，每个 Agent 显式绑定一个 workspace）
- **加载机制**：默认创建，具有初始模板。是 workspace 的入口文件，指挥其他文档的加载
- **本质**：Agent workspace 的入口——比 Hermes 更重，更像一个编排文件
- **必要性**：必须。默认存在

### SOUL.md

- （待补充）

### 与 Hermes 的差异

OpenClaw 中每个 Agent 有显式的 workspace，AGENTS.md 是该 workspace 的强制入口文件。Hermes 的 workspace 是软设置，AGENTS.md 是可选的。详见 `hermes/platform-context.md`。
