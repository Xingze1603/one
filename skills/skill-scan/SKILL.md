---
name: cheat-on-skill-scan
description: 核心技能。连 BOSS 直聘真实招聘数据 + 网页信号，按用户能力画像找「高薪 × 你学得动 × AI 增强」交集里的候选岗位。每个岗位给：薪资量级 / 需求热度 / 你的差距 / 可学性分 / 诚实学习周期，并过 AI 影响分类与反诈红线。触发词："帮我找岗位"/"找AI时代高薪工作"/"有什么我能学的高薪岗"。前置：需要 .skill-state.json（无则先路由到 cheat-on-skill-init）。
argument-hint: "[可选：限定方向，如「AI运营」「AI开发」「行业+AI」]"
---

# cheat-on-skill-scan — 高薪 × 可学 × AI 增强 的交集挖掘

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

## 流程

### Step 0 — 读上下文
- 读 `.skill-state.json` 拿画像 + `profile.start_tier`（无 → 路由 cheat-on-skill-init）
- 读 `shared-references/role-tiers.md`、`ai-impact-taxonomy.md`、`learnability-rubric.md`、`anti-scam-rubric.md`
- 读 `lessons.md`（若存在）：用户过往复盘沉淀

### Step 1 — 按档位锁定搜索词
按 `start_tier` 限定方向范围，结合用户可迁移能力，列 3–6 个 BOSS 搜索关键词。
- S0 → `AI内容运营` `AIGC运营` `AI标注` `数字人运营` `AI客服`
- S1 → `AIGC运营` `AI营销` `Prompt工程` `AI设计` `AI视频`
- S2 → `AI应用开发` `LLM应用` `大模型应用` `AI工程` `Agent开发`
- S3 → `<用户行业>AI` `AI解决方案` `行业AI产品` `AI合规`
> 结合用户的 transferable 能力调词，别用模板硬套。先念给用户确认。

### Step 2 — 取真实招聘数据（BOSS adapter）
用 `adapters/boss` 目录下的脚本。这是半自动、需用户配合的：
1. 用户手动启动 Chrome 并登录 BOSS 直聘
2. 运行 `node read-boss.mjs "<关键词>" <城市码> <端口> <页码>` 读取列表页
3. 用户选中详情后运行 `node read-boss-detail.mjs <端口> "<链接>"` 读取 JD

- 薪资是 `▯▯-▯▯K` 量级（BOSS 字体混淆），够区分档位，精确值需手动看详情页
- JD 真实要求列表页拿不到：先筛候选，用户明确选择后再读详情页
- 若用户当下不方便跑 adapter：退而用 ai_search 搜招聘行情，但明确标注这是二手转述

### Step 2.5 — 逐页筛选节奏（最多 3 页）
1. 读取当前关键词第 N 页列表
2. 用用户画像 + 反诈 rubric 粗筛，提供 2–5 条"值得打开 JD"的候选
3. 每看完一页提示用户可以调整筛选要求
4. 等用户明确选择后读取详情页 JD
5. 基于 JD 做差距分析和可学性初判
6. 积累足够候选岗位后，主动提示可以生成阶段报告
7. 最多看 3 页，然后给阶段总结

### Step 3 — 网页交叉验证 AI 影响与趋势
对每个候选岗位，判增强/新生/替代：
- 看 BOSS 同词岗位数量量级
- 用 ai_search 搜索：`<岗位> 招聘趋势 2026`、`<岗位> 会不会被AI取代`
- 替代型直接标"劝退"

### Step 4 — 算可学性
按 `learnability-rubric.md` 的 L1–L5 打分（0–10），结合 JD 要求 vs 用户 transferable：
- 列差距（缺哪几块，逐条；哪些可迁移）
- 给可学性分 + 判定（高可学/中等/吃力/劝退）
- 给诚实周期：以用户每周 N 小时算，大概几个月到能投简历

### Step 5 — 反诈过滤
若某条路径牵涉付费培训/内推/包就业，过 `anti-scam-rubric.md`

### Step 6 — 输出格式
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

### Step 7 — 落盘
把候选岗位写入 `.skill-state.json` 的 `candidate_roles[]`，含全部字段及 `status=candidate`。
提示用户：**"我选 XX 这个岗位做学习计划"** → 走 cheat-on-skill-plan
