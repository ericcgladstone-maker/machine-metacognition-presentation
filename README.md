# Measuring machine metacognition

Eric Gladstone · Research discussion · Wisdom and Culture Lab · University of Waterloo · December 2026.

A research discussion on measuring machine metacognition, here defined as how accurately a model can describe the influence of evidence on its own judgments. It begins with an experimental system for studying interacting AI agents and several studies conducted with it, then proposes extending the same controlled comparisons to the machine's own account of its informational environment, its judgments, and their revision. The numerical forecasting example is hypothetical.

- **Live:** https://machinemetacognition.eric-c-gladstone.workers.dev
- **Also at:** https://graystoneindustries.co/talks/#machine-metacognition (embedded)

## Use

The presentation runs in the same player as the Sandia talk: ▶ plays it with the spoken text beside the slides, ‹ › step one passage at a time, and the menu below jumps to any slide. The speed menu sets the pace. Each research question plays its question and demonstration as one page. `?embed=1` hides the page header and the full spoken text.

Run locally with any static server, for example `python3 -m http.server 8990 --directory public`.

## Files

`public/` is the whole site: the Sandia player (`index.html`, `player.js`, `player.css`, with `player.js` and `player.css` byte-identical to that talk's), `timeline.js` (built from Eric's spoken transcript, `24-SPEAKING-TRANSCRIPT.md` in the project folder, timed at 145 words per minute), and the stage (`deck/index.html`, the final build's deck in one self-contained file, with its narration panel hidden and its pages counted as the talk's 21 stops). `sync.sh` assembles it from `player-src/` and the final build.
