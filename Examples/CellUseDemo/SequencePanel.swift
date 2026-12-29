import SwiftUI
import UIKit

struct SequencePanel: View {
    let model: ProbeModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("两步结果：0 到 7 再到 77").font(.headline)
            Text("顺序：\(sequenceStatusDisplayText(model.sequence.status))").font(.callout)
            if let reason = model.sequence.stopReason {
                Text("已停止：\(glideStopReasonDisplayText(reason))").foregroundStyle(.orange)
            }
            Text("两次固定点按，每次都确认送达，并在两次点按之间获取新画面。数字由你核对；不使用 OCR 或参考图匹配。").font(.caption)
            ForEach(model.sequence.actions, id: \.step) { action in
                HStack {
                    Image(systemName: action.commandAccepted ? "checkmark.circle.fill" : "circle")
                    Text("点按 \(action.step)：\(action.commandAccepted ? "已接受" : action.commandAttempted ? "已尝试" : "未尝试")")
                    if let seconds = action.commandBackgroundSeconds {
                        Text("\(seconds, specifier: "%.2f") 秒").monospacedDigit()
                    }
                }.font(.callout)
            }
            if let intermediate = model.sequenceIntermediate {
                Text("两次点按之间的截图——请确认显示 7").font(.subheadline.bold())
                Image(uiImage: UIImage(cgImage: intermediate.image))
                    .resizable().scaledToFit().frame(maxHeight: 240).privacySensitive()
            }
            if let result = model.sequenceResult {
                Text("第二次点按后——请确认显示 77").font(.subheadline.bold())
                Image(uiImage: UIImage(cgImage: result.image))
                    .resizable().scaledToFit().frame(maxHeight: 300).privacySensitive()
                Button("我看到了 0，然后是 7，然后是 77", action: model.confirmSequenceResult)
                    .buttonStyle(.borderedProminent)
                Text(model.sequence.userConfirmedZeroSevenSeventySeven
                     ? "你的确认已记录。请发送「查看报告」。"
                     : "只有确实发生了这一顺序时才确认。图像发生变化本身并不能证明显示的是 77。")
                    .font(.caption)
            }
        }
    }
}

// Display-only translation for the sequence stage raw value; the raw value
// itself stays unchanged in reports and comparisons.
private func sequenceStatusDisplayText(_ raw: String) -> String {
    switch raw {
    case "idle": return "空闲"
    case "waitingForZero": return "等待显示 0"
    case "waitingForInitialFrames": return "等待初始画面"
    case "sendingFirst": return "发送第一次点按"
    case "waitingForSeven": return "等待显示 7"
    case "waitingForPostTapFrames": return "等待点按后的画面"
    case "sendingSecond": return "发送第二次点按"
    case "waitingForFinalImage": return "等待最终画面"
    case "complete": return "已完成"
    case "stopped": return "已停止"
    case "userConfirmedZeroSevenSeventySeven": return "用户已确认 0、7、77"
    default: return raw
    }
}
