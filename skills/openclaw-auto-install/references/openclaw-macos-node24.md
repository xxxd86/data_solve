# 修正版：Mac 本地 NPM 部署 OpenClaw（Node 24）

## 第 1 步：安装 Homebrew（如已完成可跳过）

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew --version
```

## 第 2 步：安装 Node.js 24（关键修正）

```bash
brew install node@24
brew link node@24 --force
node --version
npm --version
```

如果版本不是 `v24.x.x`，运行修复：

```bash
brew unlink node@20
brew link node@24 --force --overwrite
node --version
npm --version
```

## 第 3 步：安装 OpenClaw

```bash
npm install -g openclaw
openclaw --version
```

## 第 4 步：配置向导

```bash
openclaw setup
```

按提示配置：
- LLM 提供商：Anthropic 或 OpenAI
- API Key：手动粘贴
- 工作目录：默认
- 浏览器自动化：Y

## 第 5 步：启动服务

```bash
openclaw server
```

访问：`http://127.0.0.1:18789/`

## API Key 获取

- Anthropic: https://console.anthropic.com/
- OpenAI: https://platform.openai.com/api-keys

## 快速诊断

```bash
node --version
which openclaw
openclaw --version
ls -la ~/.openclaw/
cat ~/.openclaw/config.json
DEBUG=* openclaw server
```
