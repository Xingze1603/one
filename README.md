# cheat-on-skill (Marvis Edition)

帮你在 AI 时代完成职业转型的完整技能——从能力盘点、档位判定，到 BOSS 直聘真实岗位扫描、可学性评估，再到个性化学习计划生成与陪跑执行。

不是"AI 高薪职业 Top10"那种水文清单（那些利益不中立，多是卖课/培训机构的获客漏斗）。
这套工具的差异点是 **能力匹配 + 可学性闸门 + BOSS 直聘真实招聘数据 + 反诈**。

## 核心方法论

**薪资是岗位的，差距是你的。** 价值不是列高薪岗，是把"高薪 × 你学得动 × AI 时代仍要"三个圈的交集挑出来，再给一条诚实的学习路径。转型要几个月真实投入，不是 30 天速成。

## 四阶段流水线

| 阶段 | 作用 | 触发方式 |
|---|---|---|
| **Phase 1 — 能力盘点与档位判定** | 7 问盘点用户能力 → 判起点档位(S0–S3) → 建 `.skill-state.json` | "能力盘点" / "我想转 AI 相关工作" |
| **Phase 2 — 岗位扫描与可学性评估** | 连 BOSS + 网页信号，找「高薪 × 可学 × AI 增强」交集岗位 | "帮我找岗位" / "有什么我能学的高薪岗" |
| **Phase 3 — 学习计划生成** | 选定岗位 → 差距分析 → 分阶段学习路径 + 作品集 + 止损线 + 报告 | "我选 XX 做学习计划" |
| **Phase 4 — 陪跑执行** | 陪跑模式：每次回来给当天任务、记录进度、根据快慢调整 | "今天该干嘛" / "打卡" / "我卡住了" |

## 项目结构

```
one/
├── SKILL.md                 # 统一技能定义（单文件）
├── shared-references/       # 可复用方法论文档
│   ├── role-tiers.md        # 起点档位 S0–S3
│   ├── ai-impact-taxonomy.md # AI 影响三类分法
│   ├── learnability-rubric.md # 可学性打分标准
│   └── anti-scam-rubric.md  # 求职反诈红线
├── adapters/boss/           # BOSS 直聘半自动读取 adapter
├── templates/               # 状态文件模板
│   └── skill-state.template.json
├── workspace/               # 用户产出物仓库
│   └── portfolio/           # 作品集成品
└── reports/                 # 阶段交付报告
```

## 关键依赖：BOSS 直聘 adapter

`adapters/boss/` 用原始 CDP 协议连你已登录的有界面 Chrome，只读搜索结果列表页。
- 半自动：你扫码登录、过滑块；脚本只读列表页
- 薪资数字被 BOSS 字体混淆，只拿到量级（`▯▯-▯▯K`），精确值需手动开详情页
- 零依赖：Node 22+ 自带 WebSocket

**Windows 启动方式：**
```powershell
powershell -ExecutionPolicy Bypass -File adapters\boss\launch-chrome.ps1
# 或手动：chrome.exe --remote-debugging-port=9222 --user-data-dir="%USERPROFILE%\.skill-chrome-profile"
```

## 进度记忆

所有状态都落在文件里，换会话/换设备/换 AI 都能接上：
- **`.skill-state.json`** —— 画像 + 候选岗位 + 学习计划 + 进度
- **`workspace/`** —— 每天的产出物
- **`lessons.md`** —— 复盘沉淀

## 设计原则

1. **能力匹配 + 可学性闸门**：不给零基础推算法岗，不给资深者推标注
2. **真实招聘数据**：BOSS 在招岗位 = 有人真在花钱买这个能力
3. **AI 影响分类**：只推增强型和新生型，劝退替代型
4. **反诈红线**：培训贷/包就业/付费内推一律淘汰
5. **进度记忆靠文件**：不靠模型记忆，换会话也能接上

## License

MIT
