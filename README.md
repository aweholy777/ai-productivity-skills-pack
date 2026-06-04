# AI Productivity Skills Pack

這是一個給 Claude Code、Codex、OpenClaw 等 Agent 使用的 AI 生產力 Skills 懶人包。

它不重新複製第三方 Skills，而是把影片中推薦的 8 個核心 Skills 做成一份可安裝、可維護、可分享的清單，並提供一鍵安裝腳本。

## 包含的 8 個 Skills

| # | Skill | 來源 | 用途 |
|---|---|---|---|
| 1 | find-skills | vercel-labs/skills | 用自然語言搜尋與推薦 Skills |
| 2 | skill-creator | anthropics/skills | 建立自定義 Skills |
| 3 | anthropics/skills | anthropics/skills | 官方基礎工具包 |
| 4 | agent-browser | vercel-labs/agent-browser | 瀏覽器自動化、截圖、表單、測試 |
| 5 | superpowers | obra/superpowers | 結構化頭腦風暴 |
| 6 | ui-ux-pro-max | nextlevelbuilder/ui-ux-pro-max-skill | UI/UX 設計輔助 |
| 7 | humanizer-zh | op7418/humanizer-zh | 中文文案人性化 |
| 8 | pptx-generator | minimax-ai/skills | PowerPoint 簡報生成 |

## 快速安裝

Windows PowerShell:

```powershell
.\install.ps1 -Agent claude-code
```

其他 Agent:

```powershell
.\install.ps1 -Agent codex
.\install.ps1 -Agent openclaw
```

macOS / Linux:

```bash
chmod +x ./install.sh
./install.sh claude-code
```

## 驗證

Windows PowerShell:

```powershell
.\verify.ps1 -Agent claude-code
```

For Codex, installed Skills are checked under `~/.agents/skills`:

```powershell
.\verify.ps1 -Agent codex
```

## 使用方式

安裝完成後，直接在你的 Agent 裡用自然語言呼叫即可：

```text
幫我找一個能產生 PPT 的 skill
```

```text
用 humanizer-zh 幫我把這段中文改得更自然
```

```text
用 agent-browser 打開 localhost:3000，檢查登入流程
```

```text
幫我建立一個專門產生 PR 描述的 skill
```

## Codex Plugin

本 repo 也包含一個 Codex plugin 入口：

```text
.codex-plugin/plugin.json
skills/ai-productivity-pack/SKILL.md
```

這個入口 Skill 的用途是讓 Codex 理解這 8 個 Skills 的用途、安裝方式與推薦場景。

## 安全提醒

Skills 會擴充 Agent 的能力，也可能執行本機工具、讀寫檔案或使用瀏覽器。安裝第三方 Skill 前，建議先確認：

- 來源 repo 是否可信
- `SKILL.md` 是否有不合理的權限要求
- 是否包含會自動執行的腳本
- 授權是否允許你的使用場景

本專案是安裝策展包，不擁有或重新授權第三方 Skills。
