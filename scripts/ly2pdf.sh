#!/usr/bin/env zsh
# Convert a LilyPond file to PDF using the brew-installed lilypond.
# Usage: ly2pdf.sh <file.ly>
# The PDF (and MIDI, if the score asks for it) is written to a 'pdfs' folder
# next to the input file.

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <file.ly>" >&2
  exit 2
fi

input="$1"
if [[ ! -f "$input" ]]; then
  echo "File not found: $input" >&2
  exit 1
fi

# brewin is a function in ~/.zsh-common that adds the brew bin dir to PATH.
source "${HOME}/.zsh-common"
brewin

if ! command -v lilypond >/dev/null 2>&1; then
  echo "lilypond not found. Install it with: brewin && brew install lilypond" >&2
  exit 1
fi

# Output base name = input name without extension, inside the 'pdfs' folder.
outdir="${input:h}/pdfs"
mkdir -p "$outdir"
lilypond --pdf --output="${outdir}/${input:t:r}" "$input"
