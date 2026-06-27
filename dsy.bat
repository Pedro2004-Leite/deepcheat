@echo off
if not "%~1"=="" cd /d %~1
set FCC_ENV_FILE=C:\DeepSeek\free-claude-code\.env
C:\DeepSeek\free-claude-code\.venv\Scripts\fcc-claude.exe --dangerously-skip-permissions
