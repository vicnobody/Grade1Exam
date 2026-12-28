import SwiftUI
import Grade1ExamCore

/// Grade report card modal displaying scores across all 4 subjects, summary statistics,
/// and the complete list of saved exam attempts (tap any attempt to inspect every question!).
struct ReportCardView: View {
    @Environment(\.dismiss) private var dismiss
    let paperCode: String
    let isGraded: Bool
    let scores: [ExamSubject: Int]
    let history: [ExamHistoryRecord]
    let onNewPaper: () -> Void

    private static let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "MM/dd HH:mm"
        return f
    }()

    private var totalScore: Int {
        ExamSubject.allCases.reduce(0) { $0 + (scores[$1] ?? 0) }
    }

    private var averageScore: Int {
        guard !history.isEmpty else { return 0 }
        let sum = history.reduce(0) { $0 + $1.totalScore }
        return Int((Double(sum) / Double(history.count)).rounded())
    }

    private var bestScore: Int {
        history.map(\.totalScore).max() ?? 0
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    if isGraded {
                        // Current graded grand total banner
                        VStack(spacing: 8) {
                            Text("🏆 \(paperCode) 本次成績（已自動存檔）")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                                .foregroundStyle(ExamTheme.gold)
                            Text("\(totalScore) / 400")
                                .font(.system(size: 52, weight: .black, design: .rounded))
                                .foregroundStyle(ExamTheme.navy)
                                .monospacedDigit()
                            Text(totalScore >= 360
                                 ? "超級厲害！第一名等級表現！"
                                 : (totalScore >= 280 ? "表現很棒！點下方紀錄可複習錯題！" : "加油！多練錯題很快就會進步！"))
                                .font(.system(size: 15, weight: .semibold, design: .rounded))
                                .foregroundStyle(ExamTheme.muted)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(22)
                        .background(RoundedRectangle(cornerRadius: 22, style: .continuous).fill(ExamTheme.goldLight))
                        .overlay(RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(ExamTheme.gold.opacity(0.35), lineWidth: 1.5))

                        VStack(spacing: 10) {
                            ForEach(ExamSubject.allCases) { subj in
                                let sc = scores[subj] ?? 0
                                HStack(spacing: 14) {
                                    Text(subj.icon).font(.system(size: 26))
                                    Text(subj.title)
                                        .font(.system(size: 18, weight: .bold, design: .rounded))
                                        .foregroundStyle(ExamTheme.ink)
                                        .frame(width: 56, alignment: .leading)
                                    GeometryReader { geo in
                                        ZStack(alignment: .leading) {
                                            Capsule().fill(ExamTheme.border.opacity(0.45))
                                            Capsule().fill(subj.color)
                                                .frame(width: geo.size.width * CGFloat(sc) / 100.0)
                                        }
                                    }
                                    .frame(height: 11)
                                    Text("\(sc) / 100")
                                        .font(.system(size: 16, weight: .black, design: .rounded))
                                        .foregroundStyle(subj.color)
                                        .monospacedDigit()
                                        .frame(width: 78, alignment: .trailing)
                                }
                                .padding(12)
                                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color.white))
                            }
                        }
                    }

                    // Aggregate stats across all saved attempts
                    if !history.isEmpty {
                        HStack(spacing: 12) {
                            statCard(title: "累積作答", value: "\(history.count) 次", color: ExamTheme.navy)
                            statCard(title: "平均總分", value: "\(averageScore) 分", color: ExamSubject.english.color)
                            statCard(title: "最高紀錄", value: "\(bestScore) 分", color: ExamTheme.okGreen)
                        }
                    }

                    // Complete history list (tap to view every question & handwriting score)
                    VStack(alignment: .leading, spacing: 10) {
                        Text("歷次作答紀錄（點選可看逐題詳情）")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundStyle(ExamTheme.navy)

                        if history.isEmpty {
                            Text("目前還沒有作答紀錄，寫完一份考卷並按「批改考卷」就會自動保存喔！")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundStyle(ExamTheme.muted)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(18)
                                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color.white))
                        } else {
                            ForEach(history) { rec in
                                NavigationLink {
                                    AttemptDetailView(record: rec)
                                } label: {
                                    HStack(spacing: 10) {
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(rec.paperCode)
                                                .font(.system(size: 15, weight: .black, design: .rounded))
                                                .foregroundStyle(ExamTheme.ink)
                                            Text(Self.dateFormatter.string(from: rec.completedAt))
                                                .font(.system(size: 12, weight: .medium, design: .rounded))
                                                .foregroundStyle(ExamTheme.muted)
                                        }
                                        Spacer()
                                        Text("國\(rec.chineseScore) 數\(rec.mathScore) 生\(rec.lifeScore) 英\(rec.englishScore)")
                                            .font(.system(size: 13.5, weight: .semibold, design: .rounded))
                                            .foregroundStyle(ExamTheme.muted)
                                            .monospacedDigit()
                                        Text("\(rec.totalScore)分")
                                            .font(.system(size: 16, weight: .black, design: .rounded))
                                            .foregroundStyle(rec.totalScore >= 320 ? ExamTheme.okGreen : ExamTheme.navy)
                                            .monospacedDigit()
                                            .frame(width: 56, alignment: .trailing)
                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 12, weight: .bold))
                                            .foregroundStyle(ExamTheme.border)
                                    }
                                    .padding(13)
                                    .background(RoundedRectangle(cornerRadius: 13, style: .continuous).fill(Color.white))
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }

                    Button {
                        onNewPaper()
                        dismiss()
                    } label: {
                        Label("開始一張全新考卷", systemImage: "shuffle")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(ExamSubject.math.color))
                    }
                }
                .padding(22)
            }
            .background(ExamTheme.background)
            .navigationTitle("成績與作答紀錄")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                        .fontWeight(.bold)
                }
            }
        }
    }

    private func statCard(title: String, value: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.system(size: 12.5, weight: .bold, design: .rounded))
                .foregroundStyle(ExamTheme.muted)
            Text(value)
                .font(.system(size: 20, weight: .black, design: .rounded))
                .foregroundStyle(color)
                .monospacedDigit()
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(Color.white))
    }
}

private struct AttemptDetailView: View {
    let record: ExamHistoryRecord

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("\(record.paperCode) 總分 \(record.totalScore) / 400")
                        .font(.system(size: 20, weight: .black, design: .rounded))
                        .foregroundStyle(ExamTheme.navy)
                    Spacer()
                    Text("國\(record.chineseScore) 數\(record.mathScore) 生\(record.lifeScore) 英\(record.englishScore)")
                        .font(.system(size: 13.5, weight: .bold, design: .rounded))
                        .foregroundStyle(ExamTheme.muted)
                }
                .padding(14)
                .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(ExamTheme.goldLight))

                if let hwList = record.handwritingSnapshots, !hwList.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("✍️ 默寫紀錄")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundStyle(ExamTheme.navy)
                        ForEach(hwList) { hw in
                            HStack {
                                Text(hw.isBopomofo ? "注音" : "國字")
                                    .font(.system(size: 11, weight: .bold, design: .rounded))
                                    .foregroundStyle(hw.isBopomofo ? ExamSubject.english.color : ExamSubject.chinese.color)
                                    .padding(.horizontal, 7)
                                    .padding(.vertical, 3)
                                    .background(Capsule().fill(hw.isBopomofo ? ExamSubject.english.softBackground : ExamSubject.chinese.softBackground))
                                Text("\(hw.clue) → \(hw.char)")
                                    .font(.system(size: 15, weight: .bold))
                                    .foregroundStyle(ExamTheme.ink)
                                Spacer()
                                Text("\(hw.score) 分")
                                    .font(.system(size: 15, weight: .black, design: .rounded))
                                    .foregroundStyle(hw.score >= 60 ? ExamTheme.okGreen : ExamTheme.wrongRed)
                            }
                            .padding(11)
                            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.white))
                        }
                    }
                }

                if let qs = record.questionSnapshots, !qs.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("📝 選擇題逐題明細")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundStyle(ExamTheme.navy)
                        ForEach(qs) { q in
                            VStack(alignment: .leading, spacing: 5) {
                                HStack(alignment: .top, spacing: 8) {
                                    Image(systemName: q.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                                        .foregroundStyle(q.isCorrect ? ExamTheme.okGreen : ExamTheme.wrongRed)
                                    Text("[\(q.subject.title)] \(q.promptPlain)")
                                        .font(.system(size: 14.5, weight: .bold, design: .rounded))
                                        .foregroundStyle(ExamTheme.ink)
                                }
                                Text("作答：\(q.chosenText)　｜　正解：\(q.correctText)")
                                    .font(.system(size: 13.5, weight: .semibold, design: .rounded))
                                    .foregroundStyle(q.isCorrect ? ExamTheme.okGreen : ExamTheme.wrongRed)
                                if !q.isCorrect {
                                    Text("解析：\(q.explainPlain)")
                                        .font(.system(size: 13, weight: .medium, design: .rounded))
                                        .foregroundStyle(ExamTheme.muted)
                                }
                            }
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.white))
                        }
                    }
                } else {
                    Text("這筆舊紀錄僅保存總分，之後的每次批改都會記錄每一題的作答明細！")
                        .font(.system(size: 14))
                        .foregroundStyle(ExamTheme.muted)
                        .padding(14)
                        .background(RoundedRectangle(cornerRadius: 12, style: .continuous).fill(Color.white))
                }
            }
            .padding(20)
        }
        .background(ExamTheme.background)
        .navigationTitle("\(record.paperCode) 詳情")
        .navigationBarTitleDisplayMode(.inline)
    }
}
