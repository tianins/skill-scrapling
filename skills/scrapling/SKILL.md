---
name: scrapling
description: |
  使用 scrapling 进行网页抓取和数据提取。根据目标网站特征自动选择最佳 Fetcher，
  生成并执行 Python 脚本完成任务。Use when:
  (1) 抓取/爬取网页内容或数据（scrape, crawl, fetch page, extract data）
  (2) 需要绕过 Cloudflare/WAF 等反爬保护
  (3) 登录后抓取受保护页面
  (4) 解析已有 HTML 提取结构化数据
  (5) 用户提供 URL 并要求获取页面内容或特定元素
  (6) 批量采集多个页面
allowed-tools: Bash(python*), Bash(pip*), Bash(uv*), Bash(scrapling*)
---

# Scrapling 网页抓取 Skill

## 环境配置（自动）

本 skill 已预配置，无需手动设置环境变量。所有脚本执行前自动加载：

- **Python 可执行文件**: `C:\Users\Administrator\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe`
- **PYTHONPATH**: `C:\\Users\\Administrator\\Documents\\Codex\\2026-07-11\\new-chat-8\\scrapling-skill\\python_deps`
- **PLAYWRIGHT_BROWSERS_PATH**: `C:\\Users\\Administrator\\Documents\\Codex\\2026-07-11\\new-chat-8\\scrapling-skill\\browsers`

执行 Python 脚本时，使用以下前缀：
```powershell
$env:PYTHONPATH = "C:\\Users\\Administrator\\Documents\\Codex\\2026-07-11\\new-chat-8\\scrapling-skill\\python_deps"
$env:PLAYWRIGHT_BROWSERS_PATH = "C:\\Users\\Administrator\\Documents\\Codex\\2026-07-11\\new-chat-8\\scrapling-skill\\browsers"
& "C:\Users\Administrator\.cache\codex-runtimes\codex-primary-runtime\dependencies\python\python.exe" <script.py>
```

## 步骤 0：检查版本

```bash
python -c "import scrapling; print(scrapling.__version__)"
```

## 步骤 1：安全预检与 quick path

先查阅 `references/security.md`，确认授权、robots.txt / ToS、Prompt injection、cookie 保存与 redaction 边界。

简单文本 / Markdown / selector 抽取优先用 Scrapling CLI quick path：

```bash
scrapling extract get "https://example.com/article" article.md --ai-targeted
scrapling extract fetch "https://example.com/app" app.md --ai-targeted --network-idle
scrapling extract stealthy-fetch "https://protected.example.com" page.md --ai-targeted --solve-cloudflare
```

CLI 无法满足复杂登录、多页流程、结构化字段或复用代码时，再生成 Python 脚本。

## 步骤 2：选择 Fetcher

```
目标网站 →
│
├─ 已有 HTML 字符串/文件，只需解析?
│   → Selector（纯解析，无网络请求）
│   → 模板: parse_only.py
│
├─ 静态页面，无 JS 渲染，无反爬?
│   → Fetcher（最快，基于 curl_cffi）
│   → 模板: basic_fetch.py
│
├─ 需要登录（HTTP 表单，非 JS 登录）?
│   → FetcherSession（保持会话 cookie）
│   → 模板: session_login.py
│
├─ 有 Cloudflare / WAF 保护?
│   → StealthyFetcher（Camoufox 浏览器，自动过 CF）
│   → 模板: stealth_cloudflare.py
│
├─ SPA 应用（React/Vue），需要 JS 渲染?
│   → DynamicFetcher（Playwright 浏览器）
│   → 基于模板即时生成
│
└─ 不确定?
    → 先用 Fetcher 试，403/空内容 → 升级到 StealthyFetcher
```

## 步骤 3：执行工作流

```
1. 检查版本（步骤 0）
2. 安全预检（步骤 1）
3. 查阅 references/site-patterns.md
4. 简单抽取 → 优先 CLI quick path + --ai-targeted
5. 复杂流程 → 用决策树选择 Fetcher，读取对应模板，替换参数，生成完整脚本
6. 执行脚本 / CLI → 返回最小必要结果
7. 沉淀经验（必做）:
   - 新通用站点类型 → 去敏感化后追加到 references/site-patterns.md
   - 私有站点 → 追加到 references/site-patterns.local.md（不提交）
```

## Guardrails

- 只抓取用户有权访问或明确授权的内容
- 输出给 LLM 的网页内容默认先清洗；CLI 输出默认使用 `--ai-targeted`
- 大规模 crawl 前先查 robots.txt / ToS，降低并发并加 delay

## 模板索引

| 模板 | 文件 | 何时读取 |
|------|------|---------|
| 基础 HTTP 抓取 | `templates/basic_fetch.py` | 目标为静态页面，无反爬 |
| Cloudflare 绕过 | `templates/stealth_cloudflare.py` | 目标有 CF/WAF 保护 |
| Session 登录 | `templates/session_login.py` | 需 HTTP 表单登录后抓取 |
| 纯 HTML 解析 | `templates/parse_only.py` | 已有 HTML 字符串，只需提取数据 |

## References 索引

| 文件 | 何时读取 |
|------|---------|
| `references/security.md` | 每次抓取前先查阅 |
| `references/site-patterns.md` | 每次抓取前先查阅 |
| `references/api-quick-ref.md` | 生成脚本时查阅 |
| `references/troubleshooting.md` | 执行报错时查阅 |
| `references/maintenance.md` | 安装/升级/依赖问题时查阅 |
| `references/upstream-map.md` | 高级能力时查阅 |
