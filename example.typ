#import "grid-sequence.typ": cell, numbered-grid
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
