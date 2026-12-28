import SwiftUI
import Grade1ExamCore

/// Authentic Grade 1 exam dictation section ("寫國字或注音"):
/// - BEFORE grading: shows ONLY the fill-in-the-blank clue (e.g. "大（ㄈㄥ）吹" or "下（雨）") and a blank grid.
///   No tracing background, no answer character, and no stroke tip are revealed.
/// - AFTER grading: reveals the answer, translucent standard-character overlay behind the student's strokes,
///   score, stars, 3 rubric bars, and stroke tip for review.
struct HandwritingSectionView: View {
    let items: [HandwritingItem]
    @Binding var allStrokes: [String: [[CGPoint]]]
    @Binding var pencilOnly: Bool
    let hwResults: [String: HandwritingGradeResult]
    var hwWrongStrokes: [String: Set<Int>] = [:]
    var hwAnnotations: [String: [StrokeAnnotation]] = [:]
    var hwReasons: [String: [String]] = [:]
    let isGraded: Bool
    let showZhuyin: Bool

    static let padSide: CGFloat = 184

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 10) {
                    RubyTextView(
                        annotated: "✍️ 第(ㄉㄧˋ)一(ㄧ)關(ㄍㄨㄢ)：看(ㄎㄢˋ)詞(ㄘˊ)語(ㄩˇ)寫(ㄒㄧㄝˇ)國(ㄍㄨㄛˊ)字(ㄗˋ)或(ㄏㄨㄛˋ)注(ㄓㄨˋ)音(ㄧㄣ)",
                        fontSize: 19,
                        color: ExamTheme.navy,
                        showZhuyin: showZhuyin
                    )
                    Spacer(minLength: 8)
                    Text("共 \(items.count) 題・佔國語 35 分")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(ExamSubject.chinese.color)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(ExamSubject.chinese.softBackground))
                        .fixedSize()
                }

                HStack(spacing: 8) {
                    Menu {
                        Button {
                            pencilOnly = true
                        } label: {
                            Label("僅限 Apple Pencil（防誤寫＋防誤滑）", systemImage: pencilOnly ? "checkmark" : "pencil.tip")
                        }
                        Button {
                            pencilOnly = false
                        } label: {
                            Label("自動模式（偵測到筆自動關閉手指）", systemImage: !pencilOnly ? "checkmark" : "hand.draw")
                        }
                    } label: {
                        HStack(spacing: 5) {
                            Image(systemName: pencilOnly ? "pencil.tip.crop.circle.fill" : "hand.draw")
                            Text(pencilOnly ? "僅限筆寫・選項與寫字防誤觸（拉右側滾輪捲頁）" : "自動模式・偵測到筆即鎖定防誤觸")
                            Image(systemName: "chevron.down")
                                .font(.system(size: 10, weight: .bold))
                        }
                        .font(.system(size: 12.5, weight: .bold, design: .rounded))
                        .foregroundStyle(pencilOnly ? .white : ExamTheme.navy)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(pencilOnly ? ExamTheme.navy : ExamTheme.navy.opacity(0.08)))
                    }
                    Spacer()
                }
            }

            // Show all 3 dictation pads side-by-side in one compact row on iPad Pro
            LazyVGrid(
                columns: [
                    GridItem(.flexible(), spacing: 12, alignment: .top),
                    GridItem(.flexible(), spacing: 12, alignment: .top),
                    GridItem(.flexible(), spacing: 12, alignment: .top)
                ],
                spacing: 12
            ) {
                ForEach(Array(items.enumerated()), id: \.element.id) { idx, item in
                    HandwritingPadCard(
                        number: idx + 1,
                        item: item,
                        strokes: Binding(
                            get: { allStrokes[item.id] ?? [] },
                            set: { allStrokes[item.id] = $0 }
                        ),
                        result: hwResults[item.id],
                        wrongStrokes: hwWrongStrokes[item.id] ?? [],
                        annotations: hwAnnotations[item.id] ?? [],
                        reasons: hwReasons[item.id] ?? [],
                        isGraded: isGraded,
                        showZhuyin: showZhuyin,
                        pencilOnly: $pencilOnly
                    )
                }
            }
        }
        .padding(20)
        .examCard()
    }
}

private struct HandwritingPadCard: View {
    let number: Int
    let item: HandwritingItem
    @Binding var strokes: [[CGPoint]]
    let result: HandwritingGradeResult?
    let wrongStrokes: Set<Int>
    let annotations: [StrokeAnnotation]
    let reasons: [String]
    let isGraded: Bool
    let showZhuyin: Bool
    @Binding var pencilOnly: Bool

    @EnvironmentObject private var speech: SpeechService
    @State private var overlayMode: Int = 1 // 0 = 關閉, 1 = 標楷體無描邊, 2 = 標楷體有描邊＋筆順

    private var hasWritten: Bool { !strokes.isEmpty }
    private var padSide: CGFloat { HandwritingSectionView.padSide }

    private var displayClue: String {
        if !item.clue.isEmpty { return item.clue }
        return item.isBopomofo ? "寫出注音" : "寫出國字"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Card header: number + task type badge + speak button + status
            HStack(spacing: 6) {
                Text("\(number)")
                    .font(.system(size: 13.5, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 24, height: 24)
                    .background(Circle().fill(isGraded ? (result?.score ?? 0 >= 60 ? ExamTheme.okGreen : ExamTheme.wrongRed) : (item.isBopomofo ? ExamSubject.english.color : ExamSubject.chinese.color)))

                Text(item.isBopomofo ? "寫注音" : "寫國字")
                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                    .foregroundStyle(item.isBopomofo ? ExamSubject.english.color : ExamSubject.chinese.color)
                    .padding(.horizontal, 7)
                    .padding(.vertical, 3)
                    .background(Capsule().fill(item.isBopomofo ? ExamSubject.english.softBackground : ExamSubject.chinese.softBackground))

                if !item.speakWord.isEmpty {
                    Button {
                        speech.speakChinese(item.speakWord)
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 11.5, weight: .bold))
                            .foregroundStyle(ExamTheme.navy)
                            .frame(width: 26, height: 26)
                            .background(Circle().fill(ExamTheme.navy.opacity(0.10)))
                    }
                }

                Spacer(minLength: 2)

                if isGraded, let res = result {
                    Text("\(res.score)分")
                        .font(.system(size: 12.5, weight: .black, design: .rounded))
                        .monospacedDigit()
                        .foregroundStyle(res.score >= 60 ? ExamTheme.okGreen : ExamTheme.wrongRed)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(res.score >= 60 ? ExamTheme.okGreenLight : ExamTheme.wrongRedLight))
                } else {
                    Text(hasWritten ? "已寫" : "未寫")
                        .font(.system(size: 11, weight: .bold, design: .rounded))
                        .foregroundStyle(hasWritten ? ExamTheme.navy : ExamTheme.muted)
                        .padding(.horizontal, 7)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(hasWritten ? ExamTheme.navy.opacity(0.10) : Color.white))
                }
            }

            // Dictation clue box (NO answer revealed before grading!)
            HStack(spacing: 6) {
                Text(displayClue)
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .foregroundStyle(ExamTheme.ink)
                    .minimumScaleFactor(0.75)
                    .lineLimit(1)
                Spacer(minLength: 2)
                if isGraded {
                    Text(item.char)
                        .font(.system(size: item.isBopomofo ? 17 : 20, weight: .black))
                        .foregroundStyle(ExamTheme.okGreen)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(ExamTheme.okGreenLight))
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity, minHeight: 46)
            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.white))
            .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(ExamTheme.border.opacity(0.7), lineWidth: 1))

            // Crosshair drawing pad — BLANK before grading! Answer overlay ONLY after grading!
            HStack {
                Spacer(minLength: 0)
                ZStack {
                    Canvas { ctx, sz in
                        var cross = Path()
                        cross.move(to: CGPoint(x: sz.width / 2, y: 0))
                        cross.addLine(to: CGPoint(x: sz.width / 2, y: sz.height))
                        cross.move(to: CGPoint(x: 0, y: sz.height / 2))
                        cross.addLine(to: CGPoint(x: sz.width, y: sz.height / 2))
                        ctx.stroke(cross, with: .color(Color(red: 0.796, green: 0.835, blue: 0.882)), style: StrokeStyle(lineWidth: 1.5, dash: [6, 6]))

                        var diag = Path()
                        diag.move(to: .zero)
                        diag.addLine(to: CGPoint(x: sz.width, y: sz.height))
                        diag.move(to: CGPoint(x: sz.width, y: 0))
                        diag.addLine(to: CGPoint(x: 0, y: sz.height))
                        ctx.stroke(diag, with: .color(Color(red: 0.886, green: 0.910, blue: 0.941)), style: StrokeStyle(lineWidth: 1.0, dash: [5, 7]))
                    }

                    // Show official MOE 標楷體 overlay ONLY after grading (plain or outlined+order!)
                    if isGraded && overlayMode > 0 {
                        MOEStrokeGuideView(
                            text: item.char,
                            outlined: overlayMode == 2,
                            showOrderNumbers: overlayMode == 2,
                            fillColor: ExamTheme.okGreen.opacity(overlayMode == 2 ? 0.12 : 0.22),
                            outlineColor: ExamTheme.okGreen.opacity(0.75),
                            highlightedWrongStrokes: wrongStrokes
                        )
                        .allowsHitTesting(false)
                    }

                    PencilCanvasView(
                        strokes: $strokes,
                        isLocked: isGraded,
                        pencilOnly: pencilOnly,
                        onPencilDetected: {
                            if !pencilOnly {
                                pencilOnly = true
                            }
                        }
                    )

                    if isGraded && !annotations.isEmpty {
                        StrokeRedCirclesOverlay(annotations: annotations)
                    }
                }
                .frame(width: padSide, height: padSide)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .stroke(isGraded ? (result?.score ?? 0 >= 60 ? ExamTheme.okGreen.opacity(0.6) : ExamTheme.wrongRed.opacity(0.6)) : ExamTheme.border, lineWidth: 2)
                )
                Spacer(minLength: 0)
            }

            // Pad controls: no trace spoiler before grading! Show 對照 toggle after grading.
            HStack(spacing: 8) {
                if isGraded {
                    padButton(icon: "textformat", title: "標楷", active: overlayMode == 1, disabled: false) {
                        overlayMode = (overlayMode == 1) ? 0 : 1
                    }
                    padButton(icon: "scribble.variable", title: "描邊", active: overlayMode == 2, disabled: false) {
                        overlayMode = (overlayMode == 2) ? 0 : 2
                    }
                } else {
                    padButton(icon: "arrow.uturn.backward", title: "退一筆", active: false, disabled: strokes.isEmpty) {
                        if !strokes.isEmpty { strokes.removeLast() }
                    }
                    padButton(icon: "trash", title: "清除", active: false, disabled: strokes.isEmpty) {
                        strokes = []
                    }
                }
            }

            // Post-grading rubric + explicit hooks + stroke tip (hidden during exam!)
            if isGraded, let res = result {
                let hooks = MOEStrokeStore.shared.hookList(for: item.char)
                VStack(alignment: .leading, spacing: 7) {
                    compactMetric(label: "筆順與位置", value: res.accuracy, color: ExamSubject.chinese.color)
                    compactMetric(label: "大小與置中", value: res.center, color: ExamSubject.math.color)
                    compactMetric(label: "筆畫數正確", value: res.strokeScore, color: ExamSubject.english.color)

                    if !hooks.isEmpty {
                        Text("有勾：" + hooks.map { "第\($0.number)畫 \($0.name)" }.joined(separator: "、"))
                            .font(.system(size: 11.5, weight: .bold, design: .rounded))
                            .foregroundStyle(Color(red: 0.90, green: 0.20, blue: 0.38))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(Color(red: 0.90, green: 0.20, blue: 0.38).opacity(0.12)))
                    }

                    if !reasons.isEmpty {
                        VStack(alignment: .leading, spacing: 3) {
                            ForEach(Array(reasons.prefix(3).enumerated()), id: \.offset) { _, r in
                                Text("• \(r)")
                                    .font(.system(size: 11.5, weight: .semibold, design: .rounded))
                                    .foregroundStyle(Color(red: 0.80, green: 0.12, blue: 0.20))
                            }
                        }
                        .padding(7)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(ExamTheme.wrongRedLight))
                    } else {
                        RubyTextView(
                            annotated: res.feedbackRuby,
                            fontSize: 13.0,
                            color: ExamTheme.okGreen,
                            lineSpacing: 3,
                            showZhuyin: showZhuyin
                        )
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(ExamTheme.okGreenLight))
                    }

                    RubyTextView(
                        annotated: "💡 " + item.tip,
                        fontSize: 12.5,
                        color: ExamTheme.muted,
                        lineSpacing: 3,
                        showZhuyin: showZhuyin
                    )
                    .padding(.top, 2)
                }
                .padding(10)
                .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.white))
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .topLeading)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(ExamTheme.background))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(hasWritten && !isGraded ? ExamTheme.navy.opacity(0.28) : ExamTheme.border.opacity(0.8), lineWidth: 1.2)
        )
    }

    private func compactMetric(label: String, value: Int, color: Color) -> some View {
        VStack(spacing: 3) {
            HStack {
                Text(label)
                    .font(.system(size: 11.5, weight: .bold, design: .rounded))
                    .foregroundStyle(ExamTheme.muted)
                Spacer()
                Text("\(value)%")
                    .font(.system(size: 11.5, weight: .black, design: .rounded))
                    .foregroundStyle(ExamTheme.ink)
                    .monospacedDigit()
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(ExamTheme.border.opacity(0.45))
                    Capsule().fill(color)
                        .frame(width: geo.size.width * CGFloat(max(0, min(100, value))) / 100.0)
                }
            }
            .frame(height: 6)
        }
    }

    private func padButton(icon: String, title: String, active: Bool, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.system(size: 13.5, weight: .bold, design: .rounded))
                .foregroundStyle(active ? .white : (disabled ? ExamTheme.muted.opacity(0.55) : ExamTheme.ink))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(active ? ExamTheme.okGreen : Color.white))
                .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).stroke(active ? ExamTheme.okGreen : ExamTheme.border, lineWidth: 1))
        }
        .disabled(disabled)
    }
}
