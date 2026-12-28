import SwiftUI
import UIKit

/// Low-latency UIKit handwriting pad with hardware-level Apple Pencil palm & finger rejection.
/// - When `pencilOnly` is `true`, `allowedTouchTypes` only accepts `.pencil`:
///   palm/finger touches are completely ignored by the pad and pass straight through to the parent `ScrollView`!
/// - When `pencilOnly` is `false`, both finger and Pencil work; as soon as a `.pencil` touch is detected,
///   `onPencilDetected` fires so the app can automatically switch to Pencil-only mode.
struct PencilCanvasView: UIViewRepresentable {
    @Binding var strokes: [[CGPoint]]
    let isLocked: Bool
    let pencilOnly: Bool
    let onPencilDetected: () -> Void

    func makeUIView(context: Context) -> PencilDrawingUIView {
        let view = PencilDrawingUIView()
        view.backgroundColor = .clear
        view.isOpaque = false
        view.onStrokeFinished = { newStroke in
            strokes.append(newStroke)
        }
        view.onPencilDetected = onPencilDetected
        view.updateConfiguration(isLocked: isLocked, pencilOnly: pencilOnly)
        view.setCommittedStrokes(strokes)
        return view
    }

    func updateUIView(_ uiView: PencilDrawingUIView, context: Context) {
        uiView.onStrokeFinished = { newStroke in
            strokes.append(newStroke)
        }
        uiView.onPencilDetected = onPencilDetected
        uiView.updateConfiguration(isLocked: isLocked, pencilOnly: pencilOnly)
        uiView.setCommittedStrokes(strokes)
    }
}

final class PencilDrawingUIView: UIView {
    var onStrokeFinished: (([CGPoint]) -> Void)?
    var onPencilDetected: (() -> Void)?

    private var committedStrokes: [[CGPoint]] = []
    private var activeStroke: [CGPoint] = []
    private var isLocked: Bool = false
    private var pencilOnly: Bool = false
    private lazy var strokeGesture = StrokeGestureRecognizer(target: self, action: #selector(handleStrokeGesture(_:)))

    override init(frame: CGRect) {
        super.init(frame: frame)
        isMultipleTouchEnabled = false
        addGestureRecognizer(strokeGesture)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func updateConfiguration(isLocked: Bool, pencilOnly: Bool) {
        self.isLocked = isLocked
        self.pencilOnly = pencilOnly
        strokeGesture.isEnabled = !isLocked
        strokeGesture.allowedTouchTypes = pencilOnly
            ? [NSNumber(value: UITouch.TouchType.pencil.rawValue)]
            : [
                NSNumber(value: UITouch.TouchType.pencil.rawValue),
                NSNumber(value: UITouch.TouchType.direct.rawValue)
            ]
    }

    func setCommittedStrokes(_ strokes: [[CGPoint]]) {
        guard committedStrokes.count != strokes.count || committedStrokes != strokes else { return }
        committedStrokes = strokes
        setNeedsDisplay()
    }

    @objc private func handleStrokeGesture(_ gesture: StrokeGestureRecognizer) {
        guard !isLocked else { return }

        if gesture.detectedPencil {
            onPencilDetected?()
        }

        if gesture.replacedFingerWithPencil {
            // Drop any partial palm/finger smudge immediately when Apple Pencil arrives.
            activeStroke = gesture.collectedPoints
            setNeedsDisplay()
            return
        }

        switch gesture.state {
        case .began:
            activeStroke = gesture.collectedPoints
            setNeedsDisplay()
        case .changed:
            activeStroke.append(contentsOf: gesture.collectedPoints)
            setNeedsDisplay()
        case .ended:
            activeStroke.append(contentsOf: gesture.collectedPoints)
            let finished = activeStroke
            activeStroke = []
            if !finished.isEmpty {
                committedStrokes.append(finished)
                onStrokeFinished?(finished)
            }
            setNeedsDisplay()
        case .cancelled, .failed:
            activeStroke = []
            setNeedsDisplay()
        default:
            break
        }
    }

    override func draw(_ rect: CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        let inkColor = UIColor(red: 0.059, green: 0.090, blue: 0.165, alpha: 1.0)
        ctx.setStrokeColor(inkColor.cgColor)
        ctx.setFillColor(inkColor.cgColor)
        ctx.setLineWidth(11.5)
        ctx.setLineCap(.round)
        ctx.setLineJoin(.round)

        let drawOne: ([CGPoint]) -> Void = { pts in
            guard let first = pts.first else { return }
            if pts.count == 1 {
                ctx.fillEllipse(in: CGRect(x: first.x - 5.75, y: first.y - 5.75, width: 11.5, height: 11.5))
                return
            }
            ctx.beginPath()
            ctx.move(to: first)
            for p in pts.dropFirst() {
                ctx.addLine(to: p)
            }
            ctx.strokePath()
        }

        for stroke in committedStrokes {
            drawOne(stroke)
        }
        if !activeStroke.isEmpty {
            drawOne(activeStroke)
        }
    }
}

/// Custom single-stroke gesture recognizer that strictly obeys `allowedTouchTypes`
/// and captures high-frequency coalesced Apple Pencil samples.
private final class StrokeGestureRecognizer: UIGestureRecognizer {
    var collectedPoints: [CGPoint] = []
    var detectedPencil: Bool = false
    var replacedFingerWithPencil: Bool = false
    private var trackedTouch: UITouch?

    override func reset() {
        super.reset()
        collectedPoints = []
        detectedPencil = false
        replacedFingerWithPencil = false
        trackedTouch = nil
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
        guard let view = self.view else { return }

        // If a palm/finger started touching first and Apple Pencil lands right after,
        // immediately cancel the finger smudge and switch exclusively to Apple Pencil!
        if let existing = trackedTouch, existing.type != .pencil,
           let pencil = touches.first(where: { $0.type == .pencil }) {
            trackedTouch = pencil
            detectedPencil = true
            replacedFingerWithPencil = true
            collectedPoints = (event.coalescedTouches(for: pencil) ?? [pencil]).map { $0.location(in: view) }
            state = .changed
            return
        }

        guard trackedTouch == nil else { return }
        let candidate = touches.first(where: { $0.type == .pencil }) ?? touches.first
        guard let touch = candidate else { return }

        trackedTouch = touch
        if touch.type == .pencil {
            detectedPencil = true
        }
        collectedPoints = (event.coalescedTouches(for: touch) ?? [touch]).map { $0.location(in: view) }
        state = .began
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent) {
        guard let tracked = trackedTouch, touches.contains(tracked), let view = self.view else { return }
        replacedFingerWithPencil = false
        if tracked.type == .pencil {
            detectedPencil = true
        }
        collectedPoints = (event.coalescedTouches(for: tracked) ?? [tracked]).map { $0.location(in: view) }
        state = .changed
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent) {
        guard let tracked = trackedTouch, touches.contains(tracked), let view = self.view else { return }
        replacedFingerWithPencil = false
        collectedPoints = (event.coalescedTouches(for: tracked) ?? [tracked]).map { $0.location(in: view) }
        state = .ended
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent) {
        guard let tracked = trackedTouch, touches.contains(tracked) else { return }
        collectedPoints = []
        state = .cancelled
    }

    override func canPrevent(_ preventedGestureRecognizer: UIGestureRecognizer) -> Bool {
        // Never block unrelated gestures (like ScrollView pan with fingers in Pencil-only mode).
        return false
    }

    override func canBePrevented(by preventingGestureRecognizer: UIGestureRecognizer) -> Bool {
        // Prevent the ScrollView from stealing an active stroke (e.g., vertical strokes with Pencil or finger).
        return false
    }
}

// MARK: - Global Full-Screen Apple Pencil Detector (non-blocking)

/// Attach anywhere inside the root view to detect the VERY FIRST `touch.type == .pencil`
/// anywhere on screen (buttons, choices, margins, or writing pads) without blocking any touch.
struct GlobalPencilDetector: UIViewRepresentable {
    let isActive: Bool
    let onPencilDetected: () -> Void

    func makeUIView(context: Context) -> WindowPencilDetectorView {
        let view = WindowPencilDetectorView()
        view.isUserInteractionEnabled = false
        view.onPencilDetected = onPencilDetected
        view.isDetectorActive = isActive
        return view
    }

    func updateUIView(_ uiView: WindowPencilDetectorView, context: Context) {
        uiView.onPencilDetected = onPencilDetected
        uiView.isDetectorActive = isActive
    }
}

final class WindowPencilDetectorView: UIView {
    var onPencilDetected: (() -> Void)?
    var isDetectorActive: Bool = true {
        didSet { passiveGesture.isEnabled = isDetectorActive }
    }

    private weak var attachedWindow: UIWindow?
    private lazy var passiveGesture = PassivePencilGestureRecognizer { [weak self] in
        self?.onPencilDetected?()
    }

    override func willMove(toWindow newWindow: UIWindow?) {
        super.willMove(toWindow: newWindow)
        if let old = attachedWindow {
            old.removeGestureRecognizer(passiveGesture)
            attachedWindow = nil
        }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        guard let window = self.window else { return }
        passiveGesture.isEnabled = isDetectorActive
        window.addGestureRecognizer(passiveGesture)
        attachedWindow = window
    }
}

private final class PassivePencilGestureRecognizer: UIGestureRecognizer, UIGestureRecognizerDelegate {
    private let onDetected: () -> Void

    init(onDetected: @escaping () -> Void) {
        self.onDetected = onDetected
        super.init(target: nil, action: nil)
        allowedTouchTypes = [NSNumber(value: UITouch.TouchType.pencil.rawValue)]
        cancelsTouchesInView = false
        delaysTouchesBegan = false
        delaysTouchesEnded = false
        delegate = self
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
        if touches.contains(where: { $0.type == .pencil }) {
            onDetected()
        }
        // Fail immediately so UIKit never delays or alters any button/scroll gesture.
        state = .failed
    }

    override func canPrevent(_ preventedGestureRecognizer: UIGestureRecognizer) -> Bool { false }
    override func canBePrevented(by preventingGestureRecognizer: UIGestureRecognizer) -> Bool { false }

    func gestureRecognizer(
        _ gestureRecognizer: UIGestureRecognizer,
        shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer
    ) -> Bool { true }
}

// MARK: - Pencil-Only Option Tap Blocker (prevents accidental finger/palm selection!)

/// Overlay placed on top of multiple-choice option cards when `pencilOnly` is `true`.
/// - Apple Pencil taps (`touch.type == .pencil`) trigger `onPencilTap`.
/// - Finger/palm taps hit this view and are completely ignored so they cannot accidentally select answers.
struct PencilOnlyTapOverlay: UIViewRepresentable {
    let isEnabled: Bool
    let onPencilTap: () -> Void

    func makeUIView(context: Context) -> PencilOnlyTapUIView {
        let view = PencilOnlyTapUIView()
        view.backgroundColor = .clear
        view.isUserInteractionEnabled = isEnabled
        view.onPencilTap = onPencilTap
        return view
    }

    func updateUIView(_ uiView: PencilOnlyTapUIView, context: Context) {
        uiView.isUserInteractionEnabled = isEnabled
        uiView.onPencilTap = onPencilTap
    }
}

final class PencilOnlyTapUIView: UIView {
    var onPencilTap: (() -> Void)?

    private lazy var pencilTap: UITapGestureRecognizer = {
        let g = UITapGestureRecognizer(target: self, action: #selector(handlePencilTap))
        g.allowedTouchTypes = [NSNumber(value: UITouch.TouchType.pencil.rawValue)]
        return g
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        addGestureRecognizer(pencilTap)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @objc private func handlePencilTap() {
        onPencilTap?()
    }
}

// MARK: - ScrollView Accidental Palm-Scroll Guard & Live Right Scroll Rail

/// Global coordinator connecting the enclosing exam `UIScrollView` with the draggable right-edge scrollbar.
@MainActor
final class ExamScrollBridge: ObservableObject {
    @Published var scrollFraction: CGFloat = 0
    @Published var visibleFraction: CGFloat = 0.25

    weak var scrollView: UIScrollView? {
        didSet {
            guard scrollView !== oldValue else { return }
            attachObservers(to: scrollView)
        }
    }

    private var offsetObs: NSKeyValueObservation?
    private var sizeObs: NSKeyValueObservation?
    private var boundsObs: NSKeyValueObservation?

    private func updateMetrics() {
        guard let sv = scrollView else { return }
        let minY = -sv.adjustedContentInset.top
        let contentH = max(sv.bounds.height, sv.contentSize.height)
        let scrollable = max(0, contentH - sv.bounds.height + sv.adjustedContentInset.bottom - minY)
        let frac = scrollable > 1 ? min(1, max(0, (sv.contentOffset.y - minY) / scrollable)) : 0
        let vis = contentH > 1 ? min(1, max(0.10, sv.bounds.height / contentH)) : 1
        if abs(scrollFraction - frac) > 0.002 { scrollFraction = frac }
        if abs(visibleFraction - vis) > 0.005 { visibleFraction = vis }
    }

    private func attachObservers(to sv: UIScrollView?) {
        offsetObs?.invalidate()
        sizeObs?.invalidate()
        boundsObs?.invalidate()
        guard let sv else { return }

        offsetObs = sv.observe(\.contentOffset, options: [.new]) { [weak self] _, _ in
            Task { @MainActor in self?.updateMetrics() }
        }
        sizeObs = sv.observe(\.contentSize, options: [.new]) { [weak self] _, _ in
            Task { @MainActor in self?.updateMetrics() }
        }
        boundsObs = sv.observe(\.bounds, options: [.new]) { [weak self] _, _ in
            Task { @MainActor in self?.updateMetrics() }
        }
        updateMetrics()
    }

    func scroll(byFraction fraction: CGFloat) {
        guard let sv = scrollView else { return }
        let minY = -sv.adjustedContentInset.top
        let maxY = max(minY, sv.contentSize.height - sv.bounds.height + sv.adjustedContentInset.bottom)
        let targetY = min(maxY, max(minY, sv.contentOffset.y + sv.bounds.height * fraction))
        sv.setContentOffset(CGPoint(x: sv.contentOffset.x, y: targetY), animated: true)
    }

    func scrub(toFraction fraction: CGFloat) {
        guard let sv = scrollView else { return }
        let clamped = min(1, max(0, fraction))
        let minY = -sv.adjustedContentInset.top
        let maxY = max(minY, sv.contentSize.height - sv.bounds.height + sv.adjustedContentInset.bottom)
        let targetY = minY + (maxY - minY) * clamped
        sv.setContentOffset(CGPoint(x: sv.contentOffset.x, y: targetY), animated: false)
        scrollFraction = clamped
    }
}

/// Big, finger- and Pencil-friendly draggable vertical scrollbar docked on the right edge of the exam.
struct ExamScrollRailView: View {
    @ObservedObject var bridge: ExamScrollBridge
    let onScrollStep: (CGFloat) -> Void

    var body: some View {
        VStack(spacing: 8) {
            // Up nudge button
            Button {
                onScrollStep(-0.65)
            } label: {
                Image(systemName: "chevron.up")
                    .font(.system(size: 13, weight: .black))
                    .foregroundStyle(ExamTheme.navy)
                    .frame(width: 34, height: 32)
                    .background(Circle().fill(Color.white).shadow(color: .black.opacity(0.08), radius: 3, x: 0, y: 1))
                    .overlay(Circle().stroke(ExamTheme.border, lineWidth: 1))
            }

            // Draggable vertical track & thumb
            GeometryReader { geo in
                let trackH = max(80, geo.size.height)
                let thumbH = max(62, trackH * bridge.visibleFraction)
                let travel = max(1, trackH - thumbH)
                let thumbTop = travel * bridge.scrollFraction

                ZStack(alignment: .top) {
                    Capsule()
                        .fill(ExamTheme.navy.opacity(0.10))
                        .frame(width: 14)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                    VStack(spacing: 3) {
                        Capsule().fill(Color.white.opacity(0.85)).frame(width: 14, height: 2.5)
                        Capsule().fill(Color.white.opacity(0.85)).frame(width: 14, height: 2.5)
                        Capsule().fill(Color.white.opacity(0.85)).frame(width: 14, height: 2.5)
                    }
                    .frame(width: 30, height: thumbH)
                    .background(
                        Capsule()
                            .fill(ExamTheme.navy.opacity(0.88))
                            .shadow(color: ExamTheme.navy.opacity(0.28), radius: 4, x: 0, y: 2)
                    )
                    .offset(y: thumbTop)
                }
                .contentShape(Rectangle())
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            let newFrac = (value.location.y - thumbH / 2) / travel
                            bridge.scrub(toFraction: newFrac)
                        }
                )
            }
            .frame(width: 36)

            // Down nudge button
            Button {
                onScrollStep(0.65)
            } label: {
                Image(systemName: "chevron.down")
                    .font(.system(size: 13, weight: .black))
                    .foregroundStyle(ExamTheme.navy)
                    .frame(width: 34, height: 32)
                    .background(Circle().fill(Color.white).shadow(color: .black.opacity(0.08), radius: 3, x: 0, y: 1))
                    .overlay(Circle().stroke(ExamTheme.border, lineWidth: 1))
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 4)
        .background(
            Capsule()
                .fill(Color.white.opacity(0.75))
                .overlay(Capsule().stroke(ExamTheme.border.opacity(0.6), lineWidth: 1))
        )
    }
}

/// Connects `ExamScrollBridge` + applies palm-scroll protection to the enclosing `UIScrollView`.
struct ExamScrollViewBinder: UIViewRepresentable {
    let blockSingleFingerScroll: Bool
    let bridge: ExamScrollBridge

    func makeUIView(context: Context) -> BinderView {
        let v = BinderView()
        v.isUserInteractionEnabled = false
        v.bridge = bridge
        v.blockSingleFingerScroll = blockSingleFingerScroll
        return v
    }

    func updateUIView(_ uiView: BinderView, context: Context) {
        uiView.bridge = bridge
        uiView.blockSingleFingerScroll = blockSingleFingerScroll
    }

    final class BinderView: UIView {
        weak var bridge: ExamScrollBridge?
        var blockSingleFingerScroll: Bool = false {
            didSet { apply() }
        }
        private weak var cachedScrollView: UIScrollView?

        override func didMoveToWindow() {
            super.didMoveToWindow()
            apply()
        }

        private func findScrollView() -> UIScrollView? {
            if let sv = cachedScrollView, sv.window != nil { return sv }
            var cur = superview
            while let v = cur {
                if let sv = v as? UIScrollView {
                    cachedScrollView = sv
                    return sv
                }
                cur = v.superview
            }
            return nil
        }

        private func apply() {
            DispatchQueue.main.async { [weak self] in
                guard let self, let sv = self.findScrollView() else { return }
                self.bridge?.scrollView = sv
                sv.panGestureRecognizer.minimumNumberOfTouches = self.blockSingleFingerScroll ? 2 : 1
            }
        }
    }
}
