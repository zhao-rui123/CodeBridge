# CodeBridge

> **The universal bridge between developers and AI coding assistants.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Python 3.9+](https://img.shields.io/badge/Python-3.9+-green.svg)](https://www.python.org/)

## What is CodeBridge?

CodeBridge is a **secure, production-ready CLI tool** that seamlessly connects your local development environment to cloud-based AI coding assistants. It provides a unified interface for executing code tasks, managing sessions, and orchestrating complex development workflows across multiple AI backends.

Whether you're using **Claude Code** locally or leveraging **GPT-5.4 Codex** in the cloud, CodeBridge ensures consistent, secure, and efficient AI-powered development.

## Why CodeBridge?

### 🎯 Universal AI Integration
- **Local AI**: Claude Code with MiniMax/Opus models
- **Cloud AI**: GPT-5.4 Codex with unlimited computing
- **Extensible**: Plug-in architecture for new AI backends

### 🔒 Enterprise-Grade Security
- **Command Sanitization**: Prevents injection attacks
- **SSH Verification**: Strict host key validation
- **Input Filtering**: Blocks dangerous patterns
- **Audit Logging**: Full execution trail

### ⚡ Production Features
- **Session Management**: Create, pause, resume, close
- **Auto-Retry**: Intelligent failure recovery
- **Background Execution**: Non-blocking async tasks
- **Health Checks**: `doctor` command diagnostics
- **Skills System**: Extensible automation scripts

## Quick Start

```bash
# Installation
git clone https://github.com/YOUR_USERNAME/CodeBridge.git
cd CodeBridge
pip install -e .

# Health check
codebridge doctor

# Create session & execute
codebridge session-new my-task
codebridge exec "Explain this function" -s my-task --wait
```

## Configuration

```yaml
# ~/.codebridge/config.yaml
executors:
  local:
    acpx_path: "acpx"
    workspace: "~/projects"
  
  remote:
    host: "YOUR_SERVER_HOST"
    user: "YOUR_USER"
    ssh_key: "~/.ssh/id_rsa"
```

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                      CodeBridge CLI                        │
├─────────────┬─────────────┬─────────────┬─────────────────┤
│   Session   │    Task     │   Skill    │    Security      │
│  Manager    │  Dispatcher │   Runner   │     Filter       │
├─────────────┴─────────────┴─────────────┴─────────────────┤
│                    Executor Layer                         │
├──────────────────────┬────────────────────────────────────┤
│   Local Executor     │        Remote Executor             │
│   (acpx/claude)     │        (SSH + acpx/codex)          │
└──────────────────────┴────────────────────────────────────┘
```

## Features

| Feature | Description |
|---------|-------------|
| `doctor` | System health diagnostics |
| `exec` | Execute AI tasks |
| `session-new` | Create persistent sessions |
| `session-close` | Cleanup resources |
| `status` | Query task/session state |
| `skills` | List available extensions |

## Security First

```python
# Input sanitization examples
✓ "Analyze this code"     # Allowed
✓ "Fix the bug in parser" # Allowed  
✗ "; rm -rf /"           # Blocked
✗ "$(whoami)"            # Blocked
```

## Extensible Skills

```bash
# Built-in skills
codebridge skills list

# Your custom skills
~/.codebridge/skills/
├── my-analysis.py
└── code-review.py
```

## License

MIT License - Free for personal and commercial use.

---
**Built for developers who demand more from AI coding assistants.**
