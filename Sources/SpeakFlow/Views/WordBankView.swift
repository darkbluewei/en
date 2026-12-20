import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct WordBankView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var searchText = ""
    @State private var selectedCategory: WordCategory? = nil
    @State private var onlyBookmarked = false
    @State private var selectedWordID: UUID? = nil
    @State private var showingAddSheet = false
    @State private var bannerMessage: String? = nil

    private var filteredWords: [WordItem] {
        store.words.filter { item in
            let matchCat = selectedCategory == nil || item.category == selectedCategory
            let matchBm = !onlyBookmarked || item.isBookmarked
            let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            let matchQ = q.isEmpty
                || item.word.lowercased().contains(q)
                || item.meaning.lowercased().contains(q)
                || item.usage.lowercased().contains(q)
                || item.detailedExplanation.lowercased().contains(q)
            return matchCat && matchBm && matchQ
        }
    }

    private var activeWord: WordItem? {
        if let id = selectedWordID, let match = filteredWords.first(where: { $0.id == id }) {
            return match
        }
        return filteredWords.first
    }

    var body: some View {
        HStack(spacing: 0) {
            // Left list panel (Apple Dictionary feel)
            VStack(spacing: 10) {
                HStack(spacing: 8) {
                    TextField("搜索词条 / 释义 / 用法…", text: $searchText)
                        .textFieldStyle(.roundedBorder)
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .sfGlassButton(prominent: true)
                    .help("新增词条")
                }

                HStack(spacing: 8) {
                    Picker("分类", selection: $selectedCategory) {
                        Text("全部分类").tag(WordCategory?.none)
                        ForEach(WordCategory.allCases) { cat in
                            Text(cat.rawValue).tag(WordCategory?.some(cat))
                        }
                    }
                    .labelsHidden()

                    Toggle(isOn: $onlyBookmarked) {
                        Image(systemName: onlyBookmarked ? "bookmark.fill" : "bookmark")
                            .foregroundStyle(onlyBookmarked ? Color.orange : Color.secondary)
                    }
                    .toggleStyle(.button)
                    .help("仅看收藏")
                }

                if let msg = bannerMessage {
                    HStack {
                        Text(msg).font(.caption)
                        Spacer()
                        Button("关闭") { bannerMessage = nil }.buttonStyle(.plain).font(.caption)
                    }
                    .padding(6)
                    .background(Color.accentColor.opacity(0.10), in: RoundedRectangle(cornerRadius: 8))
                }

                List(filteredWords, selection: $selectedWordID) { item in
                    HStack(spacing: 8) {
                        VStack(alignment: .leading, spacing: 2) {
                            HStack(spacing: 5) {
                                Text(item.word).font(.headline)
                                if item.isBookmarked {
                                    Image(systemName: "bookmark.fill").font(.caption2).foregroundStyle(Color.orange)
                                }
                            }
                            Text(item.meaning).font(.caption).foregroundStyle(.secondary).lineLimit(1)
                        }
                        Spacer()
                        Button {
                            speech.speak(item.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Image(systemName: "speaker.wave.2")
                                .font(.caption)
                                .foregroundStyle(Color.accentColor)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.vertical, 3)
                    .tag(item.id)
                    .contextMenu {
                        Button("删除词条", role: .destructive) { store.deleteWord(item) }
                    }
                }
                .scrollContentBackground(.hidden)

                HStack {
                    Button { importFile() } label: { Label("导入", systemImage: "square.and.arrow.down") }.font(.caption)
                    Spacer()
                    Button { exportFile() } label: { Label("导出备份", systemImage: "square.and.arrow.up") }.font(.caption)
                }
                .buttonStyle(.plain)
                .foregroundStyle(Color.secondary)
                .padding(.top, 2)
            }
            .padding(14)
            .frame(width: 290)

            Divider()

            // Right full dictionary detail inspector
            if let word = activeWord {
                WordDetailView(word: word)
            } else {
                VStack(spacing: 10) {
                    Image(systemName: "books.vertical").font(.system(size: 44)).foregroundStyle(.secondary)
                    Text("没有匹配的词条").font(.headline).foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .onAppear { if let t = store.targetWordID { selectedWordID = t; store.targetWordID = nil } }
        .onChange(of: store.targetWordID) { if let t = store.targetWordID { selectedWordID = t; store.targetWordID = nil } }
        .sheet(isPresented: $showingAddSheet) {
            AddWordSheet { newItem in
                store.addWord(newItem)
                selectedWordID = newItem.id
            }
        }
    }

    private func importFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.json, .commaSeparatedText]
        if panel.runModal() == .OK, let url = panel.url {
            do { bannerMessage = "成功导入 \(try store.importWords(from: url)) 条。" }
            catch { bannerMessage = "导入失败：\(error.localizedDescription)" }
        }
    }

    private func exportFile() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.json]
        panel.nameFieldStringValue = "speakflow-words-v3-backup.json"
        if panel.runModal() == .OK, let url = panel.url {
            do { try store.exportJSON(to: url); bannerMessage = "已导出词库备份。" }
            catch { bannerMessage = "导出失败：\(error.localizedDescription)" }
        }
    }
}

private struct AddWordSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var word = ""
    @State private var phoneticUS = ""
    @State private var partOfSpeech = "短语"
    @State private var meaning = ""
    @State private var detailedExplanation = ""
    @State private var usage = ""
    @State private var scenarioText = ""
    @State private var exampleEN = ""
    @State private var exampleCN = ""
    @State private var synonymText = ""
    @State private var antonymText = ""
    @State private var spokenTip = ""
    @State private var category: WordCategory = .custom
    let onSave: (WordItem) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("新增精编词条").font(.title2.bold())
            Form {
                TextField("单词或短语 *", text: $word)
                TextField("音标（可选）", text: $phoneticUS)
                TextField("词性（如 动词短语 / 名词）", text: $partOfSpeech)
                TextField("中文释义 *", text: $meaning)
                TextField("详细解释（可选）", text: $detailedExplanation)
                TextField("用法与搭配（可选）", text: $usage)
                TextField("使用场景（逗号分隔）", text: $scenarioText)
                TextField("英文例句（可选）", text: $exampleEN)
                TextField("例句翻译（可选）", text: $exampleCN)
                TextField("近义词（可选，逗号分隔）", text: $synonymText)
                TextField("反义词（可选，逗号分隔）", text: $antonymText)
                TextField("发音提示（可选）", text: $spokenTip)
                Picker("分类", selection: $category) {
                    ForEach(WordCategory.allCases) { cat in Text(cat.rawValue).tag(cat) }
                }
            }
            .formStyle(.grouped)
            HStack {
                Spacer()
                Button("取消") { dismiss() }
                Button("保存") {
                    let scens = scenarioText.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
                    let syns = synonymText.split(separator: ",").map { RelatedExpression(english: $0.trimmingCharacters(in: .whitespaces), meaning: "", nuance: "") }.filter { !$0.english.isEmpty }
                    let ants = antonymText.split(separator: ",").map { RelatedExpression(english: $0.trimmingCharacters(in: .whitespaces), meaning: "", nuance: "") }.filter { !$0.english.isEmpty }
                    let ex = exampleEN.trimmingCharacters(in: .whitespaces).isEmpty ? [] : [UsageExample(english: exampleEN, chinese: exampleCN, context: "自定义例句")]
                    onSave(WordItem(word: word, phoneticUS: phoneticUS, partOfSpeech: partOfSpeech, meaning: meaning, detailedExplanation: detailedExplanation, usage: usage, scenarios: scens, examples: ex, synonyms: syns, antonyms: ants, spokenTip: spokenTip, category: category))
                    dismiss()
                }
                .sfGlassButton(prominent: true)
                .disabled(word.trimmingCharacters(in: .whitespaces).isEmpty || meaning.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding(20)
        .frame(width: 520, height: 600)
    }
}
