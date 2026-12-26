// VectorSymbols/Notation.swift
// How symbols are written down.

extension Symbol {
    /// A symbol from a text.
    ///
    ///     Symbol("bell", "M6 17 L18 17 ... | s: M10 20 L14 20")
    ///
    /// Layers are between `|`. Before one, `s:` says that it is secondary, `f:` that it is filled and `x:` that it cuts away what is behind.
    /// Then come commands with their numbers:
    ///
    /// - `M x y`: Put the pen down there. `L x y`: draw a line to there. More pairs are more lines. `Z`: back to where the pen was put down.
    /// - `A x y r a b`: An arc around `x y` with the radius `r`, from the angle `a` to `b`, in degrees, clockwise from the right.
    /// - `O x y r`: A circle. `R x y w h r`: a box with round corners.
    public init(_ name: String, isDirectional: Bool = false, _ text: String) {
        self.init(name, isDirectional: isDirectional, layers: text.split(separator: "|").map { Layer(notation: $0) })
    }
}

extension Symbol.Layer {
    init(notation: Substring) {
        var kind = Kind.stroke, isSecondary = false, all: [Segment] = [], command: Character = "M", numbers: [Float] = []
        var pen = SIMD2<Float>(0, 0), start = pen
        func arc(_ x: Float, _ y: Float, _ r: Float, _ a: Float, _ b: Float) -> Segment {
            .arc(middle: SIMD2(x, y), radius: r, start: a * .pi / 180, sweep: (b - a) * .pi / 180)
        }
        func draw() {
            let n = numbers
            switch (command, n.count) {
            case ("M", 2): pen = SIMD2(n[0], n[1]); start = pen; command = "L"
            case ("L", 2): all.append(.line(pen, SIMD2(n[0], n[1]))); pen = SIMD2(n[0], n[1])
            case ("A", 5):
                let s = arc(n[0], n[1], n[2], n[3], n[4]), from = s.point(at: 0)
                // One that doesn't go on from where the pen is begins something new.
                if ((from - pen) * (from - pen)).sum() > 0.1 { start = from }
                all.append(s); pen = s.point(at: 1)
            case ("O", 3): all.append(arc(n[0], n[1], n[2], -90, 270))
            case ("R", 5):
                let (x, y, r) = (n[0], n[1], n[4]), right = x + n[2], low = y + n[3]
                for (a, b, m, at) in [
                    (SIMD2(x + r, y), SIMD2(right - r, y), SIMD2(right - r, y + r), Float(-90)), (SIMD2(right, y + r), SIMD2(right, low - r), SIMD2(right - r, low - r), 0),
                    (SIMD2(right - r, low), SIMD2(x + r, low), SIMD2(x + r, low - r), 90), (SIMD2(x, low - r), SIMD2(x, y + r), SIMD2(x + r, y + r), 180),
                ] {
                    if a != b { all.append(.line(a, b)) }
                    if r > 0 { all.append(arc(m.x, m.y, r, at, at + 90)) }
                }
            default: return
            }
            numbers = []
        }
        for word in notation.split(separator: " ") {
            switch word {
            case "s:": isSecondary = true
            case "f:": kind = .fill
            case "x:": kind = .cut
            case "Z": if pen != start { all.append(.line(pen, start)); pen = start }
            default:
                var word = word
                if let c = word.first, c.isLetter { command = c; numbers = []; word.removeFirst() }
                if word.isEmpty { continue }
                guard let v = Float(String(word)) else { preconditionFailure("No number in a symbol") }
                numbers.append(v)
                draw()
            }
        }
        precondition(numbers.isEmpty, "Numbers are missing in a symbol")
        self.init(kind, isSecondary: isSecondary, all)
    }
}

extension Symbol {
    /// The same as SVG, such as for a document.
    /// - Parameter weight: How thick strokes are, in units of the square.
    public func svg(weight: Float = 1.75) -> String {
        func number(_ v: Float) -> String { "\((v * 100).rounded() / 100)" }
        func point(_ p: SIMD2<Float>) -> String { number(p.x) + " " + number(p.y) }
        var body = "", mask = ""
        for l in layers {
            var d = "", last: SIMD2<Float>?
            for s in l.segments {
                let a = s.point(at: 0)
                if last.map({ (($0 - a) * ($0 - a)).sum() > 1e-4 }) ?? true { d += "M" + point(a) }
                switch s {
                case .line(_, let b): d += "L" + point(b)
                case .arc(_, let r, _, let sweep):
                    // In halves: SVG can't say where a whole circle goes.
                    for t: Float in [0.5, 1] { d += "A" + number(r) + " " + number(r) + " 0 0 \(sweep > 0 ? 1 : 0) " + point(s.point(at: t)) }
                }
                last = s.point(at: 1)
            }
            let ink = "stroke=\"currentColor\" stroke-width=\"\(number(weight))\""
            switch l.kind {
            case .stroke: body += "<path d=\"\(d)\" \(ink)\(l.isSecondary ? " opacity=\"0.5\"" : "")/>"
            case .fill: body += "<path d=\"\(d)\" fill=\"currentColor\" stroke=\"none\"\(l.isSecondary ? " opacity=\"0.5\"" : "")/>"
            case .cut:
                mask = "<mask id=\"\(name)\"><rect width=\"24\" height=\"24\" fill=\"#fff\"/><path d=\"\(d)\" stroke=\"#000\" stroke-width=\"\(number(weight * 3))\"/></mask>"
                body = "<g mask=\"url(#\(name))\">\(body)</g>"
            }
        }
        return "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" fill=\"none\" stroke-linecap=\"round\" stroke-linejoin=\"round\">\(mask)\(body)</svg>"
    }
}
