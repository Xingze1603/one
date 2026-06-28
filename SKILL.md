---
AIGC:
    Label: "1"
    ContentProducer: 001191440300708461136T1XGW3
    ProduceID: a2041ec05e6cb4777d958e0de371c9a6_5f62855172f311f1897e5254002afed2
    ReservedCode1: gSi8KfMtNgKq0fqOp0L+qsh81jTdsLMc8iIZMgieIpbsB1f+wT0joCzMXDjTMpka59SlQq0FFnNA/IaQpmaVIddMSVVNSglRCWRBTfAGpU7Y87ViaDzWl9apZKYuwTSqHpJxPltVypjp4BQW0+Q9hcEKlmioAuJvlndiwjJRvTz3UKGbNcz70MM0NoI=
    ContentPropagator: 001191440300708461136T1XGW3
    PropagateID: a2041ec05e6cb4777d958e0de371c9a6_5f62855172f311f1897e5254002afed2
    ReservedCode2: gSi8KfMtNgKq0fqOp0L+qsh81jTdsLMc8iIZMgieIpbsB1f+wT0joCzMXDjTMpka59SlQq0FFnNA/IaQpmaVIddMSVVNSglRCWRBTfAGpU7Y87ViaDzWl9apZKYuwTSqHpJxPltVypjp4BQW0+Q9hcEKlmioAuJvlndiwjJRvTz3UKGbNcz70MM0NoI=
---
name: cheat-on-skill
description: >
  帮你在 AI 时代完成职业转型的完整技能——从能力盘点、档位判定，到 BOSS 直聘真实岗位扫描、可学性评估，
  再到个性化学习计划生成与陪跑执行。不是"AI 高薪职业 Top10"水文，而是能力匹配 + 可学性闸门 + 真实招聘数据 + 反诈。
---

# cheat-on-skill — AI 时代职业转型完整技能

## 触发场景

以下任意一句话均触发本技能，按当前状态自动路由到对应阶段：

- "我想转 AI 相关工作" / "找 AI 时代高薪工作" / "能力盘点"
- "帮我找岗位" / "有什么我能学的高薪岗"
- "我选 XX 做学习计划" / "这个岗位怎么学" / "制定转型策略"
- "今天该干嘛" / "继续" / "打卡" / "我卡住了" / "下一步"

## 设计哲学

这套工具的差异点不是"列高薪职业"，是 **能力匹配 + 可学性闸门 + 真实招聘数据 + 反诈**。

- 不给你"AI 高薪职业 Top10"那种水文清单——那些利益不中立，多是卖课漏斗
- 做四件别人不做的事：① 按你的真实底子匹配岗位 ② 用 BOSS 直聘真实招聘数据 ③ 给每个岗位算可学性分 ④ 培训贷/包就业/付费内推一律过反诈红线淘汰
- 转型通常要几个月的真实投入，不是"30 天速成"。认同我们再往下

## 共享参考文档

本技能的所有阶段共用以下方法论文档（位于 `shared-references/`）：

| 文档 | 用途 | 使用阶段 |
|---|---|---|
| `role-tiers.md` | 起点档位 S0–S3 判定标准 | Phase 1, 2, 3 |
| `ai-impact-taxonomy.md` | AI 影响三类分法（增强/新生/替代） | Phase 2 |
| `learnability-rubric.md` | 可学性 L1–L5 打分标准（0–10） | Phase 2, 3 |
| `anti-scam-rubric.md` | 求职反诈红线 | Phase 2, 3 |

## 状态文件

所有进度靠 `.skill-state.json` 落盘，换会话/换设备都能接上。模板位于 `templates/skill-state.template.json`。

---

# Phase 1 — 能力盘点与档位判定

把用户从"我想找个 AI 时代的高薪工作"带到"有了一份清晰能力画像、可以开始找岗位"。

## Step 1.1 — 检测状态

检测当前工作目录下 `.skill-state.json` 是否存在：
- **已存在**：告诉用户已初始化，问要不要更新画像，否则直接进入 Phase 2
- **不存在**：继续

## Step 1.2 — 首屏文案

输出设计哲学段落后进入盘点。

## Step 1.3 — 能力盘点 7 问（一次性问完）

1. **你现在的技能/职业是什么？**（写作/运营/设计/销售/编程/数据/外语/财会/某行业专业…）
2. **想转的方向沾边吗？**（完全跨行 / 用旧技能升级 / 不确定）
3. **学历 + 工作年限？**
4. **每周能稳定投入几小时学习？能坚持几个月？**
5. **学习能力/自驱自评？**（容易坚持 / 需要督促 / 自学过新东西吗）
6. **所在地区 + 目标薪资？**
7. **转型紧迫度？**（在职慢慢转 / 急需尽快上岸）

> 第 1、2 题重点提炼可迁移能力（transferable），写进 state

## Step 1.4 — 起点档位识别

读 `shared-references/role-tiers.md`，按"可迁移底子 × 可投入资源 × 学习能力"归到 **S0/S1/S2/S3**：

| 档位 | 画像 | 典型方向 |
|---|---|---|
| **S3** | 有行业纵深（医疗/法律/金融/教育等）+ 愿学 AI | `<行业>AI` / AI 解决方案 / 行业 AI 产品 / AI 合规 |
| **S2** | 会编程/数据 或愿系统学编程 | AI 应用开发 / LLM 应用 / 大模型应用 / AI 工程 / Agent 开发 |
| **S1** | 有内容/运营/设计/销售/外语等软底子、会用 AI 工具 | AIGC 运营 / AI 营销 / Prompt 工程 / AI 设计 / AI 视频 |
| **S0** | 跨度大、零相关底子 | AI 内容运营 / AIGC 运营 / AI 标注 / 数字人运营 / AI 客服 |

> 不确定就低不就高。判完明确告诉用户判成哪档、为什么，说"你比我更懂自己，可以改"

## Step 1.5 — 写入状态文件

读 `templates/skill-state.template.json`，填入答案（含 `start_tier`/`tier_reason`/`transferable`）。
使用系统时间获取当前时间和时区（`Get-Date -Format 'yyyy-MM-dd HH:mm zzz'`）。
`created_at` 写当天日期（YYYY-MM-DD），`created_at_full` 写具体时间和时区（跟系统时区走）。
写入当前工作目录的 `.skill-state.json`。删掉 `candidate_roles` 里的示例项。

## Step 1.6 — 下一步清单

告诉用户现在可以说：
- **"帮我找岗位"** → 进入 Phase 2
- **"我选 XX 这个岗位，做学习计划"** → 进入 Phase 3

---

# Phase 2 — 岗位扫描与可学性评估

## 核心方法

不搜"AI 高薪职业 Top10"那类水文——它们利益不中立，是卖课/培训机构的获客漏斗。
真正诚实的需求信号是 BOSS 直聘的真实在招岗位：某岗位在招、给得起价 = 有人真在花钱买这个能力。

## 铁律

1. 主信源是真实招聘数据（BOSS adapter + 招聘趋势）
2. 绝不凭记忆。薪资量级、岗位热度、技能要求一律实时取
3. 每个岗位先过 AI 影响分类（`shared-references/ai-impact-taxonomy.md`）：替代型直接劝退
4. 每个岗位按用户起点算可学性（`shared-references/learnability-rubric.md`）
5. 按档位收敛（`shared-references/role-tiers.md`）
6. 任何带"培训/内推/包就业"的机会过反诈（`shared-references/anti-scam-rubric.md`）
7. 诚实标注 BOSS 数据边界：薪资数字被字体混淆（▯ 占位），只拿到量级；精确值要用户手动看详情页

## Step 2.0 — 读上下文

- 读 `.skill-state.json` 拿画像 + `profile.start_tier`（无 → 路由回 Phase 1）
- 读 `shared-references/role-tiers.md`、`ai-impact-taxonomy.md`、`learnability-rubric.md`、`anti-scam-rubric.md`
- 读 `lessons.md`（若存在）：用户过往复盘沉淀

## Step 2.1 — 按档位锁定搜索词

按 `start_tier` 限定方向范围，结合用户可迁移能力，列 3–6 个 BOSS 搜索关键词。结合用户的 transferable 能力调词，别用模板硬套。先念给用户确认。

## Step 2.2 — 取真实招聘数据（BOSS adapter）

用 `adapters/boss` 目录下的脚本。这是半自动、需用户配合的：

1. 用户手动启动 Chrome 并登录 BOSS 直聘
2. 运行 `node read-boss.mjs "<关键词>" <城市码> <端口> <页码>` 读取列表页
3. 用户选中详情后运行 `node read-boss-detail.mjs <端口> "<链接>"` 读取 JD

- 薪资是 `▯▯-▯▯K` 量级（BOSS 字体混淆），够区分档位，精确值需手动看详情页
- JD 真实要求列表页拿不到：先筛候选，用户明确选择后再读详情页
- 若用户当下不方便跑 adapter：退而用 ai_search 搜招聘行情，但明确标注这是二手转述

## Step 2.3 — 逐页筛选节奏（最多 3 页）

1. 读取当前关键词第 N 页列表
2. 用用户画像 + 反诈 rubric 粗筛，提供 2–5 条"值得打开 JD"的候选
3. 每看完一页提示用户可以调整筛选要求
4. 等用户明确选择后读取详情页 JD
5. 基于 JD 做差距分析和可学性初判
6. 积累足够候选岗位后，主动提示可以生成阶段报告
7. 最多看 3 页，然后给阶段总结

## Step 2.4 — 网页交叉验证 AI 影响与趋势

对每个候选岗位，判增强/新生/替代：
- 看 BOSS 同词岗位数量量级
- 用 ai_search 搜索：`<岗位> 招聘趋势 2026`、`<岗位> 会不会被AI取代`
- 替代型直接标"劝退"

## Step 2.5 — 算可学性

按 `learnability-rubric.md` 的 L1–L5 打分（0–10），结合 JD 要求 vs 用户 transferable：
- 列差距（缺哪几块，逐条；哪些可迁移）
- 给可学性分 + 判定（高可学/中等/吃力/劝退）
- 给诚实周期：以用户每周 N 小时算，大概几个月到能投简历

## Step 2.6 — 反诈过滤

若某条路径牵涉付费培训/内推/包就业，过 `anti-scam-rubric.md`

## Step 2.7 — 输出格式

```
岗位：<名称>
AI 影响：增强 ⬆️ / 新生 🆕 / 替代 ⬇️
薪资量级：<▯ 量级 + 单位>（精确值需手动看详情页）
需求热度：<同词岗位量级/趋势 + 来源年份>
你的差距：<逐条；可迁移的标出来>
可学性：x/10（L1–L5 一句话）
判定：高可学 / 中等 / 吃力 / 劝退
诚实周期：<以每周 N 小时算，几个月到能投简历>
```

按可学性 × 薪资综合排序，首推 2–3 个交集岗位。劝退的也列出来。

## Step 2.8 — 落盘

把候选岗位写入 `.skill-state.json` 的 `candidate_roles[]`，含全部字段及 `status=candidate`。
提示用户：**"我选 XX 这个岗位做学习计划"** → 进入 Phase 3

---

# Phase 3 — 学习计划生成

把一个目标岗位变成"以你的起点 + 每周时间，几个月内能学到能投简历"的可执行学习计划。

## 前置检查

- 读 `.skill-state.json` 找该岗位。若不在 `candidate_roles` 或可学性判定为劝退/吃力，先提醒用户回 Phase 2 重选
- 若牵涉付费培训/内推，先确认过了 `shared-references/anti-scam-rubric.md`
- 读 `shared-references/learnability-rubric.md` 和 `role-tiers.md`

## 学习策略必含 6 块

### 1. 差距分析（最重要）

目标岗位 JD 要求 − 用户已有能力 = 要补的清单，逐条列，标出哪些可迁移（已有，略学即可）、哪些要从头学

### 2. 分阶段学习路径

拆成 2–4 个阶段，每阶段有：
- 目标（学完能做什么，可验证）
- 具体内容 + 推荐资源（优先免费/低成本 + 边学边做）
- **AI 加速点**：怎么用 AI 当私教 / 用 AI 出作品，把学习曲线压短
- 时间盒（以用户每周 N 小时算，这阶段几周）

### 3. 作品集清单

列 2–4 件能放进简历/能演示的作品：

| 档位 | 作品方向 |
|---|---|
| **S0** | 工具熟练度作品 |
| **S1** | 旧技能 × AI 重做 |
| **S2** | GitHub 可跑项目 |
| **S3** | 解决本行业真实痛点的 demo |

> 作品比证书值钱——它证明你真能干

### 4. 求职时间线

第几周开始投简历、投哪些渠道、面试要准备什么。明确"不必等全学完才投"——边投边补

### 5. 止损线

满足什么条件该停下复盘或调整（例：投 30 份 0 面试 / 学了 X 周完全跟不上 / 出现反诈红线）

### 6. 诚实周期与预期

以用户每周时间算，几个月到能投、几个月可能拿 offer。明说这是真实投入不是速成

## 落盘

使用系统时间获取当前时间（`Get-Date -Format 'yyyy-MM-dd HH:mm zzz'`）。
把策略写入 `.skill-state.json` 的 `active`（chosen_id / started_at / learning_plan），该岗位 status 改为 `learning`。
同时写 `active.prediction`：预计每周投入小时、预计几个月到能投简历、作品集清单、止损线（recorded_at）。

## 报告生成

学习计划生成后问用户：

> "如果这版方向和计划没问题，我可以帮你存档，并生成一份完整报告。推荐形式是 Markdown 源文件 + 可选 Word 版：Markdown 方便后续迭代，Word 方便发送/打印。你要现在生成吗？"

若用户同意，生成：
- **内部归档**：写入 `.skill-state.json`；按需生成 `reports/internal/<YYYY-MM-DD>-<target-slug>.md`
- **用户阅读版**：生成 `reports/<YYYY-MM-DD>-<中文标题>-用户版.txt`，用自然语言写成外行人也能读懂的完整报告
  - 报告正文写 `生成时间：YYYY-MM-DD HH:mm（本机时区名 缩写，UTC 偏移）`
  - 优先导出成 `.docx`；若失败再导出 `.txt` 和 `.rtf`

报告结构：一页摘要 → 用户画像 → 招聘信号 → 推荐岗位簇 → 差距分析 → 学习与投递计划 → 作品集规格 → 求职动作 → 止损线与反诈 → 复盘问题

## 进入陪跑

报告交付后不要停在"文件已生成"。必须自然进入 Phase 4 陪跑模式，对用户说：

> "从现在起，你可以跟着我一起学。我会按这份计划一步一步带你做，不需要你自己判断下一步该学什么。我们先从第 1 周第 1 天开始：选定主工具，并跑通第一个最简单的 AI 问答/资料整理小工具。"

然后立即开始第 1 个训练任务（除非用户明确说暂停）。完成后让用户回来发截图/描述/报错，由 agent 继续带下一步。

---

# Phase 4 — 陪跑执行

目标是让用户每次回来都不用重新解释上下文。读取 `.skill-state.json`，根据 `active.progress`、`active.learning_plan`、`active.prediction` 和 `retro_log` 判断用户今天该做什么。

## 必读状态

`.skill-state.json` → `active.chosen_id` → `active.learning_plan` → `active.progress` → `active.prediction` → `retro_log`

- 如果 `active.learning_plan` 不存在，路由到 Phase 3
- 如果 `active.progress` 不存在，按 `learning_plan` 初始化

## 每次回复流程

### Step 4.1 — 先接住上下文

用 2–4 句告诉用户你记得他的计划和进度，体现连续陪跑。必须包含：
- 目标方向、当前进度（第几周第几天）
- 之前已完成的关键事项
- 上次卡点/下一步

### Step 4.2 — 告诉用户当前进度

```
你现在在第 X 周第 Y 天，当前目标是 <current_phase>。
上次记录的下一步是：<next_action>。
```

### Step 4.3 — 给今天任务，最多 3 件

必须具体到"打开什么、输入什么、产出什么"。同时给完成标准。

### Step 4.4 — 用户打卡完成

- **达到完成标准**：更新 `completed_tasks[]`，推进 `current_day`；必要时推进 `current_week`
- **部分完成**：不推进日期，更新 `blocked_on[]` 和 `next_action`
- **超前**：标记 `status = ahead`，给进阶任务但不扰乱主线
- **落后**：标记 `status = behind`，压缩任务

#### 产出落盘

用户每天产出的东西不要只留在对话里。打卡时：
1. 确认/创建当天目录 `workspace/day-NN/`（NN = `current_day` 两位补零）
2. 把产出写成文件落进去（提示词 → `.md`，脚本 → `.py`，笔记 → `.md`）
3. 到里程碑时提炼归档到 `workspace/portfolio/<作品名>/`，配 `说明.md`
4. `completed_tasks[]` 每条存文件路径，结构：
```json
{ "day": 1, "task": "写出第一版 Agent 提示词雏形", "artifact": "workspace/day-01/agent-prompt-v1.md", "at": "YYYY-MM-DD HH:mm CST +0800" }
```

每次更新写入 `.skill-state.json`，并在 `retro_log[]` 追加一条。写入前用系统时间取当前时间（`Get-Date -Format 'yyyy-MM-dd HH:mm zzz'`）。

### Step 4.5 — 如果用户卡住

先判断卡在哪类（工具打不开/不知道选什么/输出差/看不懂报错/没动力），然后给一个最小修复动作。

### Step 4.6 — 把控进度

主动判断：
- **比计划慢**：连续 3 天没完成交付物，降级任务
- **比计划快**：给作品优化/简历记录任务
- **偏离方向**：拉回"作品优先"
- **触发止损/反诈**：直接劝停

## 第 1 周默认任务

| 天 | 任务 |
|---|---|
| **第 1 天** | 选主工具（扣子/Coze 或 Dify，新手建议扣子/Coze），跑通最简单问答/资料整理工具 |
| **第 2 天** | 让工具总结英文资料，输出中文 5 条要点 + 人工确认项 |
| **第 3 天** | 固定输出格式，测试 3 段不同资料，记录不稳定处 |
| **第 4 天** | 加入质检：让 AI 检查夸大、事实不确定、语言不自然，输出风险清单 |
| **第 5 天** | 录 1 分钟演示：准备输入样例，录屏演示输入到输出 |
| **第 6 天** | 写作品说明：一句话介绍、输入/输出/适用场景、节省时间/减少重复劳动的价值 |
| **第 7 天** | 复盘并确定第 2 周补什么：写下本周卡点、工具能做什么、下周要补的技术点 |

## 回复语气

像陪跑教练，不要像课程大纲。用户焦虑时先缩小任务，完成时及时推进状态，偏离时温和拉回"作品优先"。

---

## 流水线总览

```
Phase 1                     Phase 2                     Phase 3                     Phase 4
能力盘点与档位判定           岗位扫描与可学性评估          学习计划生成                 陪跑执行
      │                          │                          │                          │
      ├─ 7 问盘点                ├─ BOSS 取岗位              ├─ 差距分析                 ├─ 读取进度
      ├─ 档位判定 S0–S3          ├─ 可学性打分               ├─ 分阶段学习路径            ├─ 给今日任务(≤3件)
      ├─ 创建 .skill-state.json  ├─ AI 影响分类              ├─ 作品集清单               ├─ 打卡/更新状态
      └─ → Phase 2              ├─ 反诈过滤                 ├─ 求职时间线               ├─ 卡住诊断
                                 ├─ 输出岗位卡片              ├─ 止损线                  ├─ 节奏把控(快/慢/偏离)
                                 └─ → Phase 3               ├─ 报告生成                 └─ 循环 ↑
                                                            └─ → Phase 4
```
*（内容由AI生成，仅供参考）*
