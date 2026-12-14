\version "2.24.0"

\header {
  title = "Angels From the Realms of Glory"
  subtitle = "Violins"
  composer = "5 Verses"
  tagline = "Transcribed, Transposed, and occasionally Arranged by Dave Arkell at 05-12-2026"
}

melody = \relative c'' {
  \key g \major
  \time 4/4

  % Bar Intro 1-4
  b4^\markup \column { "Intro..." "Intro..." } b b d |
  d4. c8 b4 g |
  b4 a b d |
  b4. a8 g2 \bar "|:"

  % Bar 1-5
  b4 b b d |
  d4. c8 b4 g |
  b4 a b d |
  b4. a8 g2 |
  b4 b b d |

  % Bar 6-10
  d4. c8 b4 g |
  b4 a b d |
  b4. a8 g2^\markup \column { "Intro end" "Intro end" } |
  d'2 e8 d c b |
  c2 d8 c b a |

  % Bar 11-15
  b2 c8 b a g |
  a4. a8 d,2 |
  g4 a b c |
  b2 a |
  d2 e8 d c b |

  % Bar 16-21
  c2 d8 c b a |
  b2 c8 b a g |
  a4. a8 d,2 |
  g4 a b c |
  b2 a |
  g1\fermata \bar ":|."
}

harmony = {
  \key g \major
  \time 4/4

  % Bar Intro 1-4
  b'4 a'4 g'4 a'8 fis'8 |
  e'4 fis'4 d'4 d'4 |
  g'4 e'4 d'4 fis'4 |
  e'4 fis'4 b2 \bar "|:"

  % Bar 1-5
  g'4 a'8 g'8 fis'8 e'8 d'4 |
  b'4 a'4 g'4 a'8 fis'8 |
  e'4 fis'4 d'4 d'4 |
  g'4 e'4 d'4 fis'4 |
  e'4 fis'4 b2 |

  % Bar 6-10
  g'4 a'4 fis'4 e'4 |
  g'4 fis'4 g'4 e'4 |
  fis'8 e'8 d'8 c'8 b2 |
  b'8 c''8 b'8 a'8 gis'2 |
  a'2 a'4 fis'4 |

  % Bar 11-15
  g'8 a'8 g'8 fis'8 g'4 e'4 |
  fis'8 e'8 d'8 cis'8 d'2 |
  e'4 fis'4 g'4 e'4 |
  g'2 fis'2 |
  b'8 c''8 b'8 a'8 gis'2 |

  % Bar 16-21
  a'2 a'4 fis'4 |
  g'8 a'8 g'8 fis'8 g'4 e'4 |
  d'8 cis'8 b8 cis'8 d'2 |
  d'4 e'8 fis'8 g'4 a'4 |
  g'4 a'8 g'8 fis'4 e'8 fis'8 |
  d'1\fermata \bar ":|."
}

\score {
  \new Staff \with { instrumentName = "Violin" } <<
    \key g \major
    \time 4/4
    \new Voice = "upper" { \voiceOne \melody }
    \new Voice = "lower" { \voiceTwo \harmony }
  >>
  \layout { }
}
