fn draw(shape_slider: Int) -> List(Path) {
  let rings = 2 + shape_slider / 20
  mandala(Point(0, 0), 0, rings)
}

// Each ring is a pentagon with a five-point star inside it and a small
// pentagon on every corner. Rings grow outward, each turned 36 degrees from
// the one inside it and given its own hue.
fn mandala(center: Point, ring: Int, rings: Int) -> List(Path) {
  case ring == rings {
    True -> []
    False -> {
      let r = 60 + ring * 55
      let turn = ring * 36 - 90
      let hue = { ring * 47 } % 360
      let t = ring * 12
      let corners = vertices(center, r, turn, 1, 0)
      let star = vertices(center, r, turn, 2, 0)
      [
        Path(Painted(Polygon(corners), Hsl(hue, 85, 60)), t, t + 6, 3),
        Path(Painted(Polygon(star), Hsl({ hue + 180 } % 360, 80, 70)), t + 4, t + 10, 2),
        ..list.append(
          petals(corners, r / 5, turn + 36, hue, t + 8),
          mandala(center, ring + 1, rings),
        )
      ]
    }
  }
}

// A small pentagon centered on each point.
fn petals(points: List(Point), size: Int, turn: Int, hue: Int, t: Int) -> List(Path) {
  list.map(points, fn(p) {
    Path(Painted(Polygon(vertices(p, size, turn, 1, 0)), Hsl(hue, 90, 78)), t, t + 4, 2)
  })
}

// The five corners of a pentagon of radius r around center, starting at angle
// turn. A step of 1 goes around in order; a step of 2 skips every other
// corner, which traces a five-point star.
fn vertices(center: Point, r: Int, turn: Int, step: Int, i: Int) -> List(Point) {
  case i == 5 {
    True -> []
    False -> [polar(center, r, turn + i * 72 * step), ..vertices(center, r, turn, step, i + 1)]
  }
}
