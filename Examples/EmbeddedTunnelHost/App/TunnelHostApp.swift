import SwiftUI
import CellUseTunnel

@main
struct TunnelHostApp: App {
    var body: some Scene {
        WindowGroup { TunnelHostView() }
    }
}

@MainActor
private struct TunnelHostView: View {
    @State private var tunnel = CellUseTunnelController(
        providerBundleIdentifier: Bundle.main.bundleIdentifier! + ".tunnel")
    @State private var message = "已准备好连接"
    @State private var connecting = false
    @State private var operation: Task<Void, Never>?

    var body: some View {
        Form {
            Section("内置 cell-use 连接") {
                Text("此 App 包含其自己的本地隧道扩展。")
                Text(message)
                Button("连接") {
                    connecting = true
                    message = "正在连接…"
                    operation = Task { @MainActor in
                        defer { connecting = false }
                        do {
                            try await tunnel.connect()
                            message = "隧道已连接。开发者服务对端：10.7.0.1"
                        } catch is CancellationError {
                            message = "连接已取消"
                        } catch {
                            message = error.localizedDescription
                        }
                    }
                }
                .disabled(connecting)
                Button("断开连接") {
                    operation?.cancel()
                    tunnel.disconnect()
                    message = "已请求断开连接"
                }
            }
            Section("与你的智能体集成") {
                Text("隧道连接后，使用 10.7.0.1 配对并打开原生 cell-use 会话。此示例演示隧道打包；完整的手机运行时是单独集成的。")
            }
        }
    }
}
