import SwiftUI

extension View {
    /// Fills the available space and clips an overlay to a rectangle inside the rounded corners.
    ///
    /// Apply at the window root so the overlay can extend to all four screen edges.
    /// Only the overlay ignores the safe area. If SwiftUI provides no corner radii,
    /// the overlay uses the full bounds.
    public func overlayInInscribedRect<Overlay: View>(
        @ViewBuilder content: () -> Overlay
    ) -> some View {
        modifier(InscribedRectOverlayModifier(overlay: content()))
    }
}

private struct InscribedRectOverlayModifier<Overlay: View>: ViewModifier {
    let overlay: Overlay

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .overlay {
                GeometryReader { geometry in
                    let rect = inscribedRect(
                        size: geometry.size,
                        cornerRadii: geometry.concentricCornerRadii
                    )
                    ZStack {
                        overlay
                    }
                    .frame(width: rect.width, height: rect.height)
                    .clipped()
                    .position(x: rect.midX, y: rect.midY)
                }
                .ignoresSafeArea()
            }
    }
}

func inscribedRect(size: CGSize, cornerRadii: RectangleCornerRadii?) -> CGRect {
    guard size.width > 0, size.height > 0 else { return .zero }
    let bounds = CGRect(origin: .zero, size: size)
    guard let cornerRadii, cornerRadii != RectangleCornerRadii() else {
        return bounds
    }
    let outline = Path(
        roundedRect: bounds,
        cornerRadii: cornerRadii,
        style: .continuous
    )

    // Keep the upper bound on the inside of the curve, within 0.01 pt of the smallest inset.
    var lower: CGFloat = 0
    let limit = min(size.width, size.height) / 2
    var upper = limit
    while upper - lower > 0.01 {
        let inset = (lower + upper) / 2
        let rect = bounds.insetBy(dx: inset, dy: inset)
        if outline.contains(CGPoint(x: rect.minX, y: rect.minY)),
            outline.contains(CGPoint(x: rect.maxX, y: rect.minY)),
            outline.contains(CGPoint(x: rect.minX, y: rect.maxY)),
            outline.contains(CGPoint(x: rect.maxX, y: rect.maxY))
        {
            upper = inset
        } else {
            lower = inset
        }
    }
    return upper < limit ? bounds.insetBy(dx: upper, dy: upper) : .zero
}
