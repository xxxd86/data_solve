---
name: openclaw-auto-install
description: 在 macOS 上使用 Homebrew + Node.js 24 进行 OpenClaw 的全自动安装、配置与启动，并输出可复制的诊断信息。用于用户明确要求“从 Node 24 开始部署 OpenClaw”“修复 Node 版本不匹配（20/22）”“快速定位 openclaw 启动失败”时。
---

# OpenClaw Auto Install (macOS + Node 24)

## Overview

按固定顺序执行：安装/修复 Node 24 → 全局安装 OpenClaw → 配置向导 → 启动服务 → 采集诊断输出。优先用脚本自动化，减少手工出错。

## Workflow

1. 运行 `scripts/install_openclaw_macos_node24.sh` 完成 Node 24 安装与链接修复。  
2. 运行脚本继续安装 `openclaw` 并做版本验证。  
3. 提示用户执行 `openclaw setup` 录入 API Key（不要替用户生成密钥）。  
4. 启动 `openclaw server`，回报访问地址 `http://127.0.0.1:18789/`。  
5. 若失败，执行参考文档里的诊断命令并汇总关键错误。

## Execution Rules

- 严格从“安装 Node 24”开始，不跳步骤。
- 执行后必须回报 `node --version` 的实际输出。
- 若检测到 Node 20/22，自动执行 unlink + 强制 overwrite link 修复。
- 不在输出中泄露 API Key；仅提示用户在 `openclaw setup` 输入。
- 若环境不是 macOS 或缺少 Homebrew，立即说明阻塞原因，并给出下一步（先安装 Homebrew 或切换到 macOS 环境）。

## Resources

- 详细流程与手工命令：`references/openclaw-macos-node24.md`
- 自动化脚本：`scripts/install_openclaw_macos_node24.sh`
