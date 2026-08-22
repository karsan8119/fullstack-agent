@echo off
rem fullstack-agent: give your AI a full stack — memory, voice, face, hands.
rem Copyright (C) 2026 Jared Rhodenizer
rem
rem This program is free software: you can redistribute it and/or modify
rem it under the terms of the GNU Affero General Public License as published
rem by the Free Software Foundation, either version 3 of the License, or
rem (at your option) any later version.
rem
rem This program is distributed in the hope that it will be useful,
rem but WITHOUT ANY WARRANTY; without even the implied warranty of
rem MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
rem GNU Affero General Public License for more details.
rem
rem You should have received a copy of the GNU Affero General Public License
rem along with this program. If not, see <https://www.gnu.org/licenses/>.
rem
rem SPDX-License-Identifier: AGPL-3.0-or-later

rem Starts the agent's pieces. Each server gets its own window;
rem close the windows (or this one for the voice) to stop.
rem   start.bat                       everything, Claude brain
rem   start.bat voice codex           Codex voice + face (no hands)
rem   start.bat hands claude          Claude voice + hands (no face)

set "MODE=all"
if defined FULLSTACK_PROVIDER (
  set "PROVIDER=%FULLSTACK_PROVIDER%"
) else (
  set "PROVIDER=claude"
)

:parse_args
if "%~1"=="" goto args_done
if /i "%~1"=="all" set "MODE=all"& shift & goto parse_args
if /i "%~1"=="voice" set "MODE=voice"& shift & goto parse_args
if /i "%~1"=="hands" set "MODE=hands"& shift & goto parse_args
if /i "%~1"=="claude" set "PROVIDER=claude"& shift & goto parse_args
if /i "%~1"=="codex" set "PROVIDER=codex"& shift & goto parse_args
echo Usage: %~nx0 [all^|voice^|hands] [claude^|codex]
exit /b 2

:args_done
if /i not "%PROVIDER%"=="claude" if /i not "%PROVIDER%"=="codex" (
  echo FULLSTACK_PROVIDER must be claude or codex
  exit /b 2
)

cd /d "%~dp0.."

echo fullstack-agent: brain is %PROVIDER%

if exist "ai-visualizer\" if /i not "%MODE%"=="hands" (
  echo   face:  starting
  start "agent face" cmd /c "cd ai-visualizer && run.bat"
)

if exist "barehands\" if /i not "%MODE%"=="voice" (
  echo   hands: starting
  rem if errorlevel reads the where result at run time. A percent-style
  rem check here would expand when this block is parsed and test a stale value.
  where py >nul 2>nul
  if errorlevel 1 (
    start "agent hands" cmd /c "cd barehands && python server.py"
  ) else (
    start "agent hands" cmd /c "cd barehands && py server.py"
  )
)

if exist "backtalk\" (
  echo   voice: starting %PROVIDER% in this window. Close it to hang up.
  cd backtalk
  rem Self-repair: reconcile the voice line's packages before launch
  rem (fast when current; heals a half-installed environment).
  uv sync -q --inexact >nul 2>nul
  set "BT_CONFIG=backtalk.json"
  if /i "%PROVIDER%"=="claude" if exist "backtalk-claude.json" set "BT_CONFIG=backtalk-claude.json"
  if /i "%PROVIDER%"=="codex" if exist "backtalk-codex.json" set "BT_CONFIG=backtalk-codex.json"
  uv run python -m backtalk.main --config "%BT_CONFIG%" --provider "%PROVIDER%"
  rem A clean goodbye exits 0 and the window may close. An error exits
  rem nonzero, and the window HOLDS so the message can be read.
  if errorlevel 1 (
    echo.
    echo   The voice line stopped with an error. The message is above.
    echo   The log lives in backtalk\logs\backtalk-%PROVIDER%.log
    pause
  )
)
