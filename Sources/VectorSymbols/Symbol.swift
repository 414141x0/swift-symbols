// VectorSymbols/Symbol.swift
// A symbol: the way a pen goes, not the shape it leaves.

/// A small drawing that goes with text.
///
/// It says where the middle of each stroke is, in a square 24 units wide. How thick a stroke is belongs to the one who draws. So a
/// symbol has every weight a font has, it can be drawn stroke by stroke, and one can become another.
///
///     let c: Symbol = .check
///     c.svg(weight: 2)
public struct Symbol: Hashable, Sendable {
    /// What it shows. Two symbols with the same name are the same.
    public let name: String
    /// Parts that can look and move differently, those at the back first. There are four at most.
    public let layers: [Layer]
    /// Whether it points along the line of reading, so that it is the other way round where one reads from the right.
    public let isDirectional: Bool

    /// How wide and high the square is.
    public static let size: Float = 24

    public struct Layer: Hashable, Sendable {
        public enum Kind: UInt8, Hashable, Sendable {
            /// Drawn with a pen along its middle.
            case stroke
            /// An area with everything inside.
            case fill
            /// Takes away what is behind it, and a little around that, so that both can be told apart.
            case cut
        }
        public let kind: Kind
        /// Whether it matters less than the others, and may be fainter.
        public let isSecondary: Bool
        public let segments: [Segment]
        /// How long all its segments are together.
        public let length: Float
        /// The middle of its bounds.
        public let middle: SIMD2<Float>

        public init(_ kind: Kind = .stroke, isSecondary: Bool = false, _ segments: [Segment]) {
            self.kind = kind; self.isSecondary = isSecondary; self.segments = segments
            length = segments.reduce(0) { $0 + $1.length }
            var low = SIMD2<Float>(repeating: .infinity), high = -low
            for s in segments { let (a, b) = s.bounds; low = pointwiseMin(low, a); high = pointwiseMax(high, b) }
            middle = segments.isEmpty ? SIMD2(12, 12) : (low + high) / 2
        }
    }

    public init(_ name: String, isDirectional: Bool = false, layers: [Layer]) {
        precondition(layers.count <= 4, "A symbol has four layers at most")
        self.name = name; self.isDirectional = isDirectional; self.layers = layers
    }
    public static func == (a: Symbol, b: Symbol) -> Bool { a.name == b.name }
    public func hash(into h: inout Hasher) { h.combine(name) }
}

/// A piece of a stroke. Lines and arcs are all there is: how far a point is from them can be told exactly, and at once.
public enum Segment: Hashable, Sendable {
    case line(SIMD2<Float>, SIMD2<Float>)
    /// Angles are in radians, clockwise from the right. `sweep` may be negative.
    case arc(middle: SIMD2<Float>, radius: Float, start: Float, sweep: Float)

    public var length: Float {
        switch self {
        case .line(let a, let b): let d = b - a; return (d * d).sum().squareRoot()
        case .arc(_, let r, _, let sweep): return r * sweep.magnitude
        }
    }
    /// The place after a part of its length, from 0 to 1.
    public func point(at t: Float) -> SIMD2<Float> {
        switch self {
        case .line(let a, let b): return a + (b - a) * t
        case .arc(let m, let r, let start, let sweep): let (s, c) = Self.sineAndCosine(start + sweep * t); return m + SIMD2(c, s) * r
        }
    }
    var bounds: (SIMD2<Float>, SIMD2<Float>) {
        // Sixteen looks at an arc are within a hundredth of a unit.
        var low = point(at: 0), high = low
        for i in 1...16 { let p = point(at: Float(i) / 16); low = pointwiseMin(low, p); high = pointwiseMax(high, p) }
        return (low, high)
    }

    static func sineAndCosine(_ x: Float) -> (sine: Float, cosine: Float) {
        // Into an eighth of a turn around the nearest quarter.
        let q = (x / (.pi / 2)).rounded(), r = x - q * (.pi / 2), s = r * r
        let sine = r * (1 - s / 6 * (1 - s / 20 * (1 - s / 42))), cosine = 1 - s / 2 * (1 - s / 12 * (1 - s / 30 * (1 - s / 56)))
        return switch Int(q) & 3 { case 0: (sine, cosine); case 1: (cosine, -sine); case 2: (-sine, -cosine); default: (-cosine, sine) }
    }
}
