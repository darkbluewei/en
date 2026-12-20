import Foundation

enum GrammarData {
    static let lessons: [GrammarLesson] = [
        GrammarLesson(
            id: "be-verbs",
            title: "1. be 动词（am / is / are）",
            subtitle: "英语里最基础的「是 / 在 / 处于某种状态」",
            levelTag: "入门核心",
            formula: "主语 + am / is / are + 名词 / 形容词 / 地点",
            explanation: "be 动词本身随主语变化，相当于汉语里的「是」，或者用来连接形容词（英语说 I am happy，而不是 I happy）。",
            usagePoints: [
                "I → am（口语缩写 I'm）",
                "he / she / it / 单数名词 → is（缩写 he's / she's / it's）",
                "you / we / they / 复数名词 → are（缩写 you're / we're / they're）",
                "变否定：直接在 be 动词后面加 not（I'm not, isn't, aren't）",
                "变疑问：直接把 be 动词提到句首（Are you ready? Is she here?）"
            ],
            mistakes: [
                .init(wrong: "I very busy today.", right: "I am very busy today.", note: "形容词作表语时必须有 be 动词。"),
                .init(wrong: "She are a teacher.", right: "She is a teacher.", note: "第三人称单数 she 要配 is。")
            ],
            examples: [
                .init(english: "I'm ready to order.", chinese: "我准备好点餐了。"),
                .init(english: "He is from Shanghai.", chinese: "他来自上海。"),
                .init(english: "Are you free this Friday?", chinese: "你这周五有空吗？")
            ]
        ),

        GrammarLesson(
            id: "present-simple",
            title: "2. 一般现在时与「三单」",
            subtitle: "描述日常习惯、规律与客观事实",
            levelTag: "入门核心",
            formula: "主语 + 动词原形（或第三人称单数 + s/es）",
            explanation: "当你说「我每天喝咖啡」「她住在北京」这类习惯性或长期事实，就要用一般现在时。初学者最容易忘的就是「第三人称单数（he/she/it）要给动词加 s/es」。",
            usagePoints: [
                "I / you / we / they：动词用原形（I work, we like）",
                "he / she / it：动词加 s/es（he works, she watches, it goes）",
                "否定句：don't / doesn't + 动词原形（She doesn't like coffee）",
                "疑问句：Do / Does + 主语 + 动词原形（Do you live here?）"
            ],
            mistakes: [
                .init(wrong: "He work in a bank.", right: "He works in a bank.", note: "he 是三单，肯定句动词要加 s。"),
                .init(wrong: "Does she likes music?", right: "Does she like music?", note: "前面已经有了 Does，后面动词必须变回原形！")
            ],
            examples: [
                .init(english: "I practice English every morning.", chinese: "我每天早上练英语。"),
                .init(english: "She works near the park.", chinese: "她在公园附近工作。"),
                .init(english: "Do you want some water?", chinese: "你想喝点水吗？")
            ]
        ),

        GrammarLesson(
            id: "prepositions-in-on-at",
            title: "3. 时间介词 in / on / at",
            subtitle: "彻底分清年份、月份、星期、日期与具体时刻",
            levelTag: "高频易错",
            formula: "大范围用 in · 具体某一天用 on · 精确时间点用 at",
            explanation: "记住「金字塔口诀」：从上到下越精确，介词越小。in 管大（年/月/季/上午下午），on 管中（星期/某一天），at 管小（几点几分/正午/夜晚）。",
            usagePoints: [
                "in：in 2026、in January、in summer、in the morning",
                "on：on Monday、on May 5th、on my birthday、on Friday evening",
                "at：at 8:00、at noon、at midnight、at night",
                "例外：today / tomorrow / yesterday / next week 前面什么介词都不要加！"
            ],
            mistakes: [
                .init(wrong: "Let's meet in Monday.", right: "Let's meet on Monday.", note: "星期前必须用 on。"),
                .init(wrong: "See you on tomorrow.", right: "See you tomorrow.", note: "tomorrow 前面不加介词。")
            ],
            examples: [
                .init(english: "My birthday is in February.", chinese: "我的生日在二月。"),
                .init(english: "The class starts on Wednesday.", chinese: "课程在星期三开始。"),
                .init(english: "I usually wake up at seven o'clock.", chinese: "我通常七点钟起床。")
            ]
        ),

        GrammarLesson(
            id: "articles-a-an-the",
            title: "4. 冠词 a / an / the",
            subtitle: "什么时候用 a、什么时候用 an、什么时候用 the",
            levelTag: "入门核心",
            formula: "泛指单数用 a/an（看开头音素）· 特指用 the",
            explanation: "英语里的单数可数名词不能「光着身子」单独出现，前面通常要戴一顶「帽子」（a / an / the / my / this）。",
            usagePoints: [
                "a + 辅音音素开头（a book, a university）",
                "an + 元音音素开头（an apple, an hour —— h 不发音！）",
                "the + 双方都知道的事物，或第二次提到的东西（Close the door, please.）",
                "专有名词、星期、月份、三餐前一般不加冠词（have breakfast）"
            ],
            mistakes: [
                .init(wrong: "I need a umbrella.", right: "I need an umbrella.", note: "umbrella 以元音 /ʌ/ 开头，用 an。"),
                .init(wrong: "I have the dog.", right: "I have a dog.", note: "首次泛指提到一只狗，用 a。")
            ],
            examples: [
                .init(english: "I'd like a cup of coffee and an egg.", chinese: "我想要一杯咖啡和一个鸡蛋。"),
                .init(english: "Wait a minute, please.", chinese: "请等一下。"),
                .init(english: "The weather is really nice today.", chinese: "今天天气真不错（双方都知道指今天）。")
            ]
        ),

        GrammarLesson(
            id: "wh-questions",
            title: "5. 常用疑问句（Wh- Questions）",
            subtitle: "学会 What / Where / When / Who / Why / How 就能聊起来",
            levelTag: "口语必备",
            formula: "疑问词 + be动词 / do / does / can + 主语 + ...?",
            explanation: "英语提问语序和中文相反，要把「疑问词」放在最前面，紧接着放助动词或 be 动词。",
            usagePoints: [
                "What（什么）：What's your name? / What time is it?",
                "Where（哪里）：Where are you from? / Where is the station?",
                "When（什么时候）：When does the movie start?",
                "Who（谁）：Who is that?",
                "Why（为什么）：Why are you late?",
                "How（怎么/多少）：How much is this? / How long does it take?"
            ],
            mistakes: [
                .init(wrong: "You are going where?", right: "Where are you going?", note: "正式与自然口语中把 Where 放句首。"),
                .init(wrong: "How much it is?", right: "How much is it?", note: "主语和 be 动词要倒装。")
            ],
            examples: [
                .init(english: "What time does the store close?", chinese: "这家店几点关门？"),
                .init(english: "How much is this jacket?", chinese: "这件夹克多少钱？"),
                .init(english: "Where can I catch a taxi?", chinese: "我在哪儿可以打到车？")
            ]
        ),

        GrammarLesson(
            id: "modal-polite-requests",
            title: "6. 礼貌请求（can / could / would）",
            subtitle: "用一句柔和的表达让对方更愿意帮忙",
            levelTag: "地道表达",
            formula: "Can / Could you + 动词原形? · I would like (I'd like) + 名词/to do",
            explanation: "直接说 Give me water 或 I want coffee 听起来太生硬。初学者只要把 want 换成 would like、把 Can 换成 Could，礼貌度立刻提升一个档次。",
            usagePoints: [
                "Can I...?（我可以……吗？日常轻松）",
                "Could you...?（您能……吗？更礼貌客气）",
                "I'd like...（我想要……，点餐/购物黄金句型）",
                "Would you like...?（您想要……吗？招待别人常用）"
            ],
            mistakes: [
                .init(wrong: "Could you to help me?", right: "Could you help me?", note: "情态动词后面必须接动词原形，不要加 to。"),
                .init(wrong: "I want a coffee, give me.", right: "I'd like a coffee, please.", note: "加 I'd like 和 please 更地道礼貌。")
            ],
            examples: [
                .init(english: "Could you speak more slowly, please?", chinese: "请问您能说慢一点吗？"),
                .init(english: "I'd like a table for two.", chinese: "我想要一个两人桌。"),
                .init(english: "Would you like something to drink?", chinese: "您想喝点什么吗？")
            ]
        )
    ]
}
