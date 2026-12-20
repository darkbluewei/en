import Foundation

enum SampleWords {
    static let initial: [WordItem] = [
        // 1. grab a bite
        WordItem(
            word: "grab a bite",
            phoneticUS: "/ɡræb ə baɪt/",
            phoneticUK: "/ɡræb ə baɪt/",
            partOfSpeech: "动词短语",
            meaning: "随便吃点东西；垫垫肚子",
            detailedExplanation: "字面意思是「抓一口」，在实际口语中非常高频，指时间不宽裕或不想太正式地吃一顿，随便找点东西填饱肚子。语气轻松随意，适合朋友、同事之间邀约。",
            usage: "常用句型：Let's grab a bite (to eat) + 时间/地点。也可以说 grab lunch / grab coffee（迅速去吃午饭/买杯咖啡）。",
            scenarios: ["日常闲聊", "下班约饭", "电影/开会前"],
            examples: [
                .init(english: "Let's grab a bite before the movie starts.", chinese: "电影开始前我们随便吃点东西吧。", context: "朋友约会"),
                .init(english: "I'm starving. Do you want to grab a quick bite nearby?", chinese: "我饿扁了，你想在附近快点吃点东西吗？", context: "同事午餐")
            ],
            synonyms: [
                .init(english: "grab something to eat", meaning: "找点吃的", nuance: "更完整一点，语气同样轻松。"),
                .init(english: "have a quick snack", meaning: "快速吃点零食", nuance: "分量更小，通常指正餐之间。")
            ],
            antonyms: [
                .init(english: "have a formal dinner", meaning: "吃正式晚餐", nuance: "需要预留时间、坐下来慢慢享用。"),
                .init(english: "skip a meal", meaning: "不吃这一顿", nuance: "完全跳过饮食。")
            ],
            spokenTip: "grab 和 a 连读成 /ɡræbə/，语调轻松上扬，非常像母语者习惯。",
            commonMistake: .init(wrong: "Let's catch a bite.", right: "Let's grab a bite.", reason: "英语固定搭配使用动词 grab，不用 catch。"),
            register: .casual,
            category: .daily
        ),

        // 2. figure out
        WordItem(
            word: "figure out",
            phoneticUS: "/ˈfɪɡjər aʊt/",
            phoneticUK: "/ˈfɪɡər aʊt/",
            partOfSpeech: "动词短语",
            meaning: "弄明白；想出办法；解决",
            detailedExplanation: "强调经过思考、摸索或尝试后终于理解某件事、算出答案或解决难题。既可用于具体问题（如操作软件、找路线），也可用于抽象问题（如理解某人想法）。",
            usage: "常用句型：figure out + 名词 / how to do / why...；如果是代词 it/this，必须放在中间：figure it out。",
            scenarios: ["职场解决问题", "学习请教", "日常生活"],
            examples: [
                .init(english: "I'm still trying to figure out how this feature works.", chinese: "我还在弄明白这个功能怎么用。", context: "使用软件"),
                .init(english: "Don't worry, we'll figure it out together.", chinese: "别担心，我们会一起想办法解决的。", context: "安慰队友")
            ],
            synonyms: [
                .init(english: "work out", meaning: "想出；解决", nuance: "英式英语中极其高频。"),
                .init(english: "find out", meaning: "查明；发现", nuance: "更偏「打听/查证得到答案」，不强调动脑思考过程。")
            ],
            antonyms: [
                .init(english: "give up", meaning: "放弃", nuance: "不再继续尝试解决。"),
                .init(english: "get confused", meaning: "感到困惑", nuance: "依然没想明白的状态。")
            ],
            spokenTip: "美音中 figure 的尾音 r 与 out 连读，听起来像 fig-ye-rout。",
            commonMistake: .init(wrong: "I'll figure out it.", right: "I'll figure it out.", reason: "代词宾语 it/them 必须插在短语动词中间。"),
            register: .neutral,
            category: .daily
        ),

        // 3. wrap up
        WordItem(
            word: "wrap up",
            phoneticUS: "/ræp ʌp/",
            phoneticUK: "/ræp ʌp/",
            partOfSpeech: "动词短语",
            meaning: "收尾；结束（会议/工作/一天）",
            detailedExplanation: "本意是「把东西打包裹好」，引申为「给一件事画上句号」。无论是结束会议、完成项目，还是下班收工，都非常自然地道。",
            usage: "常见搭配：wrap up a meeting（结束会议）、wrap things up（把事情收尾）、wrap up for today（今天先到这）。",
            scenarios: ["职场会议", "项目收尾", "日常告别"],
            examples: [
                .init(english: "Let's wrap up this meeting and continue on Monday.", chinese: "我们这次会议就先收尾，周一继续。", context: "结束会议"),
                .init(english: "I'm about to wrap up my work and head home.", chinese: "我工作快收尾了，准备回家。", context: "下班前")
            ],
            synonyms: [
                .init(english: "finish up", meaning: "做完最后一点", nuance: "更直白，几乎所有场合都能用。"),
                .init(english: "call it a day", meaning: "今天就到这", nuance: "特指结束当天的工作或活动。")
            ],
            antonyms: [
                .init(english: "kick off", meaning: "启动；开始", nuance: "会议或项目的开场。"),
                .init(english: "get started", meaning: "着手开始", nuance: "通用表达。")
            ],
            spokenTip: "w 不发音，wrap 和 up 连读成 /ræpʌp/。",
            commonMistake: .init(wrong: "Let's wrap off the meeting.", right: "Let's wrap up the meeting.", reason: "收尾用介词 up，不用 off。"),
            register: .professional,
            category: .work
        ),

        // 4. it depends
        WordItem(
            word: "it depends",
            phoneticUS: "/ɪt dɪˈpɛndz/",
            phoneticUK: "/ɪt dɪˈpɛndz/",
            partOfSpeech: "固定表达",
            meaning: "看情况；视情况而定",
            detailedExplanation: "当问题没有绝对的「是」或「否」答案时，用 It depends 给自己留出解释空间，非常符合母语者思维。",
            usage: "后面接具体因素时用介词 on：It depends on + 名词 / how / whether（取决于……）。",
            scenarios: ["日常问答", "职场评估", "旅行计划"],
            examples: [
                .init(english: "It depends on how busy we are this weekend.", chinese: "这得看我们这周末忙不忙。", context: "商量计划"),
                .init(english: "Do you prefer tea or coffee? — It depends on my mood.", chinese: "你更喜欢茶还是咖啡？——看心情。", context: "闲聊")
            ],
            synonyms: [
                .init(english: "that depends", meaning: "那得看情况", nuance: "与 it depends 几乎完全等价。"),
                .init(english: "it's hard to say", meaning: "很难说", nuance: "偏不确定，没强调依赖条件。")
            ],
            antonyms: [
                .init(english: "definitely", meaning: "绝对；肯定", nuance: "语气非常确定。"),
                .init(english: "for sure", meaning: "毫无疑问", nuance: "口语里常用的肯定回答。")
            ],
            spokenTip: "重音落在 -pends 上，尾音 /dz/ 轻轻带过。",
            commonMistake: .init(wrong: "It depends of the weather.", right: "It depends on the weather.", reason: "depend 永远搭配介词 on，不搭配 of。"),
            register: .neutral,
            category: .daily
        ),

        // 5. count me in
        WordItem(
            word: "count me in",
            phoneticUS: "/kaʊnt mi ɪn/",
            phoneticUK: "/kaʊnt mi ɪn/",
            partOfSpeech: "固定搭配",
            meaning: "算我一个；我参加",
            detailedExplanation: "字面是「把我算进去」，表达爽快积极地加入某个活动、聚餐或项目，比单说 I will join 更生动有感染力。",
            usage: "可以替换中间的宾语：count us in（算我们一份）、count Sarah in（把 Sarah 也算上）。",
            scenarios: ["朋友邀约", "团队团建", "报名活动"],
            examples: [
                .init(english: "If you're going hiking on Sunday, count me in!", chinese: "如果你们周日去徒步，算我一个！", context: "群聊邀约"),
                .init(english: "We're ordering pizza for lunch. — Count me in.", chinese: "我们午饭要订披萨。——算我一份。", context: "办公室")
            ],
            synonyms: [
                .init(english: "I'm in", meaning: "我加入", nuance: "更简短利落。"),
                .init(english: "sign me up", meaning: "帮我报名", nuance: "带点幽默积极的态度。")
            ],
            antonyms: [
                .init(english: "count me out", meaning: "别算我了；我不去", nuance: "完全对应的反义短语。"),
                .init(english: "I'll pass", meaning: "这次我就不去了", nuance: "非常地道委婉的拒绝。")
            ],
            spokenTip: "count 里的 t 可以轻读弱化，me 和 in 顺滑衔接。",
            commonMistake: .init(wrong: "Count me on.", right: "Count me in.", reason: "表示「加入在内」用 in，不用 on。"),
            register: .casual,
            category: .social
        ),

        // 6. make sense
        WordItem(
            word: "make sense",
            phoneticUS: "/meɪk sɛns/",
            phoneticUK: "/meɪk sɛns/",
            partOfSpeech: "动词短语",
            meaning: "有道理；说得通；合乎逻辑",
            detailedExplanation: "用来评价一个观点、解释、方案或价格是否合理。对方讲完一件事，你表示完全听懂且认同，说 That makes sense 是最地道的高频回应。",
            usage: "主语通常是事物（That / It / This），也可加 to sb.（对某人来说有道理）。否定：It doesn't make sense。",
            scenarios: ["职场讨论", "学习理解", "日常聊天"],
            examples: [
                .init(english: "That makes a lot of sense to me.", chinese: "我觉得这非常有道理。", context: "讨论方案"),
                .init(english: "Does that make sense?", chinese: "我这样说你明白了吗？", context: "确认对方理解")
            ],
            synonyms: [
                .init(english: "be reasonable", meaning: "合理的", nuance: "偏正式和书面。"),
                .init(english: "add up", meaning: "合情合理；吻合", nuance: "常用于否定：His story doesn't add up。")
            ],
            antonyms: [
                .init(english: "make no sense", meaning: "毫无道理", nuance: "语气较强。"),
                .init(english: "be confusing", meaning: "令人困惑", nuance: "让人听不明白。")
            ],
            spokenTip: "make 尾音 k 短促停顿，接 sense 清楚发 /sɛns/。",
            commonMistake: .init(wrong: "I make sense.", right: "That makes sense.", reason: "主语通常是「想法/那件事」，不是人。"),
            register: .neutral,
            category: .daily
        ),

        // 7. sounds good
        WordItem(
            word: "sounds good",
            phoneticUS: "/saʊndz ɡʊd/",
            phoneticUK: "/saʊndz ɡʊd/",
            partOfSpeech: "口语回应",
            meaning: "听起来不错；好呀",
            detailedExplanation: "完整形式是 That sounds good，比单调的 OK 更友好、有情绪温度。收到建议、时间安排或邀约时都能用。",
            usage: "可替换为 Sounds great / Sounds like a plan（听起来是个好计划）/ Sounds fair（听起来公平）。",
            scenarios: ["确认时间", "同意建议", "聊天收尾"],
            examples: [
                .init(english: "Sounds good! I'll see you around noon.", chinese: "听起来不错！中午左右见。", context: "约时间"),
                .init(english: "We can split the bill. — Sounds good to me.", chinese: "我们可以 AA 结账。——我没问题。", context: "聚餐")
            ],
            synonyms: [
                .init(english: "works for me", meaning: "对我来说可行", nuance: "更常用来确认时间或安排。"),
                .init(english: "sounds like a plan", meaning: "就这么定了", nuance: "朋友之间非常有活力。")
            ],
            antonyms: [
                .init(english: "doesn't sound right", meaning: "听起来不太对", nuance: "表达怀疑或担忧。"),
                .init(english: "not really", meaning: "不太行；不算吧", nuance: "委婉的否定。")
            ],
            spokenTip: "注意 sounds 结尾有 /z/ 音，别漏掉 s。",
            commonMistake: .init(wrong: "Sound good.", right: "Sounds good.", reason: "省略主语 That 后动词仍要保留第三人称单数 s。"),
            register: .casual,
            category: .daily
        ),

        // 8. hang out
        WordItem(
            word: "hang out",
            phoneticUS: "/hæŋ aʊt/",
            phoneticUK: "/hæŋ aʊt/",
            partOfSpeech: "动词短语",
            meaning: "出去玩；闲逛；和朋友待在一起",
            detailedExplanation: "不一定有明确的目的地或隆重的安排，只是放松地和朋友聊天、喝咖啡、逛街、看剧，都能叫 hang out。",
            usage: "常用搭配：hang out with + 人（和某人一起玩）；hang out at + 地点（常待在某处）。",
            scenarios: ["周末社交", "朋友联系", "日常闲聊"],
            examples: [
                .init(english: "Do you want to hang out this Friday?", chinese: "这周五你想一起出去玩吗？", context: "邀约"),
                .init(english: "We usually hang out at a quiet café downtown.", chinese: "我们通常待在市中心一家安静的咖啡馆里。", context: "介绍习惯")
            ],
            synonyms: [
                .init(english: "spend time together", meaning: "共度时光", nuance: "更正式、书面。"),
                .init(english: "chill out", meaning: "放松休息", nuance: "偏安静放松的状态。")
            ],
            antonyms: [
                .init(english: "stay alone", meaning: "独自待着", nuance: "不与人结伴社交。")
            ],
            spokenTip: "hang 结尾鼻音 /ŋ/ 与 out 自然连读。",
            commonMistake: .init(wrong: "Let's hang out together with friends.", right: "Let's hang out with friends.", reason: "hang out 本身已含「一起」含义，通常不用再加 together。"),
            register: .casual,
            category: .social
        ),

        // 9. follow up
        WordItem(
            word: "follow up",
            phoneticUS: "/ˈfɒloʊ ʌp/",
            phoneticUK: "/ˈfɒləʊ ʌp/",
            partOfSpeech: "动词短语 / 名词",
            meaning: "跟进；后续联系；复查",
            detailedExplanation: "在会议、邮件、申请或就诊之后主动再确认一次进度或结果，职场、客服和生活中都很核心。",
            usage: "动词：follow up with + 人 / on + 事情。名词（带连字符）：a follow-up email（跟进邮件）。",
            scenarios: ["职场沟通", "面试后联系", "客户服务"],
            examples: [
                .init(english: "I'll follow up with the design team tomorrow morning.", chinese: "我明天早上会跟进设计团队。", context: "工作汇报"),
                .init(english: "I sent a follow-up email to check on my application.", chinese: "我发了一封跟进邮件确认我的申请进度。", context: "求职")
            ],
            synonyms: [
                .init(english: "check in", meaning: "问候一下/确认状态", nuance: "更轻松友好。"),
                .init(english: "touch base", meaning: "简短联系一下", nuance: "美式商务高频习语。")
            ],
            antonyms: [
                .init(english: "drop the ball", meaning: "弄砸/疏忽忘跟进", nuance: "口语贬义表达。"),
                .init(english: "ignore", meaning: "忽视不理", nuance: "完全不做后续动作。")
            ],
            spokenTip: "follow 的尾音 w 自然过渡到 up。",
            commonMistake: .init(wrong: "I will follow up you.", right: "I will follow up with you.", reason: "接人时必须加介词 with。"),
            register: .professional,
            category: .work
        ),

        // 10. on the same page
        WordItem(
            word: "on the same page",
            phoneticUS: "/ɑːn ðə seɪm peɪdʒ/",
            phoneticUK: "/ɒn ðə seɪm peɪdʒ/",
            partOfSpeech: "习语",
            meaning: "达成共识；想法一致；信息同步",
            detailedExplanation: "想象大家一起读书，都在翻看同一页——比喻团队成员对目标、计划和细节的理解完全一致，没有信息差。",
            usage: "常见搭配：be on the same page / get everyone on the same page（让所有人同步一致）。",
            scenarios: ["职场会议", "团队协作", "家庭商量"],
            examples: [
                .init(english: "Let's make sure we're all on the same page before starting.", chinese: "开始前我们先确保大家想法一致。", context: "项目启动"),
                .init(english: "I'm glad we're finally on the same page.", chinese: "很高兴我们终于达成共识了。", context: "消除分歧")
            ],
            synonyms: [
                .init(english: "see eye to eye", meaning: "看法完全一致", nuance: "更强调观点态度认同。"),
                .init(english: "in agreement", meaning: "意见一致", nuance: "更正式。")
            ],
            antonyms: [
                .init(english: "not on the same page", meaning: "想法不一致", nuance: "直接加 not。"),
                .init(english: "misaligned", meaning: "目标未对齐", nuance: "偏职场专业词汇。")
            ],
            spokenTip: "重音放在 same 和 page 上，the 弱读为 /ðə/。",
            register: .professional,
            category: .work
        ),

        // 11. circle back
        WordItem(
            word: "circle back",
            phoneticUS: "/ˈsɜːrkəl bæk/",
            phoneticUK: "/ˈsɜːkəl bæk/",
            partOfSpeech: "动词短语",
            meaning: "回头再讨论；稍后再联系",
            detailedExplanation: "当会议上某个问题暂时没答案或偏题时，用 circle back 礼貌地把它搁置一下，承诺稍后绕回来继续处理。",
            usage: "常用：circle back to + 话题；circle back with + 人。",
            scenarios: ["商务会议", "跨部门沟通"],
            examples: [
                .init(english: "Let's circle back to that question at the end of the meeting.", chinese: "我们会议结束时再回头讨论那个问题。", context: "控制会议节奏"),
                .init(english: "I'll check the numbers and circle back with you.", chinese: "我查一下数据后回头联系你。", context: "回复同事")
            ],
            synonyms: [
                .init(english: "get back to you", meaning: "稍后回复你", nuance: "更日常，几乎人人常用。"),
                .init(english: "revisit this", meaning: "重新讨论这个", nuance: "更书面简洁。")
            ],
            antonyms: [
                .init(english: "address it now", meaning: "现在立刻解决", nuance: "不往后拖延。")
            ],
            spokenTip: "circle 里的 ir 发美式卷舌 /ɜːr/。",
            register: .professional,
            category: .work
        ),

        // 12. walk through
        WordItem(
            word: "walk through",
            phoneticUS: "/wɔːk θruː/",
            phoneticUK: "/wɔːk θruː/",
            partOfSpeech: "动词短语",
            meaning: "带某人过一遍；逐步讲解",
            detailedExplanation: "就像带着朋友慢慢走过一条路，比喻耐心地、一步一步地给对方展示流程、方案或操作方法。",
            usage: "固定语序：walk + 人 + through + 事物（如 Could you walk me through this?）。",
            scenarios: ["新人培训", "产品演示", "检查合同"],
            examples: [
                .init(english: "Could you walk me through the updated schedule?", chinese: "能带我过一遍更新后的日程吗？", context: "请求讲解"),
                .init(english: "Let me walk you through how to set it up.", chinese: "我来一步步教你如何设置。", context: "指导别人")
            ],
            synonyms: [
                .init(english: "go over", meaning: "仔细过一遍/复习", nuance: "范围更广，可指自己复习。"),
                .init(english: "explain step by step", meaning: "逐步解释", nuance: "直白但不如 walk through 地道。")
            ],
            antonyms: [
                .init(english: "skip over", meaning: "跳过不讲", nuance: "直接略过。")
            ],
            spokenTip: "through 开头的 th 要舌尖轻触上齿背送气。",
            register: .professional,
            category: .work
        ),

        // 13. takeaway
        WordItem(
            word: "takeaway",
            phoneticUS: "/ˈteɪkəweɪ/",
            phoneticUK: "/ˈteɪkəweɪ/",
            partOfSpeech: "名词",
            meaning: "核心收获；关键结论（英式也指外卖）",
            detailedExplanation: "在北美职场与学习中，指你听完一场演讲、读完一篇文章或开完会后「真正带走的重点收获」；在英国和澳洲也指打包外卖。",
            usage: "常用复数 takeaways：key takeaways（关键要点）、main takeaway（最大收获）。",
            scenarios: ["复盘总结", "听课读书", "英国点餐"],
            examples: [
                .init(english: "What's your main takeaway from today's presentation?", chinese: "你从今天的演讲里最大的收获是什么？", context: "会后复盘"),
                .init(english: "Here are three key takeaways from the book.", chinese: "以下是这本书的三个核心要点。", context: "分享读书笔记")
            ],
            synonyms: [
                .init(english: "key point", meaning: "核心要点", nuance: "更通俗常见。"),
                .init(english: "lesson learned", meaning: "学到的经验", nuance: "偏事后反思总结。")
            ],
            antonyms: [
                .init(english: "minor detail", meaning: "次要细节", nuance: "相对非核心的内容。")
            ],
            spokenTip: "重音在第一个音节 take- 上。",
            register: .neutral,
            category: .work
        ),

        // 14. catch up
        WordItem(
            word: "catch up",
            phoneticUS: "/kætʃ ʌp/",
            phoneticUK: "/kætʃ ʌp/",
            partOfSpeech: "动词短语",
            meaning: "叙旧；补上落下的进度；追赶上",
            detailedExplanation: "和好久没联系的朋友见面聊近况叫 catch up；加班把落下的工作或课程补上也叫 catch up。",
            usage: "catch up (with sb.)（与某人叙旧）；catch up on + 事情（补上……进度）。",
            scenarios: ["老友聚会", "补交作业/工作", "了解近况"],
            examples: [
                .init(english: "It's been ages! We really need to catch up soon.", chinese: "好久不见了！我们得赶紧约着叙叙旧。", context: "朋友重逢"),
                .init(english: "I need to catch up on my emails tonight.", chinese: "我今晚得把积压的邮件处理完。", context: "职场日常")
            ],
            synonyms: [
                .init(english: "reconnect", meaning: "重新联系", nuance: "偏正式或书面。"),
                .init(english: "get up to speed", meaning: "了解最新进展", nuance: "偏职场同步信息。")
            ],
            antonyms: [
                .init(english: "fall behind", meaning: "落后；掉队", nuance: "进度赶不上。"),
                .init(english: "lose touch", meaning: "失去联系", nuance: "与叙旧相反。")
            ],
            spokenTip: "catch 的 /tʃ/ 与 up 连读成 /kætʃʌp/。",
            register: .neutral,
            category: .social
        ),

        // 15. no worries
        WordItem(
            word: "no worries",
            phoneticUS: "/noʊ ˈwɜːriz/",
            phoneticUK: "/nəʊ ˈwʌriz/",
            partOfSpeech: "口语回应",
            meaning: "没关系；别担心；不客气",
            detailedExplanation: "源自澳式英语，现已风靡全球。既可以用来安抚道歉的人（「没关系」），也可以轻松回应道谢（「不客气，小事」）。",
            usage: "单独使用 No worries! 或 No worries at all（完全没关系）。",
            scenarios: ["回应道歉", "回应感谢", "安抚对方"],
            examples: [
                .init(english: "Sorry I'm late! — No worries, I just got here too.", chinese: "抱歉我迟到了！——没关系，我也刚到。", context: "朋友见面"),
                .init(english: "Thanks for holding the door! — No worries.", chinese: "谢谢帮我扶门！——不客气。", context: "日常礼貌")
            ],
            synonyms: [
                .init(english: "no problem", meaning: "没问题", nuance: "最通用的等价说法。"),
                .init(english: "don't mention it", meaning: "别客气", nuance: "略偏传统礼貌。")
            ],
            antonyms: [
                .init(english: "that's a big deal", meaning: "这事挺严重的", nuance: "强调在意或影响较大。")
            ],
            spokenTip: "语气轻松温暖，结尾微微放松。",
            register: .casual,
            category: .social
        ),

        // 16. I appreciate it
        WordItem(
            word: "I appreciate it",
            phoneticUS: "/aɪ əˈpriːʃieɪt ɪt/",
            phoneticUK: "/aɪ əˈpriːʃieɪt ɪt/",
            partOfSpeech: "礼貌表达",
            meaning: "我真的很感激；非常感谢",
            detailedExplanation: "比简单的 Thank you 更有分量和真诚度，特别适合别人特地帮你忙、体谅你或给你建议的时候。",
            usage: "可加副词增强语气：I really appreciate it / I truly appreciate your help。",
            scenarios: ["职场感谢", "得到帮忙", "收到建议"],
            examples: [
                .init(english: "Thanks for stepping in on short notice, I appreciate it.", chinese: "谢谢你临时帮忙顶上，非常感谢。", context: "同事协作"),
                .init(english: "I really appreciate your patience.", chinese: "我非常感谢你的耐心。", context: "沟通致谢")
            ],
            synonyms: [
                .init(english: "I'm grateful for that", meaning: "我对此心怀感激", nuance: "情感更深沉、略书面。"),
                .init(english: "thanks a ton", meaning: "万分感谢", nuance: "轻松热烈的朋友口吻。")
            ],
            antonyms: [
                .init(english: "take it for granted", meaning: "认为理所当然", nuance: "不懂得珍惜感激。")
            ],
            spokenTip: "重音准确落在第二音节 -pre- 上。",
            commonMistake: .init(wrong: "I appreciate you to help me.", right: "I appreciate your help.", reason: "appreciate 后接名词或动名词，不接 to do。"),
            register: .polite,
            category: .social
        ),

        // 17. keep in touch
        WordItem(
            word: "keep in touch",
            phoneticUS: "/kiːp ɪn tʌtʃ/",
            phoneticUK: "/kiːp ɪn tʌtʃ/",
            partOfSpeech: "固定搭配",
            meaning: "保持联系",
            detailedExplanation: "告别、离职、毕业或旅行结束后最温暖自然的祝福，表示希望以后继续保持联络。",
            usage: "keep in touch (with sb.)。也可说 stay in touch，含义完全一致。",
            scenarios: ["告别祝福", "同事离职", "结交新朋友"],
            examples: [
                .init(english: "Let's keep in touch after you move to Seattle.", chinese: "你搬去西雅图后我们保持联系。", context: "送别"),
                .init(english: "It was great working with you. Stay in touch!", chinese: "和你共事非常愉快，保持联系！", context: "离职告别")
            ],
            synonyms: [
                .init(english: "stay in touch", meaning: "保持联络", nuance: "几乎完全可互换。"),
                .init(english: "don't be a stranger", meaning: "别见外，常联系", nuance: "亲切幽默的口语。")
            ],
            antonyms: [
                .init(english: "lose touch", meaning: "失去联系", nuance: "不再往来。"),
                .init(english: "drift apart", meaning: "渐渐疏远", nuance: "关系随时间变淡。")
            ],
            spokenTip: "keep in 轻快连读，touch 重读收尾。",
            register: .neutral,
            category: .social
        ),

        // 18. check in
        WordItem(
            word: "check in",
            phoneticUS: "/tʃɛk ɪn/",
            phoneticUK: "/tʃɛk ɪn/",
            partOfSpeech: "动词短语",
            meaning: "办理入住/登机；签到；确认近况",
            detailedExplanation: "旅行中最常用的短语之一：机场值机、酒店入住都用它。在职场和日常里，也指「主动问候确认一下对方近况」。",
            usage: "check in at the desk（在前台办理）；check in with sb.（向某人汇报或问候近况）。",
            scenarios: ["酒店前台", "机场值机", "同事问候"],
            examples: [
                .init(english: "What's the earliest time we can check in to the room?", chinese: "我们最早几点可以办理入住？", context: "酒店咨询"),
                .init(english: "Just checking in to see how you're doing!", chinese: "就是来问候一下，看你最近怎么样！", context: "发消息")
            ],
            synonyms: [
                .init(english: "register", meaning: "登记注册", nuance: "更正式。"),
                .init(english: "say hi", meaning: "打个招呼", nuance: "对应问候含义。")
            ],
            antonyms: [
                .init(english: "check out", meaning: "办理退房；结账", nuance: "离开酒店或超市买单。")
            ],
            spokenTip: "check 的尾音 k 和 in 连读成 /tʃɛkɪn/。",
            register: .neutral,
            category: .travel
        ),

        // 19. on the house
        WordItem(
            word: "on the house",
            phoneticUS: "/ɑːn ðə haʊs/",
            phoneticUK: "/ɒn ðə haʊs/",
            partOfSpeech: "习语",
            meaning: "店家免费赠送；免单",
            detailedExplanation: "这里的 house 指「餐厅、酒吧或店家」。说 It's on the house 就是「这单算店里的，不用你付钱」。",
            usage: "常放在句尾作表语：The drinks are on the house。",
            scenarios: ["餐厅用餐", "咖啡馆", "酒店礼遇"],
            examples: [
                .init(english: "The dessert is on the house since you waited so long.", chinese: "因为您等了很久，这道甜点免费送您。", context: "餐厅致歉"),
                .init(english: "Don't worry about the coffee, it's on the house today.", chinese: "咖啡不用付钱了，今天店家请客。", context: "小店互动")
            ],
            synonyms: [
                .init(english: "complimentary", meaning: "免费赠送的", nuance: "酒店和航空中非常正式礼貌的说法。"),
                .init(english: "free of charge", meaning: "免费", nuance: "通用正式表达。")
            ],
            antonyms: [
                .init(english: "on your own tab", meaning: "记在你自己账上", nuance: "自费购买。"),
                .init(english: "at full price", meaning: "按原价", nuance: "没有任何折扣或赠送。")
            ],
            spokenTip: "重音落在 house 上，语气带有惊喜感。",
            register: .casual,
            category: .travel
        ),

        // 20. to go
        WordItem(
            word: "to go",
            phoneticUS: "/tuː ɡoʊ/",
            phoneticUK: "/tuː ɡəʊ/",
            partOfSpeech: "短语",
            meaning: "打包带走（北美点餐高频）",
            detailedExplanation: "在北美餐厅和咖啡馆，服务员一定会问 For here or to go?（堂食还是打包？）。回答 To go, please 既简短又地道。",
            usage: "放在餐品后面：two coffees to go（两杯咖啡打包）。",
            scenarios: ["咖啡店", "快餐店", "餐厅打包"],
            examples: [
                .init(english: "Can I get an iced americano to go, please?", chinese: "请给我一杯冰美式，打包带走。", context: "咖啡馆点单"),
                .init(english: "Could we get a box to go?", chinese: "能给我们一个打包盒吗？", context: "饭后打包")
            ],
            synonyms: [
                .init(english: "takeaway", meaning: "外卖/打包（英澳）", nuance: "英国、澳洲和新西兰更常用。"),
                .init(english: "takeout", meaning: "外带餐食（名词）", nuance: "常指整份外卖，如 Chinese takeout。")
            ],
            antonyms: [
                .init(english: "for here", meaning: "堂食；在这里吃", nuance: "北美最直接的反义表达。"),
                .init(english: "dine in", meaning: "店内就餐", nuance: "稍微书面/菜单标示。")
            ],
            spokenTip: "to 弱读 /tə/，go 重读清晰。",
            register: .neutral,
            category: .travel
        ),

        // 21. drop off
        WordItem(
            word: "drop off",
            phoneticUS: "/drɑːp ɔːf/",
            phoneticUK: "/drɒp ɒf/",
            partOfSpeech: "动词短语",
            meaning: "把人/物送到并放下；略微下降",
            detailedExplanation: "开车顺路把朋友送到地铁站、在机场放下行李、把快递寄放在门口，都可以用 drop off。也有「数量下降、打瞌睡」之意。",
            usage: "drop + 人/物 + off + 地点（如 drop me off at the station）。",
            scenarios: ["打车出行", "朋友顺路送人", "寄送物品"],
            examples: [
                .init(english: "Could you drop me off near the main entrance?", chinese: "可以把我在正门附近放下吗？", context: "打车下车"),
                .init(english: "I'll drop off the package on my way home.", chinese: "我回家路上顺便把包裹送过去。", context: "日常顺路")
            ],
            synonyms: [
                .init(english: "let me out", meaning: "让我在这里下车", nuance: "特指乘车要求停车。")
            ],
            antonyms: [
                .init(english: "pick up", meaning: "接人；取件", nuance: "与 drop off 完美配对的常用短语。")
            ],
            spokenTip: "drop 尾音 p 和 off 清晰连读。",
            register: .neutral,
            category: .travel
        ),

        // 22. Wednesday (Foundation deep entry)
        WordItem(
            word: "Wednesday",
            phoneticUS: "/ˈwɛnzdeɪ/",
            phoneticUK: "/ˈwɛnzdeɪ/",
            partOfSpeech: "专有名词",
            meaning: "星期三",
            detailedExplanation: "英语一周的第四天（按欧美日历习惯，周日为第一天），名称源自北欧神话主神奥丁（Woden's day）。",
            usage: "首字母必须永远大写！搭配介词 on（on Wednesday 在周三，on Wednesdays 每个周三）。缩写 Wed.。",
            scenarios: ["约时间", "写日程", "职场排期"],
            examples: [
                .init(english: "Let's meet on Wednesday afternoon.", chinese: "我们周三下午见吧。", context: "预约见面"),
                .init(english: "We have team lunch every Wednesday.", chinese: "我们每周三都有团队午餐。", context: "工作安排")
            ],
            synonyms: [
                .init(english: "midweek", meaning: "周中", nuance: "泛指星期二至星期四之间。"),
                .init(english: "hump day", meaning: "小周五/周三（俚语）", nuance: "幽默说法，表示熬过周三就快到周末。")
            ],
            antonyms: [],
            spokenTip: "关键陷阱：中间的字母 d 完全不发音！正确读作 WENZ-day。",
            commonMistake: .init(wrong: "in Wednesday / wednesday", right: "on Wednesday", reason: "星期前必须用 on，且首字母永远大写。"),
            register: .neutral,
            category: .basics
        ),

        // 23. February (Foundation deep entry)
        WordItem(
            word: "February",
            phoneticUS: "/ˈfɛbruəri/",
            phoneticUK: "/ˈfɛbruəri/",
            partOfSpeech: "专有名词",
            meaning: "二月",
            detailedExplanation: "公历第二个月，平年 28 天、闰年 29 天。很多初学者容易漏掉中间的第一个 r。",
            usage: "只说月份用介词 in（in February）；具体到某天用 on（on February 14th）。缩写 Feb.。",
            scenarios: ["说生日", "定旅行日期", "做计划"],
            examples: [
                .init(english: "My birthday is in February.", chinese: "我的生日在二月。", context: "自我介绍"),
                .init(english: "Valentine's Day falls on February fourteenth.", chinese: "情人节在二月十四日。", context: "说节日日期")
            ],
            synonyms: [],
            antonyms: [],
            spokenTip: "美式口语中很多人会把第一个 r 轻读成 feb-yoo-ary，但拼写一定要写全 Feb-r-u-a-r-y。",
            commonMistake: .init(wrong: "on February", right: "in February", reason: "单独说月份用介词 in；只有加上具体日期才用 on。"),
            register: .neutral,
            category: .basics
        ),

        // 24. overwhelmed (Emotion & Opinion)
        WordItem(
            word: "overwhelmed",
            phoneticUS: "/ˌoʊvərˈwɛlmd/",
            phoneticUK: "/ˌəʊvəˈwɛlmd/",
            partOfSpeech: "形容词",
            meaning: "不堪重负的；不知所措的；受宠若惊的",
            detailedExplanation: "当任务、信息或情绪像潮水一样涌来让你招架不住时，用 overwhelmed 最贴切。偶尔也用于正面语境（如被热情感动得不知所措）。",
            usage: "常用句型：feel overwhelmed by + 原因（因为……而喘不过气）。",
            scenarios: ["表达压力", "职场倾诉", "情感交流"],
            examples: [
                .init(english: "I'm feeling a bit overwhelmed with work this week.", chinese: "这周工作量让我有点喘不过气。", context: "倾诉压力"),
                .init(english: "Don't try to learn everything at once or you'll get overwhelmed.", chinese: "别想一次全学会，不然会不知所措。", context: "学习建议")
            ],
            synonyms: [
                .init(english: "stressed out", meaning: "压力山大的", nuance: "口语更随意常见。"),
                .init(english: "swamped", meaning: "忙得不可开交", nuance: "特指事情/邮件堆积如山。")
            ],
            antonyms: [
                .init(english: "calm", meaning: "平静的", nuance: "内心安稳。"),
                .init(english: "in control", meaning: "尽在掌握的", nuance: "一切有条不紊。")
            ],
            spokenTip: "注意 wh 里的 h 不发音，重音在 -whelmed 上。",
            register: .neutral,
            category: .emotion
        ),

        // 25. relieved
        WordItem(
            word: "relieved",
            phoneticUS: "/rɪˈliːvd/",
            phoneticUK: "/rɪˈliːvd/",
            partOfSpeech: "形容词",
            meaning: "松了一口气的；如释重负的",
            detailedExplanation: "原本担心发生坏事，结果一切顺利或误会解除了，那种心里石头落地的感觉就是 relieved。",
            usage: "feel relieved / be relieved to hear that...（听到……松了口气）。",
            scenarios: ["情绪表达", "收到好消息", "解决问题后"],
            examples: [
                .init(english: "I'm so relieved that the flight wasn't canceled.", chinese: "航班没取消，我真是松了口气。", context: "旅行"),
                .init(english: "She felt relieved after finishing the exam.", chinese: "考完试后她感到如释重负。", context: "考试结束")
            ],
            synonyms: [
                .init(english: "reassured", meaning: "感到安心的", nuance: "因别人的安慰而放心。"),
                .init(english: "at ease", meaning: "轻松自在的", nuance: "不紧张。")
            ],
            antonyms: [
                .init(english: "anxious", meaning: "焦虑不安的", nuance: "心神不宁。"),
                .init(english: "worried", meaning: "担心的", nuance: "最常用反义词。")
            ],
            spokenTip: "ie 发长音 /iː/，词尾 d 轻咬收住。",
            register: .neutral,
            category: .emotion
        ),

        // 26. definitely
        WordItem(
            word: "definitely",
            phoneticUS: "/ˈdɛfɪnətli/",
            phoneticUK: "/ˈdɛfɪnətli/",
            partOfSpeech: "副词",
            meaning: "绝对；肯定；当然",
            detailedExplanation: "母语者最喜欢用来加强肯定语气的词之一。既可以独立回答问题（「当然！」），也可以修饰动词或形容词。",
            usage: "单独回应：Definitely! / 句中：You should definitely try this place。",
            scenarios: ["强烈推荐", "肯定回应", "表达观点"],
            examples: [
                .init(english: "You should definitely visit that museum.", chinese: "你绝对应该去看看那家博物馆。", context: "推荐"),
                .init(english: "Are you coming to the party? — Definitely!", chinese: "你会来派对吗？——肯定去！", context: "邀约")
            ],
            synonyms: [
                .init(english: "for sure", meaning: "毫无疑问", nuance: "口语更轻松。"),
                .init(english: "absolutely", meaning: "绝对如此", nuance: "赞同度更高，语气饱满。")
            ],
            antonyms: [
                .init(english: "maybe", meaning: "也许；可能", nuance: "不确定。"),
                .init(english: "unlikely", meaning: "不太可能的", nuance: "偏向否定。")
            ],
            spokenTip: "重音在第一音节 DEF-；注意拼写是 finite（不是 a!）。",
            commonMistake: .init(wrong: "definately", right: "definitely", reason: "英文拼写高频错误，记住中间是 finite。"),
            register: .neutral,
            category: .emotion
        )
    ]
}
