#!/bin/bash
# Assemble public/ (what the Worker serves, GitHub holds, and the Graystone site embeds at
# /talks/machine-metacognition/?embed=1):
#   index.html, player.js, player.css   the Sandia talk's player (player.js and player.css byte-identical)
#   timeline.js                          built from ../24-SPEAKING-TRANSCRIPT.md
#   deck/index.html                      the final build's deck, retitled, with player mode inserted
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../waterloo-build-v17-panel-final/dist/index.html"
mkdir -p "$here/public/deck"
~/.local/node/bin/node "$here/player-src/build-timeline.mjs"
cp "$here/player-src/index.html" "$here/player-src/player.js" "$here/player-src/player.css" "$here/player-src/timeline.js" "$here/public/"
python3 - "$src" "$here/player-src/deck-player-mode.html" "$here/public/deck/index.html" <<'PY'
import re, sys
src, add, out = sys.argv[1:4]
s = open(src, encoding='utf-8').read()
s, n1 = re.subn(r'<title>[^<]*</title>', '<title>Measuring machine metacognition · Eric Gladstone</title>', s, count=1)
assert n1 == 1 and s.count('</body>') == 1
s = s.replace('</body>', open(add, encoding='utf-8').read() + '</body>')
open(out, 'w', encoding='utf-8').write(s)
PY
echo "synced $(find "$here/public" -type f | wc -l | tr -d ' ') files"
