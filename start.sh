#!/bin/bash
# Starts the task board and opens it in the browser.
# In the Terminal, inside this folder, type: bash start.sh

cd "$(dirname "$0")" || exit 1
url="http://localhost:8000"

if ! command -v php >/dev/null; then
  echo "PHP is not installed yet. On a Mac, type: brew install php"
  exit 1
fi

if ! php -m | grep -qi '^pdo_sqlite$'; then
  echo "Your PHP does not have pdo_sqlite. See README.md."
  exit 1
fi

if curl -s --noproxy '*' -o /dev/null "$url"; then
  echo "Something is already running at $url. Stop it with Control+C in its Terminal window, then try again."
  exit 1
fi

# "open" is the Mac command, "xdg-open" is the Linux one.
opener=$(command -v open || command -v xdg-open)
if [ -n "$opener" ]; then
  (sleep 1; "$opener" "$url" >/dev/null 2>&1) &
fi

echo "The task board is at $url. Press Control+C to stop it."
exec php -S localhost:8000
