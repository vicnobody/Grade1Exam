import SwiftUI
import Grade1ExamCore

/// Crisp vector analog clock for Grade 1 math time-telling questions.
struct ClockFaceView: View {
    let clock: ClockSpec
    var size: CGFloat = 176

    var body: some View {
        Canvas { ctx, canvasSize in
            let w = canvasSize.width
            let h = canvasSize.height
            let center = CGPoint(x: w / 2, y: h / 2)
            let radius = min(w, h) / 2 - 6

            // Clock face
            let circle = Path(ellipseIn: CGRect(x: center.x - radius, y: center.y - radius, width: radius * 2, height: radius * 2))
            ctx.fill(circle, with: .color(ExamTheme.goldLight))
            ctx.stroke(circle, with: .color(ExamTheme.gold), lineWidth: 5)

            // 12 tick marks & numbers
            for n in 1...12 {
                let angle = Double(n) * .pi / 6.0 - .pi / 2.0
                let tickR1 = radius - 5
                let tickR2 = radius - (n % 3 == 0 ? 12 : 9)
                var tick = Path()
                tick.move(to: CGPoint(x: center.x + CGFloat(cos(angle)) * tickR1, y: center.y + CGFloat(sin(angle)) * tickR1))
                tick.addLine(to: CGPoint(x: center.x + CGFloat(cos(angle)) * tickR2, y: center.y + CGFloat(sin(angle)) * tickR2))
                ctx.stroke(tick, with: .color(ExamTheme.muted), lineWidth: n % 3 == 0 ? 2.5 : 1.5)

                let numR = radius - 24
                let pos = CGPoint(x: center.x + CGFloat(cos(angle)) * numR, y: center.y + CGFloat(sin(angle)) * numR)
                ctx.draw(
                    Text("\(n)").font(.system(size: size * 0.095, weight: .bold, design: .rounded)).foregroundStyle(ExamTheme.ink),
                    at: pos
                )
            }

            // Hour hand (short, dark) — stops well inside number ring
            let hAngle = (Double(clock.hour % 12) + Double(clock.minute) / 60.0) * .pi / 6.0 - .pi / 2.0
            var hourHand = Path()
            hourHand.move(to: center)
            hourHand.addLine(to: CGPoint(x: center.x + CGFloat(cos(hAngle)) * radius * 0.37, y: center.y + CGFloat(sin(hAngle)) * radius * 0.37))
            ctx.stroke(hourHand, with: .color(ExamTheme.ink), style: StrokeStyle(lineWidth: 6.5, lineCap: .round))

            // Minute hand (long, coral-red) — stops clearly inside the numbers
            let mAngle = Double(clock.minute) * .pi / 30.0 - .pi / 2.0
            var minHand = Path()
            minHand.move(to: center)
            minHand.addLine(to: CGPoint(x: center.x + CGFloat(cos(mAngle)) * radius * 0.54, y: center.y + CGFloat(sin(mAngle)) * radius * 0.54))
            ctx.stroke(minHand, with: .color(Color(red: 0.937, green: 0.267, blue: 0.267)), style: StrokeStyle(lineWidth: 4, lineCap: .round))

            // Center dot
            let dot = Path(ellipseIn: CGRect(x: center.x - 5.5, y: center.y - 5.5, width: 11, height: 11))
            ctx.fill(dot, with: .color(ExamTheme.ink))
        }
        .frame(width: size, height: size)
    }
}
