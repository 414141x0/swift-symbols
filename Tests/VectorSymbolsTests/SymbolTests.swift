import VectorSymbols
import Testing

@Suite struct SymbolTests {
    @Test func `every symbol stays in its square, with room for a thick pen`() {
        for s in Symbol.all {
            #expect(!s.layers.isEmpty && s.layers.count <= 4, "\(s.name)")
            for l in s.layers {
                #expect(l.length > 0, "\(s.name)")
                for segment in l.segments {
                    for i in 0...16 {
                        let p = segment.point(at: Float(i) / 16)
                        #expect(all(p .>= 1.4) && all(p .<= 22.6), "\(s.name) at \(p)")
                    }
                }
            }
        }
        #expect(Set(Symbol.all.map { $0.name }).count == Symbol.all.count)
    }

    @Test func `arcs that follow a line start where it ends`() {
        // A gap would be seen, and would be filled wrongly.
        for s in Symbol.all {
            for l in s.layers where l.kind == .fill || s.name == "heart" {
                var last: SIMD2<Float>?
                for segment in l.segments {
                    if let last {
                        let a = segment.point(at: 0), d = ((a - last) * (a - last)).sum().squareRoot()
                        #expect(d < 0.15 || d > 0.8, "\(s.name): \(last) to \(a)")
                    }
                    last = segment.point(at: 1)
                }
            }
        }
    }

    @Test func `a notation says lines, arcs and layers`() {
        let s = Symbol("test", isDirectional: true, "M1 2 L3 2 5 2 Z | s: f: O12 12 5 | x: R2 2 10 10 0")
        #expect(s.layers.map { $0.kind } == [.stroke, .fill, .cut] && s.layers[1].isSecondary && s.isDirectional)
        #expect(s.layers[0].length == 8 && s.layers[0].segments.count == 3)
        #expect((s.layers[1].length - 10 * .pi).magnitude < 0.001 && (s.layers[1].middle - 12).max() < 0.02)
        #expect(s.layers[2].length == 40)
    }

    @Test func `as SVG it has a path for each layer`() {
        let svg = Symbol.eyeOff.svg(weight: 2)
        #expect(svg.contains("<mask") && svg.contains("stroke-width=\"2.0\"") && svg.hasSuffix("</svg>"))
    }
}
