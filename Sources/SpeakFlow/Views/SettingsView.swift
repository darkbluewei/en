import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct SettingsView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService
    @State private var testing = false
    @State private var testStatus: String? = nil
    @State private var importStatus: String? = nil

    var body: some View {
        Form {
            Section("动态课程包管理（免编译导入新内容）") {
                HStack(spacing: 12) {
                    Text("基础课堂：\(store.foundationTopics.count)").font(.caption).foregroundStyle(.secondary)
                    Text("语法：\(store.grammarLessons.count)").font(.caption).foregroundStyle(.secondary)
                    Text("场景：\(store.scenarioDialogues.count)").font(.caption).foregroundStyle(.secondary)
                    Text("词库：\(store.words.count)").font(.caption).foregroundStyle(.secondary)
                    Text("题库：\(store.quizQuestions.count)").font(.caption).foregroundStyle(.secondary)
                }

                HStack {
                    Button {
                        importPack()
                    } label: {
                        Label("导入课程包 / 模块 JSON", systemImage: "square.and.arrow.down.fill")
                    }
                    .sfGlassButton(prominent: true)

                    Button("恢复内置默认课程") {
                        store.resetBuiltInCurriculum()
                        importStatus = "已恢复内置默认课程（基础12/语法16/场景12）。"
                    }
                    .sfGlassButton(prominent: false)
                }

                if let msg = importStatus {
                    Text(msg)
                        .font(.caption)
                        .foregroundStyle(msg.hasPrefix("失败") ? Color.red : Color.green)
                }

                Text("支持统一课程包 JSON（含 foundation / grammar / scenarios / words / quizzes），也支持直接导入单个模块的 JSON 数组。以后加内容再也不用重新编译！")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Section("语音朗读与口音") {
                Picker("默认口音", selection: $store.aiConfig.preferredAccent) {
                    Text("美式英语 (en-US)").tag("en-US")
                    Text("英式英语 (en-GB)").tag("en-GB")
                }
                HStack {
                    Text("朗读语速")
                    Slider(value: $store.aiConfig.speechRate, in: 0.30...0.60, step: 0.02)
                    Text(String(format: "%.2f", store.aiConfig.speechRate)).monospacedDigit().foregroundStyle(.secondary)
                }
                Button("试听当前语音") {
                    speech.speak("Nice to meet you! Let's practice English together.", accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                }
            }

            Section("AI 口语私教接口（OpenAI 兼容，可选）") {
                HStack {
                    Text("快捷预设：").foregroundStyle(.secondary)
                    Button("OpenAI") { store.aiConfig.baseURL = "https://api.openai.com/v1"; store.aiConfig.model = "gpt-4o-mini" }
                    Button("DeepSeek") { store.aiConfig.baseURL = "https://api.deepseek.com/v1"; store.aiConfig.model = "deepseek-chat" }
                    Button("本地 Ollama") { store.aiConfig.baseURL = "http://localhost:11434/v1"; store.aiConfig.model = "llama3.2"; store.aiConfig.apiKey = "" }
                }
                TextField("Base URL", text: $store.aiConfig.baseURL)
                TextField("Model 名称", text: $store.aiConfig.model)
                SecureField("API Key（本地 Ollama 可留空）", text: $store.aiConfig.apiKey)
                HStack {
                    Button(testing ? "测试中…" : "测试连接") { Task { await runTest() } }
                        .disabled(testing || !store.aiConfig.isConfigured)
                    if let s = testStatus { Text(s).font(.caption).foregroundStyle(s.hasPrefix("成功") ? Color.green : Color.red) }
                }
            }

            Section("数据存储说明") {
                Text("所有动态课程、500+ 词库与学习进度保存在：~/Library/Application Support/SpeakFlow/")
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
        .navigationTitle("设置")
        .padding(12)
    }

    private func importPack() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.json]
        panel.allowsMultipleSelection = true
        if panel.runModal() == .OK {
            var logs: [String] = []
            for url in panel.urls {
                do {
                    logs.append(try store.importContentPack(from: url))
                } catch {
                    logs.append("失败（\(url.lastPathComponent)）：\(error.localizedDescription)")
                }
            }
            importStatus = logs.joined(separator: " | ")
        }
    }

    private func runTest() async {
        testing = true; testStatus = nil; defer { testing = false }
        do { testStatus = "成功：\(try await AIService.testConnection(config: store.aiConfig))" }
        catch { testStatus = "失败：\(error.localizedDescription)" }
    }
}
