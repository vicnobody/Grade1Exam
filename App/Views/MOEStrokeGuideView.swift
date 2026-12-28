import SwiftUI
import Grade1ExamCore

/// Renders official Taiwan MOE (`教育部國字標準字體筆順學習網`) 標楷體 vector characters
/// with explicit hook highlighting, numbered stroke order, and two modes:
/// - `outlined = true`（有描邊）: crisp stroke outlines + hook coral highlight + optional order numbers & tracks
/// - `outlined = false`（無描邊）: smooth solid faint 標楷體 fill for clean writing practice
struct MOEStrokeGuideView: View {
    let text: String
    let outlined: Bool
    var showOrderNumbers: Bool = true
    var fillColor: Color = ExamTheme.navy.opacity(0.12)
    var outlineColor: Color = ExamTheme.navy.opacity(0.65)
    var hookColor: Color = Color(red: 0.90, green: 0.20, blue: 0.38)
    var highlightedWrongStrokes: Set<Int> = [] // 0-indexed wrong/reversed/missing strokes

    private var laid: (strokes: [MOEStroke], hasToneMark: Bool) {
        MOEStrokeStore.shared.layoutStrokes(for: text)
    }

    var body: some View {
        let strokes = laid.strokes
        if strokes.isEmpty {
            // Safe fallback to BiauKaiTC-Regular glyph if any character isn't in the MOE JSON
            Text(text)
                .font(MOEStrokeStore.biauKaiFont(size: 160))
                .minimumScaleFactor(0.45)
                .lineLimit(1)
                .foregroundStyle(fillColor)
        } else {
            Canvas { ctx, size in
                let pad = min(size.width, size.height) * 0.08
                let innerRect = CGRect(
                    x: pad,
                    y: pad,
                    width: max(1, size.width - pad * 2),
                    height: max(1, size.height - pad * 2)
                )
                let scale = min(innerRect.width, innerRect.height) / 2048.0
                let ox = innerRect.minX + (innerRect.width - 2048.0 * scale) / 2
                let oy = innerRect.minY + (innerRect.height - 2048.0 * scale) / 2

                // 1. Draw stroke fills (with wrong/hook accents)
                for (idx, st) in strokes.enumerated() {
                    let path = Path(st.makePath(in: innerRect, flipY: false))
                    let isWrong = highlightedWrongStrokes.contains(idx)

                    if isWrong {
                        ctx.fill(path, with: .color(ExamTheme.wrongRed.opacity(0.28)))
                    } else if outlined && st.hasHook {
                        ctx.fill(path, with: .color(hookColor.opacity(0.18)))
                    } else {
                        ctx.fill(path, with: .color(fillColor))
                    }

                    if outlined {
                        let sColor = isWrong ? ExamTheme.wrongRed : (st.hasHook ? hookColor.opacity(0.92) : outlineColor)
                        ctx.stroke(path, with: .color(sColor), lineWidth: isWrong ? 2.2 : (st.hasHook ? 1.8 : 1.25))
                    }
                }

                // 2. Draw track centerline & stroke-order numbers when `outlined` + `showOrderNumbers`
                if outlined && showOrderNumbers {
                    for (idx, st) in strokes.enumerated() {
                        guard let first = st.track.first else { continue }
                        let isWrong = highlightedWrongStrokes.contains(idx)

                        var trackPath = Path()
                        trackPath.move(to: CGPoint(x: ox + first.x * scale, y: oy + first.y * scale))
                        for p in st.track.dropFirst() {
                            trackPath.addLine(to: CGPoint(x: ox + p.x * scale, y: oy + p.y * scale))
                        }
                        let tColor = isWrong ? ExamTheme.wrongRed : (st.hasHook ? hookColor.opacity(0.82) : Color.orange.opacity(0.75))
                        ctx.stroke(trackPath, with: .color(tColor), style: StrokeStyle(lineWidth: 2.0, lineCap: .round, lineJoin: .round))

                        // Start order badge
                        let sp = CGPoint(x: ox + first.x * scale, y: oy + first.y * scale)
                        let r: CGFloat = max(8, min(size.width, size.height) * 0.036)
                        let circle = Path(ellipseIn: CGRect(x: sp.x - r, y: sp.y - r, width: r * 2, height: r * 2))
                        ctx.fill(circle, with: .color(isWrong ? ExamTheme.wrongRed : (st.hasHook ? hookColor : ExamTheme.navy)))
                        ctx.draw(
                            Text("\(idx + 1)")
                                .font(.system(size: r * 1.18, weight: .black, design: .rounded))
                                .foregroundStyle(.white),
                            at: sp
                        )
                    }
                }
            }
        }
    }
}

/// Draws bold teacher-style red circle annotations (`紅圈圈`) directly over problem areas on the character.
struct StrokeRedCirclesOverlay: View {
    let annotations: [StrokeAnnotation]
    var padFactor: CGFloat = 0.08

    var body: some View {
        GeometryReader { geo in
            let side = max(min(geo.size.width, geo.size.height), 1)
            let pad = side * padFactor
            let innerSide = max(side - pad * 2, 1)
            let ox = (geo.size.width - innerSide) / 2
            let oy = (geo.size.height - innerSide) / 2
            let scale = innerSide / 2048.0

            ZStack {
                ForEach(annotations) { ann in
                    let cx = ox + ann.centerMOE.x * scale
                    let cy = oy + ann.centerMOE.y * scale
                    let r = max(16, ann.radiusMOE * scale)
                    let labelY = max(12, cy - r - 8)

                    Circle()
                        .fill(Color(red: 0.94, green: 0.16, blue: 0.22).opacity(0.11))
                        .overlay(
                            Circle()
                                .stroke(Color(red: 0.92, green: 0.10, blue: 0.18), lineWidth: 3.0)
                        )
                        .frame(width: r * 2, height: r * 2)
                        .position(x: min(max(r + 4, cx), geo.size.width - r - 4),
                                  y: min(max(r + 4, cy), geo.size.height - r - 4))

                    Text(ann.shortLabel)
                        .font(.system(size: max(10, side * 0.042), weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(Capsule().fill(Color(red: 0.92, green: 0.10, blue: 0.18)))
                        .position(x: min(max(28, cx), geo.size.width - 28),
                                  y: min(max(12, labelY), geo.size.height - 12))
                }
            }
        }
        .allowsHitTesting(false)
    }
}
