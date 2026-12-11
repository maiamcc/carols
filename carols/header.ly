\header {
  tagline = ""
  copyright = ""
}
\paper {
  ragged-last-bottom = ##t
  #(set-paper-size "half letter")
  top-margin = 6\mm
  bottom-margin = 6\mm

  % these are set awkwardly low to play nice with pdf formatting--
  % for single-carol exports, set back to 6/mm
  left-margin = 3\mm
  right-margin = 3\mm

  print-page-number = false

  system-system-spacing =
    #'((basic-distance . 14)
       (minimum-distance . 10)
       (padding . 4)
       (stretchability . 80))
}

preamble = {
  #(set-global-staff-size 14)
}

\layout {
  indent = 0.0\pt
}

lyricItal = {
  \override Lyrics.LyricText.font-shape = #'italic
}

lyricNormal = {
  \revert Lyrics.LyricText.font-shape
  \revert Lyrics.LyricText.font-series
}
