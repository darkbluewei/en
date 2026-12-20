import Foundation

enum ScenarioData {
    static let dialogues: [ScenarioDialogue] = [
        ScenarioDialogue(id: "greeting-intro", title: "1. 初见打招呼与自我介绍", subtitle: "自然破冰、交换姓名、城市与近况", icon: "hand.wave.fill", goal: "熟练问好、介绍来历并温暖收尾。", lines: [
            .init(speaker: "A", english: "Hi! Nice to meet you. I'm Alex.", chinese: "嗨！很高兴认识你，我叫 Alex。", tip: "Nice to meet you 语调轻快上扬。"),
            .init(speaker: "B", english: "Nice to meet you too! I'm Lin. Where are you from?", chinese: "我也很高兴认识你！我叫 Lin。你从哪里来？", tip: "too 轻读衔接自然。"),
            .init(speaker: "A", english: "I'm from Seattle. How's it going today?", chinese: "我来自西雅图。你今天过得怎么样？", tip: "How's it going 是北美最常见寒暄。"),
            .init(speaker: "B", english: "Pretty good, thanks! What do you do?", chinese: "挺好的，谢谢！你是做什么工作的？", tip: "问职业最自然的方式。"),
            .init(speaker: "A", english: "I work in design. How about you?", chinese: "我做设计的。你呢？", tip: "简洁介绍行业。"),
            .init(speaker: "B", english: "I'm a software engineer. It was great chatting with you!", chinese: "我是软件工程师。跟你聊天很愉快！", tip: "自然收尾告别。")
        ]),
        ScenarioDialogue(id: "coffee-shop", title: "2. 咖啡店点餐", subtitle: "堂食打包、大小杯、换奶与结账", icon: "cup.and.saucer.fill", goal: "用 I'd like / Can I get 完成流畅点单。", lines: [
            .init(speaker: "Barista", english: "Hi there! What can I get for you today?", chinese: "嗨！今天想喝点什么？", tip: "高频服务开场。"),
            .init(speaker: "You", english: "Hi, I'd like a medium iced latte, please.", chinese: "嗨，我想要一杯中杯冰拿铁，谢谢。", tip: "I'd like + 饮品 + please。"),
            .init(speaker: "Barista", english: "Sure! Any milk preference? Oat milk or regular?", chinese: "好的！牛奶有偏好吗？燕麦奶还是普通奶？", tip: "oat milk 燕麦奶。"),
            .init(speaker: "You", english: "Oat milk, please. And less ice.", chinese: "燕麦奶，谢谢。少冰。", tip: "less sugar 少糖 / no ice 去冰。"),
            .init(speaker: "Barista", english: "Got it! Is that for here or to go?", chinese: "收到！堂食还是打包？", tip: "for here 堂食，to go 打包。"),
            .init(speaker: "You", english: "To go, please. Can I tap to pay?", chinese: "打包，谢谢。可以碰一碰支付吗？", tip: "刷卡说 pay by card。")
        ]),
        ScenarioDialogue(id: "asking-directions", title: "3. 问路与搭车", subtitle: "询问地铁站、步行时间与下车点", icon: "map.fill", goal: "掌握 Excuse me、block 与 drop me off。", lines: [
            .init(speaker: "You", english: "Excuse me, where is the nearest subway station?", chinese: "打扰一下，最近的地铁站在哪儿？", tip: "问路先说 Excuse me。"),
            .init(speaker: "Local", english: "Go straight for two blocks, then turn left.", chinese: "直走两个街区，然后左转。", tip: "blocks 街区是北美高频词。"),
            .init(speaker: "You", english: "Is it across from the bank?", chinese: "在银行对面吗？", tip: "复述确认更不容易走错。"),
            .init(speaker: "Local", english: "Yes, right next to the coffee shop.", chinese: "对的，就在咖啡店旁边。", tip: "right next to 紧挨着。"),
            .init(speaker: "You", english: "How long does it take on foot?", chinese: "走路过去要多久？", tip: "on foot 步行。"),
            .init(speaker: "Local", english: "About five minutes. You can't miss it!", chinese: "大约五分钟，很好找的！", tip: "You can't miss it = 肯定能看见。")
        ]),
        ScenarioDialogue(id: "hotel-checkin", title: "4. 酒店办理入住", subtitle: "确认预订、押金、早餐时间与 Wi-Fi", icon: "bed.double.fill", goal: "独立完成入住沟通并确认设施。", lines: [
            .init(speaker: "You", english: "Hello, I'd like to check in. I have a reservation under Lin.", chinese: "你好，我想办理入住，预订姓名是 Lin。", tip: "a reservation under + 姓氏。"),
            .init(speaker: "Staff", english: "Welcome! May I see your passport and a credit card?", chinese: "欢迎！请出示护照和一张信用卡。", tip: "押金常需要信用卡预授权。"),
            .init(speaker: "You", english: "Here you go. Could I get a quiet room on a higher floor?", chinese: "给您。能帮我安排高楼层安静点的房间吗？", tip: "高楼层 on a higher floor。"),
            .init(speaker: "Staff", english: "Of course! Room 1208 is ready for you.", chinese: "当然！1208 房已经准备好了。", tip: "房号读 twelve oh eight。"),
            .init(speaker: "You", english: "Thanks! What time is breakfast, and what's the Wi-Fi password?", chinese: "谢谢！早餐几点，Wi-Fi 密码是多少？", tip: "最实用两连问。"),
            .init(speaker: "Staff", english: "Breakfast is from seven to ten on the second floor. Check out is at noon.", chinese: "早餐七点到十点在二楼，中午十二点退房。", tip: "noon 正午 12 点。")
        ]),
        ScenarioDialogue(id: "shopping-return", title: "5. 商店购物与退换货", subtitle: "问尺码、试穿、打折与 30 天退货", icon: "bag.fill", goal: "熟练处理试穿、询问价格与退换货。", lines: [
            .init(speaker: "You", english: "Excuse me, do you have this jacket in a medium?", chinese: "打扰一下，这件夹克有中号吗？", tip: "in a small / medium / large。"),
            .init(speaker: "Staff", english: "Let me check in the back for you. Yes, here you go!", chinese: "我去后面帮您查一下。有的，给您！", tip: "in the back 指仓库。"),
            .init(speaker: "You", english: "Can I try this on? Where is the fitting room?", chinese: "可以试穿吗？试衣间在哪儿？", tip: "try it on 试穿。"),
            .init(speaker: "Staff", english: "Right over there on your left. It's twenty percent off today!", chinese: "就在您左边。今天打八折哦！", tip: "20% off = 打八折！"),
            .init(speaker: "You", english: "Oh awesome! What's your return policy just in case?", chinese: "太好了！顺便问下退货政策是怎样的？", tip: "just in case 以防万一。"),
            .init(speaker: "Staff", english: "Keep the receipt, and you can return or exchange it within thirty days.", chinese: "保留小票，30 天内可以退换。", tip: "receipt 的 p 不发音。")
        ]),
        ScenarioDialogue(id: "work-standup", title: "6. 简单职场沟通", subtitle: "约会议时间、同步进度与会后跟进", icon: "briefcase.fill", goal: "用职场高频短语清晰对齐工作。", lines: [
            .init(speaker: "Colleague", english: "Are you free on Thursday morning for a quick chat?", chinese: "周四早上有空快速聊一下吗？", tip: "a quick chat 轻松自然。"),
            .init(speaker: "You", english: "Let me check my schedule. Yes, ten o'clock works for me.", chinese: "我看下日程。十点很合适。", tip: "...works for me = 时间可以。"),
            .init(speaker: "Colleague", english: "Sounds good! We can walk through the timeline together.", chinese: "太好了！我们可以一起过一遍时间表。", tip: "walk through = 逐步过一遍。"),
            .init(speaker: "You", english: "Let's make sure we're all on the same page.", chinese: "我们确保大家理解一致。", tip: "on the same page 达成共识。"),
            .init(speaker: "Colleague", english: "If there's any bottleneck, let me know right away.", chinese: "如果有任何卡点，马上告诉我。", tip: "bottleneck 瓶颈。"),
            .init(speaker: "You", english: "Definitely! I'll follow up with a recap email afterward.", chinese: "一定！会后我发一封总结邮件跟进。", tip: "recap 回顾总结。")
        ]),
        // 6 NEW REAL-WORLD SCENARIOS (7–12)
        ScenarioDialogue(id: "restaurant-dinner", title: "7. 餐厅订位与点正餐", subtitle: "要菜单、忌口说明、要水与 AA 结账", icon: "fork.knife", goal: "自信应对西餐厅全流程点餐。", lines: [
            .init(speaker: "Host", english: "Good evening! Do you have a reservation?", chinese: "晚上好！请问有预订吗？", tip: "预订 reservation。"),
            .init(speaker: "You", english: "Not yet. Do you have a table for two?", chinese: "还没。请问有两人桌吗？", tip: "a table for two。"),
            .init(speaker: "Server", english: "Right this way! Are you ready to order?", chinese: "这边请！准备好点菜了吗？", tip: "需要再看看说 Give us a few minutes。"),
            .init(speaker: "You", english: "I'd like the grilled salmon, and I'm allergic to peanuts.", chinese: "我想要烤三文鱼，另外我对花生过敏。", tip: "忌口过敏一定要提前说。"),
            .init(speaker: "Server", english: "Thanks for letting me know. How is everything tasting?", chinese: "谢谢告知。味道怎么样？", tip: "美式服务员会中途来关心口味。"),
            .init(speaker: "You", english: "Delicious! Could we have the check and split the bill?", chinese: "太好吃了！能买单并 AA 分开结吗？", tip: "美餐常用 check。")
        ]),
        ScenarioDialogue(id: "airport-customs", title: "8. 机场值机与过海关", subtitle: "托运行李、选靠窗位与海关经典三问", icon: "airplane.departure", goal: "轻松应对值机和入境询问。", lines: [
            .init(speaker: "Agent", english: "Where are you flying today? Any checked luggage?", chinese: "今天飞去哪里？有托运行李吗？", tip: "checked luggage 托运。"),
            .init(speaker: "You", english: "I'm flying to San Francisco, just one carry-on bag.", chinese: "我飞旧金山，只有一个随身登机箱。", tip: "carry-on 随身行李。"),
            .init(speaker: "Agent", english: "Window or aisle seat? Here's your boarding pass.", chinese: "靠窗还是靠过道？这是您的登机牌。", tip: "aisle 的 s 不发音。"),
            .init(speaker: "Officer", english: "What's the purpose of your visit?", chinese: "您此次来访的目的是什么？", tip: "旅游 tourism，出差 business。"),
            .init(speaker: "You", english: "I'm here on vacation for ten days.", chinese: "我来度假十天。", tip: "回答简洁自信。"),
            .init(speaker: "Officer", english: "Where will you be staying? Enjoy your trip!", chinese: "您住在哪里？祝您旅途愉快！", tip: "准备好酒店地址。")
        ]),
        ScenarioDialogue(id: "doctor-pharmacy", title: "9. 看诊与药房买药", subtitle: "描述发烧/头疼/喉咙痛与问用量", icon: "cross.case.fill", goal: "清楚表达症状并听懂用药说明。", lines: [
            .init(speaker: "Pharmacist", english: "Hi, how can I help you today?", chinese: "你好，有什么可以帮您？", tip: "pharmacy 药房。"),
            .init(speaker: "You", english: "I have a bad headache and a sore throat since yesterday.", chinese: "我从昨天开始头疼得厉害，喉咙也痛。", tip: "since + 过去时间点。"),
            .init(speaker: "Pharmacist", english: "Do you have a fever or any allergies?", chinese: "您有发烧或药物过敏吗？", tip: "务必清楚说明过敏史。"),
            .init(speaker: "You", english: "No fever, and I'm allergic to penicillin.", chinese: "没发烧，我对青霉素过敏。", tip: "penicillin 青霉素。"),
            .init(speaker: "Pharmacist", english: "I recommend this medicine. Take two tablets every six hours.", chinese: "我推荐这款药，每六小时吃两片。", tip: "tablet 药片。"),
            .init(speaker: "You", english: "Should I take it after meals? Thank you!", chinese: "需要饭后吃吗？谢谢！", tip: "after meals 饭后。")
        ]),
        ScenarioDialogue(id: "renting-apartment", title: "10. 租房看房与水电沟通", subtitle: "询问房租、水电网全包与押金退还", icon: "house.and.flag.fill", goal: "问清租房核心条款不踩坑。", lines: [
            .init(speaker: "You", english: "Hi, I'm interested in the one-bedroom apartment. Is it still available?", chinese: "你好，我对那套一居室感兴趣，还在招租吗？", tip: "Is it still available?"),
            .init(speaker: "Landlord", english: "Yes! It's on the fourth floor with lots of natural light.", chinese: "是的！在四楼，采光很好。", tip: "natural light 自然采光。"),
            .init(speaker: "You", english: "Does the rent include utilities and Wi-Fi?", chinese: "房租包含水电煤气和网络吗？", tip: "utilities 公用事业费。"),
            .init(speaker: "Landlord", english: "Water and trash are included, electricity is separate.", chinese: "包含水费和垃圾费，电费另算。", tip: "separate 单独算。"),
            .init(speaker: "You", english: "How much is the security deposit, and is it refundable?", chinese: "押金多少钱？可以退吗？", tip: "refundable 可退的。"),
            .init(speaker: "Landlord", english: "One month's rent, fully refundable when you move out.", chinese: "一个月房租，退租时全额退还。", tip: "move out 搬走。")
        ]),
        ScenarioDialogue(id: "phone-reschedule", title: "11. 电话预约与礼貌改期", subtitle: "预约看牙/面试、听不清请慢点说、改期", icon: "phone.fill", goal: "克服「怕接英文电话」的心理障碍。", lines: [
            .init(speaker: "Staff", english: "Good morning, Downtown Dental. How can I help you?", chinese: "早上好，市中心牙科诊所，有什么帮您？", tip: "电话开场固定格式。"),
            .init(speaker: "You", english: "Hi, I have an appointment this Wednesday, but I need to reschedule.", chinese: "你好，我本周三有预约，但需要改期。", tip: "reschedule 改期。"),
            .init(speaker: "Staff", english: "No problem. Would Friday at two thirty work for you?", chinese: "没问题。周五下午两点半方便吗？", tip: "work for you = 合适吗。"),
            .init(speaker: "You", english: "Could you hold on a second while I check my calendar?", chinese: "能稍等一下吗，我看下日历？", tip: "hold on 稍等。"),
            .init(speaker: "You", english: "Yes, Friday at two thirty works great. Thank you!", chinese: "可以，周五两点半很合适。谢谢！", tip: "明确复述确认时间。"),
            .init(speaker: "Staff", english: "All set! We'll send you a text reminder tomorrow.", chinese: "都安排好了！明天发短信提醒您。", tip: "all set = 全搞定。")
        ]),
        ScenarioDialogue(id: "job-interview", title: "12. 求职面试高频问答", subtitle: "自我介绍、优势、抗压能力与反问", icon: "person.badge.key.fill", goal: "流畅自信完成英文面试核心三问。", lines: [
            .init(speaker: "Interviewer", english: "Thanks for coming in. Tell me a little about yourself.", chinese: "谢谢来面试，请简单介绍一下自己。", tip: "保持 1 分钟内清晰结构。"),
            .init(speaker: "You", english: "I have three years of experience in product design and love solving user problems.", chinese: "我有三年产品设计经验，喜欢解决用户问题。", tip: "experience 不可数。"),
            .init(speaker: "Interviewer", english: "What would you say is your biggest strength?", chinese: "你觉得你最大的优势是什么？", tip: "biggest strength 最大优势。"),
            .init(speaker: "You", english: "I'm well-organized and always follow up to keep everyone on the same page.", chinese: "我很有条理，总是及时跟进让团队信息一致。", tip: "用上核心职场短语！"),
            .init(speaker: "Interviewer", english: "Great! Do you have any questions for us?", chinese: "很好！你有什么问题想问我们吗？", tip: "一定要准备 1–2 个问题。"),
            .init(speaker: "You", english: "Yes, what does success look like in the first ninety days?", chinese: "有的，这个岗位前 90 天做到什么算成功？", tip: "超高分反问句！")
        ])
    ]
}
