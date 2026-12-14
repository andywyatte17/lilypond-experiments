#!/usr/bin/env zsh
# Convert a LilyPond file to PDF using the brew-installed lilypond.
# Usage: ly2pdf.sh <file.ly>
# The PDF is written to a 'pdfs' folder next to the input file.
# The MIDI file, if the score asks for it, is written to a 'midi' folder
# beside the 'pdfs' folder.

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
midi_dir="${input:h}/midi"
lilypond --pdf --output="${outdir}/${input:t:r}" "$input" || exit $?

# LilyPond writes the MIDI files beside the PDF. Move them to the midi folder.
# A file with several scores gives name.midi or name-1.midi, name-2.midi, ...
midi_files=("${outdir}/${input:t:r}".midi(N) "${outdir}/${input:t:r}"-*.midi(N))
if (( ${#midi_files} > 0 )); then
  mkdir -p "$midi_dir"
  mv -f "${midi_files[@]}" "$midi_dir/"
fi
