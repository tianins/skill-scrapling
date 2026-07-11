# Scrapling Skill

Codex 抓取网页内容的 Skill，基于 [Scrapling](https://github.com/your-org/scrapling)（轻量级 Python 网页抓取库），支持：

- 静态页面快速抓取（`Fetcher`，curl_cffi）
- Cloudflare / WAF 绕过（`StealthyFetcher`，Camoufox 浏览器）
- SPA 动态渲染（`DynamicFetcher`，Playwright）
- HTTP 表单登录 + 会话保持
- 纯 HTML 解析提取结构化数据

## 安装使用

```powershell
# 克隆到 Codex skill 目录
git clone https://github.com/tianins/skill-scrapling.git "$HOME\.codex\skills\scrapling"
```

然后在 Codex 对话中提及抓取链接即可，agent 会自动按目标网站选择最佳策略。

详见 [SKILL.md](./SKILL.md)。