import SwiftUI

struct StatsView: View {
    @EnvironmentObject private var store: DataStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("学习统计")
                        .font(.largeTitle.bold())
                    Text("坚持每天开口 5 分钟，进步最明显。")
                        .foregroundStyle(.secondary)
                }

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                    StatCard(title: "连续打卡", value: "\(store.stats.streakDays) 天", icon: "flame.fill", tint: .orange)
                    StatCard(title: "已掌握词数", value: "\(store.masteredCount)", icon: "checkmark.seal.fill", tint: .green)
                    StatCard(title: "累计复习", value: "\(store.stats.totalReviews)", icon: "repeat", tint: .blue)
                    StatCard(title: "平均跟读准确度", value: "\(store.stats.averageScore)%", icon: "waveform", tint: .purple)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("各分类掌握进度")
                        .font(.headline)

                    ForEach(WordCategory.allCases) { category in
                        let items = store.words.filter { $0.category == category }
                        if !items.isEmpty {
                            let mastered = items.filter { $0.isMastered }.count
                            let ratio = Double(mastered) / Double(items.count)
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(category.rawValue)
                                    Spacer()
                                    Text("\(mastered) / \(items.count)")
                                        .foregroundStyle(.secondary)
                                        .font(.caption)
                                }
                                ProgressView(value: ratio)
                            }
                        }
                    }
                }
                .padding(20)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
            }
            .padding(28)
        }
    }
}

private struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let tint: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(tint)
            Text(value)
                .font(.system(size: 28, weight: .bold, design: .rounded))
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
    }
}
