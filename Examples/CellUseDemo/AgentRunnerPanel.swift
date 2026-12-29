import SwiftUI
import UIKit

struct AgentRunnerPanel: View {
    let run: OnDeviceAgentRun
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("智能体运行器：\(glideDemoDisplayText(run.demo))").font(.headline)
            Text("状态：\(glideStatusDisplayText(run.report.runner.status.rawValue))")
            Text("执行方式：\(glideExecutionModeDisplayText(run.report.executionMode)) · 首次决策在 \(run.report.minimumBackgroundSeconds, specifier: "%.0f") 秒后")
                .font(.caption)
            Text("提供的画面：\(run.report.runner.observations.count) · 已接受的输入：\(run.report.runner.acceptedInputCount) · 等待次数：\(run.report.runner.waitCount)")
                .font(.caption)
            if let reason = run.report.runner.stopReason { Text("已停止：\(glideStopReasonDisplayText(reason))").foregroundStyle(.orange) }
            Text("脚本客户端会演练运行时。请自行检查结果；它不会解读截图。")
                .font(.caption)
            if run.demo == "calculator", let image = run.intermediateImage {
                Text("第一次点按后——请确认显示 7")
                Image(uiImage: UIImage(cgImage: image.image))
                    .resizable().scaledToFit().frame(maxHeight: 240).privacySensitive()
            }
            if let image = run.finalImage {
                Text(run.demo == "calculator" ? "第二次点按后——请确认显示 77" : "输入后——请检查结果画面")
                Image(uiImage: UIImage(cgImage: image.image))
                    .resizable().scaledToFit().frame(maxHeight: 240).privacySensitive()
                if run.demo == "calculator" {
                    Button("我看到了 0，然后是 7，然后是 77", action: run.confirmDemoResult)
                        .buttonStyle(.borderedProminent).disabled(run.report.runner.status != .completed)
                } else {
                    Button(run.demo == "swipe" ? "「设置」列表已滚动" : "草稿中包含确切的测试文字", action: run.confirmControlResult)
                        .buttonStyle(.borderedProminent).disabled(run.report.runner.status != .completed)
                }
            }
            if run.report.userConfirmedZeroSevenSeventySeven || run.report.userConfirmedControlResult { Text("你的确认已记录。请发送「查看报告」。").font(.caption) }
        }
    }
}
