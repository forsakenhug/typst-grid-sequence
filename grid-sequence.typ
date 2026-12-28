#let cell(body, rowspan: 1, colspan: 1, numbered: true) = (
  body: body, rowspan: rowspan, colspan: colspan, numbered: numbered,
)

#let default-label(n, body) = [*#numbering("1.", n)* #body]

#let numbered-cells(entries, start, label, make-cell) = {
  let next = start
  let cells = ()
  for entry in entries {
    let body = entry.body
    if entry.numbered {
      body = label(next, body)
      next += 1
    }
    cells.push(make-cell(rowspan: entry.rowspan, colspan: entry.colspan, body))
  }
  cells
}

#let numbered-grid(entries, columns: 2, start: 1, label: default-label, ..layout) = {
  grid(columns: columns, ..layout, ..numbered-cells(entries, start, label, grid.cell))
}

#let numbered-table(entries, columns: 2, start: 1, label: default-label, ..layout) = {
  table(columns: columns, ..layout, ..numbered-cells(entries, start, label, table.cell))
}
