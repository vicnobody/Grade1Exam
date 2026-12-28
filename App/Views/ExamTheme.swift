import SwiftUI
import Grade1ExamCore

enum ExamTheme {
    static let background = Color(red: 0.965, green: 0.973, blue: 0.988) // crisp sky-paper
    static let cardBackground = Color.white
    static let navy = Color(red: 0.059, green: 0.298, blue: 0.506)       // #0F4C81
    static let ink = Color(red: 0.118, green: 0.161, blue: 0.231)        // #1E293B
    static let muted = Color(red: 0.392, green: 0.455, blue: 0.545)      // #64748B
    static let border = Color(red: 0.800, green: 0.835, blue: 0.882)     // #CBD5E1
    static let gold = Color(red: 0.851, green: 0.467, blue: 0.024)       // #D97706
    static let goldLight = Color(red: 1.000, green: 0.984, blue: 0.922)  // #FFFBEB
    static let okGreen = Color(red: 0.020, green: 0.588, blue: 0.412)    // #059669
    static let okGreenLight = Color(red: 0.925, green: 0.992, blue: 0.961)
    static let wrongRed = Color(red: 0.863, green: 0.149, blue: 0.149)
    static let wrongRedLight = Color(red: 0.996, green: 0.949, blue: 0.949)
}

extension ExamSubject {
    var color: Color {
        Color(
            red: Double((hexColor >> 16) & 0xFF) / 255.0,
            green: Double((hexColor >> 8) & 0xFF) / 255.0,
            blue: Double(hexColor & 0xFF) / 255.0
        )
    }

    var softBackground: Color {
        color.opacity(0.11)
    }
}

struct ExamCardModifier: ViewModifier {
    var cornerRadius: CGFloat = 22
    func body(content: Content) -> some View {
        content
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(ExamTheme.cardBackground)
                    .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 4)
            )
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(ExamTheme.border.opacity(0.7), lineWidth: 1)
            )
    }
}

extension View {
    func examCard(cornerRadius: CGFloat = 22) -> some View {
        modifier(ExamCardModifier(cornerRadius: cornerRadius))
    }
}
