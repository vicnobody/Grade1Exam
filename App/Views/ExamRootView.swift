import SwiftUI
import Grade1ExamCore

/// Single-page Grade 1 exam paper: all 4 subjects and all 5 handwriting pads live on one scrolling page.
/// Nothing is graded until the student finishes and taps 「批改考卷」 at the bottom.
struct ExamRootView: View {
    @EnvironmentObject private var speech: SpeechService

    @State private var paper: ExamPaper = ExamGenerator.generatePaper()
    @State private var mcAnswers: [String: Int] = [:]
    @State private var hwStrokes: [String: [[CGPoint]]] = [:]
    @State private var hwResults: [String: HandwritingGradeResult] = [:]
    @State private var hwWrongStrokes: [String: Set<Int>] = [:]
    @State private var hwAnnotations: [String: [StrokeAnnotation]] = [:]
    @State private var hwReasons: [String: [String]] = [:]
    @State private var isGraded: Bool = false
    @State private var showZhuyin: Bool = true
    @AppStorage("com.grade1exam.pencilOnly") private var pencilOnly: Bool = false
    @StateObject private var scrollBridge = ExamScrollBridge()
    @State private var showReport: Bool = false
    @State private var showHanziPractice: Bool = false
    @State private var showNewPaperConfirm: Bool = false
    @State private var showIncompleteConfirm: Bool = false
    @State private var history: [ExamHistoryRecord] = ExamRootView.loadHistory()

    private static let historyKey = "com.grade1exam.history.v1"

    // MARK: - Counts & Scores

    private var allMCQuestions: [ExamQuestion] {
        paper.chineseQuestions + paper.readingStory.questions + paper.mathQuestions + paper.lifeQuestions + paper.englishQuestions
    }

    private var totalItemCount: Int {
        paper.handwritingItems.count + allMCQuestions.count
    }

    private var completedItemCount: Int {
        let hwDone = paper.handwritingItems.filter { !(hwStrokes[$0.id] ?? []).isEmpty }.count
        let mcDone = allMCQuestions.filter { mcAnswers[$0.id] != nil }.count
        return hwDone + mcDone
    }

    private var missingItemCount: Int {
        max(0, totalItemCount - completedItemCount)
    }

    private var subjectScores: [ExamSubject: Int] {
        var dict: [ExamSubject: Int] = [:]
        for subj in ExamSubject.allCases {
            dict[subj] = score(for: subj)
        }
        return dict
    }

    private var totalScore: Int {
        ExamSubject.allCases.reduce(0) { $0 + score(for: $1) }
    }

    var body: some View {
        ZStack {
            ExamTheme.background.ignoresSafeArea()

            ScrollViewReader { proxy in
                VStack(spacing: 12) {
                    headerBar
                    sectionStatusStrip(proxy: proxy)

                    ScrollView {
                        VStack(spacing: 22) {
                            ExamScrollViewBinder(blockSingleFingerScroll: pencilOnly, bridge: scrollBridge)
                                .frame(width: 0, height: 0)
                            Color.clear.frame(height: 0).id("TOP")

                            // 1. 國語（100 分）
                            subjectBanner(.chinese, subtitle: "看詞語寫國字／注音 + 選擇題 + 閱讀測驗")
                                .id(ExamSubject.chinese.rawValue)

                            HandwritingSectionView(
                                items: paper.handwritingItems,
                                allStrokes: $hwStrokes,
                                pencilOnly: $pencilOnly,
                                hwResults: hwResults,
                                hwWrongStrokes: hwWrongStrokes,
                                hwAnnotations: hwAnnotations,
                                hwReasons: hwReasons,
                                isGraded: isGraded,
                                showZhuyin: showZhuyin
                            )

                            chineseMCSection
                            readingSection

                            // 2. 數學（100 分）
                            subjectBanner(.math, subtitle: "排隊陷阱・兩步驟・逆推・十位倒裝・時鐘加減・規律・比大小")
                                .id(ExamSubject.math.rawValue)
                            mcSubjectSection(for: .math)

                            // 3. 生活（100 分）
                            subjectBanner(.life, subtitle: "光影・磁鐵・發芽・震動・交通・回收・安全（3 題）")
                                .id(ExamSubject.life.rawValue)
                            mcSubjectSection(for: .life)

                            // 4. 英語（100 分）
                            subjectBanner(.english, subtitle: "聽力＋自然發音／拼字／單字／算數／對話隨機（4 題）")
                                .id(ExamSubject.english.rawValue)
                            mcSubjectSection(for: .english)

                            // Bottom batch-grading & summary card
                            bottomGradingSection(proxy: proxy)
                                .id("GRADE_AREA")
                        }
                        .padding(.leading, 20)
                        .padding(.trailing, 58) // Reserve dedicated right edge for the draggable scroll rail
                        .padding(.bottom, 36)
                    }
                    .overlay(alignment: .trailing) {
                        ExamScrollRailView(bridge: scrollBridge) { frac in
                            scrollBridge.scroll(byFraction: frac)
                        }
                        .padding(.trailing, 6)
                        .padding(.vertical, 12)
                    }
                    .onChange(of: paper.id) { _, _ in
                        withAnimation { proxy.scrollTo("TOP", anchor: .top) }
                    }
                }
                .padding(.top, 10)
                #if DEBUG
                .onAppear {
                    let args = ProcessInfo.processInfo.arguments
                    if args.contains("-autoGrade") {
                        performGrade()
                    }
                    if let idx = args.firstIndex(of: "-scrollTo"), idx + 1 < args.count {
                        let target = args[idx + 1]
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                            proxy.scrollTo(target, anchor: .top)
                        }
                    }
                }
                #endif
            }
        }
        .background(
            GlobalPencilDetector(isActive: !pencilOnly) {
                if !pencilOnly {
                    pencilOnly = true
                }
            }
            .frame(width: 0, height: 0)
        )
        .sheet(isPresented: $showReport) {
            ReportCardView(
                paperCode: paper.paperCode,
                isGraded: isGraded,
                scores: subjectScores,
                history: history,
                onNewPaper: generateFreshPaper
            )
        }
        .fullScreenCover(isPresented: $showHanziPractice) {
            HanziPracticeView(pencilOnly: $pencilOnly, showZhuyin: $showZhuyin)
                .environmentObject(speech)
        }
        .alert("要產生一張全新考卷嗎？", isPresented: $showNewPaperConfirm) {
            Button("取消", role: .cancel) {}
            Button("換新考卷") { generateFreshPaper() }
        } message: {
            Text("系統會重新隨機組合國語、數學、生活、英語所有題目與手寫字。")
        }
        .alert("還有 \(missingItemCount) 題還沒作答喔！", isPresented: $showIncompleteConfirm) {
            Button("繼續作答", role: .cancel) {}
            Button("直接批改") { performGrade() }
        } message: {
            Text("未作答或未書寫的題目將以 0 分計算，確定現在要統一批改嗎？")
        }
    }

    // MARK: - Header Bar

    private var headerBar: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 8) {
                    Text("小一上期末考大挑戰")
                        .font(.system(size: 24, weight: .black, design: .rounded))
                        .foregroundStyle(ExamTheme.navy)
                    Text(paper.paperCode)
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(ExamTheme.navy)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(ExamTheme.navy.opacity(0.10)))
                }
                Text(isGraded ? "已完成統一批改・可往下看解析與總分" : "精選 18 題（約 10 分鐘）・寫完到最下面按「批改考卷」")
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(ExamTheme.muted)
            }

            Spacer()

            Button {
                showHanziPractice = true
            } label: {
                Label("國字練習", systemImage: "pencil.and.outline")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(ExamSubject.chinese.color))
            }

            Button {
                showZhuyin.toggle()
            } label: {
                Label(showZhuyin ? "注音開" : "注音關", systemImage: "textformat.abc")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(showZhuyin ? .white : ExamTheme.navy)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(showZhuyin ? ExamTheme.navy : Color.white))
                    .overlay(Capsule().stroke(ExamTheme.navy.opacity(0.25), lineWidth: 1))
            }

            Button {
                if completedItemCount == 0 && !isGraded {
                    generateFreshPaper()
                } else {
                    showNewPaperConfirm = true
                }
            } label: {
                Label("換新考卷", systemImage: "shuffle")
                    .font(.system(size: 14, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 9)
                    .background(Capsule().fill(ExamSubject.math.color))
            }

            Button {
                showReport = true
            } label: {
                HStack(spacing: 6) {
                    Text(isGraded ? "🏆 \(totalScore)" : "📋 紀錄")
                        .monospacedDigit()
                    if isGraded {
                        Text("成績單")
                    }
                }
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(ExamTheme.gold)
                .padding(.horizontal, 14)
                .padding(.vertical, 9)
                .background(Capsule().fill(ExamTheme.goldLight))
                .overlay(Capsule().stroke(ExamTheme.gold.opacity(0.4), lineWidth: 1.5))
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Section Status / Quick-Jump Strip (NOT tabs — all sections stay visible)

    private func sectionStatusStrip(proxy: ScrollViewProxy) -> some View {
        HStack(spacing: 10) {
            ForEach(ExamSubject.allCases) { subj in
                let badgeText = isGraded ? "\(score(for: subj))/100" : progressText(for: subj)
                Button {
                    withAnimation { proxy.scrollTo(subj.rawValue, anchor: .top) }
                } label: {
                    HStack(spacing: 6) {
                        Text(subj.icon).font(.system(size: 17))
                        Text(subj.title)
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                        Spacer(minLength: 4)
                        Text(badgeText)
                            .font(.system(size: 12.5, weight: .black, design: .rounded))
                            .monospacedDigit()
                            .foregroundStyle(isGraded ? subj.color : ExamTheme.navy)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(subj.softBackground))
                    }
                    .foregroundStyle(ExamTheme.ink)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 9)
                    .frame(maxWidth: .infinity)
                    .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color.white))
                    .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(subj.color.opacity(0.35), lineWidth: 1.2))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
    }

    private func progressText(for subject: ExamSubject) -> String {
        if subject == .chinese {
            let hwDone = paper.handwritingItems.filter { !(hwStrokes[$0.id] ?? []).isEmpty }.count
            let mcQs = paper.chineseQuestions + paper.readingStory.questions
            let mcDone = mcQs.filter { mcAnswers[$0.id] != nil }.count
            return "\(hwDone + mcDone)/\(paper.handwritingItems.count + mcQs.count)"
        }
        let qs = paper.questions(for: subject)
        let done = qs.filter { mcAnswers[$0.id] != nil }.count
        return "\(done)/\(qs.count)"
    }

    // MARK: - Section Headers & Content

    private func subjectBanner(_ subject: ExamSubject, subtitle: String) -> some View {
        HStack(spacing: 12) {
            Text(subject.icon)
                .font(.system(size: 28))
            VStack(alignment: .leading, spacing: 2) {
                Text("\(subject.title)考卷")
                    .font(.system(size: 22, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 13, weight: .semibold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.9))
            }
            Spacer()
            Text(isGraded ? "得分 \(score(for: subject)) / 100" : "滿分 100 分")
                .font(.system(size: 15, weight: .black, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Capsule().fill(Color.white.opacity(0.24)))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(subject.color)
                .shadow(color: subject.color.opacity(0.25), radius: 8, x: 0, y: 4)
        )
    }

    private var chineseMCSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                RubyTextView(
                    annotated: "📝 第(ㄉㄧˋ)二(ㄦˋ)關(ㄍㄨㄢ)：國(ㄍㄨㄛˊ)字(ㄗˋ)與(ㄩˇ)注(ㄓㄨˋ)音(ㄧㄣ)選(ㄒㄩㄢˇ)擇(ㄗㄜˊ)題(ㄊㄧˊ)",
                    fontSize: 20,
                    color: ExamTheme.navy,
                    showZhuyin: showZhuyin
                )
                Spacer()
                Text("佔國語 35 分")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(ExamSubject.chinese.color)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Capsule().fill(ExamSubject.chinese.softBackground))
            }

            ForEach(Array(paper.chineseQuestions.enumerated()), id: \.element.id) { i, q in
                QuestionCardView(
                    number: i + 1,
                    question: q,
                    chosenIndex: mcAnswers[q.id],
                    isGraded: isGraded,
                    showZhuyin: showZhuyin,
                    pencilOnly: pencilOnly
                ) { choice in
                    mcAnswers[q.id] = choice
                }
            }
        }
        .padding(20)
        .examCard()
    }

    private var readingSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                RubyTextView(
                    annotated: "📖 第(ㄉㄧˋ)三(ㄙㄢ)關(ㄍㄨㄢ)：" + paper.readingStory.titleRuby,
                    fontSize: 20,
                    color: ExamTheme.navy,
                    showZhuyin: showZhuyin
                )
                Spacer()
                Button {
                    speech.speakRuby(paper.readingStory.passageRuby, rate: 0.40)
                } label: {
                    Label("朗讀故事", systemImage: "speaker.wave.2.fill")
                        .font(.system(size: 14, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(Capsule().fill(ExamSubject.chinese.color))
                }
            }

            RubyTextView(
                annotated: paper.readingStory.passageRuby,
                fontSize: 19,
                color: ExamTheme.ink,
                lineSpacing: 10,
                showZhuyin: showZhuyin
            )
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(ExamTheme.goldLight))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(ExamTheme.gold.opacity(0.35), lineWidth: 1.5))

            ForEach(Array(paper.readingStory.questions.enumerated()), id: \.element.id) { i, q in
                QuestionCardView(
                    number: i + 1,
                    question: q,
                    chosenIndex: mcAnswers[q.id],
                    isGraded: isGraded,
                    showZhuyin: showZhuyin,
                    pencilOnly: pencilOnly
                ) { choice in
                    mcAnswers[q.id] = choice
                }
            }
        }
        .padding(20)
        .examCard()
    }

    private func mcSubjectSection(for subject: ExamSubject) -> some View {
        let qs = paper.questions(for: subject)
        return VStack(alignment: .leading, spacing: 14) {
            ForEach(Array(qs.enumerated()), id: \.element.id) { i, q in
                QuestionCardView(
                    number: i + 1,
                    question: q,
                    chosenIndex: mcAnswers[q.id],
                    isGraded: isGraded,
                    showZhuyin: showZhuyin,
                    pencilOnly: pencilOnly
                ) { choice in
                    mcAnswers[q.id] = choice
                }
            }
        }
        .padding(20)
        .examCard()
    }

    // MARK: - Bottom Grading & Summary Card

    private func bottomGradingSection(proxy: ScrollViewProxy) -> some View {
        VStack(spacing: 18) {
            if !isGraded {
                VStack(spacing: 10) {
                    Text("作答進度：\(completedItemCount) / \(totalItemCount) 題")
                        .font(.system(size: 19, weight: .black, design: .rounded))
                        .foregroundStyle(ExamTheme.navy)
                        .monospacedDigit()

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule().fill(ExamTheme.border.opacity(0.5))
                            Capsule().fill(ExamTheme.okGreen)
                                .frame(width: geo.size.width * CGFloat(completedItemCount) / CGFloat(max(1, totalItemCount)))
                        }
                    }
                    .frame(height: 12)
                    .padding(.horizontal, 40)

                    Text(missingItemCount == 0 ? "太棒了！全部寫完了，按下「批改考卷」看成績吧！" : "還有 \(missingItemCount) 題還沒完成（含手寫字格），也可以直接按批改。")
                        .font(.system(size: 14, weight: .semibold, design: .rounded))
                        .foregroundStyle(ExamTheme.muted)
                }

                Button {
                    if missingItemCount > 0 {
                        showIncompleteConfirm = true
                    } else {
                        performGrade()
                    }
                } label: {
                    Label("批改考卷", systemImage: "checkmark.seal.fill")
                        .font(.system(size: 24, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: 420)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .fill(ExamTheme.navy)
                                .shadow(color: ExamTheme.navy.opacity(0.3), radius: 10, x: 0, y: 5)
                        )
                }
            } else {
                // Graded summary right at the bottom of the paper
                VStack(spacing: 16) {
                    Text(totalScore >= 360 ? "🎉 太厲害了！期末考大滿貫！" : (totalScore >= 280 ? "👍 表現很棒！往上滑看看解析更進步！" : "💪 繼續加油！看看解析再寫一次吧！"))
                        .font(.system(size: 22, weight: .black, design: .rounded))
                        .foregroundStyle(ExamTheme.navy)

                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text("\(totalScore)")
                            .font(.system(size: 56, weight: .black, design: .rounded))
                            .foregroundStyle(ExamTheme.okGreen)
                            .monospacedDigit()
                        Text("/ 400 分")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundStyle(ExamTheme.muted)
                    }

                    HStack(spacing: 12) {
                        ForEach(ExamSubject.allCases) { subj in
                            Button {
                                withAnimation { proxy.scrollTo(subj.rawValue, anchor: .top) }
                            } label: {
                                VStack(spacing: 4) {
                                    Text(subj.icon).font(.system(size: 22))
                                    Text(subj.title)
                                        .font(.system(size: 14, weight: .bold, design: .rounded))
                                        .foregroundStyle(ExamTheme.ink)
                                    Text("\(score(for: subj)) 分")
                                        .font(.system(size: 18, weight: .black, design: .rounded))
                                        .foregroundStyle(subj.color)
                                        .monospacedDigit()
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(subj.softBackground))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    HStack(spacing: 14) {
                        Button {
                            withAnimation { proxy.scrollTo("TOP", anchor: .top) }
                        } label: {
                            Label("回頂端看批改", systemImage: "arrow.up.circle.fill")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundStyle(ExamTheme.navy)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 13)
                                .background(Capsule().fill(ExamTheme.navy.opacity(0.10)))
                        }

                        Button {
                            retrySamePaper()
                        } label: {
                            Label("重新作答本卷", systemImage: "arrow.counterclockwise")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 13)
                                .background(Capsule().fill(ExamSubject.english.color))
                        }

                        Button {
                            generateFreshPaper()
                        } label: {
                            Label("換新考卷", systemImage: "shuffle")
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 22)
                                .padding(.vertical, 13)
                                .background(Capsule().fill(ExamSubject.math.color))
                        }
                    }
                }
            }
        }
        .padding(26)
        .frame(maxWidth: .infinity)
        .examCard()
    }

    // MARK: - Scoring, Grading & Persistence

    private func performGrade() {
        let padSize = CGSize(width: HandwritingSectionView.padSide, height: HandwritingSectionView.padSide)
        var newHwResults: [String: HandwritingGradeResult] = [:]
        var newWrong: [String: Set<Int>] = [:]
        var newAnn: [String: [StrokeAnnotation]] = [:]
        var newReasons: [String: [String]] = [:]
        for item in paper.handwritingItems {
            let strokes = hwStrokes[item.id] ?? []
            let full = HandwritingGrader.gradeFull(strokes: strokes, canvasSize: padSize, item: item)
            newHwResults[item.id] = full.result
            newWrong[item.id] = full.wrongStrokeIndices
            newAnn[item.id] = full.annotations
            newReasons[item.id] = full.reasons
        }
        hwResults = newHwResults
        hwWrongStrokes = newWrong
        hwAnnotations = newAnn
        hwReasons = newReasons
        isGraded = true
        saveCurrentRecord()
        speech.speakChinese("批改完成！總共得到 \(totalScore) 分，可以往上滑看看每一題的批改和紅圈圈喔！")
    }

    private func score(for subject: ExamSubject) -> Int {
        guard isGraded else { return 0 }
        if subject == .chinese {
            // 3 handwriting = 35 max
            let hwPer = 35.0 / Double(max(1, paper.handwritingItems.count))
            let hwTotal = paper.handwritingItems.reduce(0.0) { sum, item in
                sum + Double(hwResults[item.id]?.score ?? 0) / 100.0 * hwPer
            }
            // 2 Chinese MC = 35 max
            let mcPerQ = 35.0 / Double(max(1, paper.chineseQuestions.count))
            let mcTotal = paper.chineseQuestions.reduce(0.0) { sum, q in
                sum + (mcAnswers[q.id] == q.answerIndex ? mcPerQ : 0.0)
            }
            // 2 Reading Qs = 30 max
            let rdPerQ = 30.0 / Double(max(1, paper.readingStory.questions.count))
            let rdTotal = paper.readingStory.questions.reduce(0.0) { sum, q in
                sum + (mcAnswers[q.id] == q.answerIndex ? rdPerQ : 0.0)
            }
            return Int((hwTotal + mcTotal + rdTotal).rounded())
        }
        let qs = paper.questions(for: subject)
        guard !qs.isEmpty else { return 0 }
        let perQ = 100.0 / Double(qs.count)
        return Int(qs.reduce(0.0) { sum, q in
            sum + (mcAnswers[q.id] == q.answerIndex ? perQ : 0.0)
        }.rounded())
    }

    private func retrySamePaper() {
        mcAnswers = [:]
        hwStrokes = [:]
        hwResults = [:]
        hwWrongStrokes = [:]
        hwAnnotations = [:]
        hwReasons = [:]
        isGraded = false
        speech.stop()
    }

    private func generateFreshPaper() {
        paper = ExamGenerator.generatePaper()
        mcAnswers = [:]
        hwStrokes = [:]
        hwResults = [:]
        hwWrongStrokes = [:]
        hwAnnotations = [:]
        hwReasons = [:]
        isGraded = false
        speech.stop()
    }

    private func saveCurrentRecord() {
        let hwSnapshots = paper.handwritingItems.map { item in
            let res = hwResults[item.id]
            return HandwritingAttemptSnapshot(
                id: item.id,
                char: item.char,
                clue: item.clue,
                isBopomofo: item.isBopomofo,
                score: res?.score ?? 0,
                stars: res?.stars ?? 0
            )
        }

        let qSnapshots = allMCQuestions.map { q in
            let chosenIdx = mcAnswers[q.id]
            let chosenPlain = chosenIdx.flatMap { q.optionsRuby.indices.contains($0) ? RubyParser.plainText(q.optionsRuby[$0]) : nil } ?? "未作答"
            let correctPlain = RubyParser.plainText(q.optionsRuby[q.answerIndex])
            return QuestionAttemptSnapshot(
                id: q.id,
                subject: q.subject,
                promptPlain: RubyParser.plainText(q.promptRuby),
                chosenText: chosenPlain,
                correctText: correctPlain,
                isCorrect: chosenIdx == q.answerIndex,
                explainPlain: RubyParser.plainText(q.explainRuby)
            )
        }

        let rec = ExamHistoryRecord(
            id: UUID().uuidString,
            paperCode: paper.paperCode,
            completedAt: Date(),
            chineseScore: score(for: .chinese),
            mathScore: score(for: .math),
            lifeScore: score(for: .life),
            englishScore: score(for: .english),
            questionSnapshots: qSnapshots,
            handwritingSnapshots: hwSnapshots
        )
        history.insert(rec, at: 0)
        if history.count > 50 { history = Array(history.prefix(50)) }
        if let data = try? JSONEncoder().encode(history) {
            UserDefaults.standard.set(data, forKey: Self.historyKey)
        }
    }

    private static func loadHistory() -> [ExamHistoryRecord] {
        guard let data = UserDefaults.standard.data(forKey: historyKey),
              let decoded = try? JSONDecoder().decode([ExamHistoryRecord].self, from: data) else {
            return []
        }
        return decoded
    }
}
