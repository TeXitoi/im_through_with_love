\version "2.24.1"

\include "music.ly"

\header {
  instrument = "B♭"
}

\score {
  \transpose bes c'
  \new PianoStaff <<
    \new ChordNames { \harmony }
    \new Staff  \with { \consists "Volta_engraver" } <<
      \new Voice \melody
    >>
  >>
  \layout { \context { \Score \remove "Volta_engraver" } }
}
