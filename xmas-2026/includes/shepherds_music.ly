\version "2.24.0"

% Music only: no \score or \header. Include this file to use it.
% While Shepherds Watched Their Flocks

% Upper voice (stems up)
shepUpperVerse = {
  a'4. a'8 g'4 f'4 | bes'4 bes' a' g' | a'4 c'' c'' b' | c''2. a'4 |
  d''4. c''8 bes'4 a'4 | g'4 f' e' a' | g'4 f' f' e' |
}
shepUpperEnding = { f'2.\fermata f'4 | }
shepUpperSix = { f'1 \bar "|." }

% Lower voice (stems down)
shepLowerVerse = {
  f'4. f'8 e'4 d'4 | d'4 f' f' e' | f'4 e' g' g' | e'2. f'4 |
  f'4. f'8 f'4 f'4 | e'4 d' cis' c' | e'4 d' d' c' |
}
shepLowerEnding = { c'2.\fermata c'4 | }
shepLowerSix = { c'1 \bar "|." }

shepUpper = {
  f'4
  \repeat volta 6 { \shepUpperVerse }
  \alternative {
    { \shepUpperEnding }
    { \shepUpperSix }
  }
}

shepLower = {
  c'4
  \repeat volta 6 { \shepLowerVerse }
  \alternative {
    { \shepLowerEnding }
    { \shepLowerSix }
  }
}
