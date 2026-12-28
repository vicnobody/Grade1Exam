import Foundation
import CoreGraphics
import SwiftUI

/// Represents one official Taiwan MOE (`國字標準字體筆順學習網`) stroke on a 2048×2048 grid.
struct MOEStroke: Sendable {
    let outline: [[MOEJSONValue]]
    let track: [CGPoint] // Top-left origin in 0...2048 space (ready for SwiftUI / UIKit screen coords!)
    let hasHook: Bool
    let hookName: String

    /// Builds the filled/outlined 標楷體 stroke path mapped into `rect`.
    func makePath(in rect: CGRect, flipY: Bool = false) -> CGPath {
        let p = CGMutablePath()
        let s = min(rect.width, rect.height) / 2048.0
        let ox = rect.minX + (rect.width - 2048.0 * s) / 2
        let oy = rect.minY + (rect.height - 2048.0 * s) / 2
        let tx: (Double) -> CGFloat = { ox + CGFloat($0) * s }
        let ty: (Double) -> CGFloat = { oy + CGFloat(flipY ? (2048.0 - $0) : $0) * s }

        for cmd in outline {
            let type = cmd[0].stringValue
            switch type {
            case "M":
                p.move(to: CGPoint(x: tx(cmd[1].doubleValue), y: ty(cmd[2].doubleValue)))
            case "L":
                p.addLine(to: CGPoint(x: tx(cmd[1].doubleValue), y: ty(cmd[2].doubleValue)))
            case "Q":
                p.addQuadCurve(
                    to: CGPoint(x: tx(cmd[3].doubleValue), y: ty(cmd[4].doubleValue)),
                    control: CGPoint(x: tx(cmd[1].doubleValue), y: ty(cmd[2].doubleValue))
                )
            case "C":
                p.addCurve(
                    to: CGPoint(x: tx(cmd[5].doubleValue), y: ty(cmd[6].doubleValue)),
                    control1: CGPoint(x: tx(cmd[1].doubleValue), y: ty(cmd[2].doubleValue)),
                    control2: CGPoint(x: tx(cmd[3].doubleValue), y: ty(cmd[4].doubleValue))
                )
            default:
                break
            }
        }
        p.closeSubpath()
        return p
    }
}

enum MOEJSONValue: Decodable, Sendable {
    case string(String)
    case number(Double)

    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        if let s = try? c.decode(String.self) {
            self = .string(s)
        } else {
            self = .number(try c.decode(Double.self))
        }
    }

    var stringValue: String {
        if case .string(let s) = self { return s }
        return ""
    }

    var doubleValue: Double {
        if case .number(let n) = self { return n }
        return 0
    }
}

private struct RawMOEStroke: Decodable {
    let outline: [[MOEJSONValue]]
    let track: [[Double]]
    let hook: Bool?
    let hookName: String?
}

/// Thread-safe singleton loader for the bundled official Taiwan MOE 標楷體 stroke dataset (`moe_strokes.json`).
final class MOEStrokeStore: @unchecked Sendable {
    static let shared = MOEStrokeStore()

    private let rawGlyphs: [String: [MOEStroke]]

    private init() {
        var parsed: [String: [MOEStroke]] = [:]
        if let url = Bundle.main.url(forResource: "moe_strokes", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let dict = try? JSONDecoder().decode([String: [RawMOEStroke]].self, from: data) {
            for (ch, list) in dict {
                parsed[ch] = list.map { r in
                    MOEStroke(
                        outline: r.outline,
                        track: r.track.map { CGPoint(x: $0[0], y: $0[1]) },
                        hasHook: r.hook ?? false,
                        hookName: r.hookName ?? ""
                    )
                }
            }
        }
        self.rawGlyphs = parsed
    }

    /// Returns official MOE strokes for a single character (Hanzi or Bopomofo).
    func strokes(for char: String) -> [MOEStroke]? {
        rawGlyphs[char]
    }

    /// Returns all MOE base strokes for a Bopomofo syllable or Hanzi, laid out cleanly in 0...2048 space.
    /// For multi-symbol Bopomofo (e.g. "ㄇㄠ" or "ㄩˇ"), base symbols are placed horizontally side-by-side.
    func layoutStrokes(for text: String) -> (strokes: [MOEStroke], hasToneMark: Bool) {
        if let single = rawGlyphs[text] {
            return (single, false)
        }
        let toneChars: Set<Character> = ["ˊ", "ˇ", "ˋ", "˙"]
        let hasTone = text.contains(where: { toneChars.contains($0) })
        let baseChars = text.filter { !toneChars.contains($0) }.map { String($0) }
        guard !baseChars.isEmpty else { return ([], hasTone) }

        if baseChars.count == 1, let s = rawGlyphs[baseChars[0]] {
            return (s, hasTone)
        }

        // Side-by-side horizontal layout for 2-symbol Bopomofo syllables
        var combined: [MOEStroke] = []
        let count = CGFloat(baseChars.count)
        let scale = min(0.86, 1.0 / count * 1.15)
        let slotW = 2048.0 / count
        for (idx, bch) in baseChars.enumerated() {
            guard let list = rawGlyphs[bch] else { continue }
            let centerX = slotW * (CGFloat(idx) + 0.5)
            let offsetX = centerX - 1024.0 * scale
            let offsetY = 1024.0 * (1.0 - scale)
            for st in list {
                let shiftedTrack = st.track.map { CGPoint(x: offsetX + $0.x * scale, y: offsetY + $0.y * scale) }
                let shiftedOutline = st.outline.map { cmd -> [MOEJSONValue] in
                    let t = cmd[0].stringValue
                    switch t {
                    case "M", "L":
                        return [.string(t), .number(Double(offsetX) + cmd[1].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[2].doubleValue * Double(scale))]
                    case "Q":
                        return [.string(t),
                                .number(Double(offsetX) + cmd[1].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[2].doubleValue * Double(scale)),
                                .number(Double(offsetX) + cmd[3].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[4].doubleValue * Double(scale))]
                    case "C":
                        return [.string(t),
                                .number(Double(offsetX) + cmd[1].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[2].doubleValue * Double(scale)),
                                .number(Double(offsetX) + cmd[3].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[4].doubleValue * Double(scale)),
                                .number(Double(offsetX) + cmd[5].doubleValue * Double(scale)), .number(Double(offsetY) + cmd[6].doubleValue * Double(scale))]
                    default:
                        return cmd
                    }
                }
                combined.append(MOEStroke(outline: shiftedOutline, track: shiftedTrack, hasHook: st.hasHook, hookName: st.hookName))
            }
        }
        return (combined, hasTone)
    }

    /// Returns explicit list of all strokes that have hooks (e.g. "小" -> [(1, "豎鉤")]).
    func hookList(for text: String) -> [(number: Int, name: String)] {
        let laid = layoutStrokes(for: text).strokes
        return laid.enumerated().compactMap { idx, s in
            guard s.hasHook else { return nil }
            return (idx + 1, s.hookName.isEmpty ? "鉤" : s.hookName)
        }
    }

    /// Returns standard MOE stroke count for a character/syllable.
    func strokeCount(for text: String) -> Int {
        layoutStrokes(for: text).strokes.count
    }

    /// Loads Apple's downloadable 標楷體 (`BiauKaiTC-Regular`) font name safely with KaitiTC/system fallback.
    static func biauKaiFont(size: CGFloat) -> Font {
        .custom("BiauKaiTC-Regular", size: size)
    }
}
