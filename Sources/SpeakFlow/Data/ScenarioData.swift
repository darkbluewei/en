import Foundation

enum ScenarioData {
    static let dialogues: [ScenarioDialogue] = [
        ScenarioDialogue(
            id: "greeting-intro",
            title: "初见打招呼与自我介绍",
            subtitle: "学会自然破冰、交换姓名与近况",
            icon: "hand.wave.fill",
            goal: "熟练问好、说出来自哪里，以及礼貌收尾。",
            lines: [
                .init(speaker: "A", english: "Hi! Nice to meet you. I'm Alex.", chinese: "嗨！很高兴认识你，我叫 Alex。", tip: "Nice to meet you 语气轻快上扬。"),
                .init(speaker: "B", english: "Nice to meet you too! I'm Lin. Where are you from?", chinese: "我也很高兴认识你！我叫 Lin。你从哪里来？", tip: "too 轻读衔接自然。"),
                .init(speaker: "A", english: "I'm from Seattle. How's it going today?", chinese: "我来自西雅图。你今天过得怎么样？", tip: "How's it going 是美国最常见寒暄。"),
                .init(speaker: "B", english: "Pretty good, thanks! What about you?", chinese: "挺好的，谢谢！你呢？", tip: "用 Pretty good 代替单调的 Fine。")
            ]
        ),
        ScenarioDialogue(
            id: "coffee-shop",
            title: "咖啡店点餐",
            subtitle: "堂食还是打包、大小杯与结账",
            icon: "cup.and.saucer.fill",
            goal: "用 I'd like / Can I get 完成完整点单。",
            lines: [
                .init(speaker: "Barista", english: "Hi there! What can I get for you today?", chinese: "嗨！今天想喝点什么？", tip: "口语非常高频的服务开场。"),
                .init(speaker: "You", english: "Hi, I'd like a medium iced latte, please.", chinese: "嗨，我想要一杯中杯冰拿铁，谢谢。", tip: "用 I'd like + 饮品 + please。"),
                .init(speaker: "Barista", english: "Sure! Is that for here or to go?", chinese: "好的！堂食还是打包？", tip: "for here 堂食，to go 打包。"),
                .init(speaker: "You", english: "To go, please. Can I pay by card?", chinese: "打包，谢谢。我可以刷卡吗？", tip: "也可以说 Tap to pay（碰一碰付款）。")
            ]
        ),
        ScenarioDialogue(
            id: "asking-directions",
            title: "问路与搭车",
            subtitle: "礼貌询问地铁站、步行时间与下车点",
            icon: "map.fill",
            goal: "掌握 Excuse me 与 How long does it take。",
            lines: [
                .init(speaker: "You", english: "Excuse me, where is the nearest subway station?", chinese: "打扰一下，最近的地铁站在哪儿？", tip: "问路前一定要先说 Excuse me。"),
                .init(speaker: "Local", english: "Go straight for two blocks, then turn left.", chinese: "直走两个街区，然后左转。", tip: "blocks 街区是北美指路高频词。"),
                .init(speaker: "You", english: "How long does it take on foot?", chinese: "走路过去要多久？", tip: "on foot 步行，by bus 坐公交。"),
                .init(speaker: "Local", english: "About five minutes. You can't miss it!", chinese: "大约五分钟，很容易找到的！", tip: "You can't miss it = 你肯定不会错过。")
            ]
        ),
        ScenarioDialogue(
            id: "hotel-checkin",
            title: "酒店办理入住",
            subtitle: "确认预订、早餐时间与 Wi-Fi 密码",
            icon: "bed.double.fill",
            goal: "用英语顺利拿到房卡并确认基本设施。",
            lines: [
                .init(speaker: "You", english: "Hello, I'd like to check in. I have a reservation under Lin.", chinese: "你好，我想办理入住，我用 Lin 这个名字预订的。", tip: "a reservation under + 姓氏。"),
                .init(speaker: "Staff", english: "Welcome! May I see your passport and a card, please?", chinese: "欢迎！请出示您的护照和一张银行卡。", tip: "May I see... 比 Show me 礼貌。"),
                .init(speaker: "You", english: "Here you go. What time is breakfast served?", chinese: "给您。早餐几点供应？", tip: "递东西时说 Here you go 最自然。"),
                .init(speaker: "Staff", english: "From seven to ten in the morning on the second floor.", chinese: "早上七点到十点，在二楼。", tip: "楼层用 on the second floor。")
            ]
        ),
        ScenarioDialogue(
            id: "work-standup",
            title: "简单职场沟通",
            subtitle: "约时间、同步进度与回头跟进",
            icon: "briefcase.fill",
            goal: "用几句地道短语把会议和任务沟通清楚。",
            lines: [
                .init(speaker: "Colleague", english: "Are you free on Thursday morning for a quick chat?", chinese: "你周四早上有空快速聊一下吗？", tip: "a quick chat 轻松不压迫。"),
                .init(speaker: "You", english: "Let me check my calendar. Yes, ten o'clock works for me.", chinese: "我看下日程。可以，十点很适合我。", tip: "...works for me = 这个时间我可以。"),
                .init(speaker: "Colleague", english: "Sounds good! We can walk through the timeline together.", chinese: "太好了！我们可以一起过一遍时间表。", tip: "walk through = 逐步过一遍。"),
                .init(speaker: "You", english: "Great, I'll follow up with an email after the meeting.", chinese: "好的，会后我会发邮件跟进。", tip: "follow up = 跟进。")
            ]
        )
    ]
}
