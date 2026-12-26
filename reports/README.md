# Chitin Reports

`reports/` holds standalone inquiry-based reports on the principles behind
Chitin: architecture boundaries, domain models, parsing and validation
contracts, algorithms, rendering decisions, and other design reasoning. It is
separate from `docs/`, which is the user-facing documentation site.

Each **topic/object** lives in its own leaf folder with one report:

```text
reports/<area>/<topic>/<object-slug>/
├── keywords.yaml                      # queryable title/topic/object/keywords
├── src/                               # source code, models, scripts, or data
└── report/                            # one inquiry report and its figures
    ├── <object-slug>-report.typ       # the single report for this leaf
    └── figures/                       # local figures with sources recorded
        └── source.yaml                # provenance record for every figure
```

Suggested areas include `architecture/`, `chemistry/`, `bioinformatics/`,
`rendering/`, and `interface/`. Pick the area and topic that match the object
being investigated, and keep folder and report names in hyphen-case.

## Leaf layout

- **Topic** is the theoretical subject (for example, biological structure
  parsing).
- **Object** is the concrete thing being investigated inside that topic (for
  example, a data model, parsing pipeline, or inference algorithm). One topic
  and one object per leaf folder.
- `report/<object-slug>-report.typ` is the single standalone Typst report. It
  is named after the leaf object rather than a generic `report.typ`. The report
  template uses Libertinus Serif for body text, Libertinus Sans for headings,
  Cascadia Code for code, and Libertinus Math for mathematics.
- `keywords.yaml` holds queryable metadata: `title`, `topic`, `object`,
  `report`, and a `keywords` list. The report template reads it to set the title
  and render the keyword block.
- `src/` holds runnable or reproducible code and data that support the report.
- `report/figures/` holds local figures. Record the source, DOI, and license
  for each image in `report/figures/source.yaml` and cite it in the figure
  caption.
- Use one report per leaf; do not add a separate article or duplicate draft.

Reports follow the inquiry structure: essential question, background and
hypothesis, investigation and evidence, discussion, conclusion, and references.
Write around evidence and argument, link claims to concrete source files or
reproducible checks, and do not invent citations, data, or figures.

## Creating a leaf

1. Copy the template folders into the selected topic branch:

   ```bash
   mkdir -p reports/<area>/<topic>/<object-slug>/report/figures
   cp -r reports/.templates/src reports/<area>/<topic>/<object-slug>/
   cp reports/.templates/keywords.yaml reports/<area>/<topic>/<object-slug>/
   cp reports/.templates/report/report.typ \
     reports/<area>/<topic>/<object-slug>/report/<object-slug>-report.typ
   cp reports/.templates/report/figures/source.yaml \
     reports/<area>/<topic>/<object-slug>/report/figures/source.yaml
   ```

2. Fill `keywords.yaml` with the leaf title, topic, object, report path, and
   queryable keywords.
3. Replace the prompts in `<object-slug>-report.typ` with the completed report.
4. Add code or data under `src/` and figures under `report/figures/`.
5. Compile the report:

   ```bash
   just report reports/<area>/<topic>/<object-slug>/report/<object-slug>-report.typ
   ```

   or directly with Typst:

   ```bash
   typst compile --root . reports/<area>/<topic>/<object-slug>/report/<object-slug>-report.typ
   ```

Keep the folder and file names in hyphen-case. Do not create a leaf without an
object to investigate.
