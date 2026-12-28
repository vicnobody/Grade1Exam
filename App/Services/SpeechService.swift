import Foundation
import AVFoundation
import Grade1ExamCore

/// Bilingual speech helper: uses `Meijia` (`zh-TW`) for Chinese questions and `en-US` for English prompts.
@MainActor
final class SpeechService: ObservableObject {
    private let synthesizer = AVSpeechSynthesizer()
    private let zhVoice: AVSpeechSynthesisVoice?
    private let enVoice: AVSpeechSynthesisVoice?

    init() {
        self.zhVoice = Self.selectBestVoice(prefix: "zh-tw", preferName: "meijia")
        self.enVoice = Self.selectBestVoice(prefix: "en-us", preferName: nil)
    }

    private static func selectBestVoice(prefix: String, preferName: String?) -> AVSpeechSynthesisVoice? {
        let matching = AVSpeechSynthesisVoice.speechVoices().filter {
            $0.language.lowercased().hasPrefix(prefix)
        }
        let nonSiri = matching.filter { !$0.identifier.lowercased().contains("siri") }
        let pool = nonSiri.isEmpty ? matching : nonSiri
        if let preferName {
            let preferred = pool.filter {
                $0.name.lowercased().contains(preferName) || $0.identifier.lowercased().contains(preferName)
            }
            if let best = preferred.sorted(by: { $0.quality.rawValue > $1.quality.rawValue }).first {
                return best
            }
        }
        return pool.sorted(by: { $0.quality.rawValue > $1.quality.rawValue }).first
            ?? AVSpeechSynthesisVoice(language: prefix == "zh-tw" ? "zh-TW" : "en-US")
    }

    func speakRuby(_ annotated: String, rate: Float = 0.43) {
        speakChinese(RubyParser.plainText(annotated), rate: rate)
    }

    func speakChinese(_ text: String, rate: Float = 0.43) {
        stop()
        let u = AVSpeechUtterance(string: text)
        u.voice = zhVoice
        u.rate = rate
        u.pitchMultiplier = 1.02
        synthesizer.speak(u)
    }

    func speakEnglish(_ text: String, rate: Float = 0.42) {
        stop()
        let u = AVSpeechUtterance(string: text)
        u.voice = enVoice
        u.rate = rate
        u.pitchMultiplier = 1.02
        synthesizer.speak(u)
    }

    func stop() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }
}
