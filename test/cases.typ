#import "../grid-sequence.typ": cell, numbered-grid
#set page(width: 20cm, height: auto)
#let c = counter("comparison")
#let control(id) = [#c.step() #context [#metadata((group: "control", id: id, n: c.get().first())) <entry>] #id]
#let label(group) = (n, id) => [#metadata((group: group, id: id, n: n)) <entry> #n #id]
#grid(columns: 2, grid.cell(rowspan: 2, control("A")), control("B"), control("C"))
#numbered-grid((cell("A", rowspan: 2), cell("B"), cell("C")), label: label("rowspan"))
#numbered-grid((cell("Header", colspan: 2, numbered: false), cell("A"), cell([], numbered: false), cell("B", colspan: 2)), start: 7, label: label("colspan"))
#numbered-grid((cell("A"),), start: 1, label: label("independent"))
