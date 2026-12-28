# Typst Grid Sequence

Give numbered blocks stable labels inside a Typst grid, even when some cells span rows. The numbers follow the order you write the cells, not the order in which Typst lays them out. This works without stepping or resetting a shared counter.

## Use

Put `grid-sequence.typ` next to your document:

~~~typst
#import "grid-sequence.typ": cell, numbered-grid

#numbered-grid(
  (
    cell([Proof overview], rowspan: 2),
    cell([First supporting result]),
    cell([Second supporting result]),
    cell([Notes], colspan: 2, numbered: false),
    cell([Conclusion]),
  ),
  columns: 2,
  inset: 8pt,
  stroke: 0.75pt,
)
~~~

The overview stays **1**, the supporting results stay **2** and **3**, and the conclusion becomes **4**. Unnumbered entries do not consume an index. Use `start: 7` to start at 7, or `label: (n, body) => [*(#numbering("a", n))* #body]` for lettered captions. Other named layout arguments are forwarded to `grid`.

This is a local numbering helper, not a change to Typst's counter traversal. It does not change numbering inside Hallon, add native figure references, or calculate continuation between grids or tables. Use native counters for documents that need those semantics.

## Native tables
Import `numbered-table` from the same file and call it with the same entries.
It emits real Typst table cells, forwards table layout options, and assigns
source-order labels before layout. The example includes a spanning table
cell and a table-specific fill callback. This addresses the displayed label
example in [Typst #9203](https://github.com/typst/typst/issues/9203), not the
order in which Typst visits contextual counters.

## Test

With Typst 0.15.1 and Python 3:

~~~sh
typst compile example.typ
python test/test_grid_sequence.py
~~~

The test optionally takes the path to a Typst binary. It runs the renderer's introspection query over a control using a live counter and equivalent labeled cells, then compiles the example to PDF.
