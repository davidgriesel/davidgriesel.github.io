#!/bin/zsh
# Double-click in Finder to preview the site on this computer, drafts and sample content included.
# Terminal opens, the preview starts and the browser opens it at http://localhost:1313/.
# The preview reloads by itself when a file changes. Close the Terminal window, or press Ctrl+C in it, to stop it.

cd "$(dirname "$0")" || exit 1
# A Terminal opened from Finder may not have Homebrew's programs (hugo) on its path yet.
export PATH="/opt/homebrew/bin:$PATH"
url="http://localhost:1313/"

if curl -s -o /dev/null "$url"; then
  echo "The preview is already running. Opening $url"
  open "$url"
  exit 0
fi

echo "Starting the local preview. Leave this window open while you look at the site."
echo "Press Ctrl+C here, or close the window, to stop it."
echo

# Open the browser once the preview answers, at most 30 seconds from now.
( for i in {1..60}; do
    if curl -s -o /dev/null "$url"; then open "$url"; exit 0; fi
    sleep 0.5
  done ) &

exec ./preview.sh
