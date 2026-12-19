import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var testing = false
    @State private var testStatus: String? = nil

    var body: some View {
        Form {
            Section("语音朗读与口音") {
                Picker("默认口音", selection: $store.aiConfig.preferredAccent) {
                    Text("美式英语 (en-US)").tag("en-US")
                    Text("英式英语 (en-GB)").tag("en-GB")
                }

                HStack {
                    Text("朗读语速")
                    Slider(value: $store.aiConfig.speechRate, in: 0.30...0.60, step: 0.02)
                    Text(String(format: "%.2f", store.aiConfig.speechRate))
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }

                Button("试听当前语音") {
                    speech.speak("Let's grab a bite and catch up soon!", accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                }
            }

            Section("AI 口语私教接口（OpenAI 兼容，可选）") {
                HStack {
                    Text("快捷预设：")
                        .foregroundStyle(.secondary)
                    Button("OpenAI") {
                        store.aiConfig.baseURL = "https://api.openai.com/v1"
                        store.aiConfig.model = "gpt-4o-mini"
                    }
                    Button("DeepSeek") {
                        store.aiConfig.baseURL = "https://api.deepseek.com/v1"
                        store.aiConfig.model = "deepseek-chat"
                    }
                    Button("本地 Ollama") {
                        store.aiConfig.baseURL = "http://localhost:11434/v1"
                        store.aiConfig.model = "llama3.2"
                        store.aiConfig.apiKey = ""
                    }
                }

                TextField("Base URL", text: $store.aiConfig.baseURL)
                TextField("Model 名称", text: $store.aiConfig.model)
                SecureField("API Key（本地 Ollama 可留空）", text: $store.aiConfig.apiKey)

                HStack {
                    Button(testing ? "测试中…" : "测试连接") {
                        Task { await runTest() }
                    }
                    .disabled(testing || !store.aiConfig.isConfigured)

                    if let status = testStatus {
                        Text(status)
                            .font(.caption)
                            .foregroundStyle(status.hasPrefix("成功") ? .green : .red)
                    }
                }
            }

            Section("数据存储说明") {
                Text("词库、复习进度和设置保存在本地：~/Library/Application Support/SpeakFlow/")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("设置")
        .padding(12)
    }

    private func runTest() async {
        testing = true
        testStatus = nil
        defer { testing = false }
        do {
            let reply = try await AIService.testConnection(config: store.aiConfig)
            testStatus = "成功：\(reply)"
        } catch {
            testStatus = "失败：\(error.localizedDescription)"
        }
    }
}
