import SwiftUI
import Testing
@testable import InscribedScreen

@Test func squareCornersUseFullBounds() {
    let size = CGSize(width: 390, height: 844)
    let bounds = CGRect(origin: .zero, size: size)
    #expect(inscribedRect(size: size, cornerRadii: nil) == bounds)
    #expect(inscribedRect(size: size, cornerRadii: .init()) == bounds)
}

@Test func emptySizeProducesZeroRect() {
    #expect(inscribedRect(size: .zero, cornerRadii: .init(topLeading: 50)) == .zero)
}

@Test(arguments: [CGSize(width: 390, height: 844), CGSize(width: 844, height: 390)])
func uniformInsetFitsEveryCorner(size: CGSize) {
    let bounds = CGRect(origin: .zero, size: size)
    for radii in [
        RectangleCornerRadii(topLeading: 50, bottomLeading: 50, bottomTrailing: 50, topTrailing: 50),
        RectangleCornerRadii(topLeading: 60),
        RectangleCornerRadii(bottomLeading: 60),
        RectangleCornerRadii(bottomTrailing: 60),
        RectangleCornerRadii(topTrailing: 60),
    ] {
        let outline = Path(roundedRect: bounds, cornerRadii: radii, style: .continuous)
        let rect = inscribedRect(size: size, cornerRadii: radii)
        #expect(!rect.isEmpty)
        #expect(rect.minX > 0)
        #expect(rect == bounds.insetBy(dx: rect.minX, dy: rect.minX))

        func fits(_ candidate: CGRect) -> Bool {
            [candidate.minX, candidate.maxX].allSatisfy { x in
                [candidate.minY, candidate.maxY].allSatisfy { y in
                    outline.contains(CGPoint(x: x, y: y))
                }
            }
        }
        #expect(fits(rect))
        #expect(!fits(rect.insetBy(dx: -0.01, dy: -0.01)))
    }
}
