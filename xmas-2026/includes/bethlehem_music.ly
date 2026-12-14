\version "2.24.0"

% Music only: no \score or \header. Include this file to use it.
% O Little Town of Bethlehem

% Upper voice (melody, stems up)
olttUpBody = {
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g | f2. c4 |
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g | f2. f8 a8 |
  c4. d8 c8 bes8 a8 g8 | f8 g8 a8 bes8 c4 c,4 | f4 a g f | c2 c2 |
  f4 f f g | a8 g a bes c4 a | bes4 a8 f g4 g |
}
olttUpEndOne = { f2.\fermata c4 | }
olttUpEndTwo = { f1 \bar "|." }

% Lower voice (stems down)
olttLowBody = {
  c4 d c d8 e8 | f4 f e d | d4 f f e | f2. c4 |
  c4 d c d8 e8 | f4 f e d | d4 f f e | f2. f4 |
  e4. d8 e4 c4 | c4 f e c | c4 c bes a8 bes8 | c2 c2 |
  c4 d c d8 e8 | f4 f e d | d4 f f e |
}
olttLowEndOne = { f2.\fermata c4 | }
olttLowEndTwo = { f1 \bar "|." }

olttUpper = \relative c' {
  c4
  \repeat volta 4 { \olttUpBody }
  \alternative {
    { \olttUpEndOne }
    { \olttUpEndTwo }
  }
}

olttLower = \relative c' {
  r4
  \repeat volta 4 { \olttLowBody }
  \alternative {
    { \olttLowEndOne }
    { \olttLowEndTwo }
  }
}
