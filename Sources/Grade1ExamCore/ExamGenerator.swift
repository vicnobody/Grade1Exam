import Foundation

/// Combinatorial exam paper generator for Grade 1 (翰林版小一上・10 分鐘精選段考版).
/// Keeps the full high-difficulty question banks while sampling a crisp 18-item paper (~10 min) each time.
public enum ExamGenerator {

    public static func generatePaper() -> ExamPaper {
        var rng = SystemRandomNumberGenerator()
        return generatePaper(using: &rng)
    }

    public static func generatePaper<R: RandomNumberGenerator>(using rng: inout R) -> ExamPaper {
        let codeNum = Int.random(in: 1000...9999, using: &rng)
        let paperCode = "卷 #\(codeNum)"

        // 1. Handwriting: 2 tricky Chinese chars + 1 Bopomofo dictation = 3 items (35 pts)
        let hanzi = ExamBank.handwritingPool.filter { !$0.isBopomofo }.shuffled(using: &rng)
        let bopomofo = ExamBank.handwritingPool.filter { $0.isBopomofo }.shuffled(using: &rng)
        let hwItems = Array(hanzi.prefix(2)) + Array(bopomofo.prefix(1))

        // 2. Chinese MC: 2 distinct question types sampled from 6 types (35 pts)
        let chineseQs = Array(generateChineseQuestions(using: &rng).prefix(2))

        // 3. Reading Story: 1 random story with 2 sampled comprehension/inference Qs (30 pts)
        let rawStory = ExamBank.readingStories.randomElement(using: &rng)!
        let shuffledStoryQs = Array(rawStory.questions.shuffled(using: &rng).prefix(2))
            .map { shuffleOptions(of: $0, using: &rng) }
        let story = ReadingStory(
            id: rawStory.id,
            titleRuby: rawStory.titleRuby,
            passageRuby: rawStory.passageRuby,
            questions: shuffledStoryQs
        )

        // 4. Math: 4 distinct parametric trap types sampled from all 8 types (100 pts)
        let mathQs = Array(generateMathQuestions(using: &rng).prefix(4))

        // 5. Life: 3 shuffled high-discrimination questions (100 pts)
        let lifeQs = Array(ExamBank.lifeQuestions.shuffled(using: &rng).prefix(3))
            .map { shuffleOptions(of: $0, using: &rng) }

        // 6. English: 1 listening question (no spoiler) + 3 distinct skill types (100 pts)
        let allEnglish = generateEnglishQuestions(using: &rng)
        let listeningPool = allEnglish.filter { $0.englishSpeakText != nil }.shuffled(using: &rng)
        let nonListeningPool = allEnglish.filter { $0.englishSpeakText == nil }.shuffled(using: &rng)
        let englishQs = (Array(listeningPool.prefix(1)) + Array(nonListeningPool.prefix(3))).shuffled(using: &rng)

        return ExamPaper(
            id: UUID().uuidString,
            paperCode: paperCode,
            createdAt: Date(),
            handwritingItems: hwItems,
            chineseQuestions: chineseQs,
            readingStory: story,
            mathQuestions: mathQs,
            lifeQuestions: lifeQs,
            englishQuestions: englishQs
        )
    }

    // MARK: - Chinese Combinatorial Questions (8 Qs)

    private static func generateChineseQuestions<R: RandomNumberGenerator>(using rng: inout R) -> [ExamQuestion] {
        var list: [ExamQuestion] = []

        // 1. One Tone question (NO Zhuyin on target word/char so tone mark doesn't spoil!)
        let toneOpts = ["一(ㄧ)聲(ㄕㄥ) ˉ", "二(ㄦˋ)聲(ㄕㄥ) ˊ", "三(ㄙㄢ)聲(ㄕㄥ) ˇ", "四(ㄙˋ)聲(ㄕㄥ) ˋ"]
        let toneLabels = ["一(ㄧ)聲(ㄕㄥ)", "二(ㄦˋ)聲(ㄕㄥ)", "三(ㄙㄢ)聲(ㄕㄥ)", "四(ㄙˋ)聲(ㄕㄥ)"]
        if let toneItem = ExamBank.toneItems.randomElement(using: &rng) {
            let plainWord = RubyParser.plainText(toneItem.wordRuby)
            let plainTarget = RubyParser.plainText(toneItem.targetCharRuby)
            list.append(ExamQuestion(
                id: "c_tone_\(UUID().uuidString.prefix(6))",
                subject: .chinese,
                promptRuby: "「\(plainWord)」的(˙ㄉㄜ)「\(plainTarget)」是(ㄕˋ)幾(ㄐㄧˇ)聲(ㄕㄥ)？",
                optionsRuby: toneOpts,
                answerIndex: toneItem.toneIndex,
                explainRuby: "「\(toneItem.targetCharRuby)」讀(ㄉㄨˊ)作(ㄗㄨㄛˋ) \(toneItem.zhuyin)，是(ㄕˋ)\(toneLabels[toneItem.toneIndex])喔(˙ㄛ)！"
            ))
        }

        // 2. One confusable Zhuyin pronunciation question
        let zy = ExamBank.zhuyinQuizItems.randomElement(using: &rng)!
        let zyQ = ExamQuestion(
            id: "c_zy_\(UUID().uuidString.prefix(6))",
            subject: .chinese,
            promptRuby: "「\(zy.plainWord)」的(˙ㄉㄜ)「\(zy.plainTarget)」正(ㄓㄥˋ)確(ㄑㄩㄝˋ)注(ㄓㄨˋ)音(ㄧㄣ)是(ㄕˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)？",
            optionsRuby: zy.options,
            answerIndex: zy.answerIndex,
            explainRuby: zy.explainRuby
        )
        list.append(shuffleOptions(of: zyQ, using: &rng))

        // 3. One Homophone fill-in-the-blank question (PLAIN options so kids actually recognize the hanzi!)
        if let item = ExamBank.fillBlankItems.randomElement(using: &rng) {
            let q = ExamQuestion(
                id: "c_blank_\(UUID().uuidString.prefix(6))",
                subject: .chinese,
                promptRuby: "\(item.sentenceRuby)空(ㄎㄨㄥˋ)格(ㄍㄜˊ)應(ㄧㄥ)該(ㄍㄞ)填(ㄊㄧㄢˊ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)字(ㄗˋ)？",
                optionsRuby: item.optionsPlain,
                answerIndex: item.answerIndex,
                explainRuby: item.explainRuby
            )
            list.append(shuffleOptions(of: q, using: &rng))
        }

        // 6. Measure-word pairing question
        let pairs = ExamBank.measurePairs.shuffled(using: &rng)
        let target = pairs[0]
        let correctText = "一(ㄧ)\(target.correctUnitRuby)\(target.nounRuby)"
        let wrongTexts = (1...3).map { idx -> String in
            let p = pairs[idx]
            let badUnit = p.wrongUnitsRuby.randomElement(using: &rng)!
            return "一(ㄧ)\(badUnit)\(p.nounRuby)"
        }
        let measureQ = ExamQuestion(
            id: "c_measure_\(UUID().uuidString.prefix(6))",
            subject: .chinese,
            promptRuby: "下(ㄒㄧㄚˋ)面(ㄇㄧㄢˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)量(ㄌㄧㄤˋ)詞(ㄘˊ)用(ㄩㄥˋ)得(˙ㄉㄜ)最(ㄗㄨㄟˋ)正(ㄓㄥˋ)確(ㄑㄩㄝˋ)？",
            optionsRuby: [correctText] + wrongTexts,
            answerIndex: 0,
            explainRuby: "正(ㄓㄥˋ)確(ㄑㄩㄝˋ)的(˙ㄉㄜ)說(ㄕㄨㄛ)法(ㄈㄚˇ)是(ㄕˋ)「\(correctText)」喔(˙ㄛ)！"
        )
        list.append(shuffleOptions(of: measureQ, using: &rng))

        // 7. Opposite word question
        let opp = ExamBank.oppositeItems.randomElement(using: &rng)!
        let oppQ = ExamQuestion(
            id: "c_opp_\(UUID().uuidString.prefix(6))",
            subject: .chinese,
            promptRuby: "「\(opp.wordRuby)」的(˙ㄉㄜ)相(ㄒㄧㄤ)反(ㄈㄢˇ)詞(ㄘˊ)是(ㄕˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)？",
            optionsRuby: [opp.answerRuby] + opp.wrongsRuby,
            answerIndex: 0,
            explainRuby: "「\(opp.wordRuby)」的(˙ㄉㄜ)相(ㄒㄧㄤ)反(ㄈㄢˇ)詞(ㄘˊ)是(ㄕˋ)「\(opp.answerRuby)」喔(˙ㄛ)！"
        )
        list.append(shuffleOptions(of: oppQ, using: &rng))

        // 8. Radical or stroke-count question
        let rad = ExamBank.radicalStrokeItems.randomElement(using: &rng)!
        let radQ = ExamQuestion(
            id: "c_rad_\(UUID().uuidString.prefix(6))",
            subject: .chinese,
            promptRuby: rad.promptRuby,
            optionsRuby: rad.optionsRuby,
            answerIndex: rad.answerIndex,
            explainRuby: rad.explainRuby
        )
        list.append(shuffleOptions(of: radQ, using: &rng))

        return list.shuffled(using: &rng)
    }

    // MARK: - Math Parametric Combinatorial Questions (8 Qs — Grade 1 Exam Traps!)

    private static func generateMathQuestions<R: RandomNumberGenerator>(using rng: inout R) -> [ExamQuestion] {
        var qs: [ExamQuestion] = []
        let names = ["小(ㄒㄧㄠˇ)明(ㄇㄧㄥˊ)", "小(ㄒㄧㄠˇ)美(ㄇㄟˇ)", "小(ㄒㄧㄠˇ)樂(ㄌㄜˋ)", "阿(ㄚ)寶(ㄅㄠˇ)"]

        // 1. Queue ordinal trap (either "between two positions" OR "front + back + self")
        let useBetween = Bool.random(using: &rng)
        if useBetween {
            let p1 = Int.random(in: 2...5, using: &rng)
            let gap = Int.random(in: 2...5, using: &rng)
            let p2 = p1 + gap + 1
            let opts = makeNumericOptions(answer: gap, candidates: [p2 - p1, gap + 2, max(1, gap - 1)], suffix: " 個(˙ㄍㄜ)人(ㄖㄣˊ)", using: &rng)
            qs.append(ExamQuestion(
                id: "m_queue_\(UUID().uuidString.prefix(6))",
                subject: .math,
                promptRuby: "小(ㄒㄧㄠˇ)朋(ㄆㄥˊ)友(ㄧㄡˇ)排(ㄆㄞˊ)隊(ㄉㄨㄟˋ)，小(ㄒㄧㄠˇ)美(ㄇㄟˇ)排(ㄆㄞˊ)第(ㄉㄧˋ) \(p1) 個(˙ㄍㄜ)，小(ㄒㄧㄠˇ)樂(ㄌㄜˋ)排(ㄆㄞˊ)第(ㄉㄧˋ) \(p2) 個(˙ㄍㄜ)，他(ㄊㄚ)們(˙ㄇㄣ)「中(ㄓㄨㄥ)間(ㄐㄧㄢ)」有(ㄧㄡˇ)幾(ㄐㄧˇ)個(˙ㄍㄜ)人(ㄖㄣˊ)？",
                optionsRuby: opts.options,
                answerIndex: opts.answerIndex,
                explainRuby: "記(ㄐㄧˋ)得(˙ㄉㄜ)不(ㄅㄨˋ)算(ㄙㄨㄢˋ)小(ㄒㄧㄠˇ)美(ㄇㄟˇ)和(ㄏㄢˋ)小(ㄒㄧㄠˇ)樂(ㄌㄜˋ)！\(p2) − \(p1) − 1 ＝ \(gap) 個(˙ㄍㄜ)人(ㄖㄣˊ)喔(˙ㄛ)！"
            ))
        } else {
            let front = Int.random(in: 2...6, using: &rng)
            let back = Int.random(in: 2...6, using: &rng)
            let ans = front + back + 1
            let name = names.randomElement(using: &rng)!
            let opts = makeNumericOptions(answer: ans, candidates: [front + back, ans + 1, max(1, ans - 2)], suffix: " 個(˙ㄍㄜ)人(ㄖㄣˊ)", using: &rng)
            qs.append(ExamQuestion(
                id: "m_queue_\(UUID().uuidString.prefix(6))",
                subject: .math,
                promptRuby: "\(name)前(ㄑㄧㄢˊ)面(ㄇㄧㄢˋ)有(ㄧㄡˇ) \(front) 個(˙ㄍㄜ)人(ㄖㄣˊ)，後(ㄏㄡˋ)面(ㄇㄧㄢˋ)有(ㄧㄡˇ) \(back) 個(˙ㄍㄜ)人(ㄖㄣˊ)，這(ㄓㄜˋ)一(ㄧ)排(ㄆㄞˊ)「一(ㄧ)共(ㄍㄨㄥˋ)」有(ㄧㄡˇ)幾(ㄐㄧˇ)個(˙ㄍㄜ)人(ㄖㄣˊ)？",
                optionsRuby: opts.options,
                answerIndex: opts.answerIndex,
                explainRuby: "千(ㄑㄧㄢ)萬(ㄨㄢˋ)別(ㄅㄧㄝˊ)忘(ㄨㄤˋ)記(ㄐㄧˋ)算(ㄙㄨㄢˋ)上(ㄕㄤˋ)自(ㄗˋ)己(ㄐㄧˇ)！\(front) ＋ \(back) ＋ 1 ＝ \(ans) 個(˙ㄍㄜ)人(ㄖㄣˊ)！"
            ))
        }

        // 2. Two-step word problem (within 20)
        let start = Int.random(in: 8...14, using: &rng)
        let ate = Int.random(in: 3...6, using: &rng)
        let bought = Int.random(in: 2...6, using: &rng)
        let ans2 = start - ate + bought
        let opts2 = makeNumericOptions(answer: ans2, candidates: [start - ate, ans2 + 2, max(1, ans2 - 1), start + ate - bought], suffix: " 顆(ㄎㄜ)", using: &rng)
        qs.append(ExamQuestion(
            id: "m_2step_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "桌(ㄓㄨㄛ)上(ㄕㄤˋ)有(ㄧㄡˇ) \(start) 顆(ㄎㄜ)糖(ㄊㄤˊ)果(ㄍㄨㄛˇ)，吃(ㄔ)掉(ㄉㄧㄠˋ) \(ate) 顆(ㄎㄜ)後(ㄏㄡˋ)，媽(ㄇㄚ)媽(˙ㄇㄚ)又(ㄧㄡˋ)放(ㄈㄤˋ)了(˙ㄌㄜ) \(bought) 顆(ㄎㄜ)，現(ㄒㄧㄢˋ)在(ㄗㄞˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)顆(ㄎㄜ)？",
            optionsRuby: opts2.options,
            answerIndex: opts2.answerIndex,
            explainRuby: "先(ㄒㄧㄢ)減(ㄐㄧㄢˇ)再(ㄗㄞˋ)加(ㄐㄧㄚ)：\(start) − \(ate) ＝ \(start - ate)，\(start - ate) ＋ \(bought) ＝ \(ans2) 顆(ㄎㄜ)！"
        ))

        // 3. Reverse deduction ("had some, ate X, left Y, how many originally?")
        let revAte = Int.random(in: 4...9, using: &rng)
        let revLeft = Int.random(in: 4...9, using: &rng)
        let revAns = revAte + revLeft
        let opts3 = makeNumericOptions(answer: revAns, candidates: [abs(revAte - revLeft), revAns - 1, revAns + 1, revAns - 2], suffix: " 張(ㄓㄤ)", using: &rng)
        qs.append(ExamQuestion(
            id: "m_rev_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "小(ㄒㄧㄠˇ)華(ㄏㄨㄚˊ)原(ㄩㄢˊ)來(ㄌㄞˊ)有(ㄧㄡˇ)一(ㄧ)些(ㄒㄧㄝ)貼(ㄊㄧㄝ)紙(ㄓˇ)，送(ㄙㄨㄥˋ)人(ㄖㄣˊ) \(revAte) 張(ㄓㄤ)後(ㄏㄡˋ)還(ㄏㄞˊ)剩(ㄕㄥˋ) \(revLeft) 張(ㄓㄤ)，他(ㄊㄚ)「原(ㄩㄢˊ)來(ㄌㄞˊ)」有(ㄧㄡˇ)幾(ㄐㄧˇ)張(ㄓㄤ)？",
            optionsRuby: opts3.options,
            answerIndex: opts3.answerIndex,
            explainRuby: "送(ㄙㄨㄥˋ)出(ㄔㄨ)去(ㄑㄩˋ)的(˙ㄉㄜ)要(ㄧㄠˋ)加(ㄐㄧㄚ)回(ㄏㄨㄟˊ)來(ㄌㄞˊ)！\(revAte) ＋ \(revLeft) ＝ \(revAns) 張(ㄓㄤ)！"
        ))

        // 4. Inverted tens & ones trap! ("ones 個一 和 tens 個十")
        let tens = Int.random(in: 1...3, using: &rng)
        var ones = Int.random(in: 1...9, using: &rng)
        while ones == tens { ones = Int.random(in: 1...9, using: &rng) }
        let placeAns = tens * 10 + ones
        let trapWrong = ones * 10 + tens
        let opts4 = makeNumericOptions(answer: placeAns, candidates: [trapWrong, placeAns + 10, max(1, placeAns - 1), tens + ones], suffix: "", using: &rng)
        qs.append(ExamQuestion(
            id: "m_place_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "\(ones) 個(˙ㄍㄜ)「一(ㄧ)」和(ㄏㄢˋ) \(tens) 個(˙ㄍㄜ)「十(ㄕˊ)」合(ㄏㄜˊ)起(ㄑㄧˇ)來(ㄌㄞˊ)是(ㄕˋ)多(ㄉㄨㄛ)少(ㄕㄠˇ)？",
            optionsRuby: opts4.options,
            answerIndex: opts4.answerIndex,
            explainRuby: "小(ㄒㄧㄠˇ)心(ㄒㄧㄣ)陷(ㄒㄧㄢˋ)阱(ㄐㄧㄥˇ)！十(ㄕˊ)位(ㄨㄟˋ)放(ㄈㄤˋ)在(ㄗㄞˋ)後(ㄏㄡˋ)面(ㄇㄧㄢˋ)，所(ㄙㄨㄛˇ)以(ㄧˇ)是(ㄕˋ) \(tens)×10 ＋ \(ones) ＝ \(placeAns)（不(ㄅㄨˊ)是(ㄕˋ) \(trapWrong) 喔(˙ㄛ)）！"
        ))

        // 5. Analog clock + "1 hour later" / "1 hour earlier"
        let baseH = Int.random(in: 1...11, using: &rng)
        let isHalf = Bool.random(using: &rng)
        let isLater = Bool.random(using: &rng)
        let targetH = isLater ? (baseH == 12 ? 1 : baseH + 1) : (baseH == 1 ? 12 : baseH - 1)
        let suf = isHalf ? "半(ㄅㄢˋ)" : "整(ㄓㄥˇ)"
        let oppSuf = isHalf ? "整(ㄓㄥˇ)" : "半(ㄅㄢˋ)"
        let clockCorrect = "\(targetH) 點(ㄉㄧㄢˇ)\(suf)"
        let clockCandidates = [
            "\(baseH) 點(ㄉㄧㄢˇ)\(suf)",
            "\(targetH) 點(ㄉㄧㄢˇ)\(oppSuf)",
            "\(isLater ? (baseH == 1 ? 12 : baseH - 1) : (baseH == 12 ? 1 : baseH + 1)) 點(ㄉㄧㄢˇ)\(suf)",
            "\(targetH == 12 ? 1 : targetH + 1) 點(ㄉㄧㄢˇ)\(suf)"
        ]
        var clockWrongs: [String] = []
        for c in clockCandidates where c != clockCorrect && !clockWrongs.contains(c) {
            clockWrongs.append(c)
            if clockWrongs.count == 3 { break }
        }
        let clockPrompt = isLater
            ? "看(ㄎㄢˋ)時(ㄕˊ)鐘(ㄓㄨㄥ)，「再(ㄗㄞˋ)過(ㄍㄨㄛˋ) 1 小(ㄒㄧㄠˇ)時(ㄕˊ)」是(ㄕˋ)幾(ㄐㄧˇ)點(ㄉㄧㄢˇ)？"
            : "看(ㄎㄢˋ)時(ㄕˊ)鐘(ㄓㄨㄥ)，「1 小(ㄒㄧㄠˇ)時(ㄕˊ)前(ㄑㄧㄢˊ)」是(ㄕˋ)幾(ㄐㄧˇ)點(ㄉㄧㄢˇ)？"
        let clockQ = ExamQuestion(
            id: "m_clock_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: clockPrompt,
            clock: ClockSpec(hour: baseH, minute: isHalf ? 30 : 0),
            optionsRuby: [clockCorrect] + clockWrongs,
            answerIndex: 0,
            explainRuby: "現(ㄒㄧㄢˋ)在(ㄗㄞˋ)是(ㄕˋ) \(baseH) 點(ㄉㄧㄢˇ)\(suf)，\(isLater ? "往(ㄨㄤˇ)後(ㄏㄡˋ)" : "往(ㄨㄤˇ)前(ㄑㄧㄢˊ)") 1 小(ㄒㄧㄠˇ)時(ㄕˊ)是(ㄕˋ) \(clockCorrect)！"
        )
        qs.append(shuffleOptions(of: clockQ, using: &rng))

        // 6. Number pattern / sequence
        let step = [2, 3, 5].randomElement(using: &rng)!
        let ascending = Bool.random(using: &rng)
        let seqStart = ascending ? Int.random(in: 1...6, using: &rng) : Int.random(in: (step * 4 + 2)...(step * 4 + 8), using: &rng)
        let seq = (0..<5).map { i in ascending ? seqStart + i * step : seqStart - i * step }
        let missIdx = Int.random(in: 1...3, using: &rng)
        let seqAns = seq[missIdx]
        let seqDisplay = seq.enumerated().map { $0.offset == missIdx ? "□" : "\($0.element)" }.joined(separator: "、")
        let opts6 = makeNumericOptions(answer: seqAns, candidates: [seqAns + 1, max(0, seqAns - 1), seqAns + step, max(0, seqAns - step)], suffix: "", using: &rng)
        qs.append(ExamQuestion(
            id: "m_seq_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "找(ㄓㄠˇ)規(ㄍㄨㄟ)律(ㄌㄩˋ)填(ㄊㄧㄢˊ)填(ㄊㄧㄢˊ)看(ㄎㄢˋ)：\(seqDisplay) ， □ 裡(ㄌㄧˇ)應(ㄧㄥ)該(ㄍㄞ)填(ㄊㄧㄢˊ)多(ㄉㄨㄛ)少(ㄕㄠˇ)？",
            optionsRuby: opts6.options,
            answerIndex: opts6.answerIndex,
            explainRuby: "每(ㄇㄟˇ)次(ㄘˋ)\(ascending ? "多(ㄉㄨㄛ)" : "少(ㄕㄠˇ)") \(step)，所(ㄙㄨㄛˇ)以(ㄧˇ) □ 是(ㄕˋ) \(seqAns)！"
        ))

        // 7. Carry-over addition comparison ("which expression is LARGEST?")
        let baseSum = Int.random(in: 11...16, using: &rng)
        let makeExpr = { (sum: Int, rng: inout R) -> String in
            let a = Int.random(in: max(2, sum - 9)...min(9, sum - 2), using: &rng)
            return "\(a) ＋ \(sum - a)"
        }
        let eBig = makeExpr(baseSum + 2, &rng)
        let e1 = makeExpr(baseSum, &rng)
        let e2 = makeExpr(baseSum - 1, &rng)
        let e3 = makeExpr(baseSum - 2, &rng)
        let cmpQ = ExamQuestion(
            id: "m_cmp_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "下(ㄒㄧㄚˋ)面(ㄇㄧㄢˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)算(ㄙㄨㄢˋ)式(ㄕˋ)的(˙ㄉㄜ)答(ㄉㄚˊ)案(ㄢˋ)「最(ㄗㄨㄟˋ)大(ㄉㄚˋ)」？",
            optionsRuby: [eBig, e1, e2, e3],
            answerIndex: 0,
            explainRuby: "「\(eBig)」＝ \(baseSum + 2)，比(ㄅㄧˇ)其(ㄑㄧˊ)他(ㄊㄚ)都(ㄉㄡ)大(ㄉㄚˋ)喔(˙ㄛ)！"
        )
        qs.append(shuffleOptions(of: cmpQ, using: &rng))

        // 8. "More than / less than" combined total
        let bro = Int.random(in: 5...9, using: &rng)
        let diff = Int.random(in: 2...4, using: &rng)
        let sis = bro - diff
        let total = bro + sis
        let opts8 = makeNumericOptions(answer: total, candidates: [sis, bro + diff, total + 1, max(1, total - 2)], suffix: " 顆(ㄎㄜ)", using: &rng)
        qs.append(ExamQuestion(
            id: "m_diff_\(UUID().uuidString.prefix(6))",
            subject: .math,
            promptRuby: "哥(ㄍㄜ)哥(˙ㄍㄜ)有(ㄧㄡˇ) \(bro) 顆(ㄎㄜ)珠(ㄓㄨ)子(˙ㄗ)，妹(ㄇㄟˋ)妹(˙ㄇㄟ)比(ㄅㄧˇ)哥(ㄍㄜ)哥(˙ㄍㄜ)少(ㄕㄠˇ) \(diff) 顆(ㄎㄜ)，兩(ㄌㄧㄤˇ)人(ㄖㄣˊ)「一(ㄧ)共(ㄍㄨㄥˋ)」有(ㄧㄡˇ)幾(ㄐㄧˇ)顆(ㄎㄜ)？",
            optionsRuby: opts8.options,
            answerIndex: opts8.answerIndex,
            explainRuby: "妹(ㄇㄟˋ)妹(˙ㄇㄟ)有(ㄧㄡˇ) \(bro) − \(diff) ＝ \(sis) 顆(ㄎㄜ)，兩(ㄌㄧㄤˇ)人(ㄖㄣˊ)合(ㄏㄜˊ)起(ㄑㄧˇ)來(ㄌㄞˊ)是(ㄕˋ) \(bro) ＋ \(sis) ＝ \(total) 顆(ㄎㄜ)！"
        ))

        return qs.shuffled(using: &rng)
    }

    // MARK: - English Combinatorial Questions (8 Qs — NO spoiler EN buttons!)

    private static func generateEnglishQuestions<R: RandomNumberGenerator>(using rng: inout R) -> [ExamQuestion] {
        var qs: [ExamQuestion] = []
        let vocabShuffled = ExamBank.englishVocab.shuffled(using: &rng)

        // 1. LISTENING #1 (listen only — no image/Chinese hint! Choose the matching word)
        let listen1 = vocabShuffled[0]
        let l1Distractors = vocabShuffled.filter { $0.word != listen1.word }.shuffled(using: &rng).prefix(3).map(\.word)
        let l1Q = ExamQuestion(
            id: "e_listen1_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "🎧 聽(ㄊㄧㄥ)力(ㄌㄧˋ)題(ㄊㄧˊ)：點(ㄉㄧㄢˇ)右(ㄧㄡˋ)邊(ㄅㄧㄢ) EN 聽(ㄊㄧㄥ)發(ㄈㄚ)音(ㄧㄣ)，選(ㄒㄩㄢˇ)出(ㄔㄨ)你(ㄋㄧˇ)聽(ㄊㄧㄥ)到(ㄉㄠˋ)的(˙ㄉㄜ)單(ㄉㄢ)字(ㄗˋ)！",
            optionsRuby: [listen1.word] + l1Distractors,
            answerIndex: 0,
            explainRuby: "剛(ㄍㄤ)剛(ㄍㄤ)唸(ㄋㄧㄢˋ)的(˙ㄉㄜ)是(ㄕˋ)「\(listen1.word)」（\(listen1.zhHintRuby)）！",
            englishSpeakText: listen1.word
        )
        qs.append(shuffleOptions(of: l1Q, using: &rng))

        // 2. LISTENING #2 (listen to English phrase/number -> choose matching picture emoji!)
        let listen2 = vocabShuffled[1]
        let l2Distractors = vocabShuffled.filter { $0.word != listen2.word }.shuffled(using: &rng).prefix(3).map(\.emoji)
        let l2Q = ExamQuestion(
            id: "e_listen2_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "🎧 聽(ㄊㄧㄥ)力(ㄌㄧˋ)題(ㄊㄧˊ)：點(ㄉㄧㄢˇ) EN 聽(ㄊㄧㄥ)英(ㄧㄥ)文(ㄨㄣˊ)，選(ㄒㄩㄢˇ)出(ㄔㄨ)對(ㄉㄨㄟˋ)應(ㄧㄥˋ)的(˙ㄉㄜ)圖(ㄊㄨˊ)片(ㄆㄧㄢˋ)！",
            optionsRuby: [listen2.emoji] + l2Distractors,
            answerIndex: 0,
            explainRuby: "剛(ㄍㄤ)剛(ㄍㄤ)唸(ㄋㄧㄢˋ)的(˙ㄉㄜ)是(ㄕˋ)「\(listen2.word)」＝ \(listen2.emoji)（\(listen2.zhHintRuby)）！",
            englishSpeakText: listen2.word
        )
        qs.append(shuffleOptions(of: l2Q, using: &rng))

        // 3. Phonics initial sound matching (NO EN spoiler!)
        let phTarget = vocabShuffled[2]
        let sameStartPool = ExamBank.englishVocab.filter { $0.phonicsStart == phTarget.phonicsStart && $0.word != phTarget.word }
        if let phAnswer = sameStartPool.randomElement(using: &rng) {
            let phWrongs = ExamBank.englishVocab
                .filter { $0.phonicsStart != phTarget.phonicsStart }
                .shuffled(using: &rng)
                .prefix(3)
                .map(\.word)
            let phQ = ExamQuestion(
                id: "e_phonics_\(UUID().uuidString.prefix(6))",
                subject: .english,
                promptRuby: "自(ㄗˋ)然(ㄖㄢˊ)發(ㄈㄚ)音(ㄧㄣ)：哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)單(ㄉㄢ)字(ㄗˋ)和(ㄏㄢˋ)「\(phTarget.word)」開(ㄎㄞ)頭(ㄊㄡˊ)字(ㄗˋ)母(ㄇㄨˇ)相(ㄒㄧㄤ)同(ㄊㄨㄥˊ)？",
                optionsRuby: [phAnswer.word] + phWrongs,
                answerIndex: 0,
                explainRuby: "「\(phTarget.word)」和(ㄏㄢˋ)「\(phAnswer.word)」都(ㄉㄡ)是(ㄕˋ)「\(phTarget.phonicsStart)」開(ㄎㄞ)頭(ㄊㄡˊ)喔(˙ㄛ)！"
            )
            qs.append(shuffleOptions(of: phQ, using: &rng))
        } else {
            // Fallback: emoji vocab without Chinese hint
            let vq = ExamQuestion(
                id: "e_vocab_fb_\(UUID().uuidString.prefix(6))",
                subject: .english,
                promptRuby: "看(ㄎㄢˋ)圖(ㄊㄨˊ)片(ㄆㄧㄢˋ)選(ㄒㄩㄢˇ)出(ㄔㄨ)正(ㄓㄥˋ)確(ㄑㄩㄝˋ)的(˙ㄉㄜ)英(ㄧㄥ)文(ㄨㄣˊ)單(ㄉㄢ)字(ㄗˋ)：",
                visualText: phTarget.emoji,
                optionsRuby: [phTarget.word] + vocabShuffled.filter { $0.word != phTarget.word }.prefix(3).map(\.word),
                answerIndex: 0,
                explainRuby: "\(phTarget.emoji) 的(˙ㄉㄜ)英(ㄧㄥ)文(ㄨㄣˊ)是(ㄕˋ)「\(phTarget.word)」！"
            )
            qs.append(shuffleOptions(of: vq, using: &rng))
        }

        // 4. Spelling fill-in-the-blank (NO EN spoiler!)
        let sp = ExamBank.spellingItems.randomElement(using: &rng)!
        let spQ = ExamQuestion(
            id: "e_spell_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "拼(ㄆㄧㄣ)字(ㄗˋ)填(ㄊㄧㄢˊ)空(ㄎㄨㄥˋ)：看(ㄎㄢˋ)圖(ㄊㄨˊ)選(ㄒㄩㄢˇ)出(ㄔㄨ)缺(ㄑㄩㄝ)少(ㄕㄠˇ)的(˙ㄉㄜ)字(ㄗˋ)母(ㄇㄨˇ)「\(sp.masked)」",
            visualText: sp.emoji,
            optionsRuby: [sp.answer] + sp.wrongs,
            answerIndex: 0,
            explainRuby: "完(ㄨㄢˊ)整(ㄓㄥˇ)拼(ㄆㄧㄣ)字(ㄗˋ)是(ㄕˋ)「\(sp.fullWord)」，缺(ㄑㄩㄝ)少(ㄕㄠˇ)「\(sp.answer)」！"
        )
        qs.append(shuffleOptions(of: spQ, using: &rng))

        // 5. Image vocab WITHOUT Chinese text hint or EN spoiler!
        let vTarget = vocabShuffled[3]
        let vDistractors = vocabShuffled.filter { $0.word != vTarget.word }.shuffled(using: &rng).prefix(3).map(\.word)
        let vq = ExamQuestion(
            id: "e_vocab_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "看(ㄎㄢˋ)圖(ㄊㄨˊ)片(ㄆㄧㄢˋ)選(ㄒㄩㄢˇ)出(ㄔㄨ)正(ㄓㄥˋ)確(ㄑㄩㄝˋ)的(˙ㄉㄜ)英(ㄧㄥ)文(ㄨㄣˊ)單(ㄉㄢ)字(ㄗˋ)：",
            visualText: vTarget.emoji,
            optionsRuby: [vTarget.word] + vDistractors,
            answerIndex: 0,
            explainRuby: "\(vTarget.emoji)（\(vTarget.zhHintRuby)）的(˙ㄉㄜ)英(ㄧㄥ)文(ㄨㄣˊ)是(ㄕˋ)「\(vTarget.word)」！"
        )
        qs.append(shuffleOptions(of: vq, using: &rng))

        // 6. English number math (11...20)
        let a = Int.random(in: 5...10, using: &rng)
        let b = Int.random(in: 4...10, using: &rng)
        let sum = min(20, a + b)
        let realB = sum - a
        let numAnswer = ExamBank.numberWords[sum]
        let wrongNums = (10...20).filter { $0 != sum }.shuffled(using: &rng).prefix(3).map { ExamBank.numberWords[$0] }
        let nq = ExamQuestion(
            id: "e_num_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "算(ㄙㄨㄢˋ)一(ㄧ)算(ㄙㄨㄢˋ)：\(ExamBank.numberWords[a]) ＋ \(ExamBank.numberWords[realB]) ＝ ?",
            optionsRuby: [numAnswer] + wrongNums,
            answerIndex: 0,
            explainRuby: "\(a) ＋ \(realB) ＝ \(sum)，英(ㄧㄥ)文(ㄨㄣˊ)是(ㄕˋ)「\(numAnswer)」！"
        )
        qs.append(shuffleOptions(of: nq, using: &rng))

        // 7. Practical dialog / classroom command (NO EN spoiler!)
        let g = ExamBank.greetings.randomElement(using: &rng)!
        let gq = ExamQuestion(
            id: "e_dialog_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: g.promptRuby,
            optionsRuby: [g.correct] + g.wrongs,
            answerIndex: 0,
            explainRuby: g.explainRuby
        )
        qs.append(shuffleOptions(of: gq, using: &rng))

        // 8. Confusable uppercase <-> lowercase matching (pure visual, NO EN spoiler!)
        let group = ExamBank.confusableLetterGroups.randomElement(using: &rng)!
        let targetLower = group.randomElement(using: &rng)!
        let targetUpper = String(targetLower).uppercased()
        let letterQ = ExamQuestion(
            id: "e_letter_\(UUID().uuidString.prefix(6))",
            subject: .english,
            promptRuby: "大(ㄉㄚˋ)寫(ㄒㄧㄝˇ)字(ㄗˋ)母(ㄇㄨˇ)「\(targetUpper)」對(ㄉㄨㄟˋ)應(ㄧㄥˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)小(ㄒㄧㄠˇ)寫(ㄒㄧㄝˇ)字(ㄗˋ)母(ㄇㄨˇ)？",
            optionsRuby: group.map { String($0) },
            answerIndex: group.firstIndex(of: targetLower)!,
            explainRuby: "「\(targetUpper)」的(˙ㄉㄜ)小(ㄒㄧㄠˇ)寫(ㄒㄧㄝˇ)是(ㄕˋ)「\(targetLower)」喔(˙ㄛ)！"
        )
        qs.append(shuffleOptions(of: letterQ, using: &rng))

        return qs.shuffled(using: &rng)
    }

    // MARK: - Helpers

    private static func shuffleOptions<R: RandomNumberGenerator>(of question: ExamQuestion, using rng: inout R) -> ExamQuestion {
        let indexed = question.optionsRuby.enumerated().map { ($0.offset == question.answerIndex, $0.element) }.shuffled(using: &rng)
        let newAnswer = indexed.firstIndex(where: { $0.0 }) ?? 0
        return ExamQuestion(
            id: question.id,
            subject: question.subject,
            promptRuby: question.promptRuby,
            visualText: question.visualText,
            clock: question.clock,
            optionsRuby: indexed.map(\.1),
            answerIndex: newAnswer,
            explainRuby: question.explainRuby,
            englishSpeakText: question.englishSpeakText
        )
    }

    private static func makeNumericOptions<R: RandomNumberGenerator>(
        answer: Int,
        candidates: [Int],
        suffix: String,
        using rng: inout R
    ) -> (options: [String], answerIndex: Int) {
        var wrongs: [Int] = []
        for c in candidates.shuffled(using: &rng) where c != answer && c >= 0 && !wrongs.contains(c) {
            wrongs.append(c)
            if wrongs.count == 3 { break }
        }
        var fallback = max(1, answer - 3)
        while wrongs.count < 3 {
            if fallback != answer && !wrongs.contains(fallback) {
                wrongs.append(fallback)
            }
            fallback += 1
        }
        let tagged = ([(true, answer)] + wrongs.map { (false, $0) }).shuffled(using: &rng)
        return (
            tagged.map { "\($0.1)\(suffix)" },
            tagged.firstIndex(where: { $0.0 }) ?? 0
        )
    }
}
