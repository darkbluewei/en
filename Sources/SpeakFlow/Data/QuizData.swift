import Foundation

enum QuizData {
    static let allQuestions: [QuizQuestion] = [
        QuizQuestion(id: "mc-1", type: .multipleChoice, category: "基础数字", prompt: "数字「40」的正确英语拼写是哪一个？", audioText: "forty", options: ["fourty", "forty", "forteen", "fourteen"], correctAnswer: "forty", explanation: "40 的拼写里没有字母 u，正确写法是 forty；fourteen 是 14。"),
        QuizQuestion(id: "mc-2", type: .multipleChoice, category: "序数词", prompt: "「五月十二日」正确的序数词缩写是？", audioText: "May twelfth", options: ["May 12nd", "May 12st", "May 12th", "May 12rd"], correctAnswer: "May 12th", explanation: "11、12、13 的序数词都以 th 结尾（eleventh / twelfth / thirteenth）。"),
        QuizQuestion(id: "mc-3", type: .multipleChoice, category: "星期与月份", prompt: "下列哪一个单词代表「星期三」？", audioText: "Wednesday", options: ["Tuesday", "Thursday", "Wednesday", "Saturday"], correctAnswer: "Wednesday", explanation: "Wednesday 是星期三（中间 d 不发音）；Tuesday 周二，Thursday 周四。"),
        QuizQuestion(id: "mc-4", type: .multipleChoice, category: "语法介词", prompt: "We have an English class ___ Monday morning.", audioText: "We have an English class on Monday morning.", options: ["in", "on", "at", "to"], correctAnswer: "on", explanation: "具体到某一天或某一天的上午/下午/晚上（Monday morning），用介词 on。"),
        QuizQuestion(id: "mc-5", type: .multipleChoice, category: "语法冠词", prompt: "It takes about ___ hour to get to the airport.", audioText: "It takes about an hour to get to the airport.", options: ["a", "an", "the", "不填"], correctAnswer: "an", explanation: "hour 首字母 h 不发音，以元音 /aʊ/ 开头，所以用 an。"),
        QuizQuestion(id: "mc-6", type: .multipleChoice, category: "场景口语", prompt: "咖啡店想说「我要打包带走」，北美最地道的是？", audioText: "to go", options: ["to out", "for leave", "to go", "take out away"], correctAnswer: "to go", explanation: "北美点餐常用 for here（堂食）或 to go（打包带走）。"),
        QuizQuestion(id: "mc-7", type: .multipleChoice, category: "基础时间", prompt: "「八点四十五分」还可以怎么表达？", audioText: "a quarter to nine", options: ["a quarter past eight", "a quarter to nine", "half past eight", "a quarter to eight"], correctAnswer: "a quarter to nine", explanation: "8:45 距离 9 点差一刻钟（15 分钟），是 a quarter to nine。"),
        QuizQuestion(id: "mc-8", type: .multipleChoice, category: "日常表达", prompt: "对方说 Thanks for your help! 哪个回答最自然？", audioText: "No worries at all!", options: ["No worries at all!", "Nothing.", "No thanks.", "Never mind me."], correctAnswer: "No worries at all!", explanation: "No worries / You're welcome / Anytime 都是非常友好的回应。"),
        QuizQuestion(id: "mc-9", type: .multipleChoice, category: "短语搭配", prompt: "「别算我了，我不去了」英语怎么说？", audioText: "count me out", options: ["count me in", "count me out", "count me off", "count me on"], correctAnswer: "count me out", explanation: "count me in 是算我一个，反义表达是 count me out。"),
        QuizQuestion(id: "mc-10", type: .multipleChoice, category: "职场短语", prompt: "「我一会儿把方案一步步带你过一遍」最地道的是？", audioText: "walk you through the plan", options: ["walk you through the plan", "run you off the plan", "jump you in the plan", "take you out the plan"], correctAnswer: "walk you through the plan", explanation: "walk sb. through sth. 表示耐心逐步讲解。"),
        QuizQuestion(id: "mc-11", type: .multipleChoice, category: "过去时", prompt: "I ___ to Beijing yesterday.", audioText: "I went to Beijing yesterday.", options: ["go", "goes", "went", "gone"], correctAnswer: "went", explanation: "yesterday 表示过去时间，go 的不规则过去式是 went。"),
        QuizQuestion(id: "mc-12", type: .multipleChoice, category: "词义辨析", prompt: "下列哪一项是 grab a bite 的近义表达？", audioText: "grab something to eat", options: ["grab something to eat", "skip a meal", "catch a flight", "take a nap"], correctAnswer: "grab something to eat", explanation: "grab a bite = 随便吃点东西，与 grab something to eat 近义。"),

        QuizQuestion(id: "fb-1", type: .fillBlank, category: "语法介词", prompt: "My birthday is ___ February. (in / on / at)", audioText: "My birthday is in February.", options: ["in", "on", "at", "for"], correctAnswer: "in", explanation: "只说月份没有具体日期时用介词 in。"),
        QuizQuestion(id: "fb-2", type: .fillBlank, category: "语法 be 动词", prompt: "She ___ very happy with the result. (am / is / are)", audioText: "She is very happy with the result.", options: ["am", "is", "are", "be"], correctAnswer: "is", explanation: "第三人称单数 she 搭配 is。"),
        QuizQuestion(id: "fb-3", type: .fillBlank, category: "语法三单", prompt: "He ___ in a coffee shop near the station. (work / works)", audioText: "He works in a coffee shop near the station.", options: ["work", "works", "working", "to work"], correctAnswer: "works", explanation: "一般现在时中主语 he 是三单，肯定句动词加 s。"),
        QuizQuestion(id: "fb-4", type: .fillBlank, category: "礼貌请求", prompt: "Could you ___ me through the plan? (walk / walks / to walk)", audioText: "Could you walk me through the plan?", options: ["walk", "walks", "to walk", "walking"], correctAnswer: "walk", explanation: "情态动词 Could 后接动词原形 walk。"),
        QuizQuestion(id: "fb-5", type: .fillBlank, category: "基础时间", prompt: "I usually wake up ___ seven o'clock. (in / on / at)", audioText: "I usually wake up at seven o'clock.", options: ["in", "on", "at", "to"], correctAnswer: "at", explanation: "精确到几点几分的时间点前面要用 at。"),
        QuizQuestion(id: "fb-6", type: .fillBlank, category: "疑问句", prompt: "___ is this jacket? — It's fifty dollars.", audioText: "How much is this jacket?", options: ["How many", "How much", "How long", "What time"], correctAnswer: "How much", explanation: "询问价格用 How much；询问数量用 How many。"),
        QuizQuestion(id: "fb-7", type: .fillBlank, category: "短语介词", prompt: "It depends ___ the weather tomorrow.", audioText: "It depends on the weather tomorrow.", options: ["of", "in", "on", "at"], correctAnswer: "on", explanation: "depend 永远搭配介词 on，表示「取决于」。"),
        QuizQuestion(id: "fb-8", type: .fillBlank, category: "现在进行时", prompt: "I'm ___ on it right now. (work / working / worked)", audioText: "I'm working on it right now.", options: ["work", "working", "worked", "works"], correctAnswer: "working", explanation: "be 动词 am + 动词-ing 构成现在进行时。"),

        QuizQuestion(id: "tf-1", type: .trueFalse, category: "语法介词", prompt: "这句话语法正确吗：「See you on tomorrow!」", audioText: "See you tomorrow!", options: ["正确", "错误"], correctAnswer: "错误", explanation: "tomorrow / today / yesterday 前面不能加介词 on，正确说法是 See you tomorrow!"),
        QuizQuestion(id: "tf-2", type: .trueFalse, category: "语法三单", prompt: "这句话语法正确吗：「Does she like coffee?」", audioText: "Does she like coffee?", options: ["正确", "错误"], correctAnswer: "正确", explanation: "疑问句借助了 Does，后面动词 like 恢复原形，语法完全正确！"),
        QuizQuestion(id: "tf-3", type: .trueFalse, category: "基础星期", prompt: "星期单词 Wednesday 中间的字母 d 需要大声读出来。", audioText: "Wednesday", options: ["正确", "错误"], correctAnswer: "错误", explanation: "Wednesday 里的 d 是不发音的，标准读音是 /ˈwɛnzdeɪ/。"),
        QuizQuestion(id: "tf-4", type: .trueFalse, category: "礼貌请求", prompt: "这句话语法正确吗：「I'd like a table for two, please.」", audioText: "I'd like a table for two, please.", options: ["正确", "错误"], correctAnswer: "正确", explanation: "I'd like (= I would like) 是餐厅订位/点餐最地道的礼貌句型。"),
        QuizQuestion(id: "tf-5", type: .trueFalse, category: "基础数字", prompt: "序数词「第 21」写作 twenty-oneth（21th）。", audioText: "twenty-first", options: ["正确", "错误"], correctAnswer: "错误", explanation: "正确写法是 twenty-first（缩写 21st）。"),
        QuizQuestion(id: "tf-6", type: .trueFalse, category: "冠词用法", prompt: "这句话语法正确吗：「I very hungry right now.」", audioText: "I am very hungry right now.", options: ["正确", "错误"], correctAnswer: "错误", explanation: "hungry 是形容词，英语里不能少了 be 动词，应该说 I am very hungry right now。"),
        QuizQuestion(id: "tf-7", type: .trueFalse, category: "过去时", prompt: "这句话语法正确吗：「Did you saw him yesterday?」", audioText: "Did you see him yesterday?", options: ["正确", "错误"], correctAnswer: "错误", explanation: "助动词 Did 已经体现过去时，后面的动词必须恢复原形 see。")
    ]

    static let sentencePuzzles: [SentencePuzzle] = [
        SentencePuzzle(chinese: "我准备好点餐了。", words: ["I'm", "ready", "to", "order."], tip: "be ready to do = 准备好做某事"),
        SentencePuzzle(chinese: "请问您能说慢一点吗？", words: ["Could", "you", "speak", "more", "slowly?"], tip: "Could you + 动词原形 更礼貌"),
        SentencePuzzle(chinese: "我们周三下午见吧。", words: ["Let's", "meet", "on", "Wednesday", "afternoon."], tip: "具体到某天下午用 on"),
        SentencePuzzle(chinese: "我的生日在二月。", words: ["My", "birthday", "is", "in", "February."], tip: "月份前用介词 in"),
        SentencePuzzle(chinese: "这件夹克多少钱？", words: ["How", "much", "is", "this", "jacket?"], tip: "问价格用 How much"),
        SentencePuzzle(chinese: "请给我一杯冰美式打包带走。", words: ["Can", "I", "get", "an", "iced", "americano", "to", "go?"], tip: "iced 元音开头用 an"),
        SentencePuzzle(chinese: "我每天早上练英语。", words: ["I", "practice", "English", "every", "morning."], tip: "every morning 前不加介词"),
        SentencePuzzle(chinese: "电影开始前我们随便吃点吧。", words: ["Let's", "grab", "a", "bite", "before", "the", "movie."], tip: "grab a bite 随便吃点"),
        SentencePuzzle(chinese: "开始前我们先确保大家想法一致。", words: ["Let's", "make", "sure", "we're", "on", "the", "same", "page."], tip: "on the same page 达成共识"),
        SentencePuzzle(chinese: "可以把我在正门附近放下吗？", words: ["Could", "you", "drop", "me", "off", "at", "the", "entrance?"], tip: "drop me off 把我放下")
    ]
}
