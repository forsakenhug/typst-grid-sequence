#import "grid-sequence.typ": cell, numbered-grid, numbered-table
#set page(width: 15cm, height: auto)
= Theorems in source order
#numbered-grid(
  (
    cell([The spanning panel], rowspan: 2),
    cell([One row]),
    cell([Another row]),
    cell([Notes (not numbered)], colspan: 2, numbered: false),
    cell([Next panel]),
  ),
  inset: 8pt,
  stroke: 0.75pt,
)

= Same labels in a table
#numbered-table(
  (
    cell([Group], rowspan: 2),
    cell([First example]),
    cell([Second example]),
  ),
  columns: 2,
  fill: (x, y) => if calc.odd(y) { luma(240) },
)
