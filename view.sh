#!/usr/bin/env bash
# Preview the site locally. Usage: ./view.sh [port]
set -euo pipefail

port="${1:-8000}"
url="http://localhost:${port}/"
root="$(cd "$(dirname "$0")" && pwd)"

# Open the browser once the server has had a moment to start.
( sleep 1
  if command -v open >/dev/null; then open "$url"
  elif command -v xdg-open >/dev/null; then xdg-open "$url"
  fi ) &

echo "Serving docs/ at $url (Ctrl+C to stop)"
# view_server.py: Python's static server, plus the range requests that let a video seek.
exec python3 "$root/view_server.py" "$root/docs" "$port"
