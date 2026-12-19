import SwiftUI

struct AITutorView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var scenario: PracticeScenario = .casual
    @State private var messages: [ChatMessage] = []
    @State private var inputText = ""
    @State private var isLoading = false
    @State private var errorMessage: String? = nil

    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 3) {
                    Text("AI 口语私教")
                        .font(.title.bold())
                    Text(store.aiConfig.isConfigured ? "已连接：\(store.aiConfig.model)" : "未配置接口（请先到左侧「设置」填入 API Key 或 Ollama 地址）")
                        .font(.caption)
                        .foregroundStyle(store.aiConfig.isConfigured ? .green : .orange)
                }

                Spacer()

                Picker("情景", selection: $scenario) {
                    ForEach(PracticeScenario.allCases) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
                .frame(width: 140)

                Button {
                    Task { await generateTodayDialogue() }
                } label: {
                    Label("用今日词编对话", systemImage: "wand.and.stars")
                }
                .buttonStyle(.bordered)
                .disabled(!store.aiConfig.isConfigured || isLoading)

                Button {
                    messages.removeAll()
                    errorMessage = nil
                } label: {
                    Image(systemName: "trash")
                }
                .help("清空对话")
                .buttonStyle(.bordered)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)

            Divider()

            // Chat history
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 14) {
                        if messages.isEmpty {
                            VStack(spacing: 10) {
                                Image(systemName: "sparkles.bubble.fill")
                                    .font(.system(size: 44))
                                    .foregroundStyle(Color.accentColor.opacity(0.6))
                                Text("选择右上角情景，开始英语自由对话")
                                    .font(.headline)
                                Text("你可以打字，也可以点击输入框左侧麦克风直接开口说。AI 会给出回复并附带中文【表达建议】。")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                                    .frame(maxWidth: 440)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 80)
                        }

                        ForEach(messages) { msg in
                            HStack(alignment: .top) {
                                if msg.role == .user { Spacer(minLength: 60) }

                                VStack(alignment: msg.role == .user ? .trailing : .leading, spacing: 6) {
                                    Text(msg.content)
                                        .font(.body)
                                        .textSelection(.enabled)
                                        .padding(12)
                                        .background(
                                            msg.role == .user
                                                ? Color.accentColor.opacity(0.18)
                                                : Color.secondary.opacity(0.10),
                                            in: RoundedRectangle(cornerRadius: 14)
                                        )

                                    if msg.role == .assistant {
                                        Button {
                                            speech.speak(msg.content, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                                        } label: {
                                            Label("朗读", systemImage: "speaker.wave.2")
                                                .font(.caption)
                                        }
                                        .buttonStyle(.plain)
                                        .foregroundStyle(.secondary)
                                    }
                                }
                                .id(msg.id)

                                if msg.role == .assistant { Spacer(minLength: 60) }
                            }
                        }

                        if isLoading {
                            HStack(spacing: 8) {
                                ProgressView().controlSize(.small)
                                Text("AI 正在思考…")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.leading, 6)
                        }
                    }
                    .padding(20)
                }
                .onChange(of: messages.count) {
                    if let last = messages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
            }

            if let errorMessage = errorMessage {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Text(errorMessage)
                        .font(.caption)
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 6)
                .background(Color.orange.opacity(0.08))
            }

            Divider()

            // Input bar
            HStack(spacing: 10) {
                Button {
                    if speech.isRecording {
                        speech.stopRecording()
                        if !speech.recognizedText.isEmpty {
                            inputText = speech.recognizedText
                        }
                    } else {
                        speech.startRecording(accent: store.aiConfig.preferredAccent)
                    }
                } label: {
                    Image(systemName: speech.isRecording ? "stop.circle.fill" : "mic.fill")
                        .font(.title3)
                        .foregroundStyle(speech.isRecording ? .red : .accentColor)
                }
                .buttonStyle(.bordered)
                .help(speech.isRecording ? "停止录音并填入文本" : "语音输入英文")

                TextField(speech.isRecording ? "正在聆听…" : "输入你想说的英文（按回车发送）…", text: $inputText)
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        Task { await sendMessage() }
                    }

                Button("发送") {
                    Task { await sendMessage() }
                }
                .buttonStyle(.borderedProminent)
                .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || isLoading)
            }
            .padding(14)
        }
    }

    private func sendMessage() async {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        inputText = ""
        errorMessage = nil

        let userMsg = ChatMessage(role: .user, content: text)
        messages.append(userMsg)
        isLoading = true
        defer { isLoading = false }

        do {
            let reply = try await AIService.chat(
                config: store.aiConfig,
                systemPrompt: scenario.systemPrompt,
                history: messages.dropLast(),
                userMessage: text
            )
            messages.append(ChatMessage(role: .assistant, content: reply))
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private func generateTodayDialogue() async {
        let words = store.dueWords.isEmpty
            ? store.words.prefix(5).map { $0.word }
            : store.dueWords.prefix(5).map { $0.word }
        guard !words.isEmpty else { return }

        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let dialogue = try await AIService.generateDialogue(config: store.aiConfig, words: words)
            messages.append(ChatMessage(role: .assistant, content: "【今日生词情景对话】\n" + dialogue))
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
