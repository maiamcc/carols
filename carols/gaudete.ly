\version "2.26.0"  % necessary for upgrading to future LilyPond versions.

\include "header.ly"

\header {
  title = "Gaudete"
  composer = "Trad., 16th cen."
}

global= {
  \preamble
  \key a \minor
}

cantusMusic = \relative a' {
  \time 5/4
  a4^\markup{\bold Chorus} a g a8 b c4 
  \override Staff.TimeSignature.style = #'numbered
  \time 4/4
  c8 b4 a8 g4 g | 
  g a b4. a8 
  \time 5/4
  g4 a8 b4 a8 g4 a
  \override Staff.TimeSignature.break-visibility = ##(#f #f #f)
  \bar ":|." \break

  %  verse
  \override Staff.TimeSignature.style = #'numbered
  \time 4/4
  a8^\markup{Solo} a g a c b a4 | a8 f e f d4 d | \break
  d8 d f d f g a4 | c8 a b c a4 a
  \bar "|."
}

altusMusic = \relative c' {
  \time 5/4
  e4 e e f8 g g4 
  \override Staff.TimeSignature.style = #'numbered
  \time 4/4
  g8 g4 a8 e4 e | e e g4. a8 
  \time 5/4
  e4 d8 d4 g8 d4 e 
  \bar ":|."
  s1*4/4 | s1*4/4 | s1*4/4 | s1*4/4 |
}

tenorMusic = \relative c' {
  \time 5/4
  c4 c b c8 d e4 
  \override Staff.TimeSignature.style = #'numbered
  \time 4/4
  e8 d4 c8 b4 b | b c d4. c8 
  \time 5/4
  b4 c8 d4 c8 b4 c 
  \bar ":|."
  \override Staff.TimeSignature.break-visibility = ##(#f #f #f)
  s1*4/4 | s1*4/4 | s1*4/4 | s1*4/4 |
}

bassusMusic = \relative c {
  \time 5/4
  a4 a e' e8 d c4
  \override Staff.TimeSignature.style = #'numbered
  \time 4/4
  a8 d4 d8 e4 e | e c g4. g8
  \time 5/4
  e4 g8 g4 g8 e4 a
  \bar ":|."
  s1*4/4 | s1*4/4 | s1*4/4 | s1*4/4 |
}

wordsChorus = \lyricmode {
  Gau -- de -- te, Gau -- de -- te! Chri -- stus est na -- tus
  Ex Ma -- ri -- a Vir -- gi -- ne: gau -- de -- te!
}

wordsVerseA = \lyricmode {
  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  \set stanza = "1."
  Tem -- pus ad -- est gra -- ti -- ae, Hoc quod op -- ta -- ba -- mus
  Car -- mi -- na lae -- ti -- ti -- ae De -- vo -- te red -- da -- mus.
}

wordsVerseB = \lyricmode {
  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  \set stanza = "2."
  De -- us ho -- mo fac -- tus est, na -- tu -- ra mi -- ran -- te
  Mun -- dus re -- no -- va -- tus est a Chri -- sto reg -- nan -- te.
}

wordsVerseC = \lyricmode {
  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  \set stanza = "3."
  Eze -- chi -- e -- lis por -- \skip 8 ta clau -- sa per -- tran -- si -- tur
  Un -- de lux est or -- \skip 8 ta Sa -- lus in -- ve -- ni -- tur.
}

wordsVerseD = \lyricmode {
  _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
  \set stanza = "4."
  Er -- go nos -- tra con -- ci -- o Psal -- lat iam in lus -- tro
  Be -- ne -- di -- cat Do -- mi -- no Sa -- lus Re -- gi nos -- tro.
}


\layout {
  \context {
    \Staff \RemoveEmptyStaves
    \override VerticalAxisGroup.remove-first = ##t
  }
}

\score {
<<
  \context ChoirStaff <<
    \context Staff = treble <<
      \context Voice = cantus { \voiceOne << \global \cantusMusic >> }
      \context Voice = altus { \voiceTwo << \global \altusMusic >> }
    >>
  \context Lyrics = chorusLyrics { s1 }
  \context Lyrics = verseLyricsA  \lyricsto "cantus" \wordsVerseA
  \context Lyrics = verseLyricsB  \lyricsto "cantus" \wordsVerseB
  \context Lyrics = verseLyricsC  \lyricsto "cantus" \wordsVerseC
  \context Lyrics = verseLyricsD  \lyricsto "cantus" \wordsVerseD


  \context Staff = bass <<
    \clef bass
      \context Voice = tenor { \voiceOne << \global \tenorMusic >> }
      \context Voice = bassus { \voiceTwo << \global \bassusMusic >> }
    >>
  >>
  \context Lyrics = chorusLyrics \lyricsto "cantus" \wordsChorus

>>

}

