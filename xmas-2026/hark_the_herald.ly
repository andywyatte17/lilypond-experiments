\version "2.24.0"

\header {
  title = "Hark the Herald Angels Sing"
  subtitle = "1st Violin"
  composer = "3 Verses (3rd vs is the descant)"
  tagline = "Transcribed, Transposed, and occasionally Arranged by Dave Arkell at 05-12-2026"
}

upper = {
  \key f \major
  \time 4/4

  % Bars 1-5
  c'4 f'4 f'4. e'8 |
  f'4 a'4 a'4 g'4 |
  c''4 c''4 c''4. bes'8 |
  a'4 g'4 a'2 |
  c'4 f'4 f'4. e'8 |

  % Bars 6-11
  f'4 a'4 a'4 g'4 |
  c''4 g'4 g'4. e'8 |
  e'4 d'4 c'2 |
  c''4 c''4 c''4 f'4 |
  bes'4 a'4 a'4 g'4 |
  c''4 c''4 c''4 f'4 |

  % Bars 12-17
  bes'4 a'4 a'4 g'4 |
  d''4 d''4 d''4 c''4 |
  bes'4 a'4 bes'2 |
  g'4 a'8 bes'8 c''4. f'8 |
  f'4 g'4 a'2 |
  d''4. d''8 d''4 c''4 |

  % Bars 18-20
  bes'4 a'4 bes'2 |
  g'4 a'8 bes'8 c''4. f'8 |
  f'4 g'4 f'2\fermata \bar ":|."

  % Bars 21-23
  c''4 a'4 a'4 c''4 |
  c''4 f''4 f''4 e''4 |
  f''4 c''4 d''8 e''8 f''4 |

  % Bars 24-29
  c''4. bes'8 a'2 |
  c''4 a'4 a'4 g'4 |
  f'4 a'4 d''2 |
  c''4 d''4 e''8 d''8 c''8 b'8 |
  a'4 b'4 c''2 |
  c''4 c''4 c''4 bes'8 a'8 |

  % Bars 30-35
  g'4 f'4 f'4 e'4 |
  c''4 c''4 c''4 bes'8 a'8 |
  c''8 d''8 e''8 f''8 f''4 e''4 |
  d''4 d''4 g''4 f''8 ees''8 |
  d''4. c''8 bes'2 |
  c''4 c''4 f''4 e''8 d''8 |

  % Bars 36-40
  c''4. bes'8 a'2 |
  d''4. d''8 ees''4 ees''4 |
  d''8 ees''8 d''8 c''8 bes'4 d''4 |
  g''8 f''8 e''8 d''8 c''8 bes'8 a'8 bes'8 |
  c''8 d''8 e''4 f''2 \bar "|."
}

lower = {
  \key f \major
  \time 4/4

  % Bars 1-5
  c'4 c'4 c'4. c'8 |
  c'4 f'4 f'4 e'4 |
  f'4 e'4 d'4 g'4 |
  f'4 e'4 f'2 |
  c'4 c'4 c'4. bes8 |

  % Bars 6-11
  a4 f'4 f'2 |
  e'4 d'4 e'4. c'8 |
  c'4 b4 c'2 |
  c'4 c'4 c'4 f'4 |
  g'4 f'4 f'4 e'4 |
  c'4 c'4 c'4 f'4 |

  % Bars 12-17
  g'4 f'4 f'4 e'4 |
  bes'4 bes'4 bes'4 a'4 |
  g'4 fis'4 g'2 |
  e'2 f'4 c'4 |
  c'4 e'4 f'2 |
  d'1~ |

  % Bars 18-20
  d'4 fis'4 g'2 |
  c'4 e'4 a'4. c'8 |
  c'4 e'4 f'2\fermata \bar ":|."

}

\score {
  \new Staff \with {
    instrumentName = "Violin"
  } <<
    \new Voice = "upper" {
      \voiceOne
      \upper
    }
    \new Voice = "lower" {
      \voiceTwo
      \lower
    }
  >>
  \layout { }
  \midi { }
}