import SwiftUI
import AppKit
import UniformTypeIdentifiers

struct WordBankView: View {
    @EnvironmentObject private var store: DataStore
    @EnvironmentObject private var speech: SpeechService

    @State private var searchText = ""
    @State private var selectedCategory: WordCategory? = nil
    @State private var showingAddSheet = false
    @State private var bannerMessage: String? = nil

    private var filteredWords: [WordItem] {
        store.words.filter { item in
            let matchCategory = selectedCategory == nil || item.category == selectedCategory
            let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            let matchSearch = q.isEmpty
                || item.word.lowercased().contains(q)
                || item.meaning.lowercased().contains(q)
                || item.exampleSentence.lowercased().contains(q)
            return matchCategory && matchSearch
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 10) {
                Text("词库管理")
                    .font(.title.bold())
                Spacer()
                Button {
                    showingAddSheet = true
                } label: {
                    Label("新增词条", systemImage: "plus")
                }
                .buttonStyle(.borderedProminent)

                Button {
                    importFile()
                } label: {
                    Label("导入 CSV/JSON", systemImage: "square.and.arrow.down")
                }
                .buttonStyle(.bordered)

                Button {
                    exportFile()
                } label: {
                    Label("导出备份", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(.bordered)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)

            HStack(spacing: 10) {
                TextField("搜索单词、释义或例句…", text: $searchText)
                    .textFieldStyle(.roundedBorder)

                Picker("分类", selection: $selectedCategory) {
                    Text("全部").tag(WordCategory?.none)
                    ForEach(WordCategory.allCases) { cat in
                        Text(cat.rawValue).tag(WordCategory?.some(cat))
                    }
                }
                .frame(width: 150)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 10)

            if let bannerMessage = bannerMessage {
                HStack {
                    Text(bannerMessage)
                        .font(.caption)
                    Spacer()
                    Button("关闭") { self.bannerMessage = nil }
                        .buttonStyle(.plain)
                        .font(.caption)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 6)
                .background(Color.accentColor.opacity(0.10))
            }

            Table(filteredWords) {
                TableColumn("单词 / 短语") { item in
                    HStack(spacing: 6) {
                        Button {
                            speech.speak(item.word, accent: store.aiConfig.preferredAccent, rate: store.aiConfig.speechRate)
                        } label: {
                            Image(systemName: "speaker.wave.2")
                        }
                        .buttonStyle(.plain)
                        Text(item.word).bold()
                    }
                }
                TableColumn("释义", value: \.meaning)
                TableColumn("分类") { item in
                    Text(item.category.rawValue)
                }
                TableColumn("掌握状态") { item in
                    Text(item.isMastered ? "已掌握" : (item.isDue ? "待复习" : "学习中"))
                        .foregroundStyle(item.isMastered ? .green : (item.isDue ? .orange : .secondary))
                }
                TableColumn("操作") { item in
                    Button(role: .destructive) {
                        store.deleteWord(item)
                    } label: {
                        Image(systemName: "trash")
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .sheet(isPresented: $showingAddSheet) {
            AddWordSheet { newWord in
                store.addWord(newWord)
            }
        }
    }

    private func importFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.json, .commaSeparatedText]
        panel.allowsMultipleSelection = false
        if panel.runModal() == .OK, let url = panel.url {
            do {
                let count = try store.importWords(from: url)
                bannerMessage = "成功导入 \(count) 条新词条。"
            } catch {
                bannerMessage = "导入失败：\(error.localizedDescription)"
            }
        }
    }

    private func exportFile() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.json]
        panel.nameFieldStringValue = "speakflow-words-backup.json"
        if panel.runModal() == .OK, let url = panel.url {
            do {
                try store.exportJSON(to: url)
                bannerMessage = "已导出词库备份。"
            } catch {
                bannerMessage = "导出失败：\(error.localizedDescription)"
            }
        }
    }
}

private struct AddWordSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var word = ""
    @State private var phonetic = ""
    @State private var meaning = ""
    @State private var exampleSentence = ""
    @State private var exampleTranslation = ""
    @State private var spokenTip = ""
    @State private var category: WordCategory = .custom

    let onSave: (WordItem) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("新增词条")
                .font(.title2.bold())

            Form {
                TextField("单词或短语 *", text: $word)
                TextField("音标（可选）", text: $phonetic)
                TextField("中文释义 *", text: $meaning)
                TextField("英文例句（可选）", text: $exampleSentence)
                TextField("例句翻译（可选）", text: $exampleTranslation)
                TextField("口语连读/发音提示（可选）", text: $spokenTip)
                Picker("分类", selection: $category) {
                    ForEach(WordCategory.allCases) { cat in
                        Text(cat.rawValue).tag(cat)
                    }
                }
            }
            .formStyle(.grouped)

            HStack {
                Spacer()
                Button("取消") { dismiss() }
                Button("保存") {
                    let item = WordItem(
                        word: word.trimmingCharacters(in: .whitespaces),
                        phonetic: phonetic.trimmingCharacters(in: .whitespaces),
                        meaning: meaning.trimmingCharacters(in: .whitespaces),
                        exampleSentence: exampleSentence.trimmingCharacters(in: .whitespaces),
                        exampleTranslation: exampleTranslation.trimmingCharacters(in: .whitespaces),
                        spokenTip: spokenTip.trimmingCharacters(in: .whitespaces),
                        category: category
                    )
                    onSave(item)
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
                .disabled(word.trimmingCharacters(in: .whitespaces).isEmpty || meaning.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding(20)
        .frame(width: 460)
    }
}
