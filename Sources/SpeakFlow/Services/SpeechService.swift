import Foundation
import AVFoundation
import Speech

@MainActor
final class SpeechService: NSObject, ObservableObject {
    @Published var isSpeaking = false
    @Published var isRecording = false
    @Published var recognizedText = ""
    @Published var statusMessage = ""
    @Published var diffTokens: [WordDiffToken] = []
    @Published var lastScore: Int? = nil

    private let synthesizer = AVSpeechSynthesizer()
    private let audioEngine = AVAudioEngine()
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var activeLocale = Locale(identifier: "en-US")

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    // MARK: - Text to Speech

    func speak(_ text: String, accent: String = "en-US", rate: Double = 0.48) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: accent) ?? AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = Float(rate)
        utterance.pitchMultiplier = 1.0
        isSpeaking = true
        synthesizer.speak(utterance)
    }

    func stopSpeaking() {
        synthesizer.stopSpeaking(at: .immediate)
        isSpeaking = false
    }

    // MARK: - Speech Recognition

    func toggleRecording(accent: String = "en-US", targetText: String? = nil) {
        if isRecording {
            stopRecording(targetText: targetText)
        } else {
            startRecording(accent: accent)
        }
    }

    func startRecording(accent: String = "en-US") {
        stopSpeaking()
        activeLocale = Locale(identifier: accent)
        recognizedText = ""
        diffTokens = []
        lastScore = nil
        statusMessage = "正在请求语音权限…"

        SFSpeechRecognizer.requestAuthorization { [weak self] authStatus in
            Task { @MainActor in
                guard let self = self else { return }
                guard authStatus == .authorized else {
                    self.statusMessage = "请在「系统设置 → 隐私与安全性 → 语音识别」中允许 SpeakFlow。"
                    return
                }
                self.beginAudioCapture()
            }
        }
    }

    private func beginAudioCapture() {
        recognitionTask?.cancel()
        recognitionTask = nil

        guard let recognizer = SFSpeechRecognizer(locale: activeLocale), recognizer.isAvailable else {
            statusMessage = "当前系统语音识别暂不可用，请确认网络连接或系统语音包。"
            return
        }

        let request = SFSpeechAudioBufferRecognitionRequest()
        request.shouldReportPartialResults = true
        recognitionRequest = request

        let inputNode = audioEngine.inputNode
        let format = inputNode.outputFormat(forBus: 0)
        inputNode.removeTap(onBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
            request.append(buffer)
        }

        audioEngine.prepare()
        do {
            try audioEngine.start()
            isRecording = true
            statusMessage = "正在聆听… 读完后点击停止"
        } catch {
            statusMessage = "无法启动麦克风：\(error.localizedDescription)"
            cleanupAudio()
            return
        }

        recognitionTask = recognizer.recognitionTask(with: request) { [weak self] result, error in
            Task { @MainActor in
                guard let self = self else { return }
                if let result = result {
                    self.recognizedText = result.bestTranscription.formattedString
                }
                if error != nil || (result?.isFinal == true) {
                    if self.isRecording {
                        self.cleanupAudio()
                    }
                }
            }
        }
    }

    func stopRecording(targetText: String? = nil) {
        cleanupAudio()
        if let target = targetText, !target.isEmpty {
            let result = Self.evaluate(target: target, spoken: recognizedText)
            diffTokens = result.tokens
            lastScore = result.score
            statusMessage = "跟读完成，准确度 \(result.score)%"
        } else {
            statusMessage = recognizedText.isEmpty ? "未识别到语音，请靠近麦克风重试。" : "识别完成"
        }
    }

    private func cleanupAudio() {
        if audioEngine.isRunning {
            audioEngine.stop()
        }
        audioEngine.inputNode.removeTap(onBus: 0)
        recognitionRequest?.endAudio()
        recognitionRequest = nil
        recognitionTask?.cancel()
        recognitionTask = nil
        isRecording = false
    }

    // MARK: - Word-level Evaluation

    static func normalizeTokens(_ text: String) -> [String] {
        let lower = text.lowercased()
        let cleaned = lower.replacingOccurrences(of: "[^a-z0-9'\\s]", with: " ", options: .regularExpression)
        return cleaned.split(whereSeparator: { $0.isWhitespace }).map(String.init)
    }

    static func evaluate(target: String, spoken: String) -> (tokens: [WordDiffToken], score: Int) {
        let expected = normalizeTokens(target)
        let actual = normalizeTokens(spoken)
        guard !expected.isEmpty else { return ([], 0) }
        guard !actual.isEmpty else {
            return (expected.map { WordDiffToken(text: $0, status: .missed) }, 0)
        }

        // Order-aware greedy matching within a small lookahead window
        var tokens: [WordDiffToken] = []
        var actualIndex = 0
        var matchedCount = 0

        for word in expected {
            var foundIdx: Int? = nil
            let upperBound = min(actual.count, actualIndex + 4)
            if actualIndex < upperBound {
                for j in actualIndex..<upperBound {
                    if actual[j] == word {
                        foundIdx = j
                        break
                    }
                }
            }

            if let idx = foundIdx {
                matchedCount += 1
                tokens.append(WordDiffToken(text: word, status: .matched))
                actualIndex = idx + 1
            } else {
                tokens.append(WordDiffToken(text: word, status: .missed))
            }
        }

        let score = Int(round((Double(matchedCount) / Double(expected.count)) * 100.0))
        return (tokens, score)
    }
}

extension SpeechService: AVSpeechSynthesizerDelegate {
    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in
            self.isSpeaking = false
        }
    }

    nonisolated func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in
            self.isSpeaking = false
        }
    }
}
