#!/bin/bash
# fullstack-agent: give your AI a full stack — memory, voice, face, hands.
# Copyright (C) 2026 Jared Rhodenizer
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License as published
# by the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.
#
# You should have received a copy of the GNU Affero General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.
#
# SPDX-License-Identifier: AGPL-3.0-or-later

# Starts the agent's pieces, in the right order:
#   ai-visualizer (the face, opens in your browser)
#   barehands     (the hands, URL printed; open it when you want the board)
#   backtalk      (the voice, runs in this terminal; Ctrl-C stops EVERYTHING)
# Pieces you didn't install are skipped automatically.
#
#   ./start.sh                       everything, Claude brain
#   ./start.sh voice codex           Codex voice + face (no hands)
#   ./start.sh hands claude          Claude voice + hands (no face)
# Arguments may appear in either order. FULLSTACK_PROVIDER can set the
# standing default; explicit claude/codex wins.

HERE="$(cd "$(dirname "$0")" && pwd)"
HOME_DIR="$(dirname "$HERE")"
MODE="all"
PROVIDER="${FULLSTACK_PROVIDER:-claude}"
PIDS=()

for arg in "$@"; do
  case "$arg" in
    all|voice|hands) MODE="$arg" ;;
    claude|codex) PROVIDER="$arg" ;;
    *)
      echo "Usage: $0 [all|voice|hands] [claude|codex]" >&2
      exit 2
      ;;
  esac
done

case "$PROVIDER" in
  claude|codex) ;;
  *)
    echo "FULLSTACK_PROVIDER must be claude or codex" >&2
    exit 2
    ;;
esac

cleanup() {
  trap - EXIT INT TERM
  for p in "${PIDS[@]}"; do kill "$p" 2>/dev/null; done
  echo
  echo "agent stopped."
}
trap cleanup EXIT INT TERM

echo "fullstack-agent: starting from $HOME_DIR (brain: $PROVIDER)"

if [ -d "$HOME_DIR/ai-visualizer" ] && [ "$MODE" != "hands" ]; then
  (cd "$HOME_DIR/ai-visualizer" && exec python3 server.py) &
  PIDS+=($!)
  echo "  face:  starting (your browser opens on the visualizer)"
fi

if [ -d "$HOME_DIR/barehands" ] && [ "$MODE" != "voice" ]; then
  (cd "$HOME_DIR/barehands" && exec python3 server.py) &
  PIDS+=($!)
  echo "  hands: starting (open the printed URL in Chrome when you want the board)"
fi

if [ -d "$HOME_DIR/backtalk" ]; then
  echo "  voice: starting $PROVIDER (hold your talk key and speak; Ctrl-C here stops everything)"
  cd "$HOME_DIR/backtalk"
  if [ -x "./run-$PROVIDER.sh" ]; then
    "./run-$PROVIDER.sh"
  else
    ./run.sh --provider "$PROVIDER"
  fi
else
  echo
  echo "No voice installed; servers are up. Ctrl-C stops everything."
  wait
fi
