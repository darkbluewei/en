import Foundation

enum FoundationData {
    static let topics: [FoundationTopic] = [
        FoundationTopic(
            id: "cardinal-numbers",
            title: "基数词（数字）",
            subtitle: "0–1000 完整发音、重音辨析、电话/价格用法",
            icon: "number.circle.fill",
            usageGuide: "13–19 以 -teen 结尾（重音偏后），20–90 以 -ty 结尾（重音在前）；复合数字加连字符（twenty-one）。点击任何数字或例句均可直接听读。",
            entries: [
                .init(display: "0", english: "zero", phonetic: "/ˈzɪroʊ/", meaning: "零", tip: "电话号码常读 oh", usage: "数学与温度说 zero，房间号 205 可读 two oh five。", example: "My room number is two zero five.", exampleCN: "我的房间号是 205。", related: ["oh", "nil"]),
                .init(display: "1", english: "one", phonetic: "/wʌn/", meaning: "一", tip: "以 /w/ 开头", usage: "可作代词指代同类单数物品（I want this one）。", example: "Can I have one cup of tea?", exampleCN: "能给我一杯茶吗？", related: ["first", "single"]),
                .init(display: "2", english: "two", phonetic: "/tuː/", meaning: "二", tip: "w 不发音", usage: "与 too / to 同音，靠语境区分。", example: "A table for two, please.", exampleCN: "请给我一个两人桌。", related: ["second", "double"]),
                .init(display: "3", english: "three", phonetic: "/θriː/", meaning: "三", tip: "th 咬舌送气", usage: "不要读成 tree（树）。", example: "I will stay here for three days.", exampleCN: "我会在这里待三天。", related: ["third", "triple"]),
                .init(display: "4", english: "four", phonetic: "/fɔːr/", meaning: "四", tip: "长元音", usage: "与介词 for 在快读中音近。", example: "The class starts at four o'clock.", exampleCN: "课程四点开始。", related: ["fourth", "fourteen", "forty"]),
                .init(display: "5", english: "five", phonetic: "/faɪv/", meaning: "五", tip: "v 轻咬下唇", usage: "注意与 fifteen / fifty 的拼写变化（ve 变 f）。", example: "Give me five minutes.", exampleCN: "给我五分钟。", related: ["fifth", "fifteen", "fifty"]),
                .init(display: "8", english: "eight", phonetic: "/eɪt/", meaning: "八", tip: "gh 不发音", usage: "与 eat（吃）完全不同，eight 读双元音 /eɪ/。", example: "We open at eight in the morning.", exampleCN: "我们早上八点开门。", related: ["eighth", "eighteen", "eighty"]),
                .init(display: "12", english: "twelve", phonetic: "/twɛlv/", meaning: "十二", tip: "lv 清楚收尾", usage: "一打（12个）叫做 a dozen。", example: "There are twelve months in a year.", exampleCN: "一年有十二个月。", related: ["twelfth", "dozen"]),
                .init(display: "13", english: "thirteen", phonetic: "/ˌθɜːrˈtiːn/", meaning: "十三", tip: "重音在 -teen", usage: "与 30（thirty）区分靠长短音和重音位置。", example: "She is thirteen years old.", exampleCN: "她十三岁。", related: ["thirty", "thirteenth"]),
                .init(display: "14", english: "fourteen", phonetic: "/ˌfɔːrˈtiːn/", meaning: "十四", tip: "保留 u", usage: "对比 forty 没有字母 u。", example: "It costs fourteen dollars.", exampleCN: "这个十四美元。", related: ["forty", "fourteenth"]),
                .init(display: "15", english: "fifteen", phonetic: "/ˌfɪfˈtiːn/", meaning: "十五", tip: "不是 fiveteen", usage: "报时间时 15 分钟也说 a quarter。", example: "I'll be ready in fifteen minutes.", exampleCN: "我十五分钟后准备好。", related: ["fifty", "a quarter"]),
                .init(display: "20", english: "twenty", phonetic: "/ˈtwɛnti/", meaning: "二十", tip: "美音常轻读 twen-ny", usage: "复合数字：twenty-one（21）。", example: "It takes about twenty minutes on foot.", exampleCN: "步行大约需要二十分钟。", related: ["twentieth", "two"]),
                .init(display: "30", english: "thirty", phonetic: "/ˈθɜːrti/", meaning: "三十", tip: "重音在前", usage: "8:30 口语常说 eight thirty。", example: "Our meeting is at ten thirty.", exampleCN: "我们的会议在十点半。", related: ["thirteen", "thirtieth"]),
                .init(display: "40", english: "forty", phonetic: "/ˈfɔːrti/", meaning: "四十", tip: "没有字母 u！", usage: "英语拼写最高频陷阱之一：forty 不是 fourty。", example: "This jacket is forty dollars.", exampleCN: "这件夹克四十美元。", related: ["fourteen", "four"]),
                .init(display: "50", english: "fifty", phonetic: "/ˈfɪfti/", meaning: "五十", tip: "重音在 fif-", usage: "50/50（fifty-fifty）表示对半平分。", example: "Let's split the bill fifty-fifty.", exampleCN: "我们 AA 平分账单吧。", related: ["fifteen", "half"]),
                .init(display: "100", english: "one hundred", phonetic: "/wʌn ˈhʌndrəd/", meaning: "一百", tip: "可说 a hundred", usage: "一百零五：one hundred and five。", example: "One hundred percent agreed!", exampleCN: "百分百同意！", related: ["percent", "one thousand"]),
                .init(display: "1,000", english: "one thousand", phonetic: "/wʌn ˈθaʊzənd/", meaning: "一千", tip: "每三位进一位", usage: "英语没有「万」，一万是 ten thousand。", example: "Over one thousand people attended.", exampleCN: "超过一千人参加了。", related: ["ten thousand", "one million"])
            ]
        ),

        FoundationTopic(
            id: "ordinal-numbers",
            title: "序数词（日期与顺序）",
            subtitle: "1st–31st 变化口诀、楼层、排名与日期",
            icon: "list.number",
            usageGuide: "口诀：「一二三特殊记，八去 t 九去 e，ve 要用 f 替，ty 变 tie 再加 th」。说日期前通常加 the。",
            entries: [
                .init(display: "1st", english: "first", phonetic: "/fɜːrst/", meaning: "第一", tip: "缩写 1st", usage: "first floor 在美国指一楼，在英国常指二楼。", example: "This is my first time in New York.", exampleCN: "这是我第一次来纽约。", related: ["one", "last"]),
                .init(display: "2nd", english: "second", phonetic: "/ˈsɛkənd/", meaning: "第二", tip: "缩写 2nd", usage: "同时也有「秒」的意思（Wait a second）。", example: "The restroom is on the second floor.", exampleCN: "洗手间在二楼。", related: ["two", "secondly"]),
                .init(display: "3rd", english: "third", phonetic: "/θɜːrd/", meaning: "第三", tip: "缩写 3rd", usage: "注意 th 咬舌送气。", example: "Turn right at the third traffic light.", exampleCN: "在第三个红绿灯右转。", related: ["three", "thirteenth"]),
                .init(display: "5th", english: "fifth", phonetic: "/fɪfθ/", meaning: "第五", tip: "ve 变 f 加 th", usage: "纽约著名的「第五大道」就是 Fifth Avenue。", example: "May fifth is a holiday.", exampleCN: "五月五日是假期。", related: ["five", "fifteenth"]),
                .init(display: "8th", english: "eighth", phonetic: "/eɪtθ/", meaning: "第八", tip: "去掉重复的 t", usage: "不要写成 eightth。", example: "My office is on the eighth floor.", exampleCN: "我的办公室在八楼。", related: ["eight"]),
                .init(display: "9th", english: "ninth", phonetic: "/naɪnθ/", meaning: "第九", tip: "nine 去掉 e", usage: "高频拼写考点：ninth 没有 e。", example: "She won ninth place in the race.", exampleCN: "她在比赛中获得第九名。", related: ["nine", "nineteenth"]),
                .init(display: "11th", english: "eleventh", phonetic: "/ɪˈlɛvənθ/", meaning: "第十一", tip: "不是 11st！", usage: "11/12/13 全部以 th 结尾。", example: "The meeting is on November eleventh.", exampleCN: "会议在十一月十一日。", related: ["twelfth", "thirteenth"]),
                .init(display: "12th", english: "twelfth", phonetic: "/twɛlfθ/", meaning: "第十二", tip: "ve 变 f 加 th", usage: "不是 12nd，正确缩写是 12th。", example: "Today is the twelfth of May.", exampleCN: "今天是五月十二日。", related: ["twelve", "twenty-second"]),
                .init(display: "20th", english: "twentieth", phonetic: "/ˈtwɛntiəθ/", meaning: "第二十", tip: "ty 变 tie 加 th", usage: "整十序数词统一变 -ieth。", example: "It's her twentieth birthday.", exampleCN: "这是她二十岁生日。", related: ["twenty", "twenty-first"]),
                .init(display: "21st", english: "twenty-first", phonetic: "/ˌtwɛnti ˈfɜːrst/", meaning: "第二十一", tip: "只变个位", usage: "二十一世纪：the twenty-first century。", example: "We live in the twenty-first century.", exampleCN: "我们生活在二十一世纪。", related: ["twenty-second", "twenty-third"]),
                .init(display: "31st", english: "thirty-first", phonetic: "/ˌθɜːrti ˈfɜːrst/", meaning: "第三十一", tip: "缩写 31st", usage: "大月最后一天日期表达。", example: "Halloween is on October thirty-first.", exampleCN: "万圣节在十月三十一日。", related: ["thirtieth"])
            ]
        ),

        FoundationTopic(
            id: "weekdays",
            title: "星期（Monday–Sunday）",
            subtitle: "一周七天、缩写、发音陷阱与介词 on",
            icon: "calendar.day.timeline.left",
            usageGuide: "星期单词首字母永远大写！前面必须用介词 on（on Monday, on Friday night）。",
            entries: [
                .init(display: "Mon.", english: "Monday", phonetic: "/ˈmʌndeɪ/", meaning: "星期一", tip: "on Monday", usage: "周一综合症：Monday blues。", example: "I have a meeting on Monday morning.", exampleCN: "我周一早上有个会议。", related: ["weekday"]),
                .init(display: "Tue.", english: "Tuesday", phonetic: "/ˈtuːzdeɪ/", meaning: "星期二", tip: "区分 Thursday", usage: "Tue. / Tues. 为常见缩写。", example: "The package arrives on Tuesday.", exampleCN: "包裹周二到。", related: ["Thursday"]),
                .init(display: "Wed.", english: "Wednesday", phonetic: "/ˈwɛnzdeɪ/", meaning: "星期三", tip: "d 不发音！", usage: "口语中常称为 hump day（一周过半）。", example: "Let's grab coffee on Wednesday.", exampleCN: "我们周三一起喝咖啡吧。", related: ["midweek"]),
                .init(display: "Thu.", english: "Thursday", phonetic: "/ˈθɜːrzdeɪ/", meaning: "星期四", tip: "th 咬舌开头", usage: "感恩节是十一月第四个星期四。", example: "Are you free on Thursday?", exampleCN: "你周四有空吗？", related: ["Tuesday"]),
                .init(display: "Fri.", english: "Friday", phonetic: "/ˈfraɪdeɪ/", meaning: "星期五", tip: "TGIF 感谢周五", usage: "下班常用 Happy Friday!。", example: "Happy Friday! Any weekend plans?", exampleCN: "周五快乐！周末有什么计划？", related: ["weekend"]),
                .init(display: "Sat.", english: "Saturday", phonetic: "/ˈsætərdeɪ/", meaning: "星期六", tip: "t 美音闪音", usage: "周末：on the weekend / at the weekend。", example: "We usually hike on Saturday.", exampleCN: "我们通常周六去徒步。", related: ["Sunday", "weekend"]),
                .init(display: "Sun.", english: "Sunday", phonetic: "/ˈsʌndeɪ/", meaning: "星期日", tip: "与 sun 同源", usage: "欧美日历中通常将周日排在一周第一栏。", example: "Sunday is my favorite day to relax.", exampleCN: "周日是我最喜欢的放松日。", related: ["Saturday"])
            ]
        ),

        FoundationTopic(
            id: "months-seasons",
            title: "月份与四季",
            subtitle: "12 个月份重音位置、缩写与春夏秋冬",
            icon: "calendar",
            usageGuide: "月份首字母必须大写；单独说月份/季节用介词 in（in March, in winter），具体到某一天改用 on（on March 5th）。",
            entries: [
                .init(display: "Jan.", english: "January", phonetic: "/ˈdʒænjuəri/", meaning: "一月", tip: "in January", usage: "新年计划：New Year's resolution。", example: "It snows a lot here in January.", exampleCN: "这里一月经常下雪。", related: ["winter"]),
                .init(display: "Feb.", english: "February", phonetic: "/ˈfɛbruəri/", meaning: "二月", tip: "拼写有第一个 r", usage: "平年28天，闰年29天。", example: "My birthday is in February.", exampleCN: "我的生日在二月。", related: ["January"]),
                .init(display: "Mar.", english: "March", phonetic: "/mɑːrtʃ/", meaning: "三月", tip: "也是行进之意", usage: "北半球春季开始。", example: "Spring usually begins in March.", exampleCN: "春天通常在三月开始。", related: ["spring"]),
                .init(display: "Apr.", english: "April", phonetic: "/ˈeɪprəl/", meaning: "四月", tip: "重音在 A-", usage: "愚人节：April Fool's Day。", example: "April showers bring May flowers.", exampleCN: "四月雨带来五月花。", related: ["spring"]),
                .init(display: "May", english: "May", phonetic: "/meɪ/", meaning: "五月", tip: "无缩写点", usage: "注意首字母大写区分情态动词 may。", example: "We're traveling to Japan in May.", exampleCN: "我们五月去日本旅行。", related: ["June"]),
                .init(display: "Jun.", english: "June", phonetic: "/dʒuːn/", meaning: "六月", tip: "长音 /uː/", usage: "毕业季常在六月。", example: "School finishes in June.", exampleCN: "学校六月放假。", related: ["summer"]),
                .init(display: "Jul.", english: "July", phonetic: "/dʒuˈlaɪ/", meaning: "七月", tip: "重音在 -ly", usage: "美国独立日：the Fourth of July。", example: "July is the hottest month here.", exampleCN: "七月是这里最热的月份。", related: ["summer"]),
                .init(display: "Aug.", english: "August", phonetic: "/ˈɔːɡəst/", meaning: "八月", tip: "重音在前", usage: "暑期旅行高峰。", example: "They got married in August.", exampleCN: "他们八月结婚的。", related: ["September"]),
                .init(display: "Sep.", english: "September", phonetic: "/sɛpˈtɛmbər/", meaning: "九月", tip: "重音在 -tem-", usage: "新学年通常在九月开启。", example: "The weather cools down in September.", exampleCN: "九月天气转凉。", related: ["autumn"]),
                .init(display: "Oct.", english: "October", phonetic: "/ɑːkˈtoʊbər/", meaning: "十月", tip: "重音在 -to-", usage: "万圣节在 10 月 31 日。", example: "Leaves turn red in October.", exampleCN: "十月树叶变红。", related: ["fall"]),
                .init(display: "Nov.", english: "November", phonetic: "/noʊˈvɛmbər/", meaning: "十一月", tip: "重音在 -vem-", usage: "感恩节与黑色星期五。", example: "Thanksgiving is in November.", exampleCN: "感恩节在十一月。", related: ["December"]),
                .init(display: "Dec.", english: "December", phonetic: "/dɪˈsɛmbər/", meaning: "十二月", tip: "重音在 -cem-", usage: "圣诞季与跨年。", example: "Christmas is on December twenty-fifth.", exampleCN: "圣诞节在十二月二十五日。", related: ["winter"]),
                .init(display: "🌸", english: "spring", phonetic: "/sprɪŋ/", meaning: "春天", tip: "季节通常不大写", usage: "also 弹簧 / 泉水。", example: "Flowers bloom in spring.", exampleCN: "花朵在春天盛开。", related: ["summer"]),
                .init(display: "☀️", english: "summer", phonetic: "/ˈsʌmər/", meaning: "夏天", tip: "in summer", usage: "暑假：summer vacation。", example: "I love swimming in summer.", exampleCN: "我喜欢夏天游泳。", related: ["winter"]),
                .init(display: "🍂", english: "fall / autumn", phonetic: "/fɔːl/ · /ˈɔːtəm/", meaning: "秋天", tip: "美用 fall 英用 autumn", usage: "autumn 末尾 n 不发音。", example: "The air feels crisp in fall.", exampleCN: "秋天的空气很清爽。", related: ["spring"]),
                .init(display: "❄️", english: "winter", phonetic: "/ˈwɪntər/", meaning: "冬天", tip: "in winter", usage: "冬至：winter solstice。", example: "It gets dark early in winter.", exampleCN: "冬天很早就天黑了。", related: ["summer"])
            ]
        ),

        FoundationTopic(
            id: "time-and-date",
            title: "时间与日期常用句",
            subtitle: "整点、一刻、半点、AM/PM 与今天明天",
            icon: "clock.fill",
            usageGuide: "具体时刻用 at（at 8:30）；上午/下午用 in the morning/afternoon；today/tomorrow/yesterday 前面绝不加介词！",
            entries: [
                .init(display: "8:00", english: "eight o'clock", phonetic: "/eɪt əˈklɑːk/", meaning: "八点整", tip: "只用于整点", usage: "不要说 eight thirty o'clock。", example: "The train leaves at eight o'clock.", exampleCN: "火车八点整发车。", related: ["sharp", "on time"]),
                .init(display: "8:15", english: "a quarter past eight", phonetic: "/ə ˈkwɔːrtər pæst eɪt/", meaning: "八点一刻", tip: "quarter = 15 分钟", usage: "美式口语更常直接读 eight fifteen。", example: "It's a quarter past eight right now.", exampleCN: "现在是八点一刻。", related: ["eight fifteen"]),
                .init(display: "8:30", english: "half past eight", phonetic: "/hæf pæst eɪt/", meaning: "八点半", tip: "美音也常说 eight thirty", usage: "half 只用于「半点」。", example: "Let's meet at half past eight.", exampleCN: "我们八点半见。", related: ["eight thirty"]),
                .init(display: "8:45", english: "a quarter to nine", phonetic: "/ə ˈkwɔːrtər tuː naɪn/", meaning: "差一刻九点", tip: "过半用 to 下一整点", usage: "也可直接说 eight forty-five。", example: "It's a quarter to nine, let's hurry.", exampleCN: "差一刻九点了，快点吧。", related: ["eight forty-five"]),
                .init(display: "Today", english: "today", phonetic: "/təˈdeɪ/", meaning: "今天", tip: "前面不加 on", usage: "What's the date today?（今天几号？）", example: "I have a lot to do today.", exampleCN: "我今天有很多事要做。", related: ["tomorrow", "yesterday"]),
                .init(display: "Tomorrow", english: "tomorrow", phonetic: "/təˈmɑːroʊ/", meaning: "明天", tip: "前面不加 on", usage: "See you tomorrow!（明天见！）", example: "We'll talk again tomorrow.", exampleCN: "我们明天再聊。", related: ["the day after tomorrow"]),
                .init(display: "Yesterday", english: "yesterday", phonetic: "/ˈjɛstərdeɪ/", meaning: "昨天", tip: "动词用过去式", usage: "前面同样不加介词 on。", example: "I watched a great movie yesterday.", exampleCN: "我昨天看了一部好电影。", related: ["the day before yesterday"])
            ]
        ),

        FoundationTopic(
            id: "greetings-survival",
            title: "零基础问候与救场句",
            subtitle: "听不懂、请说慢点、怎么拼写的开口必备句",
            icon: "hand.wave.fill",
            usageGuide: "别怕听不懂！记住这些救场句，把语速放慢、让对方重复，就能轻松把任何英文对话接下去。",
            entries: [
                .init(display: "Hi", english: "How's it going?", phonetic: "/haʊz ɪt ˈɡoʊɪŋ/", meaning: "最近怎么样？", tip: "答 Pretty good, thanks!", usage: "比教科书里的 How are you? 自然得多。", example: "Hey Alex! How's it going?", exampleCN: "嗨 Alex！最近怎么样？", related: ["What's up?", "How are you doing?"]),
                .init(display: "Slow", english: "Could you speak more slowly?", phonetic: "/kʊd juː spiːk mɔːr ˈsloʊli/", meaning: "能说慢一点吗？", tip: "初学者最强救场句", usage: "礼貌且清晰，对方一定会配合放慢。", example: "Sorry, could you speak more slowly, please?", exampleCN: "不好意思，能说慢一点吗？", related: ["Could you repeat that?"]),
                .init(display: "Repeat", english: "Could you say that again?", phonetic: "/kʊd juː seɪ ðæt əˈɡɛn/", meaning: "能再说一遍吗？", tip: "比 What? 礼貌十倍", usage: "也可说 Pardon me? 或 Sorry, I missed that。", example: "I missed that last word. Could you say that again?", exampleCN: "最后那个词我没听清，能再说一遍吗？", related: ["Sorry?"]),
                .init(display: "Spell", english: "How do you spell that?", phonetic: "/haʊ duː juː spɛl ðæt/", meaning: "那个怎么拼写？", tip: "记生词与人名神器", usage: "也可以说 How do you say this in English?（这用英语怎么说？）", example: "That's a nice name. How do you spell it?", exampleCN: "这名字很好听，怎么拼？", related: ["What does that mean?"]),
                .init(display: "Bye", english: "Have a good one!", phonetic: "/hæv ə ɡʊd wʌn/", meaning: "祝你今天愉快！", tip: "任何时段告别通用", usage: "收银员、同事、朋友告别都能用。", example: "Thanks for your help. Have a good one!", exampleCN: "谢谢帮忙，祝你愉快！", related: ["Take care!", "See you around!"])
            ]
        )
    ]
}
