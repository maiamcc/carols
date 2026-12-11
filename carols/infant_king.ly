\header {
  filename = "infant_king.ly"
  enteredby = "Maia McCormick"
  composer = "Trad. Basque"
  arranger = "arr. Edgar Pettman"
  poet = "trans. Sabine Baring-Gould (1834-1924)"
  title = "The Infant King"
  maintainer = "Maia McCormick"
  maintainerEmail = "maia.mcc@gmail.com"
  lastupdated = "2021/Nov/15"
}

\version "2.26.0"

\include "header.ly"

global= {
  \key f \major
  \time 6/8
}

sop = \context Voice = "sop" {
  \relative c' {
    \voiceOne
    % Sing lullaby
    f8 g e f4. |
    % Lullaby baby, now reclining
    g8 a bes c4 d8 | c4 bes8 a8( g) a | \break
    % Sing lullaby
    f g e f4. |

    % Hush, do not wake the infant king
    bes8 a bes g4 c8 | b( c) d c4. | \break
    % Angels are watching, stars are shining
    c8 d e f4 c8 | d4 bes8 c4 a8 | \break
    % Over the place where
    c bes a g4 a8 |
    % he is lying
    \time 9/8 f( g) a g4. c,4. |
    % Sing lullaby
    f ~ f8 g e f4.
    \bar "|."
  }
}

alto=\context Voice = "alto"   {
  \relative c' {
    \voiceTwo
    c8 d bes c4. |
    c8 f f e4 f8 | f4 f16( g) f8( e) e |
    d d c c4. |

    % Hush, do not wake...
    f8 e f e4 g8 | f4 f8 e4. |
    f8 f g f4 f8 | f4 g8 e4 f8 |
    g8 g f e4 e8 |
    \time 9/8 d4 e8 d4. c |
    r c8 d c c4.

  }
}

tenor = \context Voice = "tenor"   {
  \relative c' {
    \voiceOne
    a8 bes g a4. |
    c8 c f, g4 bes8 | c4 d16( c) c4 c8 |
    a8 bes g a4. |

    % Hush, do not wake...
    bes8 c d c4 c8 | d( c) b c4. |
    c8 bes bes c4 c8 | bes4 d8 c4 c8 |
    c8 c c c4 a8 |
    \time 9/8 a4 a8 bes4. g |
    s c8 bes g a4.
    \bar "|."
  }

}

bass = \context Voice = "bass"   {
  \relative c {
    \voiceTwo
    f8 f f f4. |
    e8 f d c4 bes8 | a4 d16( e) f8( c) a |
    d bes c f4. |

    % Hush, do not wake...
    d8 c bes c4 e8 | d4 g8 c,8( c' bes!) |
    a bes g a4 a8 | bes4 g8 a4 f8 |
    e e f c4 c8 |
    \time 9/8 d4 c8 bes4. e |
    d\rest a8 bes c <<c4. f,4.>>
  }
}
accomp=\chordmode {

}
stanzaa = \lyricmode {
  \repeat unfold 4 { \skip 1 }
  \set stanza = "1."
  Lul -- la -- by ba -- by,
  now re -- clin -- ing,
  Sing lul -- la -- by!

  Hush, do not wake the
  In -- fant King.
  An -- gels are watch -- ing,
  stars are shin -- ing
  O -- ver the place where
  He is ly -- ing:
}

stanzab = \lyricmode {
  Sing lul -- la -- by!
  \set stanza = "2."
  Lul -- la -- by ba -- by,
  now a -- sleep -- ing,
  Sing lul -- la -- by!

  Hush, do not wake the
  In -- fant King.
  Soon will come sor -- row
  with the morn -- ing,
  Soon will come bit -- ter
  grief and weep -- ing:
  Sing lul -- la -- by!
}

% removed for length reasons
% and also it's kind of yikes
% stanzac = \lyricmode {
%   Sing lul -- la -- by!
%   Lul -- la -- by ba -- by,
%   now a -- doz -- ing,
%   Sing lul -- la -- by!

%   Hush, do not wake the
%   In -- fant King.
%   Soon comes the cross,
%   the nails, the pierc -- ing,
%   Then in the grave
%   at last re -- pos -- ing:
%   Sing lul -- la -- by!
% }


stanzad = \lyricmode {
  \repeat unfold 4 { \skip 1 }
  \set stanza = "3."
  Lul -- la -- by! is the
  babe a -- wak -- ing?
  Sing lul -- la -- by!

  Hush, do not stir the
  In -- fant King.
  Dream -- ing of East -- er,
  glad -- some morn -- ing;
  Con -- quer -- ing Death, its
  bond -- age break -- ing:

}
stanzae = \lyricmode {

}
stanzaf = \lyricmode {

}

wordsTop = \lyricmode {
  \repeat unfold 43 { \skip 1 }
  Sing __ lul -- la -- by!
}


\score {	%\transpose g f
  \context ChoirStaff <<
    \context ChordNames \accomp
    \unset ChoirStaff.melismaBusyProperties
    \context Staff ="upper"  { \clef "G" <<
      \global
      \sop
      \alto
    >>}

    \context Lyrics = "top" \with {
      alignAboveContext = "upper"
      \override VerticalAxisGroup.nonstaff-relatedstaff-spacing.padding = #0.5
    } \lyricsto "sop" { \wordsTop }

    \context Lyrics = "stanza-1" \lyricsto "alto" {
      \stanzaa }
    \context Lyrics = "stanza-2" \lyricsto "alto" {
      \stanzab }
    % \context Lyrics = "stanza-3" \lyricsto "alto" {
    %   \stanzac }
  	\context Lyrics = "stanza-4" \lyricsto "alto" {
  			\stanzad }
                                %	\context Lyrics = "stanza-5" \lyricsto "sop" {
                                %		\set stanza = "5."
                                %			\stanzae }
                                %	\context Lyrics = "stanza-6" \lyricsto "sop" {
                                %		\set stanza = "6."
                                %			\stanzaf }
    \context Staff = "lower"  { \clef "F"<<
      \global
      \tenor
      \bass
    >>}
  >>
}

