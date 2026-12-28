import SwiftUI

@main
struct Grade1ExamApp: App {
    @StateObject private var speechService = SpeechService()

    var body: some Scene {
        WindowGroup {
            ExamRootView()
                .environmentObject(speechService)
        }
    }
}
