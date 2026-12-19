import Foundation

enum SampleWords {
    static let initial: [WordItem] = [
        // 日常口语
        WordItem(
            word: "grab a bite",
            phonetic: "/ɡræb ə baɪt/",
            meaning: "随便吃点东西",
            exampleSentence: "Let's grab a bite before the movie starts.",
            exampleTranslation: "电影开始前我们随便吃点东西吧。",
            spokenTip: "grab 和 a 连读成 /ɡræbə/，语调轻松自然。",
            category: .daily
        ),
        WordItem(
            word: "figure out",
            phonetic: "/ˈfɪɡjər aʊt/",
            meaning: "弄明白；解决",
            exampleSentence: "I'm still trying to figure out how this feature works.",
            exampleTranslation: "我还在弄明白这个功能怎么用。",
            spokenTip: "figure 的尾音 r 与 out 连读，听起来像 fig-ye-rout。",
            category: .daily
        ),
        WordItem(
            word: "wrap up",
            phonetic: "/ræp ʌp/",
            meaning: "收尾；结束",
            exampleSentence: "Let's wrap up this task and call it a day.",
            exampleTranslation: "我们把这个任务收个尾今天就到这吧。",
            spokenTip: "wrap 和 up 连读成 /ræpʌp/，职场和日常都非常高频。",
            category: .daily
        ),
        WordItem(
            word: "it depends",
            phonetic: "/ɪt dɪˈpɛndz/",
            meaning: "看情况",
            exampleSentence: "It depends on how busy we are this weekend.",
            exampleTranslation: "这得看我们这周末忙不忙。",
            spokenTip: "重音放在 -pends 上，尾音 /dz/ 轻轻带过。",
            category: .daily
        ),
        WordItem(
            word: "count me in",
            phonetic: "/kaʊnt mi ɪn/",
            meaning: "算我一个",
            exampleSentence: "If you're going hiking on Sunday, count me in.",
            exampleTranslation: "如果你们周日去徒步，算我一个。",
            spokenTip: "count 里的 t 可以轻读，me 和 in 顺滑衔接。",
            category: .daily
        ),
        WordItem(
            word: "sounds good",
            phonetic: "/saʊndz ɡʊd/",
            meaning: "听起来不错",
            exampleSentence: "Sounds good! I'll see you around noon.",
            exampleTranslation: "听起来不错！中午左右见。",
            spokenTip: "比单说 OK 更地道友好，是日常高频回应。",
            category: .daily
        ),
        // 职场沟通
        WordItem(
            word: "follow up",
            phonetic: "/ˈfɒloʊ ʌp/",
            meaning: "跟进",
            exampleSentence: "I'll follow up with the design team tomorrow morning.",
            exampleTranslation: "我明天早上会跟进设计团队。",
            spokenTip: "follow 的尾音 w 自然过渡到 up。",
            category: .work
        ),
        WordItem(
            word: "on the same page",
            phonetic: "/ɑːn ðə seɪm peɪdʒ/",
            meaning: "达成共识；想法一致",
            exampleSentence: "Let's make sure we're all on the same page before starting.",
            exampleTranslation: "开始前我们先确保大家想法一致。",
            spokenTip: "重音落在 same 和 page 上，语速可以稍快。",
            category: .work
        ),
        WordItem(
            word: "circle back",
            phonetic: "/ˈsɜːrkəl bæk/",
            meaning: "回头再讨论；稍后跟进",
            exampleSentence: "Let's circle back to that question at the end of the meeting.",
            exampleTranslation: "我们会议结束时再回头讨论那个问题。",
            spokenTip: "美式职场高频短语，注意 circle 的卷舌音。",
            category: .work
        ),
        WordItem(
            word: "walk through",
            phonetic: "/wɔːk θruː/",
            meaning: "带某人过一遍；逐步讲解",
            exampleSentence: "Could you walk me through the updated schedule?",
            exampleTranslation: "能带我过一遍更新后的日程吗？",
            spokenTip: "through 的 th 需要舌尖轻触上齿背。",
            category: .work
        ),
        WordItem(
            word: "bottleneck",
            phonetic: "/ˈbɑːtəlnɛk/",
            meaning: "瓶颈",
            exampleSentence: "The approval process has become our biggest bottleneck.",
            exampleTranslation: "审批流程成了我们最大的瓶颈。",
            spokenTip: "美音中 tt 倾向弱化成闪音 /d/，听起来更自然。",
            category: .work
        ),
        WordItem(
            word: "takeaway",
            phonetic: "/ˈteɪkəweɪ/",
            meaning: "收获；核心要点",
            exampleSentence: "What's your main takeaway from today's presentation?",
            exampleTranslation: "你从今天的演讲里最大的收获是什么？",
            spokenTip: "复数 takeaways 也很常用，表示几点核心结论。",
            category: .work
        ),
        // 社交表达
        WordItem(
            word: "catch up",
            phonetic: "/kætʃ ʌp/",
            meaning: "叙旧；了解近况",
            exampleSentence: "It's been ages! We really need to catch up soon.",
            exampleTranslation: "好久不见了！我们得赶紧约着叙叙旧。",
            spokenTip: "catch 的尾音 /tʃ/ 与 up 连读成 /kætʃʌp/。",
            category: .social
        ),
        WordItem(
            word: "no worries",
            phonetic: "/noʊ ˈwɜːriz/",
            meaning: "没关系；别担心",
            exampleSentence: "No worries at all, take your time.",
            exampleTranslation: "完全没关系，你慢慢来。",
            spokenTip: "比 Never mind 更温和，也常用于回应 Thank you。",
            category: .social
        ),
        WordItem(
            word: "I appreciate it",
            phonetic: "/aɪ əˈpriːʃieɪt ɪt/",
            meaning: "非常感谢",
            exampleSentence: "Thanks for stepping in on short notice, I appreciate it.",
            exampleTranslation: "谢谢你临时帮忙顶上，非常感谢。",
            spokenTip: "比 Thank you 更显真诚，重音在 -pre- 上。",
            category: .social
        ),
        WordItem(
            word: "keep in touch",
            phonetic: "/kiːp ɪn tʌtʃ/",
            meaning: "保持联系",
            exampleSentence: "Let's keep in touch after you move to Seattle.",
            exampleTranslation: "你搬去西雅图后我们保持联系。",
            spokenTip: "keep in 轻快连读，touch 重读收尾。",
            category: .social
        ),
        // 旅行出行
        WordItem(
            word: "check in",
            phonetic: "/tʃɛk ɪn/",
            meaning: "办理登机或入住",
            exampleSentence: "What's the earliest time we can check in to the room?",
            exampleTranslation: "我们最早几点可以办理入住？",
            spokenTip: "check 的尾音 k 和 in 连读成 /tʃɛkɪn/。",
            category: .travel
        ),
        WordItem(
            word: "on the house",
            phonetic: "/ɑːn ðə haʊs/",
            meaning: "店家免费赠送",
            exampleSentence: "The dessert is on the house since you waited so long.",
            exampleTranslation: "因为您等了很久，这道甜点免费送您。",
            spokenTip: "餐厅与酒吧非常地道的表达。",
            category: .travel
        ),
        WordItem(
            word: "to go",
            phonetic: "/tuː ɡoʊ/",
            meaning: "打包带走",
            exampleSentence: "Can I get an iced americano to go, please?",
            exampleTranslation: "请给我一杯冰美式，打包带走。",
            spokenTip: "北美点餐常用 to go，英澳常用 takeaway。",
            category: .travel
        ),
        WordItem(
            word: "drop off",
            phonetic: "/drɑːp ɔːf/",
            meaning: "送到；放下（行李/乘客）",
            exampleSentence: "Could you drop me off near the main entrance?",
            exampleTranslation: "可以把我在正门附近放下吗？",
            spokenTip: "打车或托运行李时都非常实用。",
            category: .travel
        )
    ]
}
