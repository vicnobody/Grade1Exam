import Foundation
import CoreGraphics
import UIKit
import Grade1ExamCore

/// A diagnostic red circle pinned directly on the exact problem area in MOE 0...2048 space.
struct StrokeAnnotation: Hashable, Sendable, Identifiable {
    var id: String { "\(shortLabel)_\(Int(centerMOE.x))_\(Int(centerMOE.y))" }
    let centerMOE: CGPoint
    let radiusMOE: CGFloat
    let shortLabel: String    // e.g. "太長", "太短", "太斜", "太歪", "太扁", "太瘦", "超出", "沒勾", "沒封口"
    let detailMessage: String // Clear Traditional Chinese explanation
}

/// Strict Taiwan MOE (`教育部國字標準字體筆順學習網`) calligraphy grader & visual diagnostician.
/// No inflated scores — strictly grades:
/// - 筆畫數、筆順、起收筆方向
/// - 每一筆的長度（太長 / 太短）、傾斜度（太斜 / 畫歪）與位置偏差
/// - 整體重心（太上 / 太下 / 太左 / 太右）、比例（太扁寬 / 太瘦長 / 太大 / 太小）與整體歪斜
/// - 超出去邊界、漏勾（豎鉤／橫折鉤／臥鉤等）、沒封口、沒開口
enum HandwritingGrader {

    private struct JunctionRule {
        let aIdx: Int; let aEnd: Bool
        let bIdx: Int; let bEnd: Bool
        let label: String
    }

    private static let closedJunctions: [String: [JunctionRule]] = [
        "口": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 2, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 1, aEnd: true, bIdx: 2, bEnd: true, label: "右下沒封口")],
        "日": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 3, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 1, aEnd: true, bIdx: 3, bEnd: true, label: "右下沒封口")],
        "田": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 4, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 1, aEnd: true, bIdx: 4, bEnd: true, label: "右下沒封口")],
        "白": [JunctionRule(aIdx: 1, aEnd: true, bIdx: 4, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 2, aEnd: true, bIdx: 4, bEnd: true, label: "右下沒封口")],
        "自": [JunctionRule(aIdx: 1, aEnd: true, bIdx: 5, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 2, aEnd: true, bIdx: 5, bEnd: true, label: "右下沒封口")],
        "中": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 2, bEnd: false, label: "左下沒封口"),
               JunctionRule(aIdx: 1, aEnd: true, bIdx: 2, bEnd: true, label: "右下沒封口")]
    ]

    private static let openGapRules: [String: [JunctionRule]] = [
        "山": [JunctionRule(aIdx: 1, aEnd: false, bIdx: 2, bEnd: false, label: "上方沒開口")],
        "門": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 5, bEnd: true, label: "下方沒開口")],
        "開": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 5, bEnd: true, label: "下方沒開口")],
        "月": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 1, bEnd: true, label: "下方沒開口")],
        "雨": [JunctionRule(aIdx: 1, aEnd: true, bIdx: 2, bEnd: true, label: "下方沒開口")],
        "風": [JunctionRule(aIdx: 0, aEnd: true, bIdx: 1, bEnd: true, label: "下方沒開口")]
    ]

    struct DetailedGrade: Sendable {
        let result: HandwritingGradeResult
        let wrongStrokeIndices: Set<Int>
        let annotations: [StrokeAnnotation]
        let reasons: [String]
    }

    static func gradeFull(
        strokes userStrokes: [[CGPoint]],
        canvasSize: CGSize,
        item: HandwritingItem
    ) -> DetailedGrade {
        guard !userStrokes.isEmpty else {
            return DetailedGrade(
                result: HandwritingGradeResult(
                    score: 0, accuracy: 0, center: 0, strokeScore: 0, stars: 0,
                    feedbackRuby: "這一格還沒寫喔！"
                ),
                wrongStrokeIndices: [],
                annotations: [],
                reasons: ["這一格還沒寫喔！"]
            )
        }

        let laid = MOEStrokeStore.shared.layoutStrokes(for: item.char)
        let refStrokes = laid.strokes
        let padFactor: CGFloat = 0.08

        guard !refStrokes.isEmpty else {
            return DetailedGrade(result: fallbackResult(), wrongStrokeIndices: [], annotations: [], reasons: [])
        }

        // Convert user strokes into MOE 0...2048 space matching MOEStrokeGuideView
        let side = max(min(canvasSize.width, canvasSize.height), 1)
        let pad = side * padFactor
        let innerSide = max(side - pad * 2, 1)
        let ox = (canvasSize.width - innerSide) / 2
        let oy = (canvasSize.height - innerSide) / 2
        let toMOE: (CGPoint) -> CGPoint = { pt in
            CGPoint(x: (pt.x - ox) / innerSide * 2048.0, y: (pt.y - oy) / innerSide * 2048.0)
        }

        let cleanedUser = userStrokes.map { $0.map(toMOE) }.filter { !$0.isEmpty }
        let expectedBase = refStrokes.count
        let userCount = cleanedUser.count
        let allowedCount = laid.hasToneMark ? (expectedBase + 1) : expectedBase
        let countDiff: Int = {
            if laid.hasToneMark && (userCount == expectedBase || userCount == allowedCount) {
                return 0
            }
            return abs(userCount - expectedBase)
        }()

        // 1. Balanced Stroke Count Score (strict on real wrong counts)
        let countScore: Double = {
            switch countDiff {
            case 0: return 100.0
            case 1: return 55.0
            case 2: return 28.0
            default: return 0.0
            }
        }()

        let sampleCount = 16
        let refResampled = refStrokes.map { resample($0.track, to: sampleCount) }
        let userResampled = cleanedUser.map { resample($0, to: sampleCount) }

        var pairedScores: [Double] = []
        var wrongIndices = Set<Int>()
        var annotations: [StrokeAnnotation] = []
        var reasons: [String] = []
        var caps: [Double] = []

        if countDiff != 0 {
            reasons.append("筆畫數不對：標準 \(expectedBase) 畫，你寫了 \(userCount) 畫")
            if countDiff == 1 { caps.append(65.0) }
            else if countDiff == 2 { caps.append(45.0) }
            else { caps.append(25.0) }
        }

        let pairCount = min(expectedBase, userCount)

        // 2. Strict Per-Stroke Check: Position, Order, Direction, Length, Slant, Straightness & Hook
        for i in 0..<pairCount {
            let uRaw = cleanedUser[i]
            let rRaw = refStrokes[i].track
            let uPts = userResampled[i]
            let rPts = refResampled[i]
            let uLen = polylineLength(uRaw)
            let rLen = polylineLength(rRaw)
            let isShortDot = rLen < 300
            let forwardErr = avgDistance(uPts, rPts)
            let reverseErr = avgDistance(uPts.reversed(), rPts)

            // Balanced hard-pen tolerance curve: <=155 = 100%, 337 = 50%, >=520 = 0%
            var stScore: Double
            if forwardErr <= 155 {
                stScore = 100.0
            } else if forwardErr >= 520 {
                stScore = 0.0
            } else {
                stScore = 100.0 * (1.0 - (forwardErr - 155.0) / (520.0 - 155.0))
            }

            let uMid = uPts[uPts.count / 2]
            let uEnd = uRaw.last ?? uMid

            // Check out-of-order match against another reference stroke
            var bestOtherIdx: Int? = nil
            var bestOtherErr = forwardErr
            for j in 0..<expectedBase where j != i {
                let errJ = avgDistance(uPts, refResampled[j])
                if errJ + 120 < bestOtherErr && errJ < 320 {
                    bestOtherErr = errJ
                    bestOtherIdx = j
                }
            }

            let isReversed = !isShortDot && (reverseErr + 100 < forwardErr) && (reverseErr < 420)

            if isReversed {
                stScore = min(stScore, 22.0)
                wrongIndices.insert(i)
                caps.append(60.0)
                let msg = "第 \(i + 1) 畫方向寫反了，請從藍點起筆"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: uMid, radiusMOE: 195, shortLabel: "寫反", detailMessage: msg))
            } else if let other = bestOtherIdx {
                stScore = min(stScore, 28.0)
                wrongIndices.insert(i)
                caps.append(60.0)
                let msg = "第 \(i + 1) 畫順序錯了（像寫成第 \(other + 1) 畫）"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: uMid, radiusMOE: 190, shortLabel: "錯序", detailMessage: msg))
            } else {
                // Balanced hard-pen length check: 0.62...1.42 is normal!
                if rLen > 280 {
                    let ratio = uLen / rLen
                    if ratio < 0.62 {
                        stScore = min(stScore, ratio < 0.45 ? 32.0 : 58.0)
                        wrongIndices.insert(i)
                        caps.append(ratio < 0.45 ? 68.0 : 82.0)
                        let msg = "第 \(i + 1) 畫寫太短了（約標準的 \(Int((ratio * 100).rounded()))%）"
                        reasons.append(msg)
                        annotations.append(StrokeAnnotation(centerMOE: uEnd, radiusMOE: 175, shortLabel: "太短", detailMessage: msg))
                    } else if ratio > 1.42 {
                        stScore = min(stScore, ratio > 1.65 ? 32.0 : 58.0)
                        wrongIndices.insert(i)
                        caps.append(ratio > 1.65 ? 66.0 : 82.0)
                        let msg = "第 \(i + 1) 畫寫太長了（超出標準 \(Int(((ratio - 1) * 100).rounded()))%）"
                        reasons.append(msg)
                        annotations.append(StrokeAnnotation(centerMOE: uEnd, radiusMOE: 185, shortLabel: "太長", detailMessage: msg))
                    }
                }

                // Natural slant tolerance (accounts for 標楷體 brush tilt vs level hard-pen writing)
                if let uFirst = uRaw.first, let uLast = uRaw.last,
                   let rFirst = rRaw.first, let rLast = rRaw.last, rLen > 320 {
                    let rChord = hypot(Double(rLast.x - rFirst.x), Double(rLast.y - rFirst.y))
                    let uChord = hypot(Double(uLast.x - uFirst.x), Double(uLast.y - uFirst.y))
                    let rStraight = rChord / max(rLen, 1.0)
                    let uStraight = uChord / max(uLen, 1.0)

                    if rStraight > 0.85 && uChord > 120 {
                        let angDiff = angleDifferenceDeg(
                            (Double(uLast.x - uFirst.x), Double(uLast.y - uFirst.y)),
                            (Double(rLast.x - rFirst.x), Double(rLast.y - rFirst.y))
                        )
                        if angDiff >= 20.0 {
                            stScore = min(stScore, angDiff >= 32.0 ? 32.0 : 58.0)
                            wrongIndices.insert(i)
                            caps.append(angDiff >= 32.0 ? 65.0 : 80.0)
                            let msg = "第 \(i + 1) 畫寫太斜了（偏了 \(Int(angDiff.rounded()))°）"
                            reasons.append(msg)
                            annotations.append(StrokeAnnotation(centerMOE: uMid, radiusMOE: 185, shortLabel: "太斜", detailMessage: msg))
                        }
                    }
                    // Wobble check (tolerant for smooth glass)
                    if rStraight > 0.94 && uStraight < 0.80 && uLen > 260 {
                        stScore = max(0, stScore - 15.0)
                        wrongIndices.insert(i)
                        caps.append(82.0)
                        let msg = "第 \(i + 1) 畫線條有點扭歪，盡量拉直"
                        reasons.append(msg)
                        annotations.append(StrokeAnnotation(centerMOE: uMid, radiusMOE: 175, shortLabel: "歪掉", detailMessage: msg))
                    }
                }

                // General position offset
                if forwardErr > 320 && !wrongIndices.contains(i) {
                    wrongIndices.insert(i)
                    let msg = "第 \(i + 1) 畫位置偏了一些，再對準底字"
                    reasons.append(msg)
                    annotations.append(StrokeAnnotation(centerMOE: uMid, radiusMOE: 180, shortLabel: "偏掉", detailMessage: msg))
                }
            }

            // Explicit hook check (natural hard-pen hook angle)
            if refStrokes[i].hasHook, rLen > 380, let rEnd = rRaw.last, let uEndPt = uRaw.last {
                let endDist = hypot(uEndPt.x - rEnd.x, uEndPt.y - rEnd.y)
                let hasTurn = strokeHasEndTurn(uRaw)
                if !hasTurn && endDist > 180 {
                    stScore = max(0, stScore - 22.0)
                    wrongIndices.insert(i)
                    caps.append(80.0)
                    let hName = refStrokes[i].hookName.isEmpty ? "鉤" : refStrokes[i].hookName
                    let msg = "第 \(i + 1) 畫「\(hName)」沒有勾出來喔"
                    reasons.append(msg)
                    annotations.append(StrokeAnnotation(centerMOE: uEndPt, radiusMOE: 190, shortLabel: "沒勾", detailMessage: msg))
                }
            }

            pairedScores.append(stScore)
        }

        // Missing strokes
        if userCount < expectedBase {
            for missing in userCount..<expectedBase {
                pairedScores.append(0.0)
                wrongIndices.insert(missing)
                let rMid = refResampled[missing][refResampled[missing].count / 2]
                let msg = "漏寫第 \(missing + 1) 畫囉！"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: rMid, radiusMOE: 185, shortLabel: "漏寫", detailMessage: msg))
            }
        }

        let orderMatchScore = pairedScores.isEmpty ? 0.0 : (pairedScores.reduce(0, +) / Double(expectedBase))

        // 3. Whole-Character Geometry: Placement, Aspect Ratio, Size & Overall Tilt!
        let allUserPts = cleanedUser.flatMap { $0 }
        let allRefPts = refStrokes.flatMap { $0.track }
        let uBox = boundingBox(of: allUserPts)
        let rBox = boundingBox(of: allRefPts)

        let dy = uBox.midY - rBox.midY
        let dx = uBox.midX - rBox.midX
        var geomPenalty = 0.0

        if dy < -170 {
            geomPenalty += 14
            caps.append(80.0)
            let msg = "整個字寫太上面了，往下移到正中間"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: max(120, uBox.minY + 110)), radiusMOE: 205, shortLabel: "太上", detailMessage: msg))
        } else if dy > 170 {
            geomPenalty += 14
            caps.append(80.0)
            let msg = "整個字寫太下面了，往上移到正中間"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: min(1920, uBox.maxY - 110)), radiusMOE: 205, shortLabel: "太下", detailMessage: msg))
        }

        if dx < -170 {
            geomPenalty += 14
            caps.append(80.0)
            let msg = "整個字寫太左邊了，往右移到中間"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: max(120, uBox.minX + 110), y: uBox.midY), radiusMOE: 205, shortLabel: "太左", detailMessage: msg))
        } else if dx > 170 {
            geomPenalty += 14
            caps.append(80.0)
            let msg = "整個字寫太右邊了，往左移到中間"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: min(1920, uBox.maxX - 110), y: uBox.midY), radiusMOE: 205, shortLabel: "太右", detailMessage: msg))
        }

        // Aspect ratio (natural hard-pen range: 0.70...1.40)
        if rBox.width > 200 && rBox.height > 200 && uBox.width > 60 && uBox.height > 60 {
            let rAspect = rBox.width / rBox.height
            let uAspect = uBox.width / uBox.height
            let ratio = uAspect / rAspect
            if ratio > 1.40 {
                geomPenalty += 16
                caps.append(78.0)
                let msg = "比例不對：字寫太扁太寬了！"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: uBox.midY), radiusMOE: 225, shortLabel: "太扁", detailMessage: msg))
            } else if ratio < 0.70 {
                geomPenalty += 16
                caps.append(78.0)
                let msg = "比例不對：字寫太瘦太長了！"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: uBox.midY), radiusMOE: 225, shortLabel: "太瘦", detailMessage: msg))
            }
        }

        // Size check (natural range: 0.65...1.35)
        let wRatio = rBox.width > 1 ? (uBox.width / rBox.width) : 1
        let hRatio = rBox.height > 1 ? (uBox.height / rBox.height) : 1
        let sizeAvg = (wRatio + hRatio) / 2
        if sizeAvg < 0.65 {
            geomPenalty += 16
            caps.append(78.0)
            let msg = "整個字寫太小囉，寫滿格子約八成最漂亮"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: uBox.midY), radiusMOE: 200, shortLabel: "太小", detailMessage: msg))
        } else if sizeAvg > 1.35 {
            geomPenalty += 16
            caps.append(76.0)
            let msg = "整個字寫太大囉，容易超出格子"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: uBox.midY), radiusMOE: 225, shortLabel: "太大", detailMessage: msg))
        }

        // Whole-character tilt (tolerant up to 14° for natural handwriting)
        if rBox.height > 600 && allUserPts.count >= 12 {
            let uTilt = verticalAxisTiltDeg(points: allUserPts, midY: uBox.midY)
            let rTilt = verticalAxisTiltDeg(points: allRefPts, midY: rBox.midY)
            let tiltDiff = abs(uTilt - rTilt)
            if tiltDiff >= 14.0 {
                geomPenalty += 16
                caps.append(76.0)
                let msg = "整個字寫歪斜了（傾斜 \(Int(tiltDiff.rounded()))°），記得擺正"
                reasons.append(msg)
                annotations.append(StrokeAnnotation(centerMOE: CGPoint(x: uBox.midX, y: uBox.midY), radiusMOE: 220, shortLabel: "寫歪", detailMessage: msg))
            }
        }

        // 4. Out-of-Bounds / 超出去太多!
        var worstOverPt: CGPoint? = nil
        var worstOverDist: CGFloat = 0
        let safeMargin: CGFloat = 250
        let expandBox = rBox.insetBy(dx: -safeMargin, dy: -safeMargin)
        for p in allUserPts {
            let gridOut = max(0, -p.x, p.x - 2048, -p.y, p.y - 2048)
            let boxOut = max(0, expandBox.minX - p.x, p.x - expandBox.maxX, expandBox.minY - p.y, p.y - expandBox.maxY)
            let d = max(gridOut * 3.0, boxOut)
            if d > worstOverDist {
                worstOverDist = d
                worstOverPt = p
            }
        }
        if let over = worstOverPt, worstOverDist > 110 {
            let clamped = CGPoint(x: min(1950, max(98, over.x)), y: min(1950, max(98, over.y)))
            let severe = worstOverDist > 300
            geomPenalty += severe ? 22 : 12
            caps.append(severe ? 62.0 : 76.0)
            let msg = severe ? "超出去太多囉！一定要收在十字格裡面" : "這裡超出標準範圍了，收回來一點"
            reasons.append(msg)
            annotations.append(StrokeAnnotation(centerMOE: clamped, radiusMOE: 205, shortLabel: "超出", detailMessage: msg))
        }

        // 5. Closed-junction check (沒封口!)
        if let rules = closedJunctions[item.char], userCount == expectedBase {
            for rule in rules {
                guard rule.aIdx < userCount, rule.bIdx < userCount,
                      let pa = rule.aEnd ? cleanedUser[rule.aIdx].last : cleanedUser[rule.aIdx].first,
                      let pb = rule.bEnd ? cleanedUser[rule.bIdx].last : cleanedUser[rule.bIdx].first else { continue }
                let gap = hypot(pa.x - pb.x, pa.y - pb.y)
                if gap > 250 {
                    let mid = CGPoint(x: (pa.x + pb.x) / 2, y: (pa.y + pb.y) / 2)
                    caps.append(80.0)
                    let msg = "\(rule.label)，記得把轉角好好接起來！"
                    reasons.append(msg)
                    annotations.append(StrokeAnnotation(centerMOE: mid, radiusMOE: 195, shortLabel: "沒封口", detailMessage: msg))
                }
            }
        }

        // 6. Open-gap check (沒開口!)
        if let rules = openGapRules[item.char], userCount == expectedBase {
            for rule in rules {
                guard rule.aIdx < userCount, rule.bIdx < userCount,
                      let ra = rule.aEnd ? refStrokes[rule.aIdx].track.last : refStrokes[rule.aIdx].track.first,
                      let rb = rule.bEnd ? refStrokes[rule.bIdx].track.last : refStrokes[rule.bIdx].track.first,
                      let pa = rule.aEnd ? cleanedUser[rule.aIdx].last : cleanedUser[rule.aIdx].first,
                      let pb = rule.bEnd ? cleanedUser[rule.bIdx].last : cleanedUser[rule.bIdx].first else { continue }
                let refGap = hypot(ra.x - rb.x, ra.y - rb.y)
                let userGap = hypot(pa.x - pb.x, pa.y - pb.y)
                if refGap > 500 && userGap < refGap * 0.48 {
                    let mid = CGPoint(x: (pa.x + pb.x) / 2, y: (pa.y + pb.y) / 2)
                    caps.append(80.0)
                    let msg = "\(rule.label)，這裡要留開口不要黏在一起！"
                    reasons.append(msg)
                    annotations.append(StrokeAnnotation(centerMOE: mid, radiusMOE: 210, shortLabel: "沒開口", detailMessage: msg))
                }
            }
        }

        // 7. Strict Combined Score (proportion / center / size / overshoot)
        let centerDist = hypot(dx, dy)
        let placementScore = max(0.0, min(100.0, 100.0 - centerDist / 5.5 - geomPenalty))

        // Weighted: 60% per-stroke accuracy/order/length/slant + 20% stroke count + 20% proportion/placement
        var total = orderMatchScore * 0.60 + countScore * 0.20 + placementScore * 0.20

        // Apply strictest active cap
        for cap in caps {
            total = min(total, cap)
        }

        // Scribble penalty
        let totalRefLen = max(1.0, refStrokes.reduce(0.0) { $0 + polylineLength($1.track) })
        let totalUserLen = cleanedUser.reduce(0.0) { $0 + polylineLength($1) }
        if totalUserLen > totalRefLen * 1.85 {
            total = min(total, 28.0)
            reasons.append("整體筆畫拉太長太雜亂，請一筆一畫慢慢寫")
        }

        let finalScore = Int(max(0.0, min(100.0, total)).rounded())
        let stars = finalScore >= 85 ? 3 : (finalScore >= 62 ? 2 : (finalScore >= 32 ? 1 : 0))

        // Deduplicate annotations by shortLabel keeping up to 5 clearest red circles
        var seen = Set<String>()
        var uniqueAnnotations: [StrokeAnnotation] = []
        for a in annotations {
            let key = "\(a.shortLabel)_\(Int(a.centerMOE.x / 200))_\(Int(a.centerMOE.y / 200))"
            if !seen.contains(key) {
                seen.insert(key)
                uniqueAnnotations.append(a)
                if uniqueAnnotations.count == 5 { break }
            }
        }

        let summaryText: String
        if reasons.isEmpty {
            summaryText = finalScore >= 92 ? "非常標準！筆順、比例、鉤筆都無可挑剔！" : "整體不錯，再貼近標楷體線條會更拿高分！"
        } else {
            summaryText = reasons.prefix(2).joined(separator: "；")
        }

        let result = HandwritingGradeResult(
            score: finalScore,
            accuracy: Int(orderMatchScore.rounded()),
            center: Int(placementScore.rounded()),
            strokeScore: Int(countScore.rounded()),
            stars: stars,
            feedbackRuby: summaryText
        )
        return DetailedGrade(result: result, wrongStrokeIndices: wrongIndices, annotations: uniqueAnnotations, reasons: reasons)
    }

    static func gradeDetailed(
        strokes userStrokes: [[CGPoint]],
        canvasSize: CGSize,
        item: HandwritingItem
    ) -> (result: HandwritingGradeResult, wrongStrokeIndices: Set<Int>) {
        let full = gradeFull(strokes: userStrokes, canvasSize: canvasSize, item: item)
        return (full.result, full.wrongStrokeIndices)
    }

    static func grade(
        strokes: [[CGPoint]],
        canvasSize: CGSize,
        item: HandwritingItem
    ) -> HandwritingGradeResult {
        gradeFull(strokes: strokes, canvasSize: canvasSize, item: item).result
    }

    // MARK: - Geometry Helpers

    private static func polylineLength(_ pts: [CGPoint]) -> Double {
        guard pts.count >= 2 else { return 0 }
        var sum = 0.0
        for i in 1..<pts.count {
            sum += hypot(Double(pts[i].x - pts[i - 1].x), Double(pts[i].y - pts[i - 1].y))
        }
        return sum
    }

    private static func angleDifferenceDeg(_ a: (Double, Double), _ b: (Double, Double)) -> Double {
        let la = hypot(a.0, a.1), lb = hypot(b.0, b.1)
        guard la > 1e-4 && lb > 1e-4 else { return 0 }
        let cosA = max(-1.0, min(1.0, (a.0 * b.0 + a.1 * b.1) / (la * lb)))
        return acos(cosA) * 180.0 / .pi
    }

    private static func verticalAxisTiltDeg(points: [CGPoint], midY: CGFloat) -> Double {
        var topX = 0.0, topY = 0.0, topN = 0.0
        var botX = 0.0, botY = 0.0, botN = 0.0
        for p in points {
            if p.y < midY { topX += Double(p.x); topY += Double(p.y); topN += 1 }
            else { botX += Double(p.x); botY += Double(p.y); botN += 1 }
        }
        guard topN > 0 && botN > 0 else { return 0 }
        let dx = (botX / botN) - (topX / topN)
        let dy = (botY / botN) - (topY / topN)
        guard abs(dy) > 10 else { return 0 }
        return atan2(dx, dy) * 180.0 / .pi
    }

    private static func resample(_ pts: [CGPoint], to count: Int) -> [CGPoint] {
        guard let first = pts.first else { return Array(repeating: .zero, count: count) }
        guard pts.count >= 2 else { return Array(repeating: first, count: count) }
        let total = polylineLength(pts)
        guard total > 0.001 else { return Array(repeating: first, count: count) }

        let step = total / Double(count - 1)
        var out: [CGPoint] = [first]
        var accum = 0.0
        var prev = first
        var idx = 1

        while idx < pts.count && out.count < count {
            let cur = pts[idx]
            let d = hypot(Double(cur.x - prev.x), Double(cur.y - prev.y))
            if accum + d >= step {
                let ratio = (step - accum) / max(d, 0.0001)
                let np = CGPoint(x: prev.x + (cur.x - prev.x) * CGFloat(ratio), y: prev.y + (cur.y - prev.y) * CGFloat(ratio))
                out.append(np)
                prev = np
                accum = 0.0
            } else {
                accum += d
                prev = cur
                idx += 1
            }
        }
        while out.count < count {
            out.append(pts.last ?? first)
        }
        return out
    }

    private static func avgDistance(_ a: [CGPoint], _ b: [CGPoint]) -> Double {
        let n = min(a.count, b.count)
        guard n > 0 else { return 9999 }
        var sum = 0.0
        for i in 0..<n {
            sum += hypot(Double(a[i].x - b[i].x), Double(a[i].y - b[i].y))
        }
        return sum / Double(n)
    }

    private static func boundingBox(of pts: [CGPoint]) -> CGRect {
        guard let first = pts.first else { return .zero }
        var minX = first.x, maxX = first.x, minY = first.y, maxY = first.y
        for p in pts.dropFirst() {
            if p.x < minX { minX = p.x }
            if p.x > maxX { maxX = p.x }
            if p.y < minY { minY = p.y }
            if p.y > maxY { maxY = p.y }
        }
        return CGRect(x: minX, y: minY, width: maxX - minX, height: maxY - minY)
    }

    private static func strokeHasEndTurn(_ pts: [CGPoint]) -> Bool {
        let r = resample(pts, to: 12)
        guard r.count >= 6 else { return false }
        let p0 = r[r.count - 5]
        let p1 = r[r.count - 3]
        let p2 = r[r.count - 1]
        let v1 = (Double(p1.x - p0.x), Double(p1.y - p0.y))
        let v2 = (Double(p2.x - p1.x), Double(p2.y - p1.y))
        let l1 = hypot(v1.0, v1.1)
        let l2 = hypot(v2.0, v2.1)
        guard l1 > 20 && l2 > 20 else { return false }
        let cosA = max(-1.0, min(1.0, (v1.0 * v2.0 + v1.1 * v2.1) / (l1 * l2)))
        return acos(cosA) * 180.0 / .pi >= 48.0
    }

    private static func fallbackResult() -> HandwritingGradeResult {
        HandwritingGradeResult(
            score: 50, accuracy: 50, center: 50, strokeScore: 50, stars: 1,
            feedbackRuby: "已完成書寫，請對照標準字檢查！"
        )
    }
}
