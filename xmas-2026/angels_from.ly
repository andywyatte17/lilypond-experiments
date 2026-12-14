\version "2.24.0"

\include "includes/angels_music.ly"

\header {
  title = "Angels From the Realms of Glory"
  subtitle = "Violins"
  composer = "5 Verses"
  tagline = "Transcribed, Transposed, and occasionally Arranged by Dave Arkell at 05-12-2026"
}

\score {
  \new Staff \with { instrumentName = "Violin" } <<
    \key g \major
    \time 4/4
    \new Voice = "upper" { \voiceOne \angelsUpper }
    \new Voice = "lower" { \voiceTwo \angelsLower }
  >>
  \layout { }
}
