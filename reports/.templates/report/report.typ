// Chitin inquiry report template.
// Store the single report for a leaf in its `report/` folder and name the file
// `<object-slug>-report.typ` (for example `structure-data-model-report.typ`).
// Supporting code and data live in the leaf's `src/` folder; queryable
// metadata and keywords live in the leaf's `keywords.yaml`.

#let meta = yaml("../keywords.yaml")

#set document(title: meta.title)
#set text(
  font: ("Libertinus Serif", "Noto Serif CJK SC"),
  lang: "en",
  size: 11pt,
)
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.")
#show heading: set text(font: ("Libertinus Sans", "Noto Sans CJK SC"))
#show math.equation: set text(font: "Libertinus Math")
#show math.equation.where(block: true): it => block(width: 100%, align(center, it))
#show raw: set text(font: ("Cascadia Code", "Noto Sans Mono CJK SC"))
#show raw.where(block: true): set text(size: 0.85em)
#show raw.where(block: false): set text(fill: orange)
#show link: set text(fill: blue)
#show figure: it => block(width: 100%, align(center, it))

#align(center)[
  #text(size: 1.5em, weight: "bold")[#meta.title]
  #v(0.2em)
  #text(fill: gray)[Object: #meta.object · Topic: #meta.topic]
]

#v(0.4em)

#block(
  width: 100%,
  fill: luma(246),
  inset: (x: 10pt, y: 6pt),
  radius: 2pt,
)[
  *Keywords:* #meta.keywords.join("; ")
]

= Essential question

State the open question that organizes the inquiry and why it matters.

= Background and hypothesis

Summarize the prior model, observations, or claims, then state a provisional
explanation and the prediction it makes.

= Investigation and evidence

Present derivations, experimental evidence, source analysis, calculations, or
code in `src/`. Include figures, tables, or equations where they clarify the
argument.

= Discussion

Interpret the evidence against the hypothesis. Record conflicts, limitations,
and how competing explanations fare.

= Conclusion

State the answer supported by the evidence and its scope.

= References

- ...
