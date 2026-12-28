#import "../grid-sequence.typ": cell, numbered-grid, numbered-table
#set page(width: 20cm, height: auto)
#let c = counter("comparison")
#let control(id) = [#c.step() #context [#metadata((group: "control", id: id, n: c.get().first())) <entry>] #id]
#let label(group) = (n, id) => [#metadata((group: group, id: id, n: n)) <entry> #n #id]
#grid(columns: 2, grid.cell(rowspan: 2, control("A")), control("B"), control("C"))
#numbered-grid((cell("A", rowspan: 2), cell("B"), cell("C")), label: label("rowspan"))
#numbered-grid((cell("Header", colspan: 2, numbered: false), cell("A"), cell([], numbered: false), cell("B", colspan: 2)), start: 7, label: label("colspan"))
#numbered-grid((cell("A"),), start: 1, label: label("independent"))

#counter("comparison").update(0)
#let control-table(id) = [#c.step() #context [#metadata((group: "table-control", id: id, n: c.get().first())) <entry>] #id]
#table(columns: 2, table.cell(rowspan: 2, control-table("A")), control-table("B"), control-table("C"))
#numbered-table((cell("A", rowspan: 2), cell("B"), cell("C")), label: label("table-rowspan"))
#numbered-table((cell("Intro", colspan: 2, numbered: false), cell("A"), cell("B")), start: 5, label: label("table-header"))
