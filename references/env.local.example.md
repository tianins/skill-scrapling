# 本地环境配置（模板）

复制本文件为 `env.local.md`，按你的实际路径修改后使用。
`env.local.md` 已在 `.gitignore` 中排除，不会提交到仓库。

## 持久化 Python 虚拟环境

为避免每次任务重复安装，建议创建全局 venv：

```powershell
# 创建 venv
python -m venv "$HOME\Documents\Codex\.scrapling-env"

# 安装 scrapling
& "$HOME\Documents\Codex\.scrapling-env\Scripts\python.exe" -m pip install "scrapling[fetchers]"

# 安装浏览器引擎
& "$HOME\Documents\Codex\.scrapling-env\Scripts\python.exe" -c "from scrapling.cli import main; main(['install'])"
```

然后在下方填入你的实际路径：

- **venv 路径**: `C:\Users\<你的用户名>\Documents\Codex\.scrapling-env`
- **Python**: `C:\Users\<你的用户名>\Documents\Codex\.scrapling-env\Scripts\python.exe`
- **scrapling CLI**: `C:\Users\<你的用户名>\Documents\Codex\.scrapling-env\Scripts\scrapling.exe`
- **版本**: （`python -c "import scrapling; print(scrapling.__version__)"` 查看）

## 每次使用

```powershell
# CLI 快速路径（推荐）
& <scrapling CLI 路径> extract stealthy-fetch "URL" "output.md" --ai-targeted --network-idle

# 安装/更新浏览器引擎
& <Python 路径> -c "from scrapling.cli import main; main(['install'])"
```