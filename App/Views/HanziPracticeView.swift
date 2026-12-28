import SwiftUI
import Grade1ExamCore

/// Standalone dedicated Chinese character & Bopomofo practice area ("國字練習區").
/// Supports both guided tracing ("描紅練習") and blank dictation ("默寫挑戰"),
/// instant rubric grading, Apple Pencil palm rejection, and persistent practice stats per character.
struct HanziPracticeView: View {
    @Binding var pencilOnly: Bool
    @Binding var showZhuyin: Bool
    @EnvironmentObject private var speech: SpeechService
    @Environment(\.dismiss) private var dismiss

    enum LessonFilter: String, CaseIterable, Identifiable {
        case all = "全部"
        case l1 = "L1"
        case l2 = "L2"
        case l3 = "L3"
        case l4 = "L4"
        case l5 = "L5"
        case l6 = "L6"
        case l7 = "L7"
        case basic = "基礎"
        case bpmf = "注音"
        var id: String { rawValue }

        var title: String {
            switch self {
            case .all: return "全部"
            case .l1: return "第1課 一起走"
            case .l2: return "第2課 大風吹"
            case .l3: return "第3課 火車過山洞"
            case .l4: return "第4課 請問"
            case .l5: return "第5課 七彩滑梯"
            case .l6: return "第6課 秋千"
            case .l7: return "第7課 回音"
            case .basic: return "基礎補充"
            case .bpmf: return "注音"
            }
        }
    }

    enum PracticeMode: String, CaseIterable, Identifiable {
        case trace = "描紅練習"
        case dictation = "默寫挑戰"
        var id: String { rawValue }
    }

    @State private var lessonFilter: LessonFilter = .l1
    @State private var mode: PracticeMode = .trace
    @State private var showOutlined: Bool = true // 有描邊 (true) vs 無描邊純標楷體 (false)
    @State private var selectedId: String = ExamBank.handwritingPool.first?.id ?? ""
    @State private var strokes: [[CGPoint]] = []
    @State private var lastResult: HandwritingGradeResult?
    @State private var wrongStrokes: Set<Int> = []
    @State private var annotations: [StrokeAnnotation] = []
    @State private var reasons: [String] = []
    @State private var showRedCircles: Bool = true
    @State private var stats: [String: HanziPracticeStat] = HanziPracticeView.loadStats()

    private static let statsKey = "com.grade1exam.hanziPractice.v1"
    private let padSide: CGFloat = 310

    private func items(for lf: LessonFilter) -> [HandwritingItem] {
        if lf == .all { return ExamBank.handwritingPool }
        return ExamBank.handwritingPool.filter { $0.lesson == lf.rawValue }
    }

    private var filteredItems: [HandwritingItem] {
        items(for: lessonFilter)
    }

    private var currentItem: HandwritingItem {
        filteredItems.first(where: { $0.id == selectedId }) ?? filteredItems[0]
    }

    private var currentIndex: Int {
        filteredItems.firstIndex(where: { $0.id == currentItem.id }) ?? 0
    }

    private var revealGuide: Bool {
        mode == .trace || lastResult != nil
    }

    var body: some View {
        NavigationStack {
            ZStack {
                ExamTheme.background.ignoresSafeArea()

                VStack(spacing: 12) {
                    // Lesson selector strip (全部 + 翰林小一上 第1～7課 + 基礎補充 + 注音)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(LessonFilter.allCases) { lf in
                                let list = items(for: lf)
                                let done = list.filter { stats[$0.id] != nil }.count
                                let isActive = lf == lessonFilter
                                Button {
                                    lessonFilter = lf
                                    if let first = list.first {
                                        selectItem(first)
                                    }
                                } label: {
                                    HStack(spacing: 5) {
                                        Text(lf.title)
                                            .font(.system(size: 13, weight: .bold, design: .rounded))
                                        Text("\(done)/\(list.count)")
                                            .font(.system(size: 11, weight: .black, design: .rounded))
                                            .monospacedDigit()
                                            .padding(.horizontal, 6)
                                            .padding(.vertical, 2)
                                            .background(Capsule().fill(isActive ? Color.white.opacity(0.25) : ExamTheme.navy.opacity(0.08)))
                                    }
                                    .foregroundStyle(isActive ? .white : ExamTheme.ink)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(Capsule().fill(isActive ? ExamSubject.chinese.color : Color.white))
                                    .overlay(Capsule().stroke(isActive ? ExamSubject.chinese.color : ExamTheme.border, lineWidth: 1))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 20)
                    }

                    // Top controls: mode + outline toggle + pencil menu
                    HStack(spacing: 10) {
                        Picker("模式", selection: $mode) {
                            ForEach(PracticeMode.allCases) { m in
                                Text(m.rawValue).tag(m)
                            }
                        }
                        .pickerStyle(.segmented)
                        .frame(maxWidth: 220)
                        .onChange(of: mode) { _, _ in
                            lastResult = nil
                            wrongStrokes = []
                            annotations = []
                            reasons = []
                            strokes = []
                        }

                        // Toggle outlined stroke-order guide vs plain solid 標楷體
                        Button {
                            showOutlined.toggle()
                        } label: {
                            Label(
                                showOutlined ? "有描邊＋筆順" : "無描邊標楷體",
                                systemImage: showOutlined ? "scribble.variable" : "textformat"
                            )
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundStyle(showOutlined ? .white : ExamTheme.navy)
                            .padding(.horizontal, 11)
                            .padding(.vertical, 7)
                            .background(Capsule().fill(showOutlined ? ExamSubject.chinese.color : Color.white))
                            .overlay(Capsule().stroke(showOutlined ? ExamSubject.chinese.color : ExamTheme.border, lineWidth: 1))
                        }

                        Spacer()

                        Menu {
                            Button { pencilOnly = true } label: {
                                Label("僅限 Apple Pencil", systemImage: pencilOnly ? "checkmark" : "pencil.tip")
                            }
                            Button { pencilOnly = false } label: {
                                Label("自動偵測筆／手指", systemImage: !pencilOnly ? "checkmark" : "hand.draw")
                            }
                        } label: {
                            Label(pencilOnly ? "僅限筆寫" : "自動模式", systemImage: pencilOnly ? "pencil.tip.crop.circle.fill" : "hand.draw")
                                .font(.system(size: 13, weight: .bold, design: .rounded))
                                .foregroundStyle(pencilOnly ? .white : ExamTheme.navy)
                                .padding(.horizontal, 11)
                                .padding(.vertical, 7)
                                .background(Capsule().fill(pencilOnly ? ExamTheme.navy : Color.white))
                        }
                    }
                    .padding(.horizontal, 20)

                    // Main split workspace: character list left + pad & feedback right
                    HStack(alignment: .top, spacing: 16) {
                        // Left: character picker grid with best score badges
                        ScrollView {
                            LazyVGrid(columns: [GridItem(.flexible(), spacing: 8), GridItem(.flexible(), spacing: 8)], spacing: 8) {
                                ForEach(filteredItems) { item in
                                    let isSel = item.id == currentItem.id
                                    let st = stats[item.id]
                                    Button {
                                        selectItem(item)
                                    } label: {
                                        VStack(spacing: 3) {
                                            Text(mode == .dictation && st == nil ? "?" : item.char)
                                                .font(.system(size: item.isBopomofo ? 20 : 24, weight: .bold))
                                                .foregroundStyle(isSel ? .white : ExamTheme.ink)
                                            if let st {
                                                Text("\(st.bestScore)分・\(st.practiceCount)次")
                                                    .font(.system(size: 10, weight: .bold, design: .rounded))
                                                    .foregroundStyle(isSel ? .white.opacity(0.9) : ExamTheme.okGreen)
                                            } else {
                                                Text(item.isBopomofo ? "注音" : "未練")
                                                    .font(.system(size: 10, weight: .semibold, design: .rounded))
                                                    .foregroundStyle(isSel ? .white.opacity(0.85) : ExamTheme.muted)
                                            }
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 10)
                                        .background(
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .fill(isSel ? ExamSubject.chinese.color : Color.white)
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .stroke(isSel ? ExamSubject.chinese.color : (st != nil ? ExamTheme.okGreen.opacity(0.45) : ExamTheme.border), lineWidth: 1.2)
                                        )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(10)
                        }
                        .frame(width: 176)
                        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color.white.opacity(0.65)))

                        // Right: writing canvas + controls + rubric panel
                        VStack(spacing: 14) {
                            // Prompt / Clue header
                            HStack(spacing: 12) {
                                Text(currentItem.isBopomofo ? "注音" : "國字")
                                    .font(.system(size: 12, weight: .bold, design: .rounded))
                                    .foregroundStyle(currentItem.isBopomofo ? ExamSubject.english.color : ExamSubject.chinese.color)
                                    .padding(.horizontal, 9)
                                    .padding(.vertical, 4)
                                    .background(Capsule().fill(currentItem.isBopomofo ? ExamSubject.english.softBackground : ExamSubject.chinese.softBackground))

                                Text(currentItem.clue.isEmpty ? currentItem.char : currentItem.clue)
                                    .font(.system(size: 26, weight: .black, design: .rounded))
                                    .foregroundStyle(ExamTheme.navy)

                                if revealGuide {
                                    Text("（\(currentItem.char)）")
                                        .font(.system(size: 22, weight: .bold))
                                        .foregroundStyle(ExamTheme.okGreen)
                                }

                                Button {
                                    let phrase = currentItem.speakWord.isEmpty ? currentItem.char : currentItem.speakWord
                                    speech.speakChinese(phrase)
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .font(.system(size: 15, weight: .bold))
                                        .foregroundStyle(ExamTheme.navy)
                                        .frame(width: 36, height: 36)
                                        .background(Circle().fill(ExamTheme.navy.opacity(0.10)))
                                }

                                Spacer()

                                if let st = stats[currentItem.id] {
                                    Text("最佳 \(st.bestScore) 分・已練 \(st.practiceCount) 次")
                                        .font(.system(size: 12.5, weight: .bold, design: .rounded))
                                        .foregroundStyle(ExamTheme.okGreen)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 5)
                                        .background(Capsule().fill(ExamTheme.okGreenLight))
                                }
                            }

                            // Stroke tip + MOE hook list visible during trace mode OR after grading
                            if revealGuide {
                                let hooks = MOEStrokeStore.shared.hookList(for: currentItem.char)
                                let totalCount = MOEStrokeStore.shared.strokeCount(for: currentItem.char)
                                VStack(alignment: .leading, spacing: 6) {
                                    HStack(spacing: 8) {
                                        Text("教育部標楷體・共 \(totalCount) 畫")
                                            .font(.system(size: 12.5, weight: .bold, design: .rounded))
                                            .foregroundStyle(ExamTheme.navy)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 3)
                                            .background(Capsule().fill(ExamTheme.navy.opacity(0.08)))

                                        if !hooks.isEmpty {
                                            Text("有勾：" + hooks.map { "第\($0.number)畫 \($0.name)" }.joined(separator: "、"))
                                                .font(.system(size: 12.5, weight: .bold, design: .rounded))
                                                .foregroundStyle(Color(red: 0.90, green: 0.20, blue: 0.38))
                                                .padding(.horizontal, 8)
                                                .padding(.vertical, 3)
                                                .background(Capsule().fill(Color(red: 0.90, green: 0.20, blue: 0.38).opacity(0.12)))
                                        } else {
                                            Text("此字無鉤筆")
                                                .font(.system(size: 12, weight: .semibold, design: .rounded))
                                                .foregroundStyle(ExamTheme.muted)
                                        }
                                        Spacer()
                                    }

                                    RubyTextView(
                                        annotated: "💡 " + currentItem.tip,
                                        fontSize: 14.5,
                                        color: ExamTheme.muted,
                                        lineSpacing: 5,
                                        showZhuyin: showZhuyin
                                    )
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(10)
                                .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(ExamTheme.background))
                            }

                            HStack(alignment: .top, spacing: 18) {
                                // Canvas + buttons
                                VStack(spacing: 12) {
                                    ZStack {
                                        Canvas { ctx, sz in
                                            var cross = Path()
                                            cross.move(to: CGPoint(x: sz.width / 2, y: 0))
                                            cross.addLine(to: CGPoint(x: sz.width / 2, y: sz.height))
                                            cross.move(to: CGPoint(x: 0, y: sz.height / 2))
                                            cross.addLine(to: CGPoint(x: sz.width, y: sz.height / 2))
                                            ctx.stroke(cross, with: .color(Color(red: 0.796, green: 0.835, blue: 0.882)), style: StrokeStyle(lineWidth: 1.6, dash: [7, 7]))

                                            var diag = Path()
                                            diag.move(to: .zero)
                                            diag.addLine(to: CGPoint(x: sz.width, y: sz.height))
                                            diag.move(to: CGPoint(x: sz.width, y: 0))
                                            diag.addLine(to: CGPoint(x: 0, y: sz.height))
                                            ctx.stroke(diag, with: .color(Color(red: 0.886, green: 0.910, blue: 0.941)), style: StrokeStyle(lineWidth: 1.1, dash: [5, 7]))
                                        }

                                        if revealGuide {
                                            MOEStrokeGuideView(
                                                text: currentItem.char,
                                                outlined: showOutlined,
                                                showOrderNumbers: showOutlined,
                                                fillColor: (lastResult != nil ? ExamTheme.okGreen : ExamTheme.navy).opacity(showOutlined ? 0.10 : 0.15),
                                                outlineColor: ExamTheme.navy.opacity(0.62),
                                                highlightedWrongStrokes: wrongStrokes
                                            )
                                            .allowsHitTesting(false)
                                        }

                                        PencilCanvasView(
                                            strokes: $strokes,
                                            isLocked: false,
                                            pencilOnly: pencilOnly,
                                            onPencilDetected: {
                                                if !pencilOnly { pencilOnly = true }
                                            }
                                        )

                                        if showRedCircles && !annotations.isEmpty {
                                            StrokeRedCirclesOverlay(annotations: annotations)
                                        }
                                    }
                                    .frame(width: padSide, height: padSide)
                                    .background(Color.white)
                                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                    .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(ExamTheme.border, lineWidth: 2))

                                    HStack(spacing: 8) {
                                        controlBtn(icon: "arrow.uturn.backward", title: "退一筆", disabled: strokes.isEmpty) {
                                            if !strokes.isEmpty { strokes.removeLast() }
                                        }
                                        controlBtn(icon: "trash", title: "清除", disabled: strokes.isEmpty) {
                                            strokes = []
                                            lastResult = nil
                                            wrongStrokes = []
                                            annotations = []
                                            reasons = []
                                        }
                                        if !annotations.isEmpty {
                                            Button {
                                                showRedCircles.toggle()
                                            } label: {
                                                Label("紅圈", systemImage: showRedCircles ? "circle.circle.fill" : "circle.dashed")
                                                    .font(.system(size: 13.5, weight: .bold, design: .rounded))
                                                    .foregroundStyle(showRedCircles ? .white : Color(red: 0.90, green: 0.14, blue: 0.22))
                                                    .frame(maxWidth: .infinity)
                                                    .padding(.vertical, 8)
                                                    .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(showRedCircles ? Color(red: 0.90, green: 0.14, blue: 0.22) : Color.white))
                                                    .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).stroke(Color(red: 0.90, green: 0.14, blue: 0.22), lineWidth: 1))
                                            }
                                        }
                                    }

                                    Button {
                                        gradeCurrent()
                                    } label: {
                                        Label("幫我評分並記錄", systemImage: "checkmark.seal.fill")
                                            .font(.system(size: 16, weight: .bold, design: .rounded))
                                            .foregroundStyle(.white)
                                            .frame(width: padSide)
                                            .padding(.vertical, 12)
                                            .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(ExamSubject.chinese.color))
                                    }
                                    .disabled(strokes.isEmpty)
                                    .opacity(strokes.isEmpty ? 0.5 : 1)
                                }

                                // Score panel (fixed area, never jumps!)
                                VStack(spacing: 12) {
                                    if let res = lastResult {
                                        VStack(alignment: .leading, spacing: 10) {
                                            HStack {
                                                Text("\(res.score) 分")
                                                    .font(.system(size: 38, weight: .black, design: .rounded))
                                                    .foregroundStyle(res.score >= 60 ? ExamTheme.okGreen : ExamTheme.wrongRed)
                                                HStack(spacing: 2) {
                                                    ForEach(0..<3, id: \.self) { i in
                                                        Image(systemName: i < res.stars ? "star.fill" : "star")
                                                            .foregroundStyle(i < res.stars ? Color.orange : ExamTheme.border)
                                                    }
                                                }
                                                Spacer()
                                            }
                                            metricBar("筆順與位置", value: res.accuracy, color: ExamSubject.chinese.color)
                                            metricBar("大小與置中", value: res.center, color: ExamSubject.math.color)
                                            metricBar("筆畫數正確", value: res.strokeScore, color: ExamSubject.english.color)

                                            if reasons.isEmpty {
                                                Text("✅ " + res.feedbackRuby)
                                                    .font(.system(size: 14, weight: .bold, design: .rounded))
                                                    .foregroundStyle(ExamTheme.okGreen)
                                                    .padding(10)
                                                    .frame(maxWidth: .infinity, alignment: .leading)
                                                    .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(ExamTheme.okGreenLight))
                                            } else {
                                                VStack(alignment: .leading, spacing: 5) {
                                                    Text("🔴 老師診斷（已用紅圈圈在字上）")
                                                        .font(.system(size: 12.5, weight: .black, design: .rounded))
                                                        .foregroundStyle(Color(red: 0.88, green: 0.12, blue: 0.20))
                                                    ForEach(Array(reasons.prefix(5).enumerated()), id: \.offset) { _, r in
                                                        Text("• \(r)")
                                                            .font(.system(size: 13.5, weight: .semibold, design: .rounded))
                                                            .foregroundStyle(ExamTheme.ink)
                                                    }
                                                }
                                                .padding(10)
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(ExamTheme.wrongRedLight))
                                            }
                                        }
                                    } else {
                                        VStack(spacing: 10) {
                                            Image(systemName: mode == .trace ? "pencil.and.outline" : "questionmark.square.dashed")
                                                .font(.system(size: 40))
                                                .foregroundStyle(ExamTheme.border)
                                            Text(mode == .trace ? "照著底字練習寫完後\n按「幫我評分並記錄」" : "看詞語自己寫寫看\n評分後才會顯示正解！")
                                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                                .foregroundStyle(ExamTheme.muted)
                                                .multilineTextAlignment(.center)
                                        }
                                    }
                                }
                                .padding(16)
                                .frame(maxWidth: .infinity, minHeight: padSide, alignment: lastResult == nil ? .center : .top)
                                .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(ExamTheme.background))
                            }

                            Spacer(minLength: 0)

                            // Prev / Next navigation
                            HStack(spacing: 12) {
                                Button {
                                    let prev = (currentIndex - 1 + filteredItems.count) % filteredItems.count
                                    selectItem(filteredItems[prev])
                                } label: {
                                    Label("上一字", systemImage: "chevron.left")
                                        .font(.system(size: 15, weight: .bold, design: .rounded))
                                        .foregroundStyle(ExamTheme.navy)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 11)
                                        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(ExamTheme.navy.opacity(0.08)))
                                }

                                Text("\(currentIndex + 1) / \(filteredItems.count)")
                                    .font(.system(size: 14, weight: .black, design: .rounded))
                                    .foregroundStyle(ExamTheme.muted)
                                    .monospacedDigit()

                                Button {
                                    let next = (currentIndex + 1) % filteredItems.count
                                    selectItem(filteredItems[next])
                                } label: {
                                    HStack {
                                        Text("下一字")
                                        Image(systemName: "chevron.right")
                                    }
                                    .font(.system(size: 15, weight: .bold, design: .rounded))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 11)
                                    .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(ExamTheme.navy))
                                }
                            }
                        }
                        .padding(18)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .examCard()
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 18)
                }
                .padding(.top, 8)
            }
            .navigationTitle("✍️ 國字與注音練習區")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                        .fontWeight(.bold)
                }
            }
        }
        .background(
            GlobalPencilDetector(isActive: !pencilOnly) {
                if !pencilOnly { pencilOnly = true }
            }
            .frame(width: 0, height: 0)
        )
    }

    private func selectItem(_ item: HandwritingItem) {
        selectedId = item.id
        strokes = []
        lastResult = nil
        wrongStrokes = []
        annotations = []
        reasons = []
    }

    private func gradeCurrent() {
        let full = HandwritingGrader.gradeFull(
            strokes: strokes,
            canvasSize: CGSize(width: padSide, height: padSide),
            item: currentItem
        )
        let res = full.result
        lastResult = res
        wrongStrokes = full.wrongStrokeIndices
        annotations = full.annotations
        reasons = full.reasons
        showRedCircles = true
        var existing = stats[currentItem.id] ?? HanziPracticeStat(practiceCount: 0, bestScore: 0, lastScore: 0, lastPracticedAt: Date())
        existing.practiceCount += 1
        existing.lastScore = res.score
        existing.bestScore = max(existing.bestScore, res.score)
        existing.lastPracticedAt = Date()
        stats[currentItem.id] = existing
        Self.saveStats(stats)
        if let firstReason = full.reasons.first {
            speech.speakChinese("得到 \(res.score) 分！\(firstReason)")
        } else {
            speech.speakChinese("得到 \(res.score) 分！寫得很好！")
        }
    }

    private func controlBtn(icon: String, title: String, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: icon)
                .font(.system(size: 13.5, weight: .bold, design: .rounded))
                .foregroundStyle(disabled ? ExamTheme.muted.opacity(0.5) : ExamTheme.ink)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 10, style: .continuous).fill(Color.white))
                .overlay(RoundedRectangle(cornerRadius: 10, style: .continuous).stroke(ExamTheme.border, lineWidth: 1))
        }
        .disabled(disabled)
    }

    private func metricBar(_ label: String, value: Int, color: Color) -> some View {
        VStack(spacing: 3) {
            HStack {
                Text(label).font(.system(size: 12, weight: .bold, design: .rounded)).foregroundStyle(ExamTheme.muted)
                Spacer()
                Text("\(value)%").font(.system(size: 12, weight: .black, design: .rounded)).monospacedDigit()
            }
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(ExamTheme.border.opacity(0.45))
                    Capsule().fill(color).frame(width: geo.size.width * CGFloat(max(0, min(100, value))) / 100.0)
                }
            }
            .frame(height: 7)
        }
    }

    static func loadStats() -> [String: HanziPracticeStat] {
        guard let data = UserDefaults.standard.data(forKey: statsKey),
              let decoded = try? JSONDecoder().decode([String: HanziPracticeStat].self, from: data) else {
            return [:]
        }
        return decoded
    }

    static func saveStats(_ stats: [String: HanziPracticeStat]) {
        if let data = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(data, forKey: statsKey)
        }
    }
}
