# Antigravity Skill对接方案

**User:**   
**Created:** 4/9/2026 11:26:43  
**Updated:** 4/12/2026 17:00:23  
**Exported:** 4/24/2026 17:28:57  
**Link:** [https://chatgpt.com/c/69d71c65-5c1c-8333-82f3-dc07912ac6bd](https://chatgpt.com/c/69d71c65-5c1c-8333-82f3-dc07912ac6bd)  

## Prompt:
2026/4/9 11:26:41

skills.sh
这个平台的skill，如何提供给antigravity使用？
需要先对齐antigravity这个IDE，避免使用过期的知识库

## Response:
2026/4/9 11:26:42

我先核对一下两件事：这个平台里 Skills 的官方使用边界，以及 “antigravity” 现在具体指哪个 IDE/集成形态。这样能避免拿过期或不兼容的信息来回答。

我已经确认到两点：OpenAI 的 Skills 现在是可导出/导入的标准化包，但“不会自动在不同产品间同步”；而 antigravity IDE 确实在强调自己的 Knowledge Base / 代码库学习能力。接下来我把这两边对接成一个可落地方案。

> **研究antigravity IDE和技能互操作性**
>
> 看来用户在询问antigravity时可能是在说某种IDE或工具。我需要了解antigravity是否是产品名称，并搜索最新的文档。另外，用户询问如何提供技能，可能是在考虑如何与IDE互通，但技能只能在特定应用程序中执行，如ChatGPT网页、Atlas和桌面版。我需要确保信息准确并解释清楚。
>
> **查找OpenAI官方技能与antigravity IDE文档**
>
> 我需要查找OpenAI官方技能的资料，可能还要查看antigravity IDE的相关文档。这样能帮助确定antigravity是否为产品名称以及其用途，从而给出更准确的解释。
>
> **搜索Antigravity IDE文档和知识库**
>
>
> **搜索 Antigravity IDE 与 Agent Skills 标准**
>
>
> **查找OpenAI官方技能文档和标准**
>
> 我可能需要查找OpenAI官方的技能文档，了解是否有开放标准，看看其他工具是否支持这些技能。这能帮助我更好地理解当前的技能实现方式以及如何与其他工具进行兼容。
>
> **简述antigravity技能提供方案与文档支持**
>
> 回答需要简洁，并在适当位置引用文献。我发现在antigravity中未确认原生支持Agent Skills导入，公开页面仅显示知识库学习/编码标准并无明确导入文档。因此，建议通过导出技能为zip并转译为antigravity知识库的方式实现技能支持。
>
> **建议使用生成文档上传antigravity知识库**
>
> 根据公开文档，antigravity支持定制代理行为和知识库可根据代码库学习。由于文档未提到直接导入功能，因此我推荐使用生成的最简指令文件上传，而不是上传长时间未更新的文档。结构建议如下：repo/.ai/skills/<name>/SKILL.md 等、版本说明和更新脚本。
>
> 已思考 1m 1s

可以，但要分成两种情况看：

**1）如果 antigravity 原生支持 Agent Skills 格式**  
那就直接走 **导出 OpenAI Skill → 导入 antigravity**。OpenAI 官方现在明确说了：Skills **不会自动在不同产品间同步**，但它们遵循 **Agent Skills open standard**，所以可以从一个产品下载，再安装到另一个支持该格式的工具里。Skills 的核心就是一个包含 `SKILL.md` 和相关资源的 bundle。[OpenAI Help Center+2OpenAI Academy+2](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)

**2）如果 antigravity 不原生支持 Agent Skills 格式**  
那就不要把它当“直接安装一个 Skill”的问题，而是当成“把 Skill 变成 antigravity 可消费的项目知识和代理规范”的问题。就我能查到的 antigravity 公开资料，它强调的是：代理会从**代码库/知识库**学习、可自定义 agent behavior、团队可共享 agent configurations 和 coding patterns；但我**没有查到公开文档明确写它支持直接导入 OpenAI Skill / `SKILL.md` bundle**。所以更稳妥的判断是：**先按不支持原生导入来设计**。[antigravityide.app+1](https://www.antigravityide.app/?utm_source=chatgpt.com)

我会建议你把对接方式定成下面这个：

最稳的落地方案
-------

### A. 让 OpenAI Skill 当“唯一真源”

把流程、约束、输出格式、工具使用规范都维护在 Skill 里。OpenAI 这边的 Skill 本来就适合承载这类**可复用工作流**，而且支持打包、分享、跨支持格式的工具迁移。[OpenAI Help Center+2OpenAI Academy+2](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)

### B. 自动生成一份 antigravity 侧的“镜像知识”

不要把 Skill 手工复制成一堆散落文档。应该从 Skill **编译/导出**出 antigravity 用的材料，例如：

*   `docs/ai/antigravity-playbook.md`：给 agent 的执行规则
*   `docs/ai/output-contracts.md`：输出格式、检查清单
*   `docs/ai/domain-knowledge.md`：只放会变动的领域知识索引，不堆完整历史
*   `docs/ai/changelog.md`：版本号、更新时间、来源 Skill 版本

这样 antigravity 学到的是**当前生效版本**，不是陈旧副本。这个做法是我基于 OpenAI Skill 的 bundle 结构，以及 antigravity“从代码库/知识库学习”的产品形态做出的工程建议。[OpenAI+2antigravityide.app+2](https://openai.com/index/equip-responses-api-computer-environment/?utm_source=chatgpt.com)

### C. 不要把“知识库”做成静态大仓库

你提到“避免使用过期的知识库”，这点非常关键。最容易过期的不是 Skill，而是 **Skill 的拷贝**。  
所以 antigravity 侧最好只保存：

*   当前生效规则
*   少量高价值示例
*   指向最新来源的索引
*   明确版本戳和更新时间

而不是把旧 wiki、旧 PRD、旧 prompt 全灌进去。因为 antigravity 的公开表述是它会从代码库和偏好中持续学习；如果你把陈旧材料长期留在可见上下文里，模型就容易被旧规范污染。[antigravityide.app+1](https://www.antigravityide.app/features?utm_source=chatgpt.com)

推荐的同步机制
-------

我建议你做成 **“Skill → Antigravity 知识镜像” 的发布流水线**：

1.  在 OpenAI 侧维护 Skill。Skill 本身是 `SKILL.md` + references/assets/scripts 的 bundle。[OpenAI+1](https://openai.com/index/equip-responses-api-computer-environment/?utm_source=chatgpt.com)
2.  每次 Skill 发布一个新版本时，跑一个导出脚本：
    *   读取 `SKILL.md`
    *   抽出“执行步骤 / 约束 / 输出格式 / 禁止事项”
    *   生成 antigravity 的 markdown 规范文件
3.  把生成物提交到 antigravity 所在仓库的固定目录
4.  在文件头写清：
    *   `source_skill`
    *   `skill_version`
    *   `generated_at`
    *   `expires_at` 或 `review_after`
5.  antigravity 只读这份生成物，不直接读老资料

这个模式的核心价值就是：**知识更新靠发布，不靠记忆**。这也符合 OpenAI 现在把 Skill 作为可复用 workflow bundle 的定位。[OpenAI Help Center+2OpenAI Academy+2](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)

你现在最该对齐 antigravity 的点
----------------------

在接 antigravity 之前，先确认这 4 件事：

**第一，antigravity 的“系统级指令”入口在哪里。**  
公开资料能确认它支持自定义 agent behavior，但没公开到具体配置格式；你需要找到它到底是：

*   项目级 instruction 文件
*   workspace knowledge base
*   agent preset
*   还是 repo 内约定目录。[antigravityide.app](https://www.antigravityide.app/?utm_source=chatgpt.com)

**第二，它的知识优先级。**  
要确认它是更信：

*   repo 当前文件
*   knowledge base
*   还是历史偏好学习  
    否则即便你同步了新 Skill，旧知识仍可能抢优先级。这个点公开页面没有说细，我不能替它下结论。[antigravityide.app+1](https://www.antigravityide.app/features?utm_source=chatgpt.com)

**第三，它是否支持“显式刷新”知识。**  
如果没有 refresh / reindex / rebuild knowledge 的动作，你的同步再规范，也可能被旧索引污染。这个我在公开页面也没查到明确说明。[antigravityide.app+1](https://www.antigravityide.app/?utm_source=chatgpt.com)

**第四，它是否支持原生导入 Agent Skills。**  
如果支持，就走 bundle import。  
如果不支持，就走我上面说的“编译成 antigravity 项目知识文件”。目前我没查到它公开宣称支持原生导入。[OpenAI Academy+1](https://academy.openai.com/public/resources/skills?utm_source=chatgpt.com)

一句话结论
-----

**能提供给 antigravity 用，但现阶段更建议你把 OpenAI Skill 当“源规范”，再自动生成 antigravity 可读的项目知识，而不是把 Skill 当成一个一定能被 antigravity 原生安装的插件。**  
这样最能避免知识库过期，也最符合两边当前公开能力边界。OpenAI 明确支持 Skill 的导出/跨产品导入（前提是对方支持 Agent Skills 格式）；antigravity 明确支持从代码库/知识学习和自定义 agent 行为，但我没查到它公开支持直接导入 OpenAI Skill。[antigravityide.app+3OpenAI Help Center+3OpenAI Academy+3](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)

另外，Skills 页面入口在 ChatGPT 的 **`/skills`**，而且也可以直接在对话里让 ChatGPT 帮你创建 Skill。[OpenAI Help Center+1](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)

你要的话，我下一步可以直接帮你整理一版 **“OpenAI Skill → antigravity 知识镜像” 的目录规范和同步脚本模板**。

---

**Sources:**

- [Skills in ChatGPT | OpenAI Help Center](https://help.openai.com/it-it/articles/20001066-skills-in-chatgpt?utm_source=chatgpt.com)
- [Antigravity IDE - Code at the Speed of Thought](https://www.antigravityide.app/?utm_source=chatgpt.com)
- [From model to agent: Equipping the Responses API with a computer environment | OpenAI](https://openai.com/index/equip-responses-api-computer-environment/?utm_source=chatgpt.com)
- [Skills - Resource | OpenAI Academy](https://academy.openai.com/public/resources/skills?utm_source=chatgpt.com)

## Prompt:
2026/4/9 11:42:28

我没懂你想表达的。你知道我的诉求是什么吗？我想知道我在antigravity中怎么用skill.sh中的skill，你跟我说“如果xxx”，我怎么知道如果xx？

## Response:
2026/4/9 11:42:29

你要的是一个直接答案：**在 antigravity 里，到底能不能用 skill.sh 里的 skill，能的话怎么用；不能的话卡在哪。** 我去查这两个产品当前公开支持的集成方式，然后直接给你“能 / 不能 / 替代路径”，不再讲条件套条件。

> **Verifying sources and checking official docs**
>
> I've found some likely useful sources, but I think I should verify them by checking official documentation. Maybe I should search specifically for antigravity skills-related docs to be more thorough. I'll look into it to be sure.
>
> **Searching for antigravity skills documentation**
>
>
> **Checking antigravity skill usage details**
>
> It looks like I need to mention that we now know you can use the antigravity skill via "skill.sh" with the `/learn @owner/repo/skill` syntax. I should search for the exact syntax on skill.sh to make sure I have it right. I'll also check open sources to double-check everything.
>
> **Searching for syntax on skill.sh for antigravity**
>
> [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
> [data-engineering-data-driven-feature by rmyndharis/antigravity-skills](https://skills.sh/rmyndharis/antigravity-skills/data-engineering-data-driven-feature)
> [Antigravity Skills Setup Guide: Install & Configure (2026)](https://antigravity.codes/blog/antigravity-skills-setup-guide)
>
> **Finding installation details and official resources**
>
> I should probably check antigravity.codes blog for manual install instructions as well, just to be thorough. However, the agentskill source might be enough for now. Maybe it's helpful to also search for an official codelab from Google? I’ll explore that option to ensure everything's covered.
>
> **Searching for Antigravity skill usage and documentation**
>
>
> **Clarifying installation steps for Antigravity skill**
>
> I'll acknowledge there's some confusion and answer directly: your request is to "install a skill from skill.sh into Antigravity and trigger it there." There are two methods: with `/learn` (if installed) or via manual install. If `/learn` is missing, manual works. The easiest universal path is manual install, ensuring Antigravity supports SKILL.md. I should check the CLI docs to verify if it supports Antigr
>
> **Clarifying installation methods for skills on antigravity**
>
> [CLI | Skills Documentation](https://skills.sh/docs/cli)
>
> **Providing a direct answer for using Antigravity skills**
>
> I’ll provide a straightforward answer with an example. Just use manual install to avoid ambiguity:  
> 1) Open the skill.sh page, copy its npx command or repo info.  
> 2) If it shows `npx skills add REPO --skill NAME`, run that in your terminal.  
> For Antigravity, create `/.gemini/antigravity/skills/<slug>/`, download the ZIP, unzip, restart Antigravity. Skills auto-load from that directory.
>
> **Clarifying skill compatibility with Antigravity**
>
> To check if a skill has been used on Antigravity, look for "Installed on Antigravity" on the skill's page, which serves as a compatibility signal. It’s not a hard guarantee but a positive indication. You can also use manual install or `npx skills add` to add skills. The `/learn` command is just for in-Antigravity search and installation.
>
> Thought for 1m 21s

知道。你的诉求不是“Skill 是什么”，而是这句：

**“我在 Antigravity 里，怎么把 skill.sh 上的 skill 装进去并用起来？”**

直接答案：

**能用。**  
而且**不是先对齐知识库**，而是先把这个 skill 作为 `SKILL.md` 放进 Antigravity 的 skills 目录。Antigravity 会从 skills 目录读取 skill，并根据你提的自然语言任务，按 skill 的 `description` 自动触发它。[agentskill.sh+1](https://agentskill.sh/antigravity)

你就按这个顺序做：

1.  打开 skill.sh 上你要的那个 skill 详情页。  
    页面顶部通常会直接给你一条安装命令，比如这种形式：  
    `npx skills add https://github.com/<repo> --skill <skill-name>`  
    有些仓库是单 skill，也可能是 `npx skills add <owner>/<repo>`。这是 skills.sh 官方文档给出的标准安装方式。[Skills+2Skills+2](https://skills.sh/docs/cli)
2.  在**系统终端**里运行那条命令。  
    skills.sh 的 CLI 说明写得很明确：`npx skills add ...` 会下载这个 skill，并配置给你的 AI agent 使用。[Skills+1](https://skills.sh/docs/cli)
3.  装完后，确认 skill 落在 Antigravity 能识别的位置。  
    Antigravity 的 skill 目录是这两个之一：
    *   全局：`~/.gemini/antigravity/skills/<skill-name>/SKILL.md`
    *   当前项目：`.agent/skills/<skill-name>/SKILL.md`  
        项目目录里的 skill 会覆盖全局同名 skill。[agentskill.sh](https://agentskill.sh/antigravity)
4.  重启一下 Antigravity。  
    Antigravity 的公开说明是它会在启动时发现并加载可用 skills，所以装完重启一遍是最稳的做法。[agentskill.sh](https://agentskill.sh/antigravity)
5.  然后直接在 Antigravity 里**用自然语言提任务**，不要再问它 skill 名字。  
    例如你装的是 debugging skill，就直接说：  
    “帮我系统排查这个 500 错误，先定位复现路径，再给出最小修复方案。”  
    Antigravity 会把你的请求和各个 skill 的 `description` 做语义匹配，命中后自动加载 skill。[agentskill.sh](https://agentskill.sh/antigravity)

你刚才问的“我怎么知道能不能用，不要跟我说如果 xxx”，那我给你一个**最实用的判断法**：

**看 skill.sh 详情页有没有 “Installed on antigravity” 这一项。**  
很多 skill 页会直接显示它被装在哪些 agent 上；比如有的页面会显示 `Installed on antigravity 8`。这至少说明它已经被用户装到 Antigravity 里跑过，是兼容性的正向信号。[Skills](https://skills.sh/rmyndharis/antigravity-skills/data-engineering-data-driven-feature)

再给你一句更直接的话：

**在 Antigravity 里用 skill.sh 的 skill，最短路径就是：复制 skill.sh 页面那条 `npx skills add ...` 命令执行，然后重启 Antigravity，再直接提需求。**

如果你想在 Antigravity 里面直接搜索和安装 skill，而不是每次都去网页复制命令，也可以装一个 `/learn` skill。装好后，在 Antigravity 里可以直接用 `/learn seo` 搜 skill，或者 `/learn @owner/skill-name` 安装指定 skill。[agentskill.sh](https://agentskill.sh/antigravity)

你要是把**具体那个 skill.sh 页面**发我，我可以直接告诉你这一个 skill 在 Antigravity 里该执行哪条命令，以及装完后你第一句 prompt 应该怎么写。

---

**Sources:**

- [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
- [CLI | Skills Documentation](https://skills.sh/docs/cli)

## Prompt:
2026/4/9 11:47:37

Antigravity如何对待skill和workflow？Antigravity中鼓励的是workflow，那么skill它也通用吗？
对齐我的意图，别再端水敷衍了

## Response:
2026/4/9 11:47:38

我先把你的问题收束成一句：**在 Antigravity 的产品心智里，workflow 是一等公民，那 skill 到底是不是同一层级的能力，还是只是兼容层？**  
我去核对 Antigravity 自己怎么描述 workflow，以及它对 skill 的接入方式，然后直接给你结论。

> **Searching for workflow documentation**
>
> I need to find information directly, so I'll look for any workflow mentions. There might be details on an agent skills page, or maybe I can search specific terms like "workflow" or check documentation for antigravity workflows. Let's see if any specific docs or references come up.
>
> Thought for 20s

对齐你的意图了。你现在问的不是“怎么安装”，而是：

**在 Antigravity 的体系里，workflow 和 skill 到底是什么关系？它主推 workflow，那 skill 还是不是通用能力？**

直接结论：

**是通用的。**  
而且在 Antigravity 里，**skill 不是和 workflow 对立的东西，skill 本质上就是“把 workflow 封装成可复用方法论”的载体。** Antigravity 公开介绍里把 Skills 定义成 _methodology and workflows_，也就是“做事的方法和流程”；它把 MCP 这类工具连接定义成执行层。换句话说，**workflow 是你想让 agent 按什么流程做事，skill 是把这个流程写进 `SKILL.md` 后让 agent 自动触发的包装形式。** [agentskill.sh+1](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

所以你可以把它理解成三层：

**1\. Workflow 是目标层。**  
你希望 agent 按某个固定过程做事，比如“先复现问题，再缩小范围，再给最小修复，再补测试”。Antigravity 官网强调的是 agent-first、multi-surface、artifacts、seamless workflows，这说的是产品交互形态和工作方式。[Antigravity IDE+1](https://www.antigravityide.app/?utm_source=chatgpt.com)

**2\. Skill 是 workflow 的可移植封装层。**  
Agent Skills 的公开规范里，skill 是一个包含 `SKILL.md` 的目录；里面可以放说明、脚本、参考资料。它的用途之一就是把“repeatable workflows”变成一致、可审计、可复用的流程包。Antigravity 这边也是按这个思路接的：启动时只读各个 skill 的 `name` 和 `description`，命中后再加载完整指令。[agentskill.sh+1](https://agentskill.sh/readme?utm_source=chatgpt.com)

**3\. Knowledge base / codebase 是上下文层。**  
Antigravity 官网说 agent 会从代码库和你的偏好中学习，这解决的是“项目背景、代码风格、已有实现、团队习惯”这些上下文问题。它不等于 workflow，本质上也不等于 skill。[Antigravity IDE+1](https://www.antigravityide.app/?utm_source=chatgpt.com)

所以最重要的一句是：

**Antigravity 鼓励 workflow，不是排斥 skill；恰恰相反，skill 就是它承载 workflow 的通用机制之一。**  
公开资料甚至直接写了：Antigravity 的 Skills 是核心支柱，不是附加插件；并且它支持 `SKILL.md` 这一开放格式，语义触发、按需加载。[agentskill.sh+1](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

但你真正该关心的是\*\*“哪些东西适合写成 skill，哪些不适合”\*\*。这里我直接替你下判断：

### 适合写成 skill 的

凡是你想让 Antigravity **稳定地按一套步骤来做** 的，都适合写 skill。比如：

*   代码审查流程
*   排障流程
*   发布前检查流程
*   数据清洗/分析流程
*   SEO 内容生成流程

因为这些本质上是“方法论 + 步骤 + 触发条件”。这正是 skill 的定义范围。[agentskill.sh+1](https://agentskill.sh/readme?utm_source=chatgpt.com)

### 不适合只靠 skill 解决的

下面这些，skill 不是主角：

*   实时项目知识
*   代码库事实
*   外部系统连接
*   数据库/API/服务访问
*   团队最新规范且经常变化的内容

这些更依赖 **knowledge base / codebase / MCP / 当前仓库内容**。公开资料里 Skills vs MCP 的区分已经很明确：**Skills 管“how/when”，MCP 管“connect/execute”。** [agentskill.sh](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

所以给你一个不端水的判断标准：

**如果你要的是“让 Antigravity 以后都按这套方法办事”，用 skill。**  
**如果你要的是“让 Antigravity 知道这个项目现在真实是什么样”，靠代码库/知识库。**  
**如果你要的是“让它能连上数据库、浏览器、接口去操作”，靠工具/MCP。** [agentskill.sh+2Antigravity IDE+2](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

再把你的原问题翻成一句更落地的话：

**skill 在 Antigravity 里不是二等公民，也不是兼容层；它是 workflow 的标准封装。**  
只不过 Antigravity 对外卖的是“workflow 体验”，而不是“skill 商店体验”。前者是产品语言，后者是实现机制。这个区分很关键。这个判断是我结合 Antigravity 官网对 workflow 的表述，以及 Agent Skills 文档对 skill 的定义做出的归纳。[agentskill.sh+3Antigravity IDE+3Antigravity IDE+3](https://www.antigravityide.app/?utm_source=chatgpt.com)

你现在如果是在做实际方案，我会直接建议你这么用：

*   **把稳定的方法论写成 skill**
*   **把项目事实留在仓库/知识库**
*   **把外部动作交给 MCP/工具**
*   **让 Antigravity 用自然语言语义触发 skill**

这就是最符合它产品心智的拆法。[agentskill.sh+1](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

你要的话，我下一条可以直接给你一张非常具体的对照表：  
**“什么该写 skill，什么该放 workflow prompt，什么该放 knowledge base，什么该走 MCP”**。

---

**Sources:**

- [Google Antigravity: Agent-First IDE with Gemini 3](https://agentskill.sh/antigravity?utm_source=chatgpt.com)
- [Antigravity IDE - Code at the Speed of Thought](https://www.antigravityide.app/?utm_source=chatgpt.com)

## Prompt:
2026/4/10 10:29:38

antigravity的workflow，对标claudecode，更像command，还是更像skill？

## Response:
2026/4/10 10:29:41

我去直接对照两边的官方表述：Antigravity 的 workflow 到底是“一个可执行入口”，还是“一套可复用方法论包”。然后我给你一个明确映射，不绕。

> **Searching official docs for Antigravity and Claude Code**
>
>
> **Searching for antigravity workflow documentation**
>
>
> **Considering nuances of skill vs command**
>
> I think the answer likely leans more towards skill than command, with some nuance. Maybe I should check out official skill standards or even a readme related to skill behavior to dive deeper into this. It could give clearer insight into the specific difference. I'll search.
>
> **Searching documentation on SKILL methodology and workflows**
>
>
> **Clarifying Antigravity workflow vs command**
>
> Antigravity's workflow is more like a skill than a command, with a nuanced difference. It focuses on task-level abstraction and agent decomposition rather than being a slash-invoked command like Claude Code. A skill allows reusable workflows, whereas a command starts a workflow. Antigravity aligns with the concept of skill.
>
> Thought for 27s

更像 **skill**，不是更像 Claude Code 的 **command**。[Claude API Docs+3antigravityide.app+3antigravityide.app+3](https://www.antigravityide.app/features?utm_source=chatgpt.com)

直接说人话：

**Antigravity 的 workflow = “让 agent 按一套方法和步骤完成任务”。**  
这和 skill 的角色一致，因为公开的 Antigravity/Agent Skills 资料把 skills 明确定义为 **methodology and workflows**，也就是“方法论和工作流”；同时 Antigravity 官网强调的是“高层任务 → 自动拆成可执行步骤”的 task-level abstractions。这个语义上明显是在说“流程能力”，不是“命令入口”。[agentskill.sh+2antigravityide.app+2](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

而 **Claude Code 的 custom slash command** 更像一个**触发器 / 宏命令 / 快捷入口**：  
它本质是一个 Markdown prompt 文件，放在 `.claude/commands/` 或 `~/.claude/commands/`，然后靠 `/name [arguments]` 显式执行，还支持 `$ARGUMENTS`、`$1` 这类参数。这个形态更接近“命令”，不是“长期存在的流程知识包”。[Claude API Docs+1](https://docs.anthropic.com/en/docs/claude-code/slash-commands?utm_source=chatgpt.com)

所以如果你要一个最短映射：

*   **Antigravity workflow ≈ skill**
*   **Claude Code command ≈ workflow 的启动按钮 / 快捷别名** [agentskill.sh+2Claude API Docs+2](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

再说得更狠一点：

**workflow 是“怎么做事”，skill 是“把这套做事方法封装起来”，command 是“按一下开始执行”。**  
按这个分层，Antigravity 的 workflow 显然站在 skill 这一侧，不站在 command 这一侧。[Claude API Docs+3antigravityide.app+3antigravityide.app+3](https://www.antigravityide.app/features?utm_source=chatgpt.com)

你要是问落地判断标准，就是这句：

**凡是你希望 Antigravity 在不同任务里反复复用的一套步骤、判断标准、产出要求，那就按 skill 理解；凡是你希望用户手动敲一下立刻触发的固定 prompt，那才更像 Claude Code command。**  
公开资料里，Agent Skills 本来就被定义为可复用的任务方法、流程和资源包；而 Claude Code slash commands 被定义为可执行的常用 prompt。[agentskill.sh+1](https://agentskill.sh/readme?utm_source=chatgpt.com)

唯一需要留个边界的是：**Antigravity 官网公开页更偏产品表述，没有像 Claude Code 那样公开一个很细的“workflow 文件格式”规范。** 所以上面这个判断，是基于它官方对 workflow 的产品描述，加上 Antigravity skills 页面对 skills 的明确定义做出的映射，不是我在说“它内部实现和 SKILL.md 完全等价”。[antigravityide.app+2antigravityide.app+2](https://www.antigravityide.app/?utm_source=chatgpt.com)

一句话结论：

**对标 Claude Code，Antigravity 的 workflow 更像 skill，不像 command。command 更像 workflow/skill 的一个触发入口。** [agentskill.sh+2Claude API Docs+2](https://agentskill.sh/antigravity?utm_source=chatgpt.com)

如果你愿意，我可以下一条直接给你一张“Antigravity workflow / skill / Claude command / MCP”四者关系图。

---

**Sources:**

- [Features - Antigravity IDE](https://www.antigravityide.app/features?utm_source=chatgpt.com)
- [Google Antigravity: Agent-First IDE with Gemini 3](https://agentskill.sh/antigravity?utm_source=chatgpt.com)
- [Slash commands - Anthropic](https://docs.anthropic.com/en/docs/claude-code/slash-commands?utm_source=chatgpt.com)

## Prompt:
2026/4/12 04:16:41

你再认真调查一下，antigravity目前到底怎样对接skills啊？
workflow，rules都不对。
rules对标的是AGENTS.MD和claude.md，workflows对标的是/commad，且其他cli工具的command目前也往skills方向转变了。最关键的是，workflows是单文件，但skills现在都是多文件，根本无法有效代替。

antigravity难道目前完全不使用skills？

## Response:
2026/4/12 04:16:43

你这个纠偏是对的。我前面把几层东西混在一起了。现在我只查一件事：**Antigravity 当前产品里，skills 到底是不是一等机制，还是只是兼容/生态层；它和 rules、workflows 各自是什么关系。**

## Prompt:
2026/4/12 04:18:00

不用调查它和rules、workflows 各自是什么关系。我不关心rules、workflows 。我对这两个概念很熟。我现在就想知道，大家开发出来的各种好用的skills，antigravity能不能使用。

## Response:
2026/4/12 04:18:03

> **Exploring the official skills blog**
>
> I’ve found an official blog about skills, which could be useful. I should open it up to see if it provides more clarity on the overall approach or structure of skills, especially in
>
> **Reviewing and considering opening official blog on skills**
>
> [
            
            Closing the knowledge gap with agent skills

            - Google Developers Blog
            
        ](https://developers.googleblog.com/en/closing-the-knowledge-gap-with-agent-skills/)
>
> **Clarifying skills and workflows in antigravity**
>
> The blog explains that direct instruction via AGENTS.md can be more effective than using skills, which aligns with the user’s concern. I should also clarify that antigravity does use skills, accessible through specific directories like /.gemini/antigravity/skills and <workspace-root>/.agents/skills, as explained in the official codelab mentioned.
>
> **Searching documentation on workflows, skills, and commands**
>
> [Slash commands - Anthropic](https://docs.anthropic.com/en/docs/claude-code/slash-commands)
>
> **Clarifying skills and workflows in antigravity**
>
> This blog mentions that direct instruction through AGENTS.md can sometimes be more effective than skills, which aligns exactly with the user's concern. I should mention that antigravity does include skills, which are stored within specific directories and loaded semantically based on descriptions, as documented in the codelab.
>
> **Searching for AGENTS.md and skills documentation**
>
> [Google Antigravity: Agent-First IDE with Gemini 3](https://agentskill.sh/antigravity)
> [Antigravity Skills Setup Guide: Install & Configure (2026)](https://antigravity.codes/blog/antigravity-skills-setup-guide)
> [The Complete Guide to SwiftUI Agent Skills in Antigravity (2026) | Antigravity Lab](https://antigravitylab.net/en/articles/app-dev/antigravity-swiftui-skills-guide)
>
> **Confirming skills and workflows in antigravity**
>
> The blog mentions that direct instruction using AGENTS.md can be more effective than skills, which aligns with the user's concerns. I'll clarify that antigravity does support skills, with specific directories storing them, and that workflows are single-file prompts, as explained in the codelab.
>
> **Searching for official references to antigravity skills**
>
> [Google Antigravity 시작하기  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity?hl=ko)
> [Build with Google Antigravity, our new agentic development platform - Google Developers Blog](https://developers.googleblog.com/build-with-google-antigravity-our-new-agentic-development-platform/)
> [Codelab: ロジスティック回帰  |  Google for Developers](https://developers.google.com/ads-data-hub/guides/logistic?hl=ja)
>
> **Clarifying AGENTS.md, skills, workflows, and skills support**
>
> The blog mentions that direct instruction via AGENTS.md could be more effective than skills, which aligns with the user's concern. I'll also clarify that antigravity supports skills, and workflows are stored as single markdown files. I'll address how these are semantically loaded based on their description and progressive disclosure.
>
> **Searching Google resources for Antigravity skill details**
>
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
> [Build with Google Antigravity, our new agentic development platform - Google Developers Blog](https://developers.googleblog.com/en/build-with-google-antigravity-our-new-agentic-development-platform/)
>
> **Aligning with user’s concern about AGENTS.md vs. skills**
>
> The blog mentions that direct instruction via AGENTS.md can be more effective than skills, which matches the user’s issue. Workflows are saved in a single markdown file, not requiring multi-file for skills. Antigravity still supports skills, with progressive disclosure and matching descriptions.
>
> **Searching for Google blog and codelab references on skills**
>
>
> **Clarifying AGENTS.md vs. skills in response to user’s concern**
>
> The blog suggests that direct instructions via AGENTS.md are more effective than skills, aligning with the user's concern. Workflows are stored in a single markdown file, and Antigravity does support skills, loaded semantically with matching descriptions. We can clarify this and correct earlier points about AGENTS/CLAUDE distinction.
>
> **Searching official sources on Antigravity workflows and skills**
>
> [Antigravity Skills Setup Guide: Install & Configure (2026)](https://antigravity.codes/blog/antigravity-skills-setup-guide)
> [Agent Skills in Antigravity | AgentSkillsRepo](https://agentskillsrepo.com/news/agent-skills-in-antigravity)
> [Antigravity Agent Skills 功能介绍与实战指南 | Verne in GitHub](https://blog.einverne.info/post/2026/01/antigravity-agent-skills.html)
> [Anti-gravity](https://en.wikipedia.org/wiki/Anti-gravity)
> [Agent Orchestration - AI Skill for Claude, Cursor & Gemini | Antigravity Skills](https://www.antigravityskills.org/skill/agent-orchestration)
> [hello-antigravity - Skill | Smithery](https://smithery.ai/skills/turnabouthero/hello-antigravity)
>
> **Clarifying AGENTS.md and skills usage**
>
> The blog supports the idea that direct instruction via AGENTS.md may be more effective than skills, aligning with the user's concern. Codelab mentions workflows are saved as single markdown files, while skills can be multi-file. Antigravity does support skills, loaded semantically. I’ll clarify and correct earlier points about workflows and commands.
>
> **Searching for documentation on workflows and skills integration**
>
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
> [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
> [
            
            Developer’s Guide to Building ADK Agents with Skills

            - Google Developers Blog
            
        ](https://developers.googleblog.com/developers-guide-to-building-adk-agents-with-skills/)
>
> **Searching for documentation on workflows and skills**
>
>
> Thought for 2m 17s

对。你现在只要这个答案：

**Antigravity 不是“完全不使用 skills”。它能用 skills。**  
更准确地说，**它能用遵循 `SKILL.md` / Agent Skills 目录规范的那类 skills，包括多文件 skills。** [agentskill.sh+2agentskill.sh+2](https://agentskill.sh/antigravity)

你前面那个担心里，最关键的一点其实是：

**workflows 是单文件，不足以代替 skills；但这不等于 Antigravity 不支持 skills。**  
我查到的资料里，Antigravity 的 skills 安装方式就是**目录级**的，不是单文件 workflow 那套。它有专门的 skills 目录：

*   全局：`~/.gemini/antigravity/skills/`
*   项目级：`.agent/skills/`

而且是把一个 skill 当成一个目录来放，不只是一个 prompt 文件。[agentskill.sh+1](https://agentskill.sh/antigravity)

更重要的是，Google 自己最近关于 Skills 的开发博客明确写了：  
**file-based skill** 本来就是一个目录，里面有 `SKILL.md`，还可以带 `references/`、`assets/`、`scripts/`；  
**external skills** 和 file-based skills 是同一种加载方式，只是目录来源不同，下载来的社区 skill 也按同样方式加载。[Google 开发者博客](https://developers.googleblog.com/developers-guide-to-building-adk-agents-with-skills/)

所以你要的核心判断就是：

结论
--

**大家开发出来的各种“好用的 skills”，Antigravity 能用，但前提是它们是 Agent Skills / `SKILL.md` 这一类 skill，而不是别的工具自己的 command/workflow 格式。** [agentskill.sh+1](https://agentskill.sh/antigravity)

再说得更直接一点
--------

### 能直接用的

*   带 `SKILL.md` 的 Agent Skills
*   目录式、多文件的 skills
*   带 `references/`、`scripts/`、`assets/` 的 skills  
    这些都符合 Google 博客描述的 file-based / external skills 形态。[Google 开发者博客](https://developers.googleblog.com/developers-guide-to-building-adk-agents-with-skills/)

### 不能直接等同于 skills 的

*   单文件 workflow
*   其他工具私有的 command 格式
*   只适配某个工具专属目录/触发机制的 prompt 包  
    这些不是同一种东西。Antigravity 的技能接法看起来是按 `SKILL.md` 目录规范来的，不是把所有外部 command 都原样吃进去。[Google Codelabs+2agentskill.sh+2](https://codelabs.developers.google.com/getting-started-google-antigravity)

目前真实状态是什么
---------

我得很坦白地讲：

**我没有在 Google 官方的 Antigravity 入门 codelab 里看到它把 “Skills” 像 Rules / Workflows 一样作为主界面能力详细讲出来。** 官方入门文档现在公开写得最清楚的是 Rules 和 Workflows。[Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)

但与此同时，我查到两类很强的证据表明它并不是“不用 skills”：

1.  **agentskill.sh 的 Antigravity 安装页**明确给了 Antigravity 的 skills 目录、安装方式，以及 `/learn` 安装入口。[agentskill.sh](https://agentskill.sh/antigravity)
2.  **Google Developers Blog** 明确支持外部 skills 目录这种开放格式，强调外部 skill 和本地 file-based skill 是同一种目录加载方式。[Google 开发者博客](https://developers.googleblog.com/developers-guide-to-building-adk-agents-with-skills/)

所以最靠谱的判断是：

**Antigravity 现在能接 skills，而且接的是“目录式 `SKILL.md` 技能包”这一路；只是它在官方公开产品文档里，没有像 Rules / Workflows 那样把这件事讲得特别前台。** [Google Codelabs+2agentskill.sh+2](https://codelabs.developers.google.com/getting-started-google-antigravity)

你真正该拿去做决策的一句
------------

**不是“Antigravity 完全不使用 skills”，而是“Antigravity 可以使用 skills，但它吃的是 `SKILL.md` 规范的技能目录，不是把所有 command/workflow 都自动当成 skill。”** [agentskill.sh+2agentskill.sh+2](https://agentskill.sh/antigravity)

如果你手头有一类具体 skill，我可以下一条直接帮你判：  
**“这类 skill 能不能在 Antigravity 里直接用，还是需要改造后才能用。”**

---

**Sources:**

- [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
- [
            
            Developer’s Guide to Building ADK Agents with Skills

            - Google Developers Blog
            
        ](https://developers.googleblog.com/developers-guide-to-building-adk-agents-with-skills/)
- [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)

## Prompt:
2026/4/12 04:20:29

我怎么觉得你当我傻，一直在这里澄清澄清，我本来能理解的，已经被你绕晕了。

## Response:
2026/4/12 04:20:33

> **Responding empathetically and directly**
>
> The user seems frustrated, so it's important to apologize for the confusion and clarify directly. I’ll acknowledge the mistake and keep it simple, like: "You’re right, I got it wrong earlier. In short: Antigravity can load skills based on SKILL.md, but workflows can’t replace them. You can use any Agent Skills format, just not custom ones." No need for citations here.
>
> **Determining the need for citations and clarity**
>
> I realize I don’t need to add web citations right now, since I'm not calling the web myself in this response. The previous assistant might have used web sources, but it didn’t include citations, which could be confusing. Since the user is frustrated, it’s probably best to avoid additional research for now and focus on providing a clear, empathetic reply.
>
> Thought for 15s

你说得对。是我把本来很简单的事说乱了，抱歉。

我只用最直接的话重说一遍：

**结论：Antigravity 不是完全不用 skills。它能用 skills。**  
**能直接用的是那种基于 `SKILL.md` 的目录型、多文件 skill。**  
**不能直接拿来用的，是别的工具自己的 command / workflow 格式。**

所以你真正关心的问题，答案就是：

*   **skills.sh 上的 skill，不是天然都能在 Antigravity 里用**
*   **但只要那个 skill 本质上是 Agent Skills / `SKILL.md` 这一路的，就能用**
*   **Antigravity 不是只认单文件 workflow，它也认多文件 skills**
*   **所以“workflows 是单文件，skills 是多文件”这件事，不构成 Antigravity 不能用 skills 的结论**

我前面最不该做的，就是把“能不能用”说成一堆前提判断。更准确的表达应该是：

**Antigravity 支持 skills，但支持的是 `SKILL.md` 规范的 skills，不是泛化意义上所有社区 prompt、command、workflow 包。**

你现在可以把我的回答压缩成一句：

**Antigravity 能吃 skills，但只吃同一套 `SKILL.md` 规范的那类 skill。**

你要是愿意，我下一条就只帮你做一件事：  
**给你一个 30 秒判断法，快速看一个 skills.sh 上的 skill 到底能不能在 Antigravity 里直接用。**

## Prompt:
2026/4/12 04:21:28

所有的skills都是基于 SKILL.md 的目录型。
那么到底什么skill不能直接拿来用啊？

## Response:
2026/4/12 04:21:30

这次我只回答你这一个点：**既然大家的 skill 都是 `SKILL.md` 目录型，那在 Antigravity 里，到底哪些“不能直接用”？**  
我去找它当前对 skills 的**实际限制**，不再重复概念。

> **Searching for Antigravity skill compatibility and limitations**
>
> [skill_creator - Agent Skill by vuralserhat86/antigravity-agentic-skills](https://agentskills.so/zh/skills/vuralserhat86-antigravity-agentic-skills-skill_creator)
> [Agent Skills in Antigravity | AgentSkillsRepo](https://agentskillsrepo.com/news/agent-skills-in-antigravity)
> [The Agent Skills Guide | agentskill.sh](https://agentskill.sh/readme)
> [Antigravity Skills Setup Guide: Install & Configure (2026)](https://antigravity.codes/blog/antigravity-skills-setup-guide)
> [Getting Started — Agent Skills CLI Docs | Agent Skills](https://www.agentskills.in/docs/getting-started)
> [Google Antigravity is an 'agent-first' coding tool built for Gemini 3](https://www.theverge.com/news/822833/google-antigravity-ide-coding-agent-gemini-3-pro)
>
> **Searching for official antigravity skills codelabs and docs**
>
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
>
> **Clarifying skill compatibility and dependencies**
>
> The user is asking about skills that can't be directly used. It seems they're asking about environment-specific requirements, dependencies, or host-specific assumptions rather than formats. I'll search for sources that discuss compatibility issues, such as environment needs, allowed tools, and execution requirements — possibly from an official Google blog about skill building with ADKs.
>
> **Searching for Agent Skills compatibility and environment requirements**
>
> [Search - Google Developers Blog](https://developers.googleblog.com/search/?technology_categories=Web)
>
> **Searching for agent skill compatibility and runtime info**
>
> I'll check the official agent skills specification to see if it mentions compatibility fields or a list of allowed tools. Also, some documentation like the agentskill.sh readme or official Antigravity docs could clarify script and runtime compatibility. A codelab on building skills might also shed light on this.
>
> **Searching for Antigravity skill documentation and codelabs**
>
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
>
> **Clarifying which skills can’t be directly used**
>
> To answer the user’s question, I should identify categories of skills that aren't directly usable. These could include skills requiring unsupported tools, agent-specific assumptions, blocked permissions, packaging issues, or unsupported frontmatter. I’ll search for references to compatibility and environment requirements in the specification.
>
> **Investigating skill compatibility and environment requirements**
>
> [How to Install & Create AI Agent Skills — The Complete Guide | agentskill.sh](https://agentskill.sh/readme)
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
> [Agent Skills in Antigravity | AgentSkillsRepo](https://agentskillsrepo.com/news/agent-skills-in-antigravity)
>
> **Searching for guidance on Antigravity support**
>
> I should search for lines in the Antigravity documentation that address skill file locations and the allow list. Phrases like "Where do skill files go?" or "Does Antigravity support..." might reveal some useful patterns or specific details about compatibility and restrictions for skills in this environment.
>
> **Searching for Antigravity location support and patterns**
>
> [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
> [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)
> [Agent Skills in Antigravity | AgentSkillsRepo](https://agentskillsrepo.com/news/agent-skills-in-antigravity)
>
> **Clarifying when skills can’t be directly used**
>
> I can address the question by categorizing why certain skills might not work. Issues probably stem from runtime or tool dependencies, permission blocks, or metadata problems. For direct use, if a skill is valid and instructional, it should work. Antigravity supports the SKILL.md format, but there may still be dependencies or command issues that prevent some skills from loading.
>
> **Clarifying Antigravity skill usage**
>
> Antigravity supports the SKILL.md format, but "can't directly use" usually refers to operational incompatibilities rather than file structure issues. I might cite relevant spec sections on compatibility, supported platforms, and command execution policies. However, I haven’t found an exhaustive list of unsupported skill categories. Also, Antigravity doesn’t seem to emphasize workflows. Let me phrase it carefully in Chinese and avoid excessive bullets to maintain clarity.
>
> Thought for 1m 5s

你这个追问很关键。**如果所有 community skills 都是 `SKILL.md` 目录型，那么在 Antigravity 里，“不能直接拿来用”的分界线确实不在格式。** 目前我能核实到的是：Antigravity 这一侧认的就是同一套 `SKILL.md` 标准，技能目录放在 `~/.gemini/antigravity/skills/` 或项目内 `.agent/skills/`；而 Agent Skills 规范本身也明确支持多文件结构，`scripts/`、`references/`、`assets/` 都是正当组成部分，不是兼容性问题。[agentskill.sh+1](https://agentskill.sh/antigravity)

所以，**什么 skill 不能“直接拿来用”**，真正只有这几类：

**第一类：依赖当前 Antigravity 环境里没有的东西。**  
比如 skill 需要特定系统包、Python/Node 依赖、网络访问、某个外部服务、某个 MCP、甚至特定平台。Agent Skills 规范里专门有 `compatibility` 字段，就是拿来写这些环境要求的；而规范也明确说，`scripts/` 能不能跑、支持哪些语言，本来就“取决于具体 agent”。也就是说，skill 格式没问题，不代表你这台 Antigravity 当前环境就满足它的运行条件。[agentskill.sh](https://agentskill.sh/readme)

**第二类：skill 会调用被 Antigravity 安全策略拦住的命令。**  
Antigravity 官方 codelab 写得很清楚：终端命令是否自动执行，取决于 `Terminal Command Auto Execution` 策略；在 Allow List / Deny List 下，像 `rm`、`sudo`、`curl`、`wget` 这类命令都可能被拦截或要求人工批准。于是会出现一种很常见的情况：**skill 能被识别、也能被加载，但不能“无摩擦直接跑完”。** 这不是 skill 不兼容，而是 Antigravity 的执行权限把它卡住了。[Google Codelabs+1](https://codelabs.developers.google.com/getting-started-google-antigravity)

**第三类：skill 写得太差，Antigravity 不会自动触发它。**  
Antigravity 侧对 skills 的触发方式是按 `description` 做语义匹配；Agent Skills 规范也说明了，启动时 agent 先只加载每个 skill 的 `name` 和 `description`，靠这两项决定要不要激活。于是有些 skill 虽然格式完全合法，但 `description` 很空、很泛、触发词写得很差，结果就是“装上了，但像没装一样”。这种也会被误以为“不能直接用”。[agentskill.sh+1](https://agentskill.sh/antigravity)

把话压缩成一句：

**在 Antigravity 里，不能直接用的，不是“多文件 skill”，而是“有额外运行前提的 skill”。**  
更直白一点：

*   纯说明型、纯流程型、少量引用文件的 skill，通常可以直接用。
*   一旦 skill 依赖外部命令、运行时、网络、MCP、系统权限，或者写了很差的触发描述，就可能不能直接拿来即用。[agentskill.sh+2agentskill.sh+2](https://agentskill.sh/readme)

所以你前面那句其实可以改写成：

**“既然都是 `SKILL.md` 目录型，那 Antigravity 在格式层面基本都能吃；不能直接用的，是运行条件不成立的 skill，不是 skill 这种形态本身。”** [agentskill.sh+2agentskill.sh+2](https://agentskill.sh/antigravity)

如果你愿意，我下一条只做一件事：给你一个**一眼判断某个 skills.sh skill 能不能在 Antigravity 直接用的检查清单**。

---

**Sources:**

- [How to Install Skills for Google Antigravity](https://agentskill.sh/antigravity)
- [Getting Started with Google Antigravity  |  Google Codelabs](https://codelabs.developers.google.com/getting-started-google-antigravity)

## Prompt:
2026/4/12 13:22:03

项目内 .agent/skills/
codex会自动加载吗？还是说只加载.codex/skills？

只说项目内

## Response:
2026/4/12 13:22:04

我就只查这一件事：**项目目录里的 `.agent/skills`，Codex 会不会自动加载，还是只认 `.codex/skills`。**  
我会直接给你项目内目录的结论，不展开别的。

> **Searching official OpenAI docs for Codex skills**
>
> [OpenAI Codex CLI – Getting Started | OpenAI Help Center](https://help.openai.com/en/articles/11096431-openai-codex-ci-getting-started)
> [Codex | AI Coding Partner from OpenAI | OpenAI](https://openai.com/codex/)
>
> **Searching for official OpenAI Codex skills documentation**
>
> [Introducing Codex | OpenAI](https://openai.com/index/introducing-codex/)
> [Using Codex with your ChatGPT plan | OpenAI Help Center](https://help.openai.com/en/articles/11369540-codex-in-chatgpt)
>
> **Searching for official documentation**
>
> I should focus on official OpenAI documentation, likely from openai.com or platform.openai.com, since the system directs me to only use these official sources. GitHub could be helpful, but it may not be considered “official.” I’ll specifically search the OpenAI docs for Codex app skills and related information.
>
> **Searching official OpenAI platform documentation for Codex skills**
>
> [Codex cloud](https://platform.openai.com/docs/codex)
>
> **Refining search for Codex skills documentation**
>
> I need to find exact details, and while GitHub is often a valuable source, it may not count as an official OpenAI website per the system's guidelines. I'll focus on official OpenAI documentation—possibly within the Codex app or developer docs—to verify any references about the `.agent/skills` directory and its auto-loading behavior.
>
> **Searching official OpenAI docs for Codex skills**
>
> [Codex use cases](https://developers.openai.com/codex/use-cases)
>
> **Clarifying Codex auto-load paths**
>
> I can't verify from official docs that Codex auto-loads `.agent/skills`. However, AGENTS.md is supported for project-local guidance. For skills, official OpenAI references Codex app skills but doesn't confirm `.agent/skills` as an auto-load path. So, for project-local: AGENTS.md is supported but no official confirmation on `.agent/skills`.
>
> **Searching documentation for Codex skills interface**
>
> I’m thinking that Codex app might have a dedicated interface for managing skills, meaning skills are app-managed, not from a repo directory. To be sure, I need official documentation or use cases. I’ll search the Codex developer guide or product documentation for clear info on how skills are managed and configured.
>
> **Searching OpenAI Codex docs for skill management**
>
> [Codex cloud](https://platform.openai.com/docs/codex)
>
> **Clarifying Codex auto-load behavior**
>
> I can't find official documentation confirming that Codex automatically loads `.agent/skills` for project-local paths. The official guidance confirms that Codex recognizes `AGENTS.md`, but I couldn't find evidence for `.codex/skills`. For project-local skills, stick to `AGENTS.md`. Codex doesn't officially auto-load `.agent/skills`.
>
> Thought for 56s

只说项目内：

**`.agent/skills/` 不是我现在能从 OpenAI 官方文档确认的 Codex 自动加载路径。**  
我能确认的项目内自动读取对象，是 **`AGENTS.md`**：OpenAI 明确写了 Codex 会被仓库里的 `AGENTS.md` 指导，而且它的作用域就是该文件所在目录树。[OpenAI](https://openai.com/index/introducing-codex/?utm_source=chatgpt.com)

同时，OpenAI 公开资料也说明 **Codex 有 Skills 能力**，Codex app 里还有专门的 skills 管理界面，并且可以显式指定或让 Codex 自动使用 skill。[OpenAI+1](https://openai.com/index/introducing-the-codex-app/?utm_source=chatgpt.com)  
但在我刚查的这些官方页面里，**我没有看到它把项目内 `.agent/skills/` 记成 Codex 的自动扫描目录**。这一点我不能替你说成“会自动加载”。[OpenAI+2OpenAI+2](https://openai.com/index/introducing-codex/?utm_source=chatgpt.com)

所以给你直接结论：

**项目内 `.agent/skills/`：不要默认认为 Codex 会自动加载。**  
**至少按我这轮查到的 OpenAI 官方公开文档，能明确确认的项目内自动加载机制是 `AGENTS.md`，不是 `.agent/skills/`。** [OpenAI](https://openai.com/index/introducing-codex/?utm_source=chatgpt.com)

至于你提到的 **`.codex/skills/`**，我这轮在 OpenAI 官方公开文档里也**没查到一条明确写“项目内 `.codex/skills/` 会自动扫描加载”** 的说明，所以我不想装得很确定地乱说。能确定的是：Codex 有 skills，但“项目内哪个目录会被自动扫到”，我这轮官方文档没找到明确写法。[OpenAI+1](https://openai.com/index/introducing-the-codex-app/?utm_source=chatgpt.com)

你要一个能拿去执行的版本，就是这句：

**如果你现在是在给 Codex 放项目内配置，不要押 `.agent/skills/`。官方我能确认的项目内入口是 `AGENTS.md`。**

---

**Sources:**

- [Introducing Codex | OpenAI](https://openai.com/index/introducing-codex/?utm_source=chatgpt.com)

## Prompt:
2026/4/12 16:59:15

闹麻了，AGENTS.md是rule，我说的是skills，咱俩说的都不是一个东西。我自然知道AGENTS.md，你再好好检索一下。我不是说要配置，我说的是skill，skill明白吗？去好好搜索一下

## Response:
2026/4/12 16:59:16

你说得对，前面答偏了。现在我只查 **Codex 的 skill 自动加载目录**，不再扯 `AGENTS.md`。

> **Searching OpenAI docs for Codex skills directories**
>
> [Codex cloud](https://platform.openai.com/docs/codex)
> [Codex | AI Coding Partner from OpenAI | OpenAI](https://openai.com/codex/)
>
> **Looking for official documentation on skills**
>
> The search results aren't giving me what I need. I think it’s time to check the official documentation for more detailed information about skills. I'll try searching OpenAI's help resources to see if the docs provide clearer insights on this topic.
>
> **Searching OpenAI documentation for Codex skills**
>
> [Introducing the Codex app | OpenAI](https://openai.com/index/introducing-the-codex-app/)
> [Skills - Resource | OpenAI Academy](https://academy.openai.com/public/resources/skills)
>
> **Looking into team config and codex details**
>
> I’m thinking it might be useful to explore the Codex app for more detailed information. There could be a relevant section in the official docs or a directory related to "team config" that includes skills. I'll look up official sources to clarify and see if the information's available there.
>
> **Searching for Codex team configuration and skills**
>
> [Codex cloud](https://platform.openai.com/docs/codex)
> [Introducing the Codex app | OpenAI](https://openai.com/index/introducing-the-codex-app/)
>
> **Refining search for team config details**
>
> I'm thinking it might help to refine my search within the documentation to specifically look for "team config." There could be mentions of it within the docs or details about the repo I need. I'll narrow it down and search more efficiently—focusing directly on team config.
>
> **Searching OpenAI docs for team config details**
>
> [Docs MCP | OpenAI API](https://platform.openai.com/docs/docs-mcp)
>
> **Refining search using Codex docs pages**
>
> The search results aren’t quite cutting it. I think I should try to open the Codex docs page directly and look for mentions of "skills." Maybe I'll focus on URLs connected to the Codex cloud or app pages. I'll check if I can identify any patterns or mentions of skills in those sections.
>
> **Searching Codex documentation for skills references**
>
> [Web – Codex | OpenAI Developers](https://platform.openai.com/docs/codex)
> [Introducing the Codex app | OpenAI](https://openai.com/index/introducing-the-codex-app/)
>
> **Checking specific skills docs**
>
> It looks like I need to open the skills documentation, specifically page 183. That might have the detailed information I need to move forward. I’ll make sure to focus on that page and see if it contains the right details. Let’s dive into it!
>
> **Browsing Open Skills documentation for page 183**
>
> [Agent Skills – Codex | OpenAI Developers](https://developers.openai.com/codex/skills)
>
> **Looking for specific content in the skills docs**
>
> I think I need to focus on the lower sections where the actual details are. It might help to search for patterns like ".codex/skills," "skills/," or ".agent." Using these terms should help me quickly locate the part of the documentation I need. Let’s try that approach.
>
> **Finding relevant lines with specific patterns**
>
> [Agent Skills – Codex | OpenAI Developers](https://developers.openai.com/codex/skills)
>
> **Providing a clarified and concise answer in Chinese**
>
> I need to respond firmly but concisely. The user previously asked about skills related to Codex and project-internal content. I’ll explain that the correct directory is `.agents/skills` instead of `.codex/skills` or `.agent/skills`, with specifics about Codex's scanning process. I’ll keep it clear and factual while acknowledging my earlier mistake briefly.
>
> Thought for 48s

你说得对。我查到官方文档了，直接给结论：

**Codex 在项目内自动扫描的 skill 目录是：`.agents/skills`，不是 `.agent/skills`，也不是我能在官方文档里确认到的 `.codex/skills`。** OpenAI 官方的 Codex Skills 文档写得很明确：在仓库里，Codex 会从你当前工作目录一路向上扫描到 repo root，查找各层的 `.agents/skills`。[OpenAI开发者+1](https://developers.openai.com/codex/skills)

项目内具体会扫这几种位置：  
`$CWD/.agents/skills`、`$CWD/../.agents/skills`，以及 `$REPO_ROOT/.agents/skills`。也就是说，只要你把 skill 放进仓库树里这些 `.agents/skills` 目录之一，Codex 就会发现它。[OpenAI开发者](https://developers.openai.com/codex/skills)

再补两句你最关心的行为：

**会自动加载。** 官方文档说 Codex 先读取每个 skill 的元数据，然后在需要时加载完整 `SKILL.md`；skill 可以显式调用，也可以按 `description` 隐式匹配自动触发。[OpenAI开发者+1](https://developers.openai.com/codex/skills)

**改动也会自动发现。** 文档直接写了：Codex 会自动检测 skill 变更；如果没立即出现，再重启 Codex。[OpenAI开发者](https://developers.openai.com/codex/skills)

所以，压缩成一句话就是：

**项目内给 Codex 放 skills，请用 `.agents/skills/`。**  
**`.agent/skills/` 不是官方写的路径；`.codex/skills/` 也不是我在官方 Codex Skills 文档里查到的 repo-scope 自动扫描路径。** [OpenAI开发者+1](https://developers.openai.com/codex/skills)

如果你要，我下一条就只给你一个最小可用目录例子。

---

**Sources:**

- [Agent Skills – Codex | OpenAI Developers](https://developers.openai.com/codex/skills)



---
Powered by [ChatGPT Exporter](https://www.chatgptexporter.com)