import SwiftUI
import Grade1ExamCore

/// Wrapping two-pass flow layout specifically for rendering Taiwan elementary-school inline ruby text
/// (Chinese character with crisp vertical Zhuyin + side/top tone mark on the right).
struct FlowLayout: Layout {
    var horizontalSpacing: CGFloat = 1
    var verticalSpacing: CGFloat = 6

    private struct Row {
        var items: [(index: Int, size: CGSize)] = []
        var width: CGFloat = 0
        var height: CGFloat = 0
    }

    private func computeRows(subviews: Subviews, maxWidth: CGFloat) -> [Row] {
        var rows: [Row] = []
        var current = Row()

        for (idx, subview) in subviews.enumerated() {
            let size = subview.sizeThatFits(.unspecified)
            let needed = current.items.isEmpty ? size.width : (current.width + horizontalSpacing + size.width)
            if needed > maxWidth && !current.items.isEmpty {
                rows.append(current)
                current = Row()
            }
            if !current.items.isEmpty {
                current.width += horizontalSpacing
            }
            current.items.append((index: idx, size: size))
            current.width += size.width
            current.height = max(current.height, size.height)
        }
        if !current.items.isEmpty {
            rows.append(current)
        }
        return rows
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? .infinity
        let rows = computeRows(subviews: subviews, maxWidth: maxWidth)
        let totalWidth = rows.map(\.width).max() ?? 0
        let totalHeight = rows.enumerated().reduce(CGFloat(0)) { acc, pair in
            acc + pair.element.height + (pair.offset > 0 ? verticalSpacing : 0)
        }
        return CGSize(width: totalWidth, height: totalHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let rows = computeRows(subviews: subviews, maxWidth: bounds.width)
        var y = bounds.minY
        for row in rows {
            var x = bounds.minX
            for item in row.items {
                let offsetY = (row.height - item.size.height) / 2
                subviews[item.index].place(
                    at: CGPoint(x: x, y: y + offsetY),
                    proposal: ProposedViewSize(item.size)
                )
                x += item.size.width + horizontalSpacing
            }
            y += row.height + verticalSpacing
        }
    }
}

/// Renders `"小(ㄒㄧㄠˇ)一(ㄧ)上(ㄕㄤˋ)"` as wrapping Taiwan-standard vertical Zhuyin ruby text.
/// Keeps trailing punctuation glued to the preceding token so `？`, `。`, `，`, `」` never orphan on a new line.
struct RubyTextView: View {
    let annotated: String
    var fontSize: CGFloat = 22
    var color: Color = ExamTheme.ink
    var lineSpacing: CGFloat = 8
    var showZhuyin: Bool = true

    private static let trailingPunct: Set<String> = ["？", "?", "！", "!", "。", "，", ",", "、", "；", ";", "：", ":", "」", "』", "）", ")"]
    private static let leadingPunct: Set<String> = ["「", "『", "（", "("]

    private var tokenGroups: [[RubySegment]] {
        let segments = RubyParser.parse(annotated)
        var groups: [[RubySegment]] = []
        var pendingLeading: [RubySegment] = []

        for seg in segments {
            let trimmed = seg.base.trimmingCharacters(in: .whitespaces)
            if seg.zhuyin == nil && Self.leadingPunct.contains(trimmed) {
                pendingLeading.append(seg)
            } else if seg.zhuyin == nil && Self.trailingPunct.contains(trimmed), !groups.isEmpty {
                groups[groups.count - 1].append(seg)
            } else if !pendingLeading.isEmpty {
                groups.append(pendingLeading + [seg])
                pendingLeading = []
            } else {
                groups.append([seg])
            }
        }
        if !pendingLeading.isEmpty {
            if !groups.isEmpty {
                groups[groups.count - 1].append(contentsOf: pendingLeading)
            } else {
                groups.append(pendingLeading)
            }
        }
        return groups
    }

    var body: some View {
        FlowLayout(horizontalSpacing: 1, verticalSpacing: lineSpacing) {
            ForEach(Array(tokenGroups.enumerated()), id: \.offset) { _, group in
                HStack(alignment: .center, spacing: 0.5) {
                    ForEach(group) { seg in
                        segmentView(seg)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func segmentView(_ seg: RubySegment) -> some View {
        if showZhuyin, let _ = seg.zhuyin {
            HStack(alignment: .center, spacing: 1.5) {
                Text(seg.base)
                    .font(.system(size: fontSize, weight: .bold))
                    .foregroundStyle(color)

                HStack(alignment: .center, spacing: 0.5) {
                    VStack(spacing: -1.5) {
                        if seg.isLightTone {
                            Circle()
                                .fill(color.opacity(0.75))
                                .frame(width: max(2.6, fontSize * 0.125), height: max(2.6, fontSize * 0.125))
                                .padding(.bottom, 1.5)
                        }
                        ForEach(Array(seg.zhuyinSymbols.enumerated()), id: \.offset) { _, sym in
                            Text(sym)
                                .font(.system(size: max(9, fontSize * 0.36), weight: .semibold))
                                .foregroundStyle(color.opacity(0.72))
                        }
                    }
                    if !seg.isLightTone && !seg.tone.isEmpty {
                        Text(seg.tone)
                            .font(.system(size: max(9, fontSize * 0.36), weight: .bold))
                            .foregroundStyle(color.opacity(0.75))
                    }
                }
                .fixedSize()
            }
            .padding(.trailing, 2)
        } else {
            Text(seg.base)
                .font(.system(size: fontSize, weight: .bold))
                .foregroundStyle(color)
        }
    }
}
