#import "slides.typ": slides
#let burgundy = rgb("78263c")
#let ink = rgb("28242a")
#let deck(style) = {
  set page(width: 16in, height: 9in, margin: 0pt, fill: if style == "sci-brain" { rgb("f4f1f0") } else { white })
  set text(font: "DejaVu Sans", size: 23pt, fill: ink)
  for (index, item) in slides.enumerate() {
    let (title, body) = item
    if style == "minimalist" {
      place(top + left, dx: 1.1in, dy: .7in, text(size: 31pt, weight: "bold", fill: burgundy, title))
      place(top + left, dx: 1.1in, dy: 1.5in, line(length: 13.8in, stroke: .8pt + burgundy))
      place(top + left, dx: 1.1in, dy: 1.9in, block(width: 13.8in, body))
      place(bottom + right, dx: -1.1in, dy: -.45in, text(size: 12pt, fill: gray, str(index + 1)))
    } else if style == "sci-brain" {
      place(top + left, rect(width: 3.5in, height: 9in, fill: burgundy))
      place(top + left, dx: .45in, dy: .65in, block(width: 2.6in, text(size: 27pt, weight: "bold", fill: white, title)))
      place(bottom + left, dx: .45in, dy: -.5in, text(size: 13pt, fill: white, "SEQUENCE MODELS  /  " + str(index + 1)))
      place(top + left, dx: 4in, dy: .65in, block(width: 11.4in, body))
    } else {
      place(top + left, rect(width: 16in, height: .18in, fill: burgundy))
      place(top + left, dx: .9in, dy: .5in, text(size: 13pt, fill: burgundy, "SEQUENCE MODELS"))
      place(top + left, dx: .9in, dy: 1.05in, text(size: 32pt, weight: "bold", title))
      place(top + left, dx: .9in, dy: 1.85in, block(width: 14.2in, inset: 18pt, radius: 8pt, fill: rgb("f8f5f4"), body))
      place(bottom + right, dx: -.9in, dy: -.4in, text(size: 12pt, fill: burgundy, str(index + 1)))
    }
    if index < slides.len() - 1 { pagebreak() }
  }
}
