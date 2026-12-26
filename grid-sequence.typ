#let cell(body, rowspan: 1, colspan: 1, numbered: true) = (
  body: body, rowspan: rowspan, colspan: colspan, numbered: numbered,
)

#let default-label(n, body) = [*#numbering("1.", n)* #body]

#let numbered-grid(
  entries,
  columns: 2,
  start: 1,
  label: default-label,
  ..layout,
) = {
  let next = start
  let cells = ()
  for entry in entries {
    let body = entry.body
    if entry.numbered {
      body = label(next, body)
      next += 1
    }
    cells.push(grid.cell(rowspan: entry.rowspan, colspan: entry.colspan, body))
  }
  grid(columns: columns, ..layout, ..cells)
}
