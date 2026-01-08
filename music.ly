\version "2.24.1"

\paper {
  ragged-last-bottom = ##f
}

\header {
  title = "I’m Through with Love"
  meter = "Ballad"
  tagline = ""
  composer = "CASMA Jazz"
}

melody = \relative {
  \time 4/4
  \key f \major

  \mark \default

  \partial 8 f'8 |
  \repeat segno 2 {
    \repeat volta 2 {
      e4. d8 f4. d8 |
      e d \tuplet 3/2 { f d e~ } e4~ \tuplet 3/2 { e8 f fis } | \break
      g4. f8 a4. f8 |
      g f \tuplet 3/2 { a f g~ } g4~ \tuplet 3/2 { g8 a bes } | \break
      c4 a8 ees'~ ees4. d8 |
      c bes4.~ bes2 |
      \volta #'() { \codaMark 1 } \break
      \alternative {
        \volta 1 {
          r8 d, cis d bes'4 a8 c~ | c2. r8 f, |
        }
        \volta 2 {
          r8 d cis d bes'4 a8 f~ | f1 |
        }
      }
    } \break

    \section \mark \default
    r8 a b a c c4 c8 |
    a b a c~ c2 | \break
    r8 a b a c c4 c8 |
    a b a c~ c2 | \break
    r8 c d c e e4 e8 |
    e4 e8 d~ d g,8 a c~ | \break
    c4. c8 bes4. bes8 |
    a4. a8 g4. f8 |
    \section \volta #'() { \sectionLabel "Coda" }
  } \break
  
  r8 d cis d bes'4 a4 | f1 |
  \fine
}

harmony = \chordmode {
  \key f \major

  \partial 8 s8 |
  \repeat segno 2 {
    \repeat volta 2 {
      f2:7+ d:m7 |
      g:m7 c:7 |
      c:m7 f:7 |
      bes:7+ ees:7 |
      a:m7 d:7.9- |
      g:m7 d:5+.7 |
      \volta #'() { \codaMark 1 }
      \alternative {
        \volta 1 {
          g2:m7 c:7 | a4:m7 d:7 g:7 c:7 |
        }
        \volta 2 {
          g2:m7 c:7 | f:7+ b4:m7.5- e:7 |
        }
      } \break
    }

    \section \mark \default
    a2:m a:m5+ |
    a:m6 a:m5+ |
    a2:m a:m5+ |
    a:m6 a:m5+ |
    c/g a:m7 |
    d:m7 g:7 |
    a:m7 d:7.9- |
    g:m7 c:7 |
    \section \volta #'() { \sectionLabel "Coda" }
  }

  g2:m7 c:7 | f1:6.9 |
  \fine
}
