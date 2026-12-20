# SpeakFlow v2.0 — macOS 原生初学者英语口语教学软件

从零基础词汇到语法、场景口语、综合练习与趣味小游戏的完整原生 macOS 学习应用，零第三方依赖，专为 **macOS 27 Golden Gate**（兼容 macOS 14+ / GitHub Actions `macos-latest`）打造。

## 核心模块

1. **学习首页（Dashboard）**：XP 经验值与等级、今日学习路线卡片、连续打卡与各模块进度一览。
2. **基础课堂（Foundation）**：完整收录**基数词（0–1000）**、**序数词（1st–31st）**、**星期（Mon–Sun）**、**月份与四季**、**时间与日期表达**、**高频问候生存句**，点击即朗读，附音标与用法说明。
3. **语法与用法（Grammar）**：6 节初学者核心语法课（`be 动词`、`一般现在时与三单`、`时间/地点介词 in/on/at`、`冠词 a/an/the`、`Wh- 特殊疑问句`、`情态动词 can/could/would`），含结构公式、易错对比与可点击朗读的例句。
4. **场景对话（Scenarios）**：5 套生活高频情景剧本（初见打招呼、咖啡店点餐、问路与打车、酒店入住、职场简单沟通），支持逐句点读与**实时麦克风跟读打分**。
5. **综合练习（Quiz Center）**：支持**选择题**、**填空题**、**判断题**与**错题本重练**，自动判分、评级、即时解析并奖励 XP。
6. **趣味游戏乐园（Games Hub）**：
   - **单词配对消消乐**：中英文配对消除，计时与连击加分。
   - **句子拼装大师**：打乱的英文词块拼出正确口语句子，练语法与语序。
   - **听力闪电战**：系统朗读英文，限速抢答正确含义，连击倍率计分。
7. **今日背词（SM-2 记忆曲线）**、**口语跟读工作台**、**AI 口语私教（OpenAI/DeepSeek/Ollama）**、**词库管理（增删/导入 CSV/JSON/导出备份）**与**学习统计**。

## 更新到你的 GitHub 仓库并编译

1. 解压 `SpeakFlow-v2-macOS.zip`。
2. 把里面的 `Package.swift`、`Sources`、`Scripts`、`README.md`（以及隐藏目录 `.github/workflows/build.yml`）覆盖上传到你的 GitHub 仓库并 **Commit changes**。
3. 打开 **Actions** 页面，等待 `Build SpeakFlow (macOS)` 变绿后下载 `SpeakFlow-v2-macOS-arm64-app`（推荐，体积更小）或 `dmg`。
4. 解压并拖入「应用程序」文件夹，首次打开如提示未签名，在终端执行一次：
   ```bash
   xattr -cr /Applications/SpeakFlow.app
   ```
