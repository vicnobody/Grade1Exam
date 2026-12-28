import Foundation

/// The four Grade 1 (小一上 翰林版) exam subjects.
public enum ExamSubject: String, CaseIterable, Codable, Identifiable, Sendable {
    case chinese
    case math
    case life
    case english

    public var id: String { rawValue }

    public var icon: String {
        switch self {
        case .chinese: return "📖"
        case .math: return "🔢"
        case .life: return "🌼"
        case .english: return "🔤"
        }
    }

    public var title: String {
        switch self {
        case .chinese: return "國語"
        case .math: return "數學"
        case .life: return "生活"
        case .english: return "英語"
        }
    }

    public var rubyTitle: String {
        switch self {
        case .chinese: return "國(ㄍㄨㄛˊ)語(ㄩˇ)"
        case .math: return "數(ㄕㄨˋ)學(ㄒㄩㄝˊ)"
        case .life: return "生(ㄕㄥ)活(ㄏㄨㄛˊ)"
        case .english: return "英(ㄧㄥ)語(ㄩˇ)"
        }
    }

    public var hexColor: UInt32 {
        switch self {
        case .chinese: return 0xEF476F
        case .math: return 0xF77F00
        case .life: return 0x10B981
        case .english: return 0x118AB2
        }
    }
}

/// A parsed chunk of text with optional Taiwan Zhuyin annotation.
public struct RubySegment: Identifiable, Hashable, Sendable {
    public let id: Int
    public let base: String
    public let zhuyin: String?

    public var zhuyinSymbols: [String] {
        guard let zhuyin else { return [] }
        return zhuyin
            .filter { $0 != "ˊ" && $0 != "ˇ" && $0 != "ˋ" && $0 != "˙" }
            .map { String($0) }
    }

    public var tone: String {
        guard let zhuyin else { return "" }
        for ch in zhuyin {
            if ch == "ˊ" || ch == "ˇ" || ch == "ˋ" || ch == "˙" {
                return String(ch)
            }
        }
        return ""
    }

    public var isLightTone: Bool { tone == "˙" }
}

/// Parses inline ruby notation such as `"小(ㄒㄧㄠˇ)朋(ㄆㄥˊ)友(ㄧㄡˇ)"` into structured segments,
/// and also exposes plain text for TTS speech synthesis.
public enum RubyParser {
    private static let pattern = try! NSRegularExpression(pattern: "([^\\s()<>])\\(([^()]+)\\)")

    public static func parse(_ annotated: String) -> [RubySegment] {
        var result: [RubySegment] = []
        let ns = annotated as NSString
        let matches = pattern.matches(in: annotated, range: NSRange(location: 0, length: ns.length))
        var cursor = 0
        var nextId = 0

        for match in matches {
            if match.range.location > cursor {
                let plain = ns.substring(with: NSRange(location: cursor, length: match.range.location - cursor))
                for ch in plain {
                    result.append(RubySegment(id: nextId, base: String(ch), zhuyin: nil))
                    nextId += 1
                }
            }
            let base = ns.substring(with: match.range(at: 1))
            let ruby = ns.substring(with: match.range(at: 2))
            result.append(RubySegment(id: nextId, base: base, zhuyin: ruby))
            nextId += 1
            cursor = match.range.location + match.range.length
        }

        if cursor < ns.length {
            let tail = ns.substring(from: cursor)
            for ch in tail {
                result.append(RubySegment(id: nextId, base: String(ch), zhuyin: nil))
                nextId += 1
            }
        }
        return result
    }

    /// Strips `(zhuyin)` annotations so `AVSpeechSynthesizer` reads smoothly.
    public static func plainText(_ annotated: String) -> String {
        let range = NSRange(location: 0, length: (annotated as NSString).length)
        return pattern.stringByReplacingMatches(in: annotated, range: range, withTemplate: "$1")
    }
}

/// Handwriting evaluation prompt for Chinese characters or Bopomofo syllables.
public struct HandwritingItem: Identifiable, Hashable, Codable, Sendable {
    public let id: String
    public let char: String
    public let isBopomofo: Bool
    public let ruby: String
    public let tip: String
    /// Fill-in-the-blank exam clue shown BEFORE grading (e.g. "大（ㄈㄥ）吹" or "（雨）天"), hiding the answer.
    public let clue: String
    /// Full spoken phrase for the TTS read-aloud button (e.g. "大風吹", "雨天").
    public let speakWord: String
    /// Optional lesson grouping key (e.g. "L1"..."L7", "基礎", "注音").
    public let lesson: String

    public init(
        id: String,
        char: String,
        isBopomofo: Bool,
        ruby: String,
        tip: String,
        clue: String = "",
        speakWord: String = "",
        lesson: String = ""
    ) {
        self.id = id
        self.char = char
        self.isBopomofo = isBopomofo
        self.ruby = ruby
        self.tip = tip
        self.clue = clue
        self.speakWord = speakWord
        self.lesson = lesson
    }
}

/// Pixel-based beauty/accuracy grade result matching the web prototype's rubric.
public struct HandwritingGradeResult: Codable, Hashable, Sendable {
    public let score: Int          // 0...100
    public let accuracy: Int       // 0...100 字形準確度
    public let center: Int         // 0...100 置中與大小比例
    public let strokeScore: Int    // 0...100 筆畫結構流暢
    public let stars: Int          // 1...3
    public let feedbackRuby: String

    public init(score: Int, accuracy: Int, center: Int, strokeScore: Int, stars: Int, feedbackRuby: String) {
        self.score = score
        self.accuracy = accuracy
        self.center = center
        self.strokeScore = strokeScore
        self.stars = stars
        self.feedbackRuby = feedbackRuby
    }
}

/// Clock visual cue for Grade 1 analog clock questions.
public struct ClockSpec: Codable, Hashable, Sendable {
    public let hour: Int
    public let minute: Int

    public init(hour: Int, minute: Int) {
        self.hour = hour
        self.minute = minute
    }
}

/// A multiple-choice exam question with optional visual hint, clock, or English TTS cue.
public struct ExamQuestion: Identifiable, Hashable, Codable, Sendable {
    public let id: String
    public let subject: ExamSubject
    public let promptRuby: String
    public let visualText: String?
    public let clock: ClockSpec?
    public let optionsRuby: [String]
    public let answerIndex: Int
    public let explainRuby: String
    /// Optional English phrase spoken when tapping the audio button.
    public let englishSpeakText: String?

    public init(
        id: String,
        subject: ExamSubject,
        promptRuby: String,
        visualText: String? = nil,
        clock: ClockSpec? = nil,
        optionsRuby: [String],
        answerIndex: Int,
        explainRuby: String,
        englishSpeakText: String? = nil
    ) {
        self.id = id
        self.subject = subject
        self.promptRuby = promptRuby
        self.visualText = visualText
        self.clock = clock
        self.optionsRuby = optionsRuby
        self.answerIndex = answerIndex
        self.explainRuby = explainRuby
        self.englishSpeakText = englishSpeakText
    }
}

/// Reading comprehension story + sub-questions.
public struct ReadingStory: Identifiable, Hashable, Codable, Sendable {
    public let id: String
    public let titleRuby: String
    public let passageRuby: String
    public let questions: [ExamQuestion]

    public init(id: String, titleRuby: String, passageRuby: String, questions: [ExamQuestion]) {
        self.id = id
        self.titleRuby = titleRuby
        self.passageRuby = passageRuby
        self.questions = questions
    }
}

/// A complete freshly generated 4-subject exam paper.
public struct ExamPaper: Identifiable, Codable, Sendable {
    public let id: String
    public let paperCode: String
    public let createdAt: Date
    public let handwritingItems: [HandwritingItem]
    public let chineseQuestions: [ExamQuestion]
    public let readingStory: ReadingStory
    public let mathQuestions: [ExamQuestion]
    public let lifeQuestions: [ExamQuestion]
    public let englishQuestions: [ExamQuestion]

    public func questions(for subject: ExamSubject) -> [ExamQuestion] {
        switch subject {
        case .chinese: return chineseQuestions
        case .math: return mathQuestions
        case .life: return lifeQuestions
        case .english: return englishQuestions
        }
    }
}

/// Snapshot of one multiple-choice answer in a completed exam attempt.
public struct QuestionAttemptSnapshot: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public let subject: ExamSubject
    public let promptPlain: String
    public let chosenText: String
    public let correctText: String
    public let isCorrect: Bool
    public let explainPlain: String

    public init(
        id: String,
        subject: ExamSubject,
        promptPlain: String,
        chosenText: String,
        correctText: String,
        isCorrect: Bool,
        explainPlain: String
    ) {
        self.id = id
        self.subject = subject
        self.promptPlain = promptPlain
        self.chosenText = chosenText
        self.correctText = correctText
        self.isCorrect = isCorrect
        self.explainPlain = explainPlain
    }
}

/// Snapshot of one handwriting/dictation item in a completed exam attempt.
public struct HandwritingAttemptSnapshot: Identifiable, Codable, Hashable, Sendable {
    public let id: String
    public let char: String
    public let clue: String
    public let isBopomofo: Bool
    public let score: Int
    public let stars: Int

    public init(id: String, char: String, clue: String, isBopomofo: Bool, score: Int, stars: Int) {
        self.id = id
        self.char = char
        self.clue = clue
        self.isBopomofo = isBopomofo
        self.score = score
        self.stars = stars
    }
}

/// Persisted summary + full per-question review of completed exam attempts.
public struct ExamHistoryRecord: Identifiable, Codable, Sendable {
    public let id: String
    public let paperCode: String
    public let completedAt: Date
    public let chineseScore: Int
    public let mathScore: Int
    public let lifeScore: Int
    public let englishScore: Int
    public let questionSnapshots: [QuestionAttemptSnapshot]?
    public let handwritingSnapshots: [HandwritingAttemptSnapshot]?

    public var totalScore: Int {
        chineseScore + mathScore + lifeScore + englishScore
    }

    public init(
        id: String,
        paperCode: String,
        completedAt: Date,
        chineseScore: Int,
        mathScore: Int,
        lifeScore: Int,
        englishScore: Int,
        questionSnapshots: [QuestionAttemptSnapshot]? = nil,
        handwritingSnapshots: [HandwritingAttemptSnapshot]? = nil
    ) {
        self.id = id
        self.paperCode = paperCode
        self.completedAt = completedAt
        self.chineseScore = chineseScore
        self.mathScore = mathScore
        self.lifeScore = lifeScore
        self.englishScore = englishScore
        self.questionSnapshots = questionSnapshots
        self.handwritingSnapshots = handwritingSnapshots
    }
}

/// Tracks practice count and best score per character in the standalone Hanzi practice area.
public struct HanziPracticeStat: Codable, Hashable, Sendable {
    public var practiceCount: Int
    public var bestScore: Int
    public var lastScore: Int
    public var lastPracticedAt: Date

    public init(practiceCount: Int, bestScore: Int, lastScore: Int, lastPracticedAt: Date) {
        self.practiceCount = practiceCount
        self.bestScore = bestScore
        self.lastScore = lastScore
        self.lastPracticedAt = lastPracticedAt
    }
}
