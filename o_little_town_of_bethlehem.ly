\version "2.24.0"

\header {
  title = "O Little Town of Bethlehem"
  subtitle = "1st Violin"
  tagline = ##f
}

% Upper voice (melody, stems up)
upBody = {
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g | r2. r4 |
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g | r2. f8 a8 |
  c4. d8 c8 bes8 a8 g8 | f8 g8 a8 bes8 c4 r4 | f4 a g f | r2 r2 |
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g |
}
upEndOne = { f2.\fermata r4 | }
upEndTwo = { f1 | }

% Lower voice (stems down)
lowBody = {
  c4 d c d8 e8 | f4 f e d | d4 f f e | f2. c4 |
  c4 d c d8 e8 | f4 f e d | d4 f f e | f2. f4 |
  e4. d8 e4 c4 | c4 f e c | c4 c bes a8 bes8 | c2 c2 |
  c4 d c d8 e8 | f4 f e d | d4 f f e |
}
lowEndOne = { f2.\fermata c4 | }
lowEndTwo = { f1 | }

upper = \relative c' {
  c4
  \repeat unfold 3 { \upBody \upEndOne }
  \upBody \upEndTwo
}

lower = \relative c' {
  r4
  \repeat unfold 3 { \lowBody \lowEndOne }
  \lowBody \lowEndTwo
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
