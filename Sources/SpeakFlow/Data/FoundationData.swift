import Foundation

enum FoundationData {
    static let topics: [FoundationTopic] = [
        // 1. Cardinal Numbers
        FoundationTopic(
            id: "cardinal-numbers",
            title: "1. 基数词（数字 0–1000）",
            subtitle: "报电话、价格、年龄、房间号必备",
            icon: "number.circle.fill",
            usageGuide: "13–19 以 -teen 结尾（重音偏后），20–90 以 -ty 结尾（重音在前）；复合数字加连字符（twenty-one）。点击任何卡片均可朗读。",
            entries: [
                .init(display: "0", english: "zero", phonetic: "/ˈzɪroʊ/", meaning: "零", tip: "电话号码常读 oh", usage: "数学与温度说 zero，房间号 205 可读 two oh five。", example: "My room number is two zero five.", exampleCN: "我的房间号是 205。", related: ["oh", "nil"]),
                .init(display: "1", english: "one", phonetic: "/wʌn/", meaning: "一", tip: "以 /w/ 开头", usage: "可作代词指代同类单数物品。", example: "Can I get one coffee?", exampleCN: "能给我一杯咖啡吗？", related: ["first", "single"]),
                .init(display: "2", english: "two", phonetic: "/tuː/", meaning: "二", tip: "w 不发音", usage: "与 too / to 同音，靠语境区分。", example: "A table for two, please.", exampleCN: "请给我一个两人桌。", related: ["second", "double"]),
                .init(display: "3", english: "three", phonetic: "/θriː/", meaning: "三", tip: "th 咬舌送气", usage: "区分 tree（树）。", example: "I will stay here for three days.", exampleCN: "我会在这里待三天。", related: ["third", "triple"]),
                .init(display: "5", english: "five", phonetic: "/faɪv/", meaning: "五", tip: "v 轻咬下唇", usage: "注意与 fifteen / fifty 的拼写变化（ve 变 f）。", example: "Give me five minutes.", exampleCN: "给我五分钟。", related: ["fifth", "fifteen", "fifty"]),
                .init(display: "8", english: "eight", phonetic: "/eɪt/", meaning: "八", tip: "gh 不发音", usage: "双元音 /eɪ/。", example: "We open at eight in the morning.", exampleCN: "我们早上八点开门。", related: ["eighth", "eighteen", "eighty"]),
                .init(display: "12", english: "twelve", phonetic: "/twɛlv/", meaning: "十二", tip: "lv 清楚收尾", usage: "一打（12个）叫 a dozen。", example: "There are twelve months in a year.", exampleCN: "一年有十二个月。", related: ["twelfth", "dozen"]),
                .init(display: "13", english: "thirteen", phonetic: "/ˌθɜːrˈtiːn/", meaning: "十三", tip: "重音在 -teen", usage: "与 thirty 区分重音位置。", example: "She is thirteen years old.", exampleCN: "她十三岁。", related: ["thirty", "thirteenth"]),
                .init(display: "15", english: "fifteen", phonetic: "/ˌfɪfˈtiːn/", meaning: "十五", tip: "不是 fiveteen", usage: "报时间时 15 分钟也说 a quarter。", example: "I'll be ready in fifteen minutes.", exampleCN: "我十五分钟后准备好。", related: ["fifty", "a quarter"]),
                .init(display: "20", english: "twenty", phonetic: "/ˈtwɛnti/", meaning: "二十", tip: "美音常读 twen-ny", usage: "复合数字：twenty-one（21）。", example: "It takes about twenty minutes on foot.", exampleCN: "步行大约二十分钟。", related: ["twentieth"]),
                .init(display: "30", english: "thirty", phonetic: "/ˈθɜːrti/", meaning: "三十", tip: "重音在前", usage: "8:30 口语常说 eight thirty。", example: "Our meeting is at ten thirty.", exampleCN: "我们的会议在十点半。", related: ["thirteen", "thirtieth"]),
                .init(display: "40", english: "forty", phonetic: "/ˈfɔːrti/", meaning: "四十", tip: "没有字母 u！", usage: "高频拼写陷阱：forty 不是 fourty。", example: "This jacket is forty dollars.", exampleCN: "这件夹克四十美元。", related: ["fourteen", "four"]),
                .init(display: "50", english: "fifty", phonetic: "/ˈfɪfti/", meaning: "五十", tip: "重音在 fif-", usage: "fifty-fifty 表示对半平分。", example: "Let's split the bill fifty-fifty.", exampleCN: "我们 AA 平分账单吧。", related: ["fifteen", "half"]),
                .init(display: "100", english: "one hundred", phonetic: "/wʌn ˈhʌndrəd/", meaning: "一百", tip: "可说 a hundred", usage: "一百零五：one hundred and five。", example: "One hundred percent agreed!", exampleCN: "百分百同意！", related: ["percent"]),
                .init(display: "1,000", english: "one thousand", phonetic: "/wʌn ˈθaʊzənd/", meaning: "一千", tip: "每三位进一位", usage: "一万是 ten thousand。", example: "Over one thousand people attended.", exampleCN: "超过一千人参加了。", related: ["ten thousand", "one million"])
            ]
        ),

        // 2. Ordinal Numbers
        FoundationTopic(
            id: "ordinal-numbers",
            title: "2. 序数词（日期与顺序）",
            subtitle: "1st–31st 变化口诀、楼层与排名",
            icon: "list.number",
            usageGuide: "口诀：「一二三特殊记，八去 t 九去 e，ve 要用 f 替，ty 变 tie 再加 th」。说日期前通常加 the。",
            entries: [
                .init(display: "1st", english: "first", phonetic: "/fɜːrst/", meaning: "第一", tip: "缩写 1st", usage: "first floor 美国指一楼，英国指二楼。", example: "This is my first time here.", exampleCN: "这是我第一次来这。", related: ["one", "last"]),
                .init(display: "2nd", english: "second", phonetic: "/ˈsɛkənd/", meaning: "第二；秒", tip: "缩写 2nd", usage: "Wait a second = 等一秒。", example: "The restroom is on the second floor.", exampleCN: "洗手间在二楼。", related: ["two"]),
                .init(display: "3rd", english: "third", phonetic: "/θɜːrd/", meaning: "第三", tip: "缩写 3rd", usage: "注意 th 咬舌送气。", example: "Turn right at the third light.", exampleCN: "第三个红绿灯右转。", related: ["three"]),
                .init(display: "5th", english: "fifth", phonetic: "/fɪfθ/", meaning: "第五", tip: "ve 变 f 加 th", usage: "Fifth Avenue 第五大道。", example: "May fifth is a holiday.", exampleCN: "五月五日是假期。", related: ["five"]),
                .init(display: "8th", english: "eighth", phonetic: "/eɪtθ/", meaning: "第八", tip: "去掉重复 t", usage: "不要写成 eightth。", example: "My office is on the eighth floor.", exampleCN: "我办公室在八楼。", related: ["eight"]),
                .init(display: "9th", english: "ninth", phonetic: "/naɪnθ/", meaning: "第九", tip: "nine 去掉 e", usage: "高频拼写考点：ninth 无 e。", example: "She won ninth place.", exampleCN: "她得了第九名。", related: ["nine"]),
                .init(display: "11th", english: "eleventh", phonetic: "/ɪˈlɛvənθ/", meaning: "第十一", tip: "不是 11st！", usage: "11/12/13 全部用 th。", example: "The event is on November eleventh.", exampleCN: "活动在十一月十一号。", related: ["twelfth"]),
                .init(display: "12th", english: "twelfth", phonetic: "/twɛlfθ/", meaning: "第十二", tip: "不是 12nd！", usage: "缩写 12th。", example: "Today is the twelfth of May.", exampleCN: "今天五月十二日。", related: ["twelve"]),
                .init(display: "20th", english: "twentieth", phonetic: "/ˈtwɛntiəθ/", meaning: "第二十", tip: "ty 变 tie 加 th", usage: "整十序数词统一 -ieth。", example: "It's her twentieth birthday.", exampleCN: "她二十岁生日。", related: ["twenty"]),
                .init(display: "21st", english: "twenty-first", phonetic: "/ˌtwɛnti ˈfɜːrst/", meaning: "第二十一", tip: "只变个位", usage: "缩写 21st。", example: "We live in the twenty-first century.", exampleCN: "我们生活在二十一世纪。", related: ["twenty-second"]),
                .init(display: "31st", english: "thirty-first", phonetic: "/ˌθɜːrti ˈfɜːrst/", meaning: "第三十一", tip: "缩写 31st", usage: "月底日期常用。", example: "Halloween is on October thirty-first.", exampleCN: "万圣节在十月三十一日。", related: ["thirtieth"])
            ]
        ),

        // 3. Weekdays
        FoundationTopic(
            id: "weekdays",
            title: "3. 星期（Monday–Sunday）",
            subtitle: "一周七天缩写、发音陷阱与介词 on",
            icon: "calendar.day.timeline.left",
            usageGuide: "星期单词首字母永远大写！前面必须用介词 on（on Monday, on Friday night）。",
            entries: [
                .init(display: "Mon.", english: "Monday", phonetic: "/ˈmʌndeɪ/", meaning: "星期一", tip: "on Monday", usage: "Monday blues 周一综合征。", example: "I have a meeting on Monday morning.", exampleCN: "我周一早上有个会议。", related: ["weekday"]),
                .init(display: "Tue.", english: "Tuesday", phonetic: "/ˈtuːzdeɪ/", meaning: "星期二", tip: "区分 Thursday", usage: "缩写 Tue. / Tues.。", example: "The package arrives on Tuesday.", exampleCN: "包裹周二到。", related: ["Thursday"]),
                .init(display: "Wed.", english: "Wednesday", phonetic: "/ˈwɛnzdeɪ/", meaning: "星期三", tip: "d 不发音！", usage: "口语昵称 hump day。", example: "Let's grab coffee on Wednesday.", exampleCN: "周三一起喝咖啡吧。", related: ["midweek"]),
                .init(display: "Thu.", english: "Thursday", phonetic: "/ˈθɜːrzdeɪ/", meaning: "星期四", tip: "th 咬舌", usage: "感恩节在十一月第四个周四。", example: "Are you free on Thursday?", exampleCN: "你周四有空吗？", related: ["Tuesday"]),
                .init(display: "Fri.", english: "Friday", phonetic: "/ˈfraɪdeɪ/", meaning: "星期五", tip: "TGIF", usage: "Happy Friday! 周五快乐！", example: "Any plans for Friday?", exampleCN: "周五有计划吗？", related: ["weekend"]),
                .init(display: "Sat.", english: "Saturday", phonetic: "/ˈsætərdeɪ/", meaning: "星期六", tip: "t 闪音", usage: "on the weekend。", example: "We usually hike on Saturday.", exampleCN: "我们周六去徒步。", related: ["Sunday"]),
                .init(display: "Sun.", english: "Sunday", phonetic: "/ˈsʌndeɪ/", meaning: "星期日", tip: "首字母大写", usage: "欧美日历常排在第一栏。", example: "Sunday is my day to relax.", exampleCN: "周日是我放松的日子。", related: ["Saturday"])
            ]
        ),

        // 4. Months & Seasons
        FoundationTopic(
            id: "months-seasons",
            title: "4. 月份与四季",
            subtitle: "12 个月份重音位置、缩写与春夏秋冬",
            icon: "calendar",
            usageGuide: "月份首字母永远大写；只说月份/季节用介词 in（in March, in winter），具体某天改用 on（on March 5th）。",
            entries: [
                .init(display: "Jan.", english: "January", phonetic: "/ˈdʒænjuəri/", meaning: "一月", tip: "in January", usage: "新年计划 New Year's resolution。", example: "It snows in January.", exampleCN: "一月会下雪。", related: ["winter"]),
                .init(display: "Feb.", english: "February", phonetic: "/ˈfɛbruəri/", meaning: "二月", tip: "拼写有第一个 r", usage: "平年 28 天，闰年 29 天。", example: "My birthday is in February.", exampleCN: "我生日在二月。", related: ["January"]),
                .init(display: "Mar.", english: "March", phonetic: "/mɑːrtʃ/", meaning: "三月", tip: "大写月份", usage: "春季开始。", example: "Spring begins in March.", exampleCN: "春天三月开始。", related: ["spring"]),
                .init(display: "Apr.", english: "April", phonetic: "/ˈeɪprəl/", meaning: "四月", tip: "重音在前", usage: "愚人节 April Fool's Day。", example: "It rains often in April.", exampleCN: "四月常下雨。", related: ["spring"]),
                .init(display: "May", english: "May", phonetic: "/meɪ/", meaning: "五月", tip: "无缩写点", usage: "区别情态动词 may。", example: "We travel in May.", exampleCN: "我们五月旅行。", related: ["June"]),
                .init(display: "Jun.", english: "June", phonetic: "/dʒuːn/", meaning: "六月", tip: "长音 /uː/", usage: "毕业季常在六月。", example: "School finishes in June.", exampleCN: "六月放假。", related: ["summer"]),
                .init(display: "Jul.", english: "July", phonetic: "/dʒuˈlaɪ/", meaning: "七月", tip: "重音在 -ly", usage: "美国独立日 July 4th。", example: "July is very hot.", exampleCN: "七月很热。", related: ["summer"]),
                .init(display: "Aug.", english: "August", phonetic: "/ˈɔːɡəst/", meaning: "八月", tip: "重音在前", usage: "暑期旅行高峰。", example: "They moved in August.", exampleCN: "他们八月搬家。", related: ["September"]),
                .init(display: "Sep.", english: "September", phonetic: "/sɛpˈtɛmbər/", meaning: "九月", tip: "重音在 -tem-", usage: "开学季。", example: "It cools down in September.", exampleCN: "九月转凉。", related: ["autumn"]),
                .init(display: "Oct.", english: "October", phonetic: "/ɑːkˈtoʊbər/", meaning: "十月", tip: "重音在 -to-", usage: "万圣节在十月底。", example: "Leaves turn red in October.", exampleCN: "十月树叶变红。", related: ["fall"]),
                .init(display: "Nov.", english: "November", phonetic: "/noʊˈvɛmbər/", meaning: "十一月", tip: "重音在 -vem-", usage: "感恩节在十一月。", example: "Thanksgiving is in November.", exampleCN: "感恩节在十一月。", related: ["December"]),
                .init(display: "Dec.", english: "December", phonetic: "/dɪˈsɛmbər/", meaning: "十二月", tip: "重音在 -cem-", usage: "圣诞跨年季。", example: "Christmas is on December 25th.", exampleCN: "圣诞节在 12 月 25 日。", related: ["winter"]),
                .init(display: "🌸", english: "spring", phonetic: "/sprɪŋ/", meaning: "春天", tip: "季节通常小写", usage: "in spring。", example: "Flowers bloom in spring.", exampleCN: "春天花开。", related: ["summer"]),
                .init(display: "☀️", english: "summer", phonetic: "/ˈsʌmər/", meaning: "夏天", tip: "in summer", usage: "summer vacation。", example: "I love swimming in summer.", exampleCN: "夏天爱游泳。", related: ["winter"]),
                .init(display: "🍂", english: "fall / autumn", phonetic: "/fɔːl/ · /ˈɔːtəm/", meaning: "秋天", tip: "美 fall 英 autumn", usage: "autumn 末尾 n 不发音。", example: "The air feels crisp in fall.", exampleCN: "秋天空气清爽。", related: ["spring"]),
                .init(display: "❄️", english: "winter", phonetic: "/ˈwɪntər/", meaning: "冬天", tip: "in winter", usage: "winter solstice 冬至。", example: "It gets dark early in winter.", exampleCN: "冬天早早天黑。", related: ["summer"])
            ]
        ),

        // 5. Time & Date
        FoundationTopic(
            id: "time-and-date",
            title: "5. 时间与日期常用句",
            subtitle: "整点、一刻、半点、AM/PM 与今天明天",
            icon: "clock.fill",
            usageGuide: "具体时刻用 at（at 8:30）；上午/下午用 in the morning/afternoon；today/tomorrow/yesterday 前绝不加介词！",
            entries: [
                .init(display: "8:00", english: "eight o'clock", phonetic: "/eɪt əˈklɑːk/", meaning: "八点整", tip: "只用于整点", usage: "不说 eight thirty o'clock。", example: "The train leaves at eight o'clock.", exampleCN: "火车八点整发车。", related: ["sharp", "on time"]),
                .init(display: "8:15", english: "a quarter past eight", phonetic: "/ə ˈkwɔːrtər pæst eɪt/", meaning: "八点一刻", tip: "quarter = 15分钟", usage: "美音也常说 eight fifteen。", example: "It's a quarter past eight.", exampleCN: "现在八点一刻。", related: ["eight fifteen"]),
                .init(display: "8:30", english: "half past eight", phonetic: "/hæf pæst eɪt/", meaning: "八点半", tip: "美音常说 eight thirty", usage: "half 只用于半点。", example: "Let's meet at half past eight.", exampleCN: "我们八点半见。", related: ["eight thirty"]),
                .init(display: "8:45", english: "a quarter to nine", phonetic: "/ə ˈkwɔːrtər tuː naɪn/", meaning: "差一刻九点", tip: "过半用 to 下一整点", usage: "也可说 eight forty-five。", example: "It's a quarter to nine, hurry!", exampleCN: "差一刻九点了，快点！", related: ["eight forty-five"]),
                .init(display: "Today", english: "today", phonetic: "/təˈdeɪ/", meaning: "今天", tip: "前不加 on", usage: "What's the date today?", example: "I have a lot to do today.", exampleCN: "今天好多事。", related: ["tomorrow"]),
                .init(display: "Tomorrow", english: "tomorrow", phonetic: "/təˈmɑːroʊ/", meaning: "明天", tip: "前不加 on", usage: "See you tomorrow!", example: "We'll talk tomorrow.", exampleCN: "明天聊。", related: ["yesterday"]),
                .init(display: "Yesterday", english: "yesterday", phonetic: "/ˈjɛstərdeɪ/", meaning: "昨天", tip: "动词用过去式", usage: "前不加 on。", example: "I watched a movie yesterday.", exampleCN: "昨天看了电影。", related: ["last night"])
            ]
        ),

        // 6. Greetings & Survival
        FoundationTopic(
            id: "greetings-survival",
            title: "6. 问候与开口救场句",
            subtitle: "听不懂、说慢点、怎么拼写的万能句",
            icon: "hand.wave.fill",
            usageGuide: "听不懂别慌！记住这几句礼貌救场句，把语速降下来、请对方复述，就能稳稳接住对话。",
            entries: [
                .init(display: "Hi", english: "How's it going?", phonetic: "/haʊz ɪt ˈɡoʊɪŋ/", meaning: "最近怎么样？", tip: "答 Pretty good!", usage: "比 How are you 更地道。", example: "Hey Alex! How's it going?", exampleCN: "嗨 Alex！最近咋样？", related: ["What's up?"]),
                .init(display: "Slow", english: "Could you speak more slowly?", phonetic: "/kʊd juː spiːk mɔːr ˈsloʊli/", meaning: "能说慢一点吗？", tip: "最强救场句", usage: "礼貌清晰。", example: "Sorry, could you speak more slowly?", exampleCN: "抱歉，能说慢点吗？", related: ["repeat"]),
                .init(display: "Repeat", english: "Could you say that again?", phonetic: "/kʊd juː seɪ ðæt əˈɡɛn/", meaning: "能再说一遍吗？", tip: "比 What? 礼貌", usage: "也说 Pardon me?。", example: "Could you say that again, please?", exampleCN: "能再说一遍吗？", related: ["Sorry?"]),
                .init(display: "Spell", english: "How do you spell that?", phonetic: "/haʊ duː juː spɛl ðæt/", meaning: "那个怎么拼？", tip: "记人名神器", usage: "问怎么说用 How do you say...?", example: "How do you spell your name?", exampleCN: "你名字怎么拼？", related: ["pronounce"]),
                .init(display: "Bye", english: "Have a good one!", phonetic: "/hæv ə ɡʊd wʌn/", meaning: "祝你愉快！", tip: "万能告别", usage: "全天通用。", example: "Thanks! Have a good one!", exampleCN: "谢谢！祝愉快！", related: ["Take care"])
            ]
        ),

        // 7. Colors & Descriptions (NEW)
        FoundationTopic(
            id: "colors-descriptions",
            title: "7. 常用颜色与外观描述",
            subtitle: "买衣服、找东西、形容物体必会",
            icon: "paintpalette.fill",
            usageGuide: "浅色加 light（light blue 浅蓝），深色加 dark（dark green 深绿）。颜色放名词前。",
            entries: [
                .init(display: "🔴", english: "red", phonetic: "/rɛd/", meaning: "红色", tip: "短元音 /ɛ/", usage: "a red apple / red light。", example: "Do you have this shirt in red?", exampleCN: "这件衬衫有红色吗？", related: ["pink", "dark red"]),
                .init(display: "🔵", english: "blue", phonetic: "/bluː/", meaning: "蓝色", tip: "也表示心情低落", usage: "feel blue = 有点郁闷。", example: "I love that light blue jacket.", exampleCN: "我喜欢那件浅蓝夹克。", related: ["navy", "sky blue"]),
                .init(display: "🟢", english: "green", phonetic: "/ɡriːn/", meaning: "绿色", tip: "长音 /iː/", usage: "green tea 绿茶。", example: "Turn left at the green building.", exampleCN: "在绿色大楼左转。", related: ["dark green"]),
                .init(display: "🟡", english: "yellow", phonetic: "/ˈjɛloʊ/", meaning: "黄色", tip: "重音在前", usage: "yellow taxi 黄色出租车。", example: "She's carrying a yellow bag.", exampleCN: "她背着一个黄色包。", related: ["gold"]),
                .init(display: "⚫️", english: "black", phonetic: "/blæk/", meaning: "黑色", tip: "梅花 /æ/", usage: "black coffee 黑咖啡（美式不加奶）。", example: "I take my coffee black.", exampleCN: "我喝黑咖啡不加奶。", related: ["white", "gray"]),
                .init(display: "⚪️", english: "white", phonetic: "/waɪt/", meaning: "白色", tip: "h 不发音", usage: "white rice 白米饭。", example: "The walls are clean and white.", exampleCN: "墙面干净洁白。", related: ["black", "cream"]),
                .init(display: "🩶", english: "gray / grey", phonetic: "/ɡreɪ/", meaning: "灰色", tip: "美 gray 英 grey", usage: "阴天 gray sky。", example: "Do you prefer gray or black?", exampleCN: "你更喜欢灰色还是黑色？", related: ["silver"]),
                .init(display: "🟤", english: "brown", phonetic: "/braʊn/", meaning: "棕色", tip: "双元音 /aʊ/", usage: "brown sugar 红糖。", example: "He wore brown leather shoes.", exampleCN: "他穿了棕色皮鞋。", related: ["beige"])
            ]
        ),

        // 8. Money & Payment (NEW)
        FoundationTopic(
            id: "money-payment",
            title: "8. 货币、价格与支付方式",
            subtitle: "买单、刷卡、碰一碰支付与含税问价",
            icon: "creditcard.fill",
            usageGuide: "北美标价通常不含消费税（sales tax），结账时金额会略高。刷卡/手机支付非常普遍。",
            entries: [
                .init(display: "$", english: "dollar / buck", phonetic: "/ˈdɑːlər/ · /bʌk/", meaning: "美元 / 块（口语）", tip: "five bucks = 五美元", usage: "buck 是北美最常用口语。", example: "It's only ten bucks!", exampleCN: "只要十块钱！", related: ["cent", "total"]),
                .init(display: "¢", english: "cent", phonetic: "/sɛnt/", meaning: "美分", tip: "100 cents = 1 dollar", usage: "prices like $4.99 read four ninety-nine。", example: "That's five dollars and fifty cents.", exampleCN: "一共五美元五十美分。", related: ["quarter"]),
                .init(display: "Card", english: "pay by card", phonetic: "/peɪ baɪ kɑːrd/", meaning: "刷卡支付", tip: "by card 不用 the", usage: "tap to pay = 手机/芯片碰一碰。", example: "Can I pay by card here?", exampleCN: "这里可以刷卡吗？", related: ["cash", "Apple Pay"]),
                .init(display: "Cash", english: "in cash", phonetic: "/ɪn kæʃ/", meaning: "用现金", tip: "搭配介词 in", usage: "keep the change 不用找零。", example: "Do you accept cash?", exampleCN: "你们收现金吗？", related: ["change", "ATM"]),
                .init(display: "Tax", english: "sales tax", phonetic: "/seɪlz tæks/", meaning: "消费税", tip: "北美不含税标价", usage: "What's the total with tax?", example: "Is tax included in this price?", exampleCN: "这个价格含税吗？", related: ["tip", "receipt"]),
                .init(display: "Split", english: "split the bill", phonetic: "/splɪt ðə bɪl/", meaning: "AA 制平分账单", tip: "separate checks 分开结", usage: "聚餐结账常用，AA 平分或分开结。", example: "Can we split the bill, please?", exampleCN: "我们可以 AA 结账吗？", related: ["on me"])

            ]
        ),

        // 9. Family & People (NEW)
        FoundationTopic(
            id: "family-people",
            title: "9. 家庭成员与常用称呼",
            subtitle: "介绍家人、朋友、同事关系高频词",
            icon: "person.2.fill",
            usageGuide: "英语里 cousin 不分堂表男女，uncle/aunt 不分叔伯姑姨舅。",
            entries: [
                .init(display: "Parents", english: "parents", phonetic: "/ˈpɛrənts/", meaning: "父母", tip: "复数指爸妈双方", usage: "I live with my parents.", example: "My parents are visiting next week.", exampleCN: "我爸妈下周来看我。", related: ["mom", "dad"]),
                .init(display: "Sibling", english: "sibling", phonetic: "/ˈsɪblɪŋ/", meaning: "兄弟姐妹", tip: "统称不分男女", usage: "Do you have any siblings?", example: "I have two siblings—a brother and a sister.", exampleCN: "我有一个哥哥/弟弟和一个姐姐/妹妹。", related: ["brother", "sister"]),
                .init(display: "Cousin", english: "cousin", phonetic: "/ˈkʌzən/", meaning: "堂/表兄弟姐妹", tip: "性别年龄通用", usage: "ou 读 /ʌ/，s 读 /z/。", example: "My cousin lives in Vancouver.", exampleCN: "我表亲住在温哥华。", related: ["relative"]),
                .init(display: "Spouse", english: "husband / wife", phonetic: "/ˈhʌzbənd/ · /waɪf/", meaning: "丈夫 / 妻子", tip: "口语也可说 partner", usage: "partner 现代英语常用。", example: "This is my wife, Maya.", exampleCN: "这是我太太 Maya。", related: ["partner"]),
                .init(display: "Roommate", english: "roommate", phonetic: "/ˈruːmmeɪt/", meaning: "室友（美式）", tip: "英式 flatmate", usage: "两个 m 都要写。", example: "My roommate cooks amazing food.", exampleCN: "我室友做饭超好吃。", related: ["neighbor"])
            ]
        ),

        // 10. Body & Health Basics (NEW)
        FoundationTopic(
            id: "health-body",
            title: "10. 身体不适与看病词汇",
            subtitle: "旅行途中头疼、发烧、过敏如何求助",
            icon: "cross.case.fill",
            usageGuide: "表达疼痛常见句型：I have a + 部位-ache（headache, stomachache）或 My + 部位 + hurts。",
            entries: [
                .init(display: "Head", english: "headache", phonetic: "/ˈhɛdeɪk/", meaning: "头疼", tip: "ache 读 /eɪk/", usage: "have a headache。", example: "I have a bad headache today.", exampleCN: "我今天头疼得厉害。", related: ["painkiller"]),
                .init(display: "Temp", english: "fever", phonetic: "/ˈfiːvər/", meaning: "发烧", tip: "have a fever", usage: "run a fever = 持续发烧。", example: "I think I have a slight fever.", exampleCN: "我觉得自己有点低烧。", related: ["thermometer"]),
                .init(display: "Throat", english: "sore throat", phonetic: "/sɔːr θroʊt/", meaning: "喉咙痛", tip: "th 咬舌", usage: "嗓子疼必用。", example: "I woke up with a sore throat.", exampleCN: "我醒来喉咙痛。", related: ["cough"]),
                .init(display: "Cold", english: "catch a cold", phonetic: "/kætʃ ə koʊld/", meaning: "感冒", tip: "动作 catch，状态 have", usage: "have a cold 正在感冒。", example: "Dress warmly so you don't catch a cold.", exampleCN: "穿暖点别感冒了。", related: ["flu"]),
                .init(display: "Allergy", english: "allergic to", phonetic: "/əˈlɜːrdʒɪk tuː/", meaning: "对……过敏", tip: "餐厅/医院必说", usage: "allergic to peanuts / seafood。", example: "I'm allergic to penicillin.", exampleCN: "我对青霉素过敏。", related: ["pharmacy"])
            ]
        ),

        // 11. Weather & Clothes (NEW)
        FoundationTopic(
            id: "weather-clothes",
            title: "11. 天气变化与穿衣搭配",
            subtitle: "欧美寒暄第一话题，聊冷暖与出行穿什么",
            icon: "cloud.sun.fill",
            usageGuide: "说天气用 It's + 形容词（It's chilly / It's pouring）。形容穿着动作 put on，状态 wear。",
            entries: [
                .init(display: "Chilly", english: "chilly", phonetic: "/ˈtʃɪli/", meaning: "凉飕飕的；微冷", tip: "比 cold 温和", usage: "早晚温差常用。", example: "It gets chilly after sunset.", exampleCN: "日落后变得凉飕飕。", related: ["cool", "cold"]),
                .init(display: "Pouring", english: "pouring", phonetic: "/ˈpɔːrɪŋ/", meaning: "下倾盆大雨", tip: "It's pouring!", usage: "比 raining heavily 更生动。", example: "Wait inside, it's pouring outside!", exampleCN: "在里面等等，外面倾盆大雨！", related: ["umbrella"]),
                .init(display: "Humid", english: "humid", phonetic: "/ˈhjuːmɪd/", meaning: "潮湿闷热", tip: "夏季高频", usage: "hot and humid。", example: "It's really humid today.", exampleCN: "今天特别闷热。", related: ["dry"]),
                .init(display: "Jacket", english: "jacket", phonetic: "/ˈdʒækɪt/", meaning: "夹克/轻外套", tip: "bring a jacket", usage: "短款外套统称。", example: "You might need a light jacket.", exampleCN: "你可能需要件薄外套。", related: ["coat", "hoodie"]),
                .init(display: "Layer", english: "dress in layers", phonetic: "/drɛs ɪn ˈleɪərz/", meaning: "洋葱式叠穿", tip: "温差大实用建议", usage: "随时方便穿脱。", example: "The weather changes fast, dress in layers.", exampleCN: "天气变化快，建议叠穿。", related: ["sweater"])
            ]
        ),

        // 12. Question Words & Directions (NEW)
        FoundationTopic(
            id: "questions-directions",
            title: "12. 疑问词与高频方位词",
            subtitle: "What / Where / How much 与直走左转对面",
            icon: "location.north.circle.fill",
            usageGuide: "记住「疑问词放句首 + 倒装」即可问出几乎所有日常信息；指路时用 block（街区）最地道。",
            entries: [
                .init(display: "What", english: "What time is it?", phonetic: "/wʌt taɪm ɪz ɪt/", meaning: "几点了？", tip: "问时刻最自然", usage: "也可说 Do you have the time?", example: "Excuse me, what time is it?", exampleCN: "打扰一下，几点了？", related: ["when"]),
                .init(display: "Where", english: "Where is the nearest...?", phonetic: "/wɛr ɪz ðə ˈnɪrəst/", meaning: "最近的……在哪？", tip: "问路万能模板", usage: "接 subway / restroom / ATM。", example: "Where is the nearest coffee shop?", exampleCN: "最近的咖啡店在哪？", related: ["across from"]),
                .init(display: "How $", english: "How much is this?", phonetic: "/haʊ mʌtʃ ɪz ðɪs/", meaning: "这个多少钱？", tip: "不可数与价格", usage: "复数说 How much are these?", example: "How much is this tote bag?", exampleCN: "这个帆布包多少钱？", related: ["How many"]),
                .init(display: "Straight", english: "go straight", phonetic: "/ɡoʊ streɪt/", meaning: "直走", tip: "gh 不发音", usage: "go straight for two blocks。", example: "Go straight and you'll see it.", exampleCN: "直走就能看到。", related: ["turn left", "turn right"]),
                .init(display: "Opposite", english: "across from", phonetic: "/əˈkrɔːs frɒm/", meaning: "在……对面", tip: "美式指路高频", usage: "right across from the park。", example: "The bank is across from the hotel.", exampleCN: "银行在酒店对面。", related: ["next to", "between"])
            ]
        )
    ]
}
