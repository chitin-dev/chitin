#import "@preview/shiroa:0.4.0": *

#show: book

#book-meta(
  title: "Chitin documentation",
  authors: ("ashgrey",),
  language: "en",
  summary: [
    = CLI
    #prefix-chapter("src/cli/completions.typ")[Shell completion]
    #prefix-chapter("src/cli/database.typ")[Database commands]
    #prefix-chapter("src/cli/bio.typ")[Bio commands]
    #prefix-chapter("src/cli/chemdraw.typ")[Chemical drawing commands]
  ],
)

// Re-export the shared page template for individual chapters.
#import "/templates/page.typ": project
#let book-page = project
