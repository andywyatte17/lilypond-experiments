\version "2.24.0"

\include "includes/hark_music.ly"

\header {
  title = "Hark the Herald Angels Sing"
  subtitle = "1st Violin"
  composer = "3 Verses (3rd vs is the descant)"
  tagline = "Transcribed, Transposed, and occasionally Arranged by Dave Arkell at 05-12-2026"
}

\score {
  \new Staff \with {
    instrumentName = "Violin"
  } {
    <<
      \new Voice = "upper" {
        \voiceOne
        \harkUpper
      }
      \new Voice = "lower" {
        \voiceTwo
        \harkLower
      }
    >>
    \new Voice = "descant" {
      \oneVoice
      \harkDescant
    }
  }
  \layout { }
  \midi { }
}
