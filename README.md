# swift-symbols

About a hundred symbols for interfaces, as strokes. A symbol says where the middle of each line goes, and not what shape the ink leaves.
So one drawing has every weight a font has, it can be drawn little by little like handwriting, and its layers can move by themselves.

![All symbols](Docs/Symbols.png)

```swift
import VectorSymbols

let bell: Symbol = .bell
bell.svg(weight: 2)                       // for a document
for layer in bell.layers {                // for a renderer
    for segment in layer.segments { … }   // lines and arcs, nothing else
}
let mine = Symbol("mine", "M5 12 L19 12 | s: O12 12 9")
```

- **Lines and arcs only.** How far a point is from them is a closed formula, so that a shader can draw a symbol sharp at any size, without a texture.
- **Four layers at most**, primary or secondary, drawn, filled, or cutting away what is behind them.
- **Directions.** Those that point along the line of reading say so (`isDirectional`), and are turned around where one reads from the right.
- **No dependencies**, no Foundation, no unsafe code. It compiles as Embedded Swift.

`Notation.swift` explains the language in which they are written. The drawings are made for this package and are under the MIT license, like the code.

```swift
.package(url: "https://github.com/414141x0/swift-symbols.git", from: "0.1.0")
```
