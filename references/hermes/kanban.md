# Hermes Kanban 功能调研

> **调研日期**：2025-05-07
> **信息来源**：Nous Research 官方文档、GitHub、Reddit 社区讨论
> **调研目的**：了解 Kanban 功能的机制与能力，评估与用户现有多 Agent 协作架构的协同价值

---

## 概述

Kanban 是 Hermes v0.12.0（"Curator Release"）引入的**持久化多 Agent 任务编排系统**。它的核心思路是：用一个 SQLite 支撑的看板替代脆弱的进程内子 Agent 群，让多个命名 profile 以独立 OS 进程的方式协作。

关键特征：
- **持久化**：SQLite 数据库（`~/.hermes/kanban.db`），任务、注释、状态变更全部落盘
- **异步**：Agent 之间不需要实时通信，通过看板交接
- **进程隔离**：每个 worker 是独立 OS 进程，崩溃不影响其他 worker
- **人机协同**：用户可通过 CLI / Dashboard / 斜杠命令随时介入

---

## 任务状态机

```
Triage → Todo → Ready → Running → Done
                  ↓         ↓
               Blocked   Blocked → (修复后) Ready
                                          ↓
                                       Archived
```

| 状态 | 含义 | 谁来驱动 |
|------|------|---------|
| **Triage** | 粗糙想法/未细化任务。Dispatcher 忽略此状态 | 人或 specifier agent |
| **Todo** | 已定义但依赖未满足或未分配 | Dispatcher 自动检测 |
| **Ready** | 已分配、依赖已满足，等待下一个 Dispatcher tick | Dispatcher 自动提升 |
| **Running** | 已被 worker 认领，正在执行 | Dispatcher 分配 → Agent 执行 |
| **Blocked** | 失败、需要人工干预、或触发熔断器 | Agent（`kanban_block`）或 Dispatcher（熔断） |
| **Done** | 完成 | Agent（`kanban_complete`） |
| **Archived** | 归档 | 人工操作 |

### 熔断器（Circuit Breaker）

任务连续失败达到阈值（默认约 3-5 次）后，Dispatcher 自动将其移入 Blocked，防止无限重试循环。

---

## Dispatcher（调度器）

嵌入 Hermes gateway 进程（`kanban.dispatch_in_gateway: true`），周期性轮询 kanban.db（默认 60 秒）。

### 职责

1. **依赖提升**：所有父任务 Done → 子任务从 Todo 提升到 Ready
2. **任务认领**：原子性地认领 Ready 状态的任务
3. **Worker 生成**：为认领的任务 spawn 对应 assignee profile 的 OS 进程
4. **健康监控**：检测崩溃/僵死 worker，回收 stale 任务
5. **熔断管理**：重复失败时自动 Block

### 配置

```yaml
kanban:
  dispatch_in_gateway: true
  # concurrency_limit: <int>     # 并发 worker 上限
  # workspace_strategy: <str>    # 工作空间隔离策略
```

---

## 工具集（Agent 侧）

Agent 不使用 CLI，而是通过专用 tool-call 与看板交互：

| 工具 | 功能 | 说明 |
|------|------|------|
| `kanban_show()` | 读取当前任务详情 | 包括 title、body、comment 线程、上下文 |
| `kanban_complete(summary, metadata)` | 标记任务完成 | 提供结构化交接摘要（供下游 agent 消费） |
| `kanban_block(reason)` | 标记任务阻塞 | 需要人工干预或外部输入时使用 |
| `kanban_create(...)` | 创建子任务 | 可指定 assignee、依赖关系，实现任务扇出 |
| `kanban_heartbeat(note)` | 发送心跳 | 长时间任务中表示仍在活跃 |
| `kanban_comment(text)` | 添加注释 | 持久化的沟通线程 |
| `kanban_link(...)` | 建立任务间依赖 | 支持父子/前后依赖关系 |

---

## 人类交互界面

### CLI（`hermes kanban`）

**看板管理：**
- `hermes kanban boards list` — 列出所有看板
- `hermes kanban boards create <slug>` — 创建看板（可选 `--name`, `--switch`）
- `hermes kanban boards switch <slug>` — 切换当前看板
- `hermes kanban boards rm <slug>` — 归档/删除看板

**任务管理：**
- `hermes kanban create "<title>"` — 创建任务
  - 参数：`--body`, `--assignee`, `--parent`, `--workspace`, `--priority`, `--triage`
- `hermes kanban list` — 列出任务
  - 过滤：`--mine`, `--assignee`, `--status`, `--tenant`, `--archived`, `--json`
- `hermes kanban show <task_id>` — 查看任务详情（含 comment 和 event）

### Web Dashboard

- 启动：`hermes dashboard`（默认 `http://127.0.0.1:9119`）
- 导航到 Kanban tab 即可可视化管理
- 支持看板切换、列视图（Triage / Todo / Ready / In Progress / Blocked / Done）

### 斜杠命令

在 Telegram/Discord 等集成中可通过 `/kanban` 前缀操作看板。

---

## 任务数据模型

| 字段 | 说明 |
|------|------|
| `id` | 唯一标识 |
| `title` | 任务标题 |
| `body` | 详细描述/指令 |
| `status` | 当前状态（Triage/Todo/Ready/Running/Blocked/Done） |
| `priority` | 优先级排序 |
| `assignee` | 负责的 profile 名称 |
| `parent_id` / `task_links` | 依赖关系（父子依赖边） |
| `workspace` | worker 执行环境：`scratch`（默认，临时目录）、`worktree`、`dir:<path>`（指定路径） |

### 看板隔离

- 每个 board 有独立的 SQLite 数据库（`~/.hermes/kanban/boards/<slug>/`）
- Worker 只能看到自己所在 board 的任务
- 通过 `HERMES_KANBAN_BOARD` 环境变量隔离

---

## Kanban vs. `delegate_task`

这是两个不同层级的多 Agent 协作机制，不是替代关系：

| 维度 | `delegate_task` | Kanban |
|------|----------------|--------|
| 性质 | 同步 RPC（fork/join） | 异步持久化队列 |
| 生命周期 | 短暂，绑定父 Agent 当前 turn | 长期，跨会话存活 |
| 持久性 | 易失——中断即丢失 | 持久——SQLite 落盘 |
| 可见性 | 内部，对人不可见 | 公开——Dashboard 可审计 |
| 人类参与 | 无 | 原生支持 Human-in-the-loop |
| 适用场景 | 快速、简单的子推理任务 | 复杂流水线、跨 Agent 协作、需要人工审核 |

**使用指南：**
- 当前 turn 需要一个快速子答案 → `delegate_task`
- 任务重、多角色、需要持久化或人工审核 → Kanban

---

## 典型使用场景

1. **工程流水线**：分解编码任务 → 多 Agent 并行实现 → 审查 → 迭代
2. **内容/研究流水线**：researcher → analyst → writer → designer，依赖链驱动
3. **Fleet Management**：一个 specialist agent 管理多个主体（如监控多个社媒账户）
4. **持久化助手**：命名 Agent（如 "inbox-triage"、"ops-review"）积累上下文处理周期性任务

---

## 与现有多 Agent 架构的协同分析

> 以下是基于用户当前 Hermes 管理策略（strategy.md）的初步协同评估。

### 当前架构回顾

```
default（日常入口）── 翻译委派 ──→ 领域 profile × N
manager（治理者）── 创建/管理 ──→ 领域 profile × N
```

当前架构是**同步、对话驱动**的：用户找 default → default 委派 → 领域 profile 执行 → 结果返回。

### Kanban 引入的新维度

| 维度 | 当前 | Kanban 赋能 |
|------|------|------------|
| **任务生命周期** | 绑定单次对话 | 跨会话持久化 |
| **Agent 间协作** | 通过 delegate_task 同步调用 | 异步看板交接，支持依赖链 |
| **人类监督** | 对话中实时 | Dashboard 异步审计 + 随时介入 |
| **故障恢复** | 中断即丢失 | 自动重试 + 熔断 |
| **任务分解** | 单 Agent 独立完成 | Agent 可自行扇出子任务 |

### 潜在协同场景

1. **manager 作为看板的设计者**
   - manager 不仅创建 profile，还可以设计看板的工作流模板
   - 例如："创建一个内容生产流水线看板"→ 定义 researcher / writer / editor 三个阶段

2. **领域 profile 间的异步协作**
   - 当前领域 profile 互相不可见。Kanban 提供了一个**不需要直接调用也能协作**的中介层
   - 例如：research-agent 完成调研 → 结果写入看板 → writer-agent 自动被触发

3. **default 作为看板的轻量入口**
   - default 可以帮用户向看板添加任务（而不是直接委派），实现"记下来，稍后处理"
   - 与 Triage 状态天然配合

4. **manager 的治理从"设计时"扩展到"运行时"**
   - Kanban Dashboard 给 manager 提供了运行时的全局视野
   - manager 可以监控多 Agent 工作流的健康状态

### 需要注意的问题

- **权限矩阵需要扩展**：当前权限矩阵未涵盖 Kanban 操作（谁能创建看板？谁能操作哪个看板的任务？）
- **workspace 隔离**：每个 board 的 workspace 隔离与当前 profile workspace 设置（`terminal.cwd`）的关系需要理清
- **复杂度管控**：Kanban 引入了显著的系统复杂度，需要判断当前阶段是否有足够的使用场景来证明引入的合理性
- **与 delegate_task 的边界**：需要明确什么场景走 delegate_task、什么场景走 Kanban，避免两套机制带来认知负担

---

## 信息来源

- Nous Research 官方文档（nousresearch.com）
- Hermes GitHub 仓库
- Reddit r/NousResearch 社区讨论
- TheUnwindAI 评测
