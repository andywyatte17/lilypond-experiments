\version "2.24.0"

#(set-global-staff-size 32)

\header {
  title = "While Shepherds Watched Their Flocks"
  subtitle = "1st Violin"
  tagline = ##f
}

% Upper voice (stems up)
upperVerse = {
  a4. a8 g4 f4 | bes4 bes a g | a4 c' c' b | c'2. a4 |
  d'4. c'8 bes4 a4 | g4 f e a | g4 f f e |
}
upperEnding = { f2.\fermata f4 | }
upperSix = { f1 | }

% Lower voice (stems down)
lowerVerse = {
  f4. f8 e4 d4 | d4 f f e | f4 e g g | e2. f4 |
  f4. f8 f4 f4 | e4 d cis c | e4 d d c |
}
lowerEnding = { c2.\fermata c4 | }
lowerSix = { c1 | }

upper = \transpose c c' {
  f4
  \repeat volta 6 { \upperVerse }
  \alternative {
    { \upperEnding }
    { \upperSix }
  }
}

lower = \transpose c c' {
  c4
  \repeat volta 6 { \lowerVerse }
  \alternative {
    { \lowerEnding }
    { \lowerSix }
  }
}

\score {
  \new Staff \with { instrumentName = "Violin" } <<
    \key f \major
    \time 4/4
    \partial 4
    \new Voice = "upper" { \voiceOne \upper }
    \new Voice = "lower" { \voiceTwo \lower }
  >>
  \layout { }
}
