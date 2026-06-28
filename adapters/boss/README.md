# BOSS直聘招聘侧 adapter（B 档：human-in-the-loop, read-only）

给 cheat-on-skill 提供真实招聘需求信号（在招什么岗、要求哪些 AI 技能、同词岗位数量）。

> ⚠️ **合规与边界声明（使用前必读）**
> 本 adapter 仅供个人在自己已登录的有界面浏览器里，对公开搜索结果列表页做低频、只读的辅助查阅。
> - 只读你点名的页面：不自动登录、不自动翻页、不点"立即沟通"、不私聊、不批量抓取
> - 不破解任何反爬机制（含薪资字体混淆）
> - 触发滑块/安全验证时由你本人手动完成
> - 请自行确认你的使用符合 BOSS 直聘 ToS

## 用法（3 步）

### Windows：
```powershell
cd adapters\boss
# 无需 npm install —— 零依赖（Node 22+ 自带 WebSocket）

# 1) 手动启动 Chrome：在桌面快捷方式目标后添加 --remote-debugging-port=9222
#    然后打开 Chrome，访问 zhipin.com 并扫码登录 BOSS 直聘
#    或使用 launch-chrome.ps1 脚本

# 2) 诊断连接
node diagnose-cdp.mjs 9222

# 3) 读取搜索结果
node read-boss.mjs "AIGC" 100010000 9222 1
```

参数：`<关键词> [城市码,默认100010000=全国] [端口,默认9222] [页码,默认1]`

## 薪资字体混淆说明
BOSS 用自定义字体把数字渲染成私有区码点（PUA, U+E000–U+F8FF）。本 adapter 不破解这个反爬——把混淆的数字位用 `▯` 占位，单位（K / 元/天）是明文。
位数结构泄露了量级——足够区分"K 档月薪 vs 元/天日结实习"。要精确数字 → 打开详情页人工看。

## 已知限制
- 必须登录：未登录列表页会跳转登录页
- BOSS 频控：搜太快弹滑块，手动滑一下就过
- read-only、低频：不自动翻页/沟通/投递
- BOSS 改版会让选择器腐烂：若失效把 diagnostics 发回校准
