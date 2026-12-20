import Foundation

enum GrammarData {
    static let lessons: [GrammarLesson] = [
        GrammarLesson(
            id: "be-verbs", title: "1. be 动词（am / is / are）",
            subtitle: "英语里最基础的「是 / 在 / 处于某种状态」", levelTag: "入门核心",
            formula: "主语 + am / is / are + 名词 / 形容词 / 地点",
            explanation: "be 动词随主语变化，用于表示身份、状态和位置。英语形容词作表语时不能少了 be 动词。",
            usagePoints: ["I → am（缩写 I'm）", "he / she / it / 单数 → is（he's / she's / it's）", "you / we / they / 复数 → are（you're / we're / they're）", "否定：be 动词后加 not；疑问：be 动词提前"],
            mistakes: [
                .init(wrong: "I very busy today.", right: "I am very busy today.", note: "形容词前必须有 be 动词。"),
                .init(wrong: "She are a teacher.", right: "She is a teacher.", note: "三单 she 配 is。")
            ],
            examples: [
                .init(english: "I'm ready to order.", chinese: "我准备好点餐了。"),
                .init(english: "He is from Shanghai.", chinese: "他来自上海。"),
                .init(english: "Are you free this Friday?", chinese: "你这周五有空吗？")
            ]
        ),
        GrammarLesson(
            id: "present-simple", title: "2. 一般现在时与「三单」",
            subtitle: "描述日常习惯、规律与长期事实", levelTag: "入门核心",
            formula: "主语 + 动词原形（或第三人称单数 + s/es）",
            explanation: "谈习惯和客观事实时用一般现在时；主语是 he/she/it 时，肯定句动词必须加 s/es。",
            usagePoints: ["I/you/we/they + 动词原形", "he/she/it + 动词 s/es（works, watches, goes）", "否定：don't / doesn't + 动词原形", "疑问：Do / Does + 主语 + 动词原形"],
            mistakes: [
                .init(wrong: "He work in a bank.", right: "He works in a bank.", note: "he 是三单，要加 s。"),
                .init(wrong: "Does she likes music?", right: "Does she like music?", note: "有了 Does 后动词变回原形。")
            ],
            examples: [
                .init(english: "I practice English every morning.", chinese: "我每天早上练英语。"),
                .init(english: "She works near the park.", chinese: "她在公园附近工作。"),
                .init(english: "Do you want some water?", chinese: "你想喝点水吗？")
            ]
        ),
        GrammarLesson(
            id: "present-continuous", title: "3. 现在进行时（正在发生）",
            subtitle: "描述此刻正在做的动作或近期安排", levelTag: "口语高频",
            formula: "主语 + am / is / are + 动词-ing",
            explanation: "强调「此时此刻正在进行」，也可以表示「已经计划好的近期未来动作」。",
            usagePoints: ["直接加 -ing：working, eating", "去不发音 e 加 -ing：making, coming", "重读闭音节双写尾字母：running, sitting", "注意：like/know/want 等状态动词通常不用进行时"],
            mistakes: [
                .init(wrong: "I reading a book now.", right: "I am reading a book now.", note: "不能漏掉 be 动词 am。"),
                .init(wrong: "I am knowing him.", right: "I know him.", note: "know 是状态动词，用一般现在时。")
            ],
            examples: [
                .init(english: "I'm working on it right now.", chinese: "我现在正在处理这件事。"),
                .init(english: "Are you waiting for someone?", chinese: "你在等人吗？"),
                .init(english: "We're flying to Tokyo next week.", chinese: "我们下周飞东京。")
            ]
        ),
        GrammarLesson(
            id: "past-simple", title: "4. 一般过去时（聊昨天与经历）",
            subtitle: "讲过去发生的事情、旅行和工作经历", levelTag: "口语必备",
            formula: "主语 + 动词过去式（规则 + ed / 不规则变化）",
            explanation: "只要时间发生在过去（yesterday, last week, two days ago），动词就要变成过去式。",
            usagePoints: ["规则动词：worked, watched, liked, studied", "高频不规则：go→went, eat→ate, see→saw, have→had, buy→bought", "否定：didn't + 动词原形", "疑问：Did + 主语 + 动词原形"],
            mistakes: [
                .init(wrong: "I go to Beijing yesterday.", right: "I went to Beijing yesterday.", note: "yesterday 要用过去式 went。"),
                .init(wrong: "Did you saw him?", right: "Did you see him?", note: "前面有了 Did，动词变回原形 see。")
            ],
            examples: [
                .init(english: "I had a great weekend.", chinese: "我度过了一个很棒的周末。"),
                .init(english: "We ate at a nice Italian place last night.", chinese: "我们昨晚在一家很棒的意大利餐厅吃的饭。"),
                .init(english: "Did you sleep well?", chinese: "你睡得好吗？")
            ]
        ),
        GrammarLesson(
            id: "prepositions-in-on-at", title: "5. 时间介词 in / on / at",
            subtitle: "彻底分清年、月、季、星期、日期与具体时刻", levelTag: "高频易错",
            formula: "大范围用 in · 具体某天用 on · 精确时刻用 at",
            explanation: "金字塔口诀：越往下越精确。in 管大（年/月/季），on 管中（星期/具体日子），at 管小（几点几分/正午/夜晚）。",
            usagePoints: ["in 2026 / in February / in summer / in the morning", "on Monday / on May 5th / on my birthday", "at 8:00 / at noon / at midnight / at night", "today / tomorrow / yesterday 前不加介词"],
            mistakes: [
                .init(wrong: "Let's meet in Monday.", right: "Let's meet on Monday.", note: "星期前用 on。"),
                .init(wrong: "See you on tomorrow.", right: "See you tomorrow.", note: "tomorrow 前不加介词。")
            ],
            examples: [
                .init(english: "My birthday is in February.", chinese: "我的生日在二月。"),
                .init(english: "The class starts on Wednesday.", chinese: "课程周三开始。"),
                .init(english: "I usually wake up at seven o'clock.", chinese: "我通常七点起床。")
            ]
        ),
        GrammarLesson(
            id: "articles-a-an-the", title: "6. 冠词 a / an / the",
            subtitle: "泛指与特指的黄金规则", levelTag: "入门核心",
            formula: "泛指单数用 a/an（看开头音素）· 特指用 the",
            explanation: "单数可数名词通常不能单独出现，前面需要戴一顶「帽子」（a / an / the / my / this）。",
            usagePoints: ["a + 辅音音素开头（a book, a university）", "an + 元音音素开头（an apple, an hour）", "the + 双方都知道或第二次提到的事物", "星期、月份、三餐前通常不加冠词"],
            mistakes: [
                .init(wrong: "I need a umbrella.", right: "I need an umbrella.", note: "umbrella 元音开头用 an。"),
                .init(wrong: "I have the dog.", right: "I have a dog.", note: "首次泛指用 a。")
            ],
            examples: [
                .init(english: "I'd like a cup of coffee and an egg.", chinese: "我想要一杯咖啡和一个鸡蛋。"),
                .init(english: "Wait a minute, please.", chinese: "请等一下。"),
                .init(english: "The weather is really nice today.", chinese: "今天天气真不错。")
            ]
        ),
        GrammarLesson(
            id: "wh-questions", title: "7. 常用疑问句（Wh- Questions）",
            subtitle: "学会 What / Where / When / Who / Why / How", levelTag: "口语必备",
            formula: "疑问词 + be动词 / do / does / can + 主语 + ...?",
            explanation: "把疑问词放在句首，紧跟着助动词或 be 动词，就能开启几乎所有日常对话。",
            usagePoints: ["What 什么 / Where 哪里 / When 什么时候", "Who 谁 / Why 为什么 / How 怎么/多少", "问价格用 How much，问数量用 How many"],
            mistakes: [
                .init(wrong: "You are going where?", right: "Where are you going?", note: "Where 放在句首。"),
                .init(wrong: "How much it is?", right: "How much is it?", note: "主语和 is 要倒装。")
            ],
            examples: [
                .init(english: "What time does the store close?", chinese: "这家店几点关门？"),
                .init(english: "How much is this jacket?", chinese: "这件夹克多少钱？"),
                .init(english: "Where can I catch a taxi?", chinese: "我在哪儿可以打到车？")
            ]
        ),
        GrammarLesson(
            id: "modal-polite-requests", title: "8. 礼貌请求（can / could / would）",
            subtitle: "让你的英语听起来友好、得体、地道", levelTag: "地道表达",
            formula: "Can / Could you + 动词原形? · I'd like + 名词/to do",
            explanation: "把生硬的 I want 换成 I'd like，把 Can 换成 Could，礼貌度立刻提升一个档次。",
            usagePoints: ["Can I...? 日常轻松询问", "Could you...? 更客气礼貌", "I'd like... 点餐/购物黄金句型", "Would you like...? 热情招待别人"],
            mistakes: [
                .init(wrong: "Could you to help me?", right: "Could you help me?", note: "情态动词后接原形，不加 to。"),
                .init(wrong: "I want a coffee, give me.", right: "I'd like a coffee, please.", note: "加 please 和 I'd like。")
            ],
            examples: [
                .init(english: "Could you speak more slowly, please?", chinese: "请问您能说慢一点吗？"),
                .init(english: "I'd like a table for two.", chinese: "我想要一个两人桌。"),
                .init(english: "Would you like something to drink?", chinese: "您想喝点什么吗？")
            ]
        )
    ]
}
