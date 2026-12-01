#!/bin/bash
# Copy the presentation from the final build into public/ (what the Worker serves, GitHub holds,
# and the Graystone site embeds at /talks/machine-metacognition/deck/?embed=1). Two changes only:
# the page title, and web-additions.html inserted before </head> (embed mode and on-screen controls).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="$here/../waterloo-build-v17-panel-final/dist/index.html"
python3 - "$src" "$here/web-additions.html" "$here/public/index.html" <<'PY'
import re, sys
src, add, out = sys.argv[1:4]
s = open(src, encoding='utf-8').read()
s, n1 = re.subn(r'<title>[^<]*</title>', '<title>Measuring machine metacognition · Eric Gladstone</title>', s, count=1)
assert n1 == 1 and s.count('</head>') == 1
s = s.replace('</head>', open(add, encoding='utf-8').read() + '</head>')
open(out, 'w', encoding='utf-8').write(s)
PY
echo "synced $(find "$here/public" -type f | wc -l | tr -d ' ') file(s)"
