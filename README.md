# SpeakFlow — macOS 原生英语口语与背单词应用（方案三：AI 私教增强版）

基于 **Swift + SwiftUI + Swift Package Manager** 构建，零第三方依赖，专为 **macOS 27 Golden Gate**（兼容 macOS 15+）设计。无需本地 Xcode，推送到 GitHub 即可由 GitHub Actions 自动编译为 `.app` 与 `.dmg`。

## 功能一览

- **今日背词（间隔重复）**：闪卡翻转、美音/英音原生朗读与语速调节、简化 SM-2 记忆曲线（忘了 / 模糊 / 记住了）。
- **口语跟读打分**：调用 macOS 原生 `AVAudioEngine` + `SFSpeechRecognizer`，逐词高亮匹配与偏差并计算准确度百分比。
- **AI 口语私教**：支持任意 OpenAI 兼容接口（OpenAI、DeepSeek、OpenRouter、SiliconFlow 或本地 Ollama），内置 5 种口语情景对话、语法纠错润色，以及「用今日单词生成对话」。
- **词库管理**：搜索筛选、手动增删、导入 CSV / JSON 词表、导出 JSON 备份。
- **学习统计**：连续打卡天数、已掌握词数、今日待复习、跟读平均准确度。

## 在 GitHub 上编译步骤

1. 在 GitHub 上新建一个仓库（Public 或 Private 均可）。
2. 将本压缩包解压后的所有文件（**注意保留隐藏目录 `.github/workflows/build.yml`**）上传到仓库根目录并推送到 `main` 分支。
3. 打开仓库的 **Actions** 标签页，等待 `Build SpeakFlow (macOS)` 任务完成（通常 1–2 分钟）。
4. 在任务结果页面底部的 **Artifacts** 中下载 `SpeakFlow-macOS-arm64-dmg` 或 `SpeakFlow-macOS-arm64-app`。

## 首次在 Mac 上打开（解除未签名提示）

GitHub Actions 编译出的应用采用临时签名（ad-hoc signing），首次打开如遇「无法验证开发者」提示：

1. 将 `SpeakFlow.app` 拖入「应用程序（Applications）」文件夹。
2. 打开「终端（Terminal）」，执行一次：
   ```bash
   xattr -cr /Applications/SpeakFlow.app
   ```
3. 双击即可正常打开，首次使用跟读时按提示允许**麦克风**与**语音识别**权限。

## 关于 macOS 27 与 GitHub Actions 说明

本工程使用 `platforms: [.macOS(.v15)]` 与 `swift-tools-version: 5.10`，这样既可以在当前 GitHub Actions 的 `macos-latest`（macOS 26 / Xcode 26.6）上稳定一次编译通过，也能在你的 **macOS 27 Golden Gate** 系统上原生流畅运行。未来 GitHub Actions 推出 `macos-27` 镜像后，将 `.github/workflows/build.yml` 中的 `runs-on: macos-latest` 改为 `macos-27` 即可自动切换最新 SDK。

## 配置 AI 口语私教（可选）

不填 API Key 也能 100% 离线使用背词、朗读、录音与跟读打分。如需开启 AI 对话：

- 打开应用左侧「设置」页。
- 一键选择预设（OpenAI / DeepSeek / 本地 Ollama），或手动填写兼容接口的 Base URL、Model 与 API Key。
- 点击「测试连接」验证通过即可开始对话。
