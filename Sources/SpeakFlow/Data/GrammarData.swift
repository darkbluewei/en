import Foundation

enum GrammarData {
    static let lessons: [GrammarLesson] = [
        GrammarLesson(
            id: "be-verbs", title: "1. be 动词（am / is / are）",
            subtitle: "英语里最基础的「是 / 在 / 处于状态」", levelTag: "入门核心",
            formula: "主语 + am / is / are + 名词 / 形容词 / 地点",
            explanation: "be 动词随主语变化，用于表示身份、状态和位置。英语形容词作表语时不能少了 be 动词。",
            usagePoints: ["I → am（缩写 I'm）", "he / she / it / 单数 → is（he's / she's / it's）", "you / we / they / 复数 → are（you're / we're / they're）", "否定：be 后加 not；疑问：be 提前"],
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
                .init(wrong: "He work in a bank.", right: "He works in a bank.", note: "he 是三单，肯定句加 s。"),
                .init(wrong: "Does she likes music?", right: "Does she like music?", note: "有 Does 后动词恢复原形。")
            ],
            examples: [
                .init(english: "I practice English every morning.", chinese: "我每天早上练英语。"),
                .init(english: "She works near the park.", chinese: "她在公园附近工作。"),
                .init(english: "Do you want some water?", chinese: "你想喝点水吗？")
            ]
        ),
        GrammarLesson(
            id: "present-continuous", title: "3. 现在进行时（正在发生）",
            subtitle: "此刻正在做的动作或已定近期安排", levelTag: "口语高频",
            formula: "主语 + am / is / are + 动词-ing",
            explanation: "强调「此时此刻正在进行」，也可以表示「已经计划好的近期未来动作」。",
            usagePoints: ["直接加 -ing：working, eating", "去不发音 e 加 -ing：making, coming", "重读闭音节双写尾字母：running, sitting", "like/know/want 等状态动词通常不用进行时"],
            mistakes: [
                .init(wrong: "I reading a book now.", right: "I am reading a book now.", note: "不能漏掉 be 动词。"),
                .init(wrong: "I am knowing him.", right: "I know him.", note: "know 是状态动词。")
            ],
            examples: [
                .init(english: "I'm working on it right now.", chinese: "我现在正在处理这件事。"),
                .init(english: "We're flying to Tokyo next week.", chinese: "我们下周飞东京。")
            ]
        ),
        GrammarLesson(
            id: "past-simple", title: "4. 一般过去时（聊昨天与经历）",
            subtitle: "讲过去发生的事情、旅行与工作经历", levelTag: "口语必备",
            formula: "主语 + 动词过去式（规则 + ed / 不规则变化）",
            explanation: "只要时间发生在过去（yesterday, last week, two days ago），动词就要变成过去式。",
            usagePoints: ["规则动词：worked, watched, liked", "高频不规则：go→went, eat→ate, see→saw, have→had, buy→bought", "否定：didn't + 动词原形", "疑问：Did + 主语 + 动词原形"],
            mistakes: [
                .init(wrong: "I go to Beijing yesterday.", right: "I went to Beijing yesterday.", note: "yesterday 用过去式 went。"),
                .init(wrong: "Did you saw him?", right: "Did you see him?", note: "有 Did 后动词变回原形。")
            ],
            examples: [
                .init(english: "I had a great weekend.", chinese: "我度过了一个很棒的周末。"),
                .init(english: "Did you sleep well?", chinese: "你睡得好吗？")
            ]
        ),
        GrammarLesson(
            id: "prepositions-in-on-at", title: "5. 时间介词 in / on / at",
            subtitle: "分清年、月、季、星期、日期与时刻", levelTag: "高频易错",
            formula: "大范围用 in · 具体某天用 on · 精确时刻用 at",
            explanation: "金字塔口诀：越往下越精确。in 管大（年/月/季），on 管中（星期/某天），at 管小（几点几分/正午/夜晚）。",
            usagePoints: ["in 2026 / in February / in summer / in the morning", "on Monday / on May 5th / on my birthday", "at 8:00 / at noon / at midnight / at night", "today / tomorrow / yesterday 前不加介词"],
            mistakes: [
                .init(wrong: "Let's meet in Monday.", right: "Let's meet on Monday.", note: "星期前用 on。"),
                .init(wrong: "See you on tomorrow.", right: "See you tomorrow.", note: "tomorrow 前不加介词。")
            ],
            examples: [
                .init(english: "My birthday is in February.", chinese: "我的生日在二月。"),
                .init(english: "I usually wake up at seven o'clock.", chinese: "我通常七点起床。")
            ]
        ),
        GrammarLesson(
            id: "articles-a-an-the", title: "6. 冠词 a / an / the",
            subtitle: "泛指与特指的黄金规则", levelTag: "入门核心",
            formula: "泛指单数用 a/an（看开头音素）· 特指用 the",
            explanation: "单数可数名词通常不能单独出现，前面需要戴「帽子」（a / an / the / my / this）。",
            usagePoints: ["a + 辅音音素开头（a book, a university）", "an + 元音音素开头（an apple, an hour）", "the + 双方都知道或第二次提到的事物", "星期、月份、三餐前通常不加冠词"],
            mistakes: [
                .init(wrong: "I need a umbrella.", right: "I need an umbrella.", note: "umbrella 元音开头用 an。"),
                .init(wrong: "I have the dog.", right: "I have a dog.", note: "首次泛指用 a。")
            ],
            examples: [
                .init(english: "I'd like a cup of coffee and an egg.", chinese: "我想要一杯咖啡和一个鸡蛋。"),
                .init(english: "The weather is really nice today.", chinese: "今天天气真不错。")
            ]
        ),
        GrammarLesson(
            id: "wh-questions", title: "7. 常用疑问句（Wh- Questions）",
            subtitle: "What / Where / When / Who / Why / How", levelTag: "口语必备",
            formula: "疑问词 + be动词 / do / does / can + 主语 + ...?",
            explanation: "把疑问词放在句首，紧跟助动词或 be 动词，就能开启几乎所有日常对话。",
            usagePoints: ["What 什么 / Where 哪里 / When 什么时候", "Who 谁 / Why 为什么 / How 怎么/多少", "问价格 How much，问数量 How many"],
            mistakes: [
                .init(wrong: "You are going where?", right: "Where are you going?", note: "Where 放在句首。"),
                .init(wrong: "How much it is?", right: "How much is it?", note: "主语和 is 倒装。")
            ],
            examples: [
                .init(english: "What time does the store close?", chinese: "这家店几点关门？"),
                .init(english: "How much is this jacket?", chinese: "这件夹克多少钱？")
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
                .init(english: "I'd like a table for two.", chinese: "我想要一个两人桌。")
            ]
        ),
        // 8 NEW LESSONS (9–16)
        GrammarLesson(
            id: "pronouns-possessives", title: "9. 代词与物主代词",
            subtitle: "彻底分清 I / me / my / mine", levelTag: "入门核心",
            formula: "主格放句首 · 宾格放动/介后 · 形容词性+名词 · 名词性独立用",
            explanation: "很多初学者容易把主格和宾格混用（比如 for I 错说）。记住动词和介词后面永远用宾格（me / him / her / us / them）。",
            usagePoints: ["I / me / my / mine", "he / him / his / his", "she / her / her / hers", "we / us / our / ours", "they / them / their / theirs"],
            mistakes: [
                .init(wrong: "This gift is for he.", right: "This gift is for him.", note: "介词 for 后用宾格 him。"),
                .init(wrong: "Is this bag your?", right: "Is this bag yours?", note: "后面没有名词，要用名词性物主代词 yours。")
            ],
            examples: [
                .init(english: "Could you send it to me?", chinese: "你能把它发给我吗？"),
                .init(english: "That's my phone, and this one is yours.", chinese: "那是我的手机，这个是你的。")
            ]
        ),
        GrammarLesson(
            id: "there-is-are", title: "10. There is / There are（某处有……）",
            subtitle: "指路、描述房间、餐厅与城市设施必备", levelTag: "口语高频",
            formula: "There is + 单数/不可数 · There are + 复数名词",
            explanation: "表达「某个地方存在某样东西」时，英语不说 Have a café here，必须用 There is / There are！",
            usagePoints: ["There is a café near here.（单数）", "There is some water on the table.（不可数）", "There are two bathrooms.（复数）", "疑问：Is there...? / Are there...?"],
            mistakes: [
                .init(wrong: "Here have a subway station.", right: "There is a subway station near here.", note: "表示「存在有」必须用 There is/are。"),
                .init(wrong: "There is three people waiting.", right: "There are three people waiting.", note: "people 是复数，配 are。")
            ],
            examples: [
                .init(english: "Is there an ATM nearby?", chinese: "附近有取款机吗？"),
                .init(english: "There are some great restaurants downtown.", chinese: "市中心有几家很棒的餐厅。")
            ]
        ),
        GrammarLesson(
            id: "countable-uncountable", title: "11. 可数与不可数名词",
            subtitle: "分清 much / many / some / any / a few / a little", levelTag: "高频易错",
            formula: "可数用 many / a few · 不可数用 much / a little",
            explanation: "英语里像 water, advice, information, luggage, feedback 都是不可数名词，永远不能直接加 s！",
            usagePoints: ["不可数高频陷阱：advice / feedback / luggage / news / information", "some 用于肯定句和礼貌请求（Would you like some coffee?）", "any 用于否定句和一般疑问句"],
            mistakes: [
                .init(wrong: "Thanks for your advices!", right: "Thanks for your advice!", note: "advice 不可数，没有复数 s。"),
                .init(wrong: "How many luggage do you have?", right: "How much luggage do you have?", note: "luggage 不可数，用 How much。")
            ],
            examples: [
                .init(english: "How many bags are you checking?", chinese: "您要托运几件行李？"),
                .init(english: "I only have a little time left.", chinese: "我只剩一点点时间了。")
            ]
        ),
        GrammarLesson(
            id: "comparatives-superlatives", title: "12. 比较级与最高级",
            subtitle: "表达「更好 / 更便宜 / 最喜欢 / 最快」", levelTag: "口语必备",
            formula: "短词 + er / est · 长词 more / most · 常见不规则",
            explanation: "购物、选餐厅、给建议时每天都要做对比。记住 3 个最高频不规则变化：good → better → best；bad → worse → worst；far → farther/further。",
            usagePoints: ["短词：cheaper / faster / bigger / easier", "长词：more convenient / more comfortable / more expensive", "最高级前面必须加 the：the best / the nearest"],
            mistakes: [
                .init(wrong: "This one is more cheaper.", right: "This one is cheaper.", note: "不要同时用 more 和 -er！"),
                .init(wrong: "This is best café in town.", right: "This is the best café in town.", note: "最高级前必须加 the。")
            ],
            examples: [
                .init(english: "Taking the subway is faster than driving.", chinese: "坐地铁比开车快。"),
                .init(english: "This is the most popular dish here.", chinese: "这是这里最受欢迎的菜。")
            ]
        ),
        GrammarLesson(
            id: "future-will-going-to", title: "13. 一般将来时（will 与 be going to）",
            subtitle: "临时决定用 will · 提前计划用 be going to", levelTag: "口语高频",
            formula: "will + 动词原形 · am/is/are going to + 动词原形",
            explanation: "虽然都翻译成「将要」，但母语者区分很细：说话当场临时决定的帮忙用 I'll（I'll get it!）；早已计划好的安排用 I'm going to。",
            usagePoints: ["临时反应：I'll help you! / I'll grab the door.", "提前计划：I'm going to visit Japan next spring.", "口语中 going to 常连读成 gonna（非正式场合）"],
            mistakes: [
                .init(wrong: "I will going to buy it.", right: "I'm going to buy it.", note: "will 和 going to 不能叠用。"),
                .init(wrong: "I'll calling you later.", right: "I'll call you later.", note: "will 后面必须接动词原形。")
            ],
            examples: [
                .init(english: "Don't worry, I'll take care of it.", chinese: "别担心，我来处理。"),
                .init(english: "We're going to hike this Saturday.", chinese: "我们打算这周六去徒步。")
            ]
        ),
        GrammarLesson(
            id: "present-perfect-intro", title: "14. 现在完成时入门（have done）",
            subtitle: "聊「去过吗 / 吃过吗 / 最近刚做完」", levelTag: "进阶核心",
            formula: "主语 + have / has + 动词过去分词",
            explanation: "这是连接「过去」和「现在」的桥梁：强调经历（去过某地）、从过去持续到现在（住了三年），或刚完成且影响现在（我已经吃过了）。",
            usagePoints: ["Have you ever been to...?（你去过……吗？）", "I've already finished.（我已经做完了）", "for + 一段时间（for 3 years）· since + 时间点（since 2023）"],
            mistakes: [
                .init(wrong: "I have went to London.", right: "I have been to London.", note: "表示「去过已回」用 been，不用 went。"),
                .init(wrong: "I live here since 2022.", right: "I have lived here since 2022.", note: "since 引导持续至今要用完成时。")
            ],
            examples: [
                .init(english: "Have you ever tried Thai food?", chinese: "你吃过泰国菜吗？"),
                .init(english: "I've been learning English for six months.", chinese: "我学英语已经六个月了。")
            ]
        ),
        GrammarLesson(
            id: "connectors-logic", title: "15. 高频口语连接词",
            subtitle: "because / so / but / although 让句子不再碎片化", levelTag: "表达升级",
            formula: "because + 原因 · so + 结果 · although/but 二选一",
            explanation: "英语和中文最大的区别之一：**不能同时用 because 和 so，也不能同时用 although 和 but**！选一个就够了。",
            usagePoints: ["because 引导原因；so 引导结果", "although / though 引导让步，句尾加 though 极地道", "besides / anyway / however 让逻辑更自然"],
            mistakes: [
                .init(wrong: "Because I was tired, so I slept early.", right: "Because I was tired, I slept early.", note: "because 和 so 只能留一个！"),
                .init(wrong: "Although it rained, but we went out.", right: "Although it rained, we went out.", note: "although 和 but 只能留一个！")
            ],
            examples: [
                .init(english: "I took a taxi because I was running late.", chinese: "因为要迟到了所以我打了车。"),
                .init(english: "It's pricey, worth it though.", chinese: "有点贵，不过很值。")
            ]
        ),
        GrammarLesson(
            id: "location-transport-preps", title: "16. 地点与交通介词（at / in / on / by）",
            subtitle: "不再说错坐地铁、在门口和在二楼", levelTag: "生活必备",
            formula: "交通工具 by + 名称 · 步行 on foot · 楼层 on the X floor",
            explanation: "掌握几组固定搭配就能覆盖 90% 的出行口语：封闭小车用 in，能站起来走动的公交/飞机/火车用 on。",
            usagePoints: ["by subway / by bus / by plane / by car（中间不加 the）", "on foot（步行）· get in a car（上轿车）· get on a bus（上公交）", "on the second floor（在二楼）· at the entrance（在入口）"],
            mistakes: [
                .init(wrong: "I go to work by the subway.", right: "I go to work by subway.", note: "by + 交通工具中间不加 the。"),
                .init(wrong: "I came here by foot.", right: "I came here on foot.", note: "步行固定用 on foot。")
            ],
            examples: [
                .init(english: "How long does it take by subway?", chinese: "坐地铁要多久？"),
                .init(english: "The café is on the third floor.", chinese: "咖啡店在三楼。")
            ]
        )
    ]
}
