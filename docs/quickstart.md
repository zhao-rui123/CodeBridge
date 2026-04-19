# Quick Start

## 安装

```bash
cd ai-coder-open-source
pip3 install -e .
```

## 基本使用

### 执行任务

```bash
# 本地执行
python3 -m ai_coder exec "用 Python 写一个 hello world" -s my_session --wait

# 远程执行
python3 -m ai_coder exec "用 Python 写一个 hello world" -p kr -s my_session --wait
```

### Session 管理

```bash
# 创建新 session
python3 -m ai_coder session-new my_session

# 查询 session 状态
python3 -m ai_coder status -s my_session

# 关闭 session
python3 -m ai_coder session-close my_session
```

### 后台执行

```bash
# 不等待执行完成
python3 -m ai_coder exec "任务" -s session --no-wait

# 后台任务管理
python3 -m ai_coder tasks list
```

## 健康检查

```bash
python3 -m ai_coder doctor
```

检查项：
- SSH 私钥是否存在
- acpx 是否在 PATH 中
- 配置是否完整
