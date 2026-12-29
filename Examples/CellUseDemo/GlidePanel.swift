import SwiftUI
import CellUse

struct GlidePanel: View {
    let model: ProbeModel
    @State private var vision = false
    @State private var command = "Scroll down"
    @State private var key = ""
    @State private var confirm = false
    @FocusState private var editing: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Picker("控制模式", selection: $vision) {
                Text("本地").tag(false)
                Text("OpenAI 视觉").tag(true)
            }.pickerStyle(.segmented)
            Text("要我做什么？").font(.title2.bold())
            TextField("输入或口述指令", text: $command, axis: .vertical)
                .lineLimit(1...4).focused($editing).textFieldStyle(.roundedBorder)
            if vision {
                SecureField("OpenAI API 密钥", text: $key)
                    .autocorrectionDisabled().textInputAutocapitalization(.never)
                    .textFieldStyle(.roundedBorder).privacySensitive().focused($editing)
                Text("最多执行 3 个操作。每一步都会把你的指令和一张完整截图发送给 OpenAI，并产生 API 费用。只在不敏感的测试界面上使用。点按可能会点偏。")
            } else {
                HStack {
                    ForEach(["Scroll down", "Tap General", "Type Hello"], id: \.self) { sample in
                        Button(glideSampleDisplayText(sample)) { command = sample }.buttonStyle(.bordered).controlSize(.small)
                    }
                }
                Text("口述“Scroll up”或“Scroll down”上下滚动，说“Tap”加一个唯一的可见标签进行点按，或说“Type”加要输入的文字。“Type”最多接受 32 个可打印的 ASCII 字符。本地模式下，Skydive 会把屏幕图像保留在这台手机上。")
            }
            Text("先准备好目标应用。开始后，请在 4 秒内切换到它。回到这里即可停止。")
                .font(.callout.bold())
            if let run = model.agentRun {
                Text("\(glideStatusDisplayText(run.report.runner.status.rawValue)) · 已接受 \(run.report.runner.acceptedInputCount) 次输入").bold()
                if let reason = run.report.runner.stopReason { Text(glideStopReasonDisplayText(reason)) }
                Text(model.glideStatus)
                Text("关闭此页面并重新连接，即可运行另一个任务。")
            } else {
                Button {
                    editing = false
                    confirm = true
                } label: {
                    Label("开始任务", systemImage: "play.fill").frame(maxWidth: .infinity)
                }.buttonStyle(.borderedProminent).controlSize(.large)
                .disabled(!model.canArmControlDemo || (vision ? key.isEmpty || command.isEmpty : GlideCommand.local(command) == nil && LabelAgent.label(command) == nil))
                if !model.canArmControlDemo { Text("返回「手机设置」进行连接。").foregroundStyle(.secondary) }
            }
        }
        .font(.subheadline)
        .padding().background(.indigo.opacity(0.07), in: RoundedRectangle(cornerRadius: 22))
        .confirmationDialog(vision ? "要把截图发送给 OpenAI，并允许最多执行 3 个操作吗？" : "允许在下一个应用中执行一个操作吗？", isPresented: $confirm, titleVisibility: .visible) {
            Button("开始并切换应用") {
                model.armGlide(goal: command, key: vision ? key.trimmingCharacters(in: .whitespacesAndNewlines) : nil)
                key = ""
            }
        }
    }
}

// Display-only translations for status/report raw values and sample commands.
// The raw values themselves stay unchanged in reports, comparisons and parsing.
func glideSampleDisplayText(_ sample: String) -> String {
    switch sample {
    case "Scroll down": return "向下滚动"
    case "Tap General": return "点按「通用」"
    case "Type Hello": return "输入 Hello"
    default: return sample
    }
}

func glideStatusDisplayText(_ raw: String) -> String {
    switch raw {
    case "idle": return "空闲"
    case "observing": return "观察中"
    case "deciding": return "决策中"
    case "delivering": return "发送中"
    case "waiting": return "等待中"
    case "completed": return "已完成"
    case "stopped": return "已停止"
    default: return raw
    }
}

func glideDemoDisplayText(_ raw: String) -> String {
    switch raw {
    case "calculator": return "计算器"
    case "swipe": return "滑动"
    case "text": return "文字输入"
    default: return raw
    }
}

func glideExecutionModeDisplayText(_ raw: String) -> String {
    switch raw {
    case "continuedProcessing": return "延长处理"
    case "ordinaryBackground": return "普通后台"
    default: return raw
    }
}

func glideStopReasonDisplayText(_ raw: String) -> String {
    switch raw {
    case "invalidConfiguration": return "配置无效"
    case "invalidClock": return "时钟无效"
    case "runTimedOut": return "运行超时"
    case "screenDimensionsChanged": return "屏幕尺寸已变化"
    case "decisionLimit": return "已达到决策上限"
    case "unsupportedDecisionVersion": return "不支持的决策版本"
    case "staleDecision": return "决策已过期"
    case "inputLimit": return "已达到输入上限"
    case "tapLimit": return "已达到点按上限"
    case "invalidWait": return "等待时长无效"
    case "deliveryUncertainNoRetry": return "送达情况不确定，未重试"
    case "backgroundWorkExpired": return "后台任务已过期"
    case "returnedToForeground": return "已返回前台"
    case "stoppedByUser": return "已由用户停止"
    case "replacedByNewRun": return "已被新运行取代"
    case "sessionEnded": return "会话已结束"
    case "connectionClosed": return "连接已关闭"
    case "screenshotEncodingFailed": return "截图编码失败"
    case "inputContextChanged": return "输入环境已变化"
    case "agentFailed": return "智能体运行失败"
    case "invalidFrameTiming": return "画面时间无效"
    case "freshFrameTimedOut": return "等待新画面超时"
    case "screenVerificationTimedOut": return "屏幕验证超时"
    case "returnedToForegroundBeforeCompletion": return "完成前已返回前台"
    case "sessionEndedBeforeCompletion": return "完成前会话已结束"
    case "backgroundVisitChanged": return "后台停留已变化"
    case "sessionUnavailable": return "会话不可用"
    case "returnedDuringDelivery": return "发送期间已返回"
    case "unknown": return "未知"
    default: return raw
    }
}
