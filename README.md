# SillyTavern Web Search

> A web-search button for SillyTavern. Results are summarized with sources in a popup — without making your character answer for you.

SillyTavern doesn't ship with web access. This extension adds a globe button next to the message box: type a query, it searches Bing RSS, reads the top pages, and shows a **sourced summary** in the same popup. Nothing is written into the chat unless you click **Insert into input**.

![screenshot](docs/screenshot.png)

## Features

- Globe button + `/web` and `/read` slash commands
- Search + fetch top pages, then summarize with your configured chat model (default: `deepseek-flash`)
- Summary stays in the popup: **does not trigger the character, does not write to chat**
- “Insert into input” to use the summary manually
- `/web` keeps the old behavior: injects the pages into the prompt so the character can roleplay with them
- Local bridge only: `127.0.0.1`, no API keys, no telemetry

## Install

1. Copy `extensions/dsh-web` into `<SillyTavern>/data/default-user/extensions/dsh-web`.
   Or run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install.ps1 -StPath "C:\path\to\SillyTavern"
   ```

2. Start the bridge (Node 20+):

   ```bash
   node bridge/server.mjs
   ```

   Windows: double-click `start-bridge.cmd`.

3. Refresh SillyTavern (`Ctrl+F5`). The globe button appears left of the input box.

## Usage

| Action | What it does |
|---|---|
| Globe button → query → **Search & summarize** | Summary + sources in the popup |
| **Read URL** | Fetch one page and summarize it |
| **Insert into input** | Put the summary into the message box |
| `/web <query>` | Search, inject pages, then let the character reply |
| `/read <url>` | Read one page and inject it |

## Configuration

Extension panel → **Web Search**:

- Bridge URL (default `http://127.0.0.1:8796`)
- Number of results (1–10)
- Pages to read (0–5)
- Summarizer model: set in the extension settings; default `deepseek-flash` via SillyTavern's DeepSeek backend

## Privacy

- Queries go to Bing RSS; pages are fetched directly over HTTP
- The bridge listens on `127.0.0.1` only
- No keys, no analytics, nothing uploaded

## 中文说明

SillyTavern 本身不能上网。这个插件在输入框左边加一个地球按钮：输入查询后搜 Bing RSS、抓前几页正文，在弹窗里用 `deepseek-flash` 总结并列出源链接。

- **搜索并总结**：结果留在弹窗，不触发角色、不写入聊天
- **只读网址**：抓单个页面并在弹窗里总结
- **插入输入框**：把总结放进输入框，自己决定发不发
- `/web 查询词`：保留「注入资料 + 让角色接着演」的模式
- `/read 网址`：读单页并注入

安装：把 `extensions/dsh-web` 拷进 `data/default-user/extensions/`，再 `node bridge/server.mjs` 起桥，刷新页面。

## License

MIT
