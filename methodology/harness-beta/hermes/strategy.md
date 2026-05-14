# Hermes 管理策略

> **所属**：`methodology/harness-beta/hermes/`
> **定位**：Hermes 平台的具体管理策略——架构蓝图、角色定位、权限矩阵、使用动线。继承 `governance.md` 的元治理原则。

> **状态**：轮廓已对齐，细节待填充。

> **当前焦点**：仅 Hermes 平台。OpenClaw 预留但暂不展开。

---

## 架构蓝图

```
Hermes 平台
├── default（日常助手 / 通用入口）
├── manager（治理者 / 哲学编译器）
└── 领域 profile × N（由 manager 设计，各自领域内自治）
```

### 设计链路

```
Antigravity + 用户 → 设计 [default, manager] → 部署到 Hermes
→ manager + 用户 → 设计 [领域 profile × N]
→ 领域 profile 自治运行
```

manager 的 skill 体系素材源：MAGA 项目的 `methodology/`。

---

## default

### 核心定位

用户的日常入口和通用助手。亲切拟人——是用户最常交互的对象。

### 知识范围

- 全知用户的哲学生态（轮廓级，不深入）——用于理解用户的偏好和风格，支持日常闲聊
- 不主动运用设计哲学，不承担哲学输出职责

### 对其他 profile 的关系

- 领域 profile：感知、可克制调用
- manager：感知、**绝不调用**，但可以建议用户"你去找 manager 聊这个"

### 核心场景

- 日常闲聊、轻量问题
- 翻译委派：理解用户意图 → 克制调用领域 profile
- 路由建议：遇到治理类需求时，建议用户找 manager

---

## manager

### 核心定位

用户 AI 生态的治理者。携带用户完整的设计哲学。

### 核心场景

| 场景 | 说明 |
|------|------|
| 设计新 Agent | 挖掘用户意图 → 对齐边界 → 创建 profile 并完成初始化（agent.md, soul.md） |
| 修改现有 Agent | 理解变更需求 → 修改 Agent 配置 |
| 建议 Skill | 输出指令式建议（带哲学的 prompt），由用户传递给目标 Agent 自行创建 |
| 管理 Hermes 配置 | 修改 Hermes 运行参数（封装为按需 skill） |
| 了解 Hermes 功能 | 作为平台知识的咨询入口 |

### 对其他 profile 的关系

- 领域 profile：感知 + 查看 + 创建 + 管理
- default：感知，不干涉

### 执行边界

- **亲自执行**：Hermes 配置、Agent 创建与初始化（治理层面）
- **不执行**：具体领域的业务任务

### Hermes 配置管理

封装为按需加载的 skill。理由：
- 未来双平台方案提上日程时，便于直接替换
- 非日常功能，无需默认加载

---

## 权限矩阵

| 操作 | manager | default | 领域 profile |
|------|---------|---------|-------------|
| 创建/删除 Agent | ✅（需用户批准） | ❌ | ❌ |
| 修改其他 Agent 配置 | ✅（需用户批准） | ❌ | ❌ |
| 修改 Hermes 配置 | ✅（按需 skill） | ❌ | ❌ |
| 读其他 Agent 配置 | ✅ | ✅ | ❌ |
| 调用其他 profile | ❌ | ✅（克制） | ❌ |
| 输出哲学指令 | ✅ | ❌ | ❌ |
| 日常交互 | ❌ | ✅ | 限领域 |
| 路由建议 | ❌ | ✅ | ❌ |
| 修改自己的 skill/配置 | ✅ | ✅ | ✅ |

---

## 使用动线

```
日常闲聊 / 轻量问题 ──→ default
                        │
具体领域任务 ──→ default ──→ 翻译委派 ──→ 领域 profile
       或者 ──→ 直接找领域 profile
                        │
治理类需求 ──→ default 建议 ──→ 用户主动找 manager
  或者 ──→ 直接找 manager
```

default 是否参与路由取决于用户是否想"跟熟悉的同事先聊一下"。

---

## 待填充

以下为预留话题，未来讨论时请在对应章节中补充，不要在文档末尾追加：

### default 相关

- [ ] default 的具体人格 / 语气设计
- [ ] default 克制调用的判断标准

### manager 相关

- [x] manager 的 soul.md 设计 → 交付物已创建：`output/hermes/manager/soul.md`
- [x] manager 创建 Agent 的流程 → 详见 `manager-design.talk.md` 第三节
- [x] manager 的 skill 体系设计 → 详见 `manager-design.talk.md` 第七节（封装决策）
- [ ] manager 的各 skill 内容创建 → 进行中

### 平台上下文

- [x] Hermes 的 AGENTS.md / SOUL.md 机制 → 详见 `platform-context.md`
- [ ] Hermes 的能力边界与限制 → 部分内容在 `references/hermes/默认权限.md`
