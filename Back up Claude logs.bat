@echo off
title Back up Claude logs
rem Copies Claude Code conversation logs (*.jsonl) and memory notes (*.md)
rem for every project into this folder. Only new and changed files are
rem copied; nothing here is ever deleted, even after Claude Code removes
rem its own old logs.

set "SOURCE=%USERPROFILE%\.claude\projects"
set "TARGET=%~dp0projects"

if not exist "%SOURCE%" (
  echo No Claude Code logs found in %SOURCE%.
  pause
  exit /b 1
)

robocopy "%SOURCE%" "%TARGET%" *.jsonl *.md /S /XO /R:2 /W:2 /NP /NFL /NDL
if errorlevel 8 (
  echo.
  echo Something went wrong while copying. See the messages above.
  pause
  exit /b 1
)
rem The window closes as soon as the copying is done (Dani, 5 December 2026:
rem "as soon as it's done working"). Until then it waited 1.5 seconds, and
rem 3 before 31 October 2026. It stays open only when something goes wrong.
exit /b 0
