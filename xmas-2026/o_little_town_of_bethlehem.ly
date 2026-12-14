\version "2.24.0"

#(set-global-staff-size 24)

\include "includes/bethlehem_music.ly"

\header {
  title = "O Little Town of Bethlehem"
  subtitle = "1st Violin"
  tagline = ##f
}

\score {
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \olttUpper }
    \new Voice = "lower" { \voiceTwo \olttLower }
  >>
  \layout { }
}
