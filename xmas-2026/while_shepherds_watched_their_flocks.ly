\version "2.24.0"

#(set-global-staff-size 32)

\include "includes/shepherds_music.ly"

\header {
  title = "While Shepherds Watched Their Flocks"
  subtitle = "1st Violin"
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \shepUpper }
    \new Voice = "lower" { \voiceTwo \shepLower }
  >>
  \layout { }
}
