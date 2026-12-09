import AppKit

/// Persian layout for the hand-drawn windows. Nothing here uses Auto Layout, so the mirror is explicit:
/// - `begin(width:)` / `end()` wrap a view's `draw(_:)`: the code keeps drawing left to right, and the
///   result shows right to left;
/// - `text` draws a label upright at its mirrored spot (flipped text would read backwards);
/// - `unmirrored` draws a bitmap such as the pet sprite upright, at its mirrored spot;
/// - `x` mirrors the x of a child view, and `local` mirrors a mouse point for hit tests.
/// Everything is a no-op unless the interface language is Persian.
enum RTL {
    static var isOn: Bool { L10n.isPersian }

    /// Width of each view being drawn, innermost last (`begin` pushes, `end` pops).
    private static var widths: [CGFloat] = []

    /// Starts drawing a view `width` points wide. Every `begin` needs an `end`.
    static func begin(width: CGFloat) {
        NSGraphicsContext.saveGraphicsState()
        widths.append(width)
        guard isOn, let ctx = NSGraphicsContext.current?.cgContext else { return }
        ctx.translateBy(x: width, y: 0)
        ctx.scaleBy(x: -1, y: 1)
    }

    static func end() {
        widths.removeLast()
        NSGraphicsContext.restoreGraphicsState()
    }

    /// One line of text whose logical box starts at `point` (flipped views). With `width` it is truncated as
    /// `draw(at:width:)` does; without it, drawn whole as `draw(at:)` does.
    static func text(_ string: NSAttributedString, at point: CGPoint, width: CGFloat? = nil) {
        guard isOn, let mirror = widths.last, let ctx = NSGraphicsContext.current?.cgContext else {
            if let width { string.drawTruncated(at: point, width: width) } else { string.draw(at: point) }
            return
        }
        let shown = min(string.size().width + 1, width ?? .greatestFiniteMagnitude)
        NSGraphicsContext.saveGraphicsState()
        // Undo the mirror: a second flip about the same axis returns to the view's own coordinates.
        ctx.translateBy(x: mirror, y: 0)
        ctx.scaleBy(x: -1, y: 1)
        string.drawTruncated(at: CGPoint(x: mirror - point.x - shown, y: point.y), width: shown)
        NSGraphicsContext.restoreGraphicsState()
    }

    /// Runs `body` with the mirror undone, and passes it the rect mirrored for the current view.
    /// Use it for bitmaps, so they are not drawn backwards.
    static func unmirrored(_ rect: CGRect, _ body: (CGRect) -> Void) {
        guard isOn, let mirror = widths.last, let ctx = NSGraphicsContext.current?.cgContext else {
            body(rect)
            return
        }
        NSGraphicsContext.saveGraphicsState()
        ctx.translateBy(x: mirror, y: 0)
        ctx.scaleBy(x: -1, y: 1)
        body(CGRect(x: mirror - rect.maxX, y: rect.minY, width: rect.width, height: rect.height))
        NSGraphicsContext.restoreGraphicsState()
    }

    /// A frame in the logical (English-order) coordinates the drawing code uses, in a view `width` wide.
    /// The mirror is its own inverse, so the same call maps logical to physical frames.
    static func frame(_ rect: CGRect, in width: CGFloat) -> CGRect {
        isOn ? CGRect(x: width - rect.maxX, y: rect.minY, width: rect.width, height: rect.height) : rect
    }

    /// Start and end angles, and direction, for an arc from `start` to `end` in a flipped view. The mirror
    /// reflects an arc, so in RTL the angles reflect (π − angle) and the path runs the other way: a dial or a
    /// donut keeps its on-screen place and direction in both languages.
    static func arc(from start: CGFloat, to end: CGFloat) -> (start: CGFloat, end: CGFloat, clockwise: Bool) {
        isOn ? (.pi - start, .pi - end, true) : (start, end, false)
    }

    /// The x of a child `width` wide, placed at logical `x` inside a parent `parentWidth` wide.
    static func x(_ x: CGFloat, width: CGFloat, in parentWidth: CGFloat) -> CGFloat {
        isOn ? parentWidth - x - width : x
    }

    /// A mouse point in a view's own coordinates, for hit tests on parts drawn by `begin`/`end`.
    static func local(_ point: CGPoint, width: CGFloat) -> CGPoint {
        isOn ? CGPoint(x: width - point.x, y: point.y) : point
    }
}
