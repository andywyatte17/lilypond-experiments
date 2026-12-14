\version "2.24.0"

\include "includes/shepherds_music.ly"
\include "includes/bethlehem_music.ly"
\include "includes/angels_music.ly"
\include "includes/hark_music.ly"

\header {
  title = "Christmas Carols"
  subtitle = "1st Violin"
  tagline = ##f
}

% ---------------------------------------------------------------
% Scores
% ---------------------------------------------------------------

\markup \vspace #2

\score {
  \header { piece = \markup { \fontsize #3 \bold "While Shepherds Watched Their Flocks (6v)" } }
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \shepUpper }
    \new Voice = "lower" { \voiceTwo \shepLower }
  >>
  \layout { #(layout-set-staff-size 32) }
  \midi { }
}

\markup \vspace #3

\score {
  \header { piece = \markup { \fontsize #3 \bold "O Little Town of Bethlehem (4v)" } }
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \olttUpper }
    \new Voice = "lower" { \voiceTwo \olttLower }
  >>
  \layout { #(layout-set-staff-size 32) }
  \midi { }
}

\markup \vspace #3

\score {
  \header { piece = \markup { \fontsize #3 \bold "Angels From the Realms of Glory (5v)" } }
  \new Staff \with { instrumentName = "Violin" } <<
    \key g \major
    \time 4/4
    \new Voice = "upper" { \voiceOne \angelsUpper }
    \new Voice = "lower" { \voiceTwo \angelsLower }
  >>
  \layout { #(layout-set-staff-size 32) }
  \midi { }
}

\pageBreak

\score {
  \header { piece = \markup { \fontsize #3 \bold "Hark the Herald Angels Sing" } }
  \new Staff \with { instrumentName = "Violin" } {
    \key f \major
    \time 4/4
    <<
      \new Voice = "upper" { \voiceOne \harkUpper }
      \new Voice = "lower" { \voiceTwo \harkLower }
    >>
    \new Voice = "descant" { \oneVoice \harkDescant }
  }
  \layout { #(layout-set-staff-size 32) }
  \midi { }
}
