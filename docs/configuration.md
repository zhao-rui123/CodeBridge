# Configuration Guide

## 配置文件

AI Coder 使用 YAML 配置文件，位置：`~/.ai_coder/config.yaml`

参考模板：`config/template.yaml`

## 配置项

### executors.local

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `acpx_path` | `acpx` | acpx 可执行文件路径 |
| `workspace` | `~/.config/ai-coder/workspace` | 工作目录 |

### executors.remote

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `host` | 空 | 远程服务器地址 |
| `user` | `YOUR_USER` | SSH 用户名 |
| `ssh_key` | `~/.ssh/id_ed25519` | SSH 私钥路径 |
| `acpx_path` | 空 | 远程 acpx 路径 |
| `known_hosts` | `~/.ssh/known_hosts` | SSH known_hosts 文件 |

### security

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `max_task_length` | `10000` | 最大任务输入长度 |
| `enable_audit` | `true` | 是否启用审计日志 |
| `audit_log_path` | `~/.ai_coder/audit.log` | 审计日志路径 |

### background

| 配置项 | 默认值 | 说明 |
|--------|--------|------|
| `db_path` | `~/.ai_coder/tasks.sqlite3` | 后台任务数据库路径 |

## 环境变量

| 变量 | 说明 |
|------|------|
| `AI_CODER_KR_HOST` | 远程服务器地址 |
| `AI_CODER_KR_USER` | SSH 用户名 |
| `AI_CODER_KR_SSH_KEY` | SSH 私钥路径 |
| `AI_CODER_CONFIG` | 自定义配置文件路径 |
