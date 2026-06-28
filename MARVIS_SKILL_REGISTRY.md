# Marvis Skill Registry — Cheat-on-Skill 四件套

此文件是四个 `cheat-on-skill` 技能注册到 Marvis System Prompt「技能」章节的完整清单，管理员可直接复制粘贴。

---

## 技能列表

### cheat-on-skill-init

- **名称**: `cheat-on-skill-init`
- **描述**: 首次 onboarding。盘点用户能力，判定起点档位（S0–S3），创建 `.skill-state.json` 状态文件，是 `cheat-on-skill-scan` / `cheat-on-skill-plan` 的前置。
- **触发词**: 能力盘点 / 我想转AI相关工作 / 找AI时代高薪工作 / 职业转型初始化

---

### cheat-on-skill-scan

- **名称**: `cheat-on-skill-scan`
- **描述**: 连 BOSS 直聘真实招聘数据，按用户画像找「高薪 × 你学得动 × AI 增强」交集候选岗位。前置需要 `.skill-state.json`。
- **触发词**: 帮我找岗位 / 找AI时代高薪工作 / 有什么我能学的高薪岗

---

### cheat-on-skill-plan

- **名称**: `cheat-on-skill-plan`
- **描述**: 为选定岗位生成个性化学习策略：差距分析 → 学习路径 → 作品集 → 止损线。前置：该岗位已在 `candidate_roles` 里。
- **触发词**: 我选XX做学习计划 / 这个岗位怎么学 / 给我学习路径 / 制定转型策略

---

### cheat-on-skill-status

- **名称**: `cheat-on-skill-status`
- **描述**: 陪跑教练。读取进度给当日任务、检查完成情况、记录进度。前置：`active.learning_plan` 存在。
- **触发词**: 今天该干嘛 / 继续学 / 打卡 / 我卡住了 / 下一步

---

## 完整文件路径清单

| 技能 | SKILL.md 路径 |
|---|---|
| cheat-on-skill-init | `D:\GitHub\git\one\skills\skill-init\SKILL.md` |
| cheat-on-skill-scan | `D:\GitHub\git\one\skills\skill-scan\SKILL.md` |
| cheat-on-skill-plan | `D:\GitHub\git\one\skills\skill-plan\SKILL.md` |
| cheat-on-skill-status | `D:\GitHub\git\one\skills\skill-status\SKILL.md` |

---

## 流水线总览

```
cheat-on-skill-init      cheat-on-skill-scan      cheat-on-skill-plan      cheat-on-skill-status
  初始化画像        →      扫描岗位         →       制定计划         →        陪跑执行
  (.skill-state.json)    (BOSS 数据 + 可学性)    (差距分析 + 学习路径)     (每日任务 + 进度落盘)
```
