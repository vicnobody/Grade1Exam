import SwiftUI
import Grade1ExamCore

/// Displays one multiple-choice question with Taiwan Zhuyin ruby annotations.
/// Before grading, tapping an option only selects it (no right/wrong reveal yet).
/// After grading, right/wrong feedback, badges, and explanations are shown together.
struct QuestionCardView: View {
    let number: Int
    let question: ExamQuestion
    let chosenIndex: Int?
    let isGraded: Bool
    let showZhuyin: Bool
    var pencilOnly: Bool = false
    let onSelect: (Int) -> Void

    @EnvironmentObject private var speech: SpeechService

    private var isAnswered: Bool { chosenIndex != nil }
    private var isCorrect: Bool { chosenIndex == question.answerIndex }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Header row: question number + prompt + status/read-aloud buttons
            HStack(alignment: .top, spacing: 12) {
                Text("\(number)")
                    .font(.system(size: 16, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 30, height: 30)
                    .background(Circle().fill(badgeColor))

                RubyTextView(
                    annotated: question.promptRuby,
                    fontSize: 19,
                    color: ExamTheme.ink,
                    lineSpacing: 6,
                    showZhuyin: showZhuyin
                )
                .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 6) {
                    if isGraded {
                        Text(isAnswered ? (isCorrect ? "答對" : "答錯") : "未作答")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(isCorrect ? ExamTheme.okGreen : (isAnswered ? ExamTheme.wrongRed : ExamTheme.gold))
                            .padding(.horizontal, 9)
                            .padding(.vertical, 5)
                            .background(
                                Capsule().fill(isCorrect ? ExamTheme.okGreenLight : (isAnswered ? ExamTheme.wrongRedLight : ExamTheme.goldLight))
                            )
                    }

                    Button {
                        speech.speakRuby(question.promptRuby)
                    } label: {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(ExamTheme.navy)
                            .frame(width: 38, height: 38)
                            .background(Circle().fill(ExamTheme.navy.opacity(0.10)))
                    }

                    if let en = question.englishSpeakText {
                        Button {
                            speech.speakEnglish(en)
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "headphones")
                                Text("EN")
                            }
                            .font(.system(size: 13, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 11)
                            .frame(height: 38)
                            .background(Capsule().fill(ExamSubject.english.color))
                        }
                    }
                }
            }

            // Optional analog clock or emoji visual hint
            if let clock = question.clock {
                HStack {
                    Spacer()
                    ClockFaceView(clock: clock, size: 176)
                    Spacer()
                }
                .padding(.vertical, 4)
            } else if let visual = question.visualText {
                Text(visual)
                    .font(.system(size: visual.count <= 4 ? 52 : 28))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(ExamTheme.background))
            }

            // 2x2 Options Grid
            LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)], spacing: 12) {
                ForEach(Array(question.optionsRuby.enumerated()), id: \.offset) { idx, opt in
                    optionButton(index: idx, optionRuby: opt)
                }
            }

            // Graded feedback & explanation (hidden until user taps 批改考卷)
            if isGraded {
                HStack(alignment: .center, spacing: 10) {
                    Image(systemName: isCorrect ? "checkmark.circle.fill" : "lightbulb.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(isCorrect ? ExamTheme.okGreen : ExamTheme.gold)
                    RubyTextView(
                        annotated: feedbackPrefix + question.explainRuby,
                        fontSize: 15,
                        color: isCorrect ? ExamTheme.okGreen : ExamTheme.gold,
                        lineSpacing: 4,
                        showZhuyin: showZhuyin
                    )
                    Spacer(minLength: 0)
                }
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(isCorrect ? ExamTheme.okGreenLight : ExamTheme.goldLight)
                )
            }
        }
        .padding(18)
        .background(RoundedRectangle(cornerRadius: 18, style: .continuous).fill(Color.white))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(cardBorderColor, lineWidth: 1.5)
        )
    }

    private var feedbackPrefix: String {
        if isCorrect { return "答(ㄉㄚˊ)對(ㄉㄨㄟˋ)了(˙ㄌㄜ)！" }
        if isAnswered { return "再(ㄗㄞˋ)想(ㄒㄧㄤˇ)想(ㄒㄧㄤˇ)喔(˙ㄛ)！" }
        return "這(ㄓㄜˋ)題(ㄊㄧˊ)還(ㄏㄞˊ)沒(ㄇㄟˊ)選(ㄒㄩㄢˇ)喔(˙ㄛ)！"
    }

    private var badgeColor: Color {
        guard isGraded else { return question.subject.color }
        if isCorrect { return ExamTheme.okGreen }
        return isAnswered ? ExamTheme.wrongRed : ExamTheme.gold
    }

    private var cardBorderColor: Color {
        guard isGraded else {
            return isAnswered ? question.subject.color.opacity(0.45) : ExamTheme.border.opacity(0.8)
        }
        if isCorrect { return ExamTheme.okGreen.opacity(0.45) }
        return isAnswered ? ExamTheme.wrongRed.opacity(0.45) : ExamTheme.gold.opacity(0.55)
    }

    private func optionButton(index: Int, optionRuby: String) -> some View {
        let isRightOption = index == question.answerIndex
        let isChosen = chosenIndex == index

        let bg: Color = {
            if !isGraded {
                return isChosen ? question.subject.softBackground : ExamTheme.background
            }
            if isRightOption { return ExamTheme.okGreenLight }
            if isChosen { return ExamTheme.wrongRedLight }
            return ExamTheme.background.opacity(0.55)
        }()

        let border: Color = {
            if !isGraded {
                return isChosen ? question.subject.color : ExamTheme.border
            }
            if isRightOption { return ExamTheme.okGreen }
            if isChosen { return ExamTheme.wrongRed }
            return ExamTheme.border.opacity(0.4)
        }()

        let textColor: Color = {
            if !isGraded {
                return isChosen ? question.subject.color : ExamTheme.ink
            }
            if isRightOption { return ExamTheme.okGreen }
            if isChosen { return ExamTheme.wrongRed }
            return ExamTheme.ink
        }()

        return Button {
            guard !isGraded else { return }
            onSelect(index)
        } label: {
            HStack(spacing: 8) {
                Text("(\(index + 1))")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(isGraded && isRightOption ? ExamTheme.okGreen : (isChosen && !isGraded ? question.subject.color : ExamTheme.muted))
                let isEmojiOnly = optionRuby.count <= 2 && optionRuby.unicodeScalars.contains(where: { $0.properties.isEmoji && $0.value > 0x2000 })
                if isEmojiOnly {
                    Text(optionRuby)
                        .font(.system(size: 36))
                } else {
                    RubyTextView(
                        annotated: optionRuby,
                        fontSize: 17,
                        color: textColor,
                        lineSpacing: 3,
                        showZhuyin: showZhuyin
                    )
                }
                Spacer(minLength: 0)
                if !isGraded && isChosen {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(question.subject.color)
                } else if isGraded && isRightOption {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(ExamTheme.okGreen)
                } else if isGraded && isChosen && !isRightOption {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(ExamTheme.wrongRed)
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 58, alignment: .leading)
            .background(RoundedRectangle(cornerRadius: 14, style: .continuous).fill(bg))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(border, lineWidth: (isGraded && (isRightOption || isChosen)) || (!isGraded && isChosen) ? 2.5 : 1.2)
            )
        }
        .buttonStyle(.plain)
        .overlay {
            // In Pencil-only mode, block finger/palm taps on options so only Apple Pencil can select!
            if pencilOnly && !isGraded {
                PencilOnlyTapOverlay(isEnabled: true) {
                    onSelect(index)
                }
            }
        }
    }
}
