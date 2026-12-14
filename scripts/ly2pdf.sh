#!/usr/bin/env zsh
# Convert a LilyPond file to PDF using the brew-installed lilypond.
# Usage: ly2pdf.sh <file.ly>
# The PDF is written next to the input file.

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

# Output base name = input without extension, so the PDF lands beside the .ly file.
lilypond --pdf --output="${input:r}" "$input"
