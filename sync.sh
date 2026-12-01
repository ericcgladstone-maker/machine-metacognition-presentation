#!/bin/bash
# Copy the presentation from the final build into public/ (what the Worker serves, GitHub holds,
# and the Graystone site embeds at /talks/machine-metacognition/deck/). Only the page title changes.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../waterloo-build-v17-panel-final/dist/index.html"
sed 's#<title>[^<]*</title>#<title>Measuring machine metacognition · Eric Gladstone</title>#' "$src" > "$here/public/index.html"
grep -c '<title>Measuring machine metacognition · Eric Gladstone</title>' "$here/public/index.html" >/dev/null
echo "synced $(find "$here/public" -type f | wc -l | tr -d ' ') file(s)"
