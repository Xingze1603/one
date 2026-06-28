---
name: cheat-on-skill
skills:
  - name: cheat-on-skill-init
    description: 首次 onboarding。盘点用户能力（现有技能/可迁移底子/学历经验/每周可学时间/能坚持几个月/学习能力自评/地区/目标薪资/转型紧迫度），判定起点档位(S0–S3)，创建 .skill-state.json 状态文件，是 skill-scan / skill-plan 的前置。触发词："能力盘点"/"我想转AI相关工作"/"找AI时代高薪工作"/"职业转型初始化"。

  - name: cheat-on-skill-scan
    description: 核心技能。连 BOSS 直聘真实招聘数据 + 网页信号，按用户能力画像找「高薪 × 你学得动 × AI 增强」交集里的候选岗位。每个岗位给：薪资量级/需求热度/你的差距/可学性分/诚实学习周期，并过 AI 影响分类与反诈红线。触发词："帮我找岗位"/"找AI时代高薪工作"/"有什么我能学的高薪岗"。前置：需要 .skill-state.json。

  - name: cheat-on-skill-plan
    description: 核心技能。为用户选定的某个候选岗位生成个性化学习策略：差距分析 → 分阶段学习路径（资源+里程碑）→ 作品集清单 → 求职时间线 → 止损线。强调 AI 加速学习、诚实周期、可验证里程碑。触发词："我选XX做学习计划"/"这个岗位怎么学"/"给我学习路径"/"制定转型策略"。前置：该岗位已在 candidate_roles 里。

  - name: cheat-on-skill-status
    description: 陪跑进度技能。用户问"今天该干嘛""我现在做到哪了""继续学""打卡""我卡住了""下一步是什么"时触发。读取 .skill-state.json 的 progress 和 learning_plan，给当天任务、检查完成情况、记录进度、根据快慢调整计划。前置：已有 .skill-state.json 且 active.learning_plan 存在。
---

# Cheat-on-Skill 技能集

本文件是 `cheat-on-skill` 四个子技能的总入口，定义了技能集的元信息和流水线关系。

---

## 子技能清单

| 序号 | 技能名称 | 定位 | SKILL.md 路径 |
|------|----------|------|---------------|
| 1 | `cheat-on-skill-init` | 首次 onboarding，能力盘点与档位判定 | [skills/skill-init/SKILL.md](skills/skill-init/SKILL.md) |
| 2 | `cheat-on-skill-scan` | BOSS 直聘真实数据找 AI 时代高薪可学岗位 | [skills/skill-scan/SKILL.md](skills/skill-scan/SKILL.md) |
| 3 | `cheat-on-skill-plan` | 个性化学习策略与转型计划 | [skills/skill-plan/SKILL.md](skills/skill-plan/SKILL.md) |
| 4 | `cheat-on-skill-status` | 陪跑教练，每日任务与进度记录 | [skills/skill-status/SKILL.md](skills/skill-status/SKILL.md) |

---

## 流水线

```
cheat-on-skill-init  →  cheat-on-skill-scan  →  cheat-on-skill-plan  →  cheat-on-skill-status
   初始化画像              扫描岗位                  制定计划                  陪跑执行
 (.skill-state.json)   (BOSS 数据 + 可学性)    (差距分析 + 学习路径)     (每日任务 + 进度落盘)
```

### 前置依赖

- `cheat-on-skill-scan` 依赖 `cheat-on-skill-init` 生成的 `.skill-state.json`
- `cheat-on-skill-plan` 依赖 `cheat-on-skill-scan` 产出的 `candidate_roles`
- `cheat-on-skill-status` 依赖 `cheat-on-skill-plan` 产出的 `active.learning_plan`

### 共享资源

所有子技能共用以下参考文档（位于 `shared-references/`）：

- [role-tiers.md](shared-references/role-tiers.md) — S0-S3 四档位分流规则
- [ai-impact-taxonomy.md](shared-references/ai-impact-taxonomy.md) — 替代/增强/新生三类分法
- [learnability-rubric.md](shared-references/learnability-rubric.md) — L1-L5 五维可学性打分
- [anti-scam-rubric.md](shared-references/anti-scam-rubric.md) — 反诈红线与验证动作
