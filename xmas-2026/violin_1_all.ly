\version "2.24.0"

\include "shepherds_music.ly"
\include "bethlehem_music.ly"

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
  \header { piece = \markup { \fontsize #3 \bold "While Shepherds Watched Their Flocks" } }
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \shepUpper }
    \new Voice = "lower" { \voiceTwo \shepLower }
  >>
  \layout { #(layout-set-staff-size 32) }
}

\markup \vspace #3

\score {
  \header { piece = \markup { \fontsize #3 \bold "O Little Town of Bethlehem" } }
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \olttUpper }
    \new Voice = "lower" { \voiceTwo \olttLower }
  >>
  \layout { #(layout-set-staff-size 32) }
}
