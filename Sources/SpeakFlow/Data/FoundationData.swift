import Foundation

enum FoundationData {
    static let topics: [FoundationTopic] = [
        // 1. Cardinal Numbers
        FoundationTopic(
            id: "cardinal-numbers",
            title: "基数词（数字）",
            subtitle: "0–20、整十、百与千，报电话/价格/年龄必备",
            icon: "number.circle.fill",
            usageGuide: "基数词用来表示数量、年龄、价格和电话号码。记住关键规律：13–19 以 -teen 结尾（重音偏后），20–90 整十以 -ty 结尾（重音在前）；复合数字中间加连字符，如 twenty-one。",
            entries: [
                .init(display: "0", english: "zero", phonetic: "/ˈzɪroʊ/", meaning: "零", tip: "电话号码中也常读作 oh /oʊ/"),
                .init(display: "1", english: "one", phonetic: "/wʌn/", meaning: "一", tip: "注意以 /w/ 开头"),
                .init(display: "2", english: "two", phonetic: "/tuː/", meaning: "二", tip: "w 不发音"),
                .init(display: "3", english: "three", phonetic: "/θriː/", meaning: "三", tip: "th 咬舌送气"),
                .init(display: "4", english: "four", phonetic: "/fɔːr/", meaning: "四", tip: "口语常见长元音"),
                .init(display: "5", english: "five", phonetic: "/faɪv/", meaning: "五", tip: "结尾 v 轻咬下唇"),
                .init(display: "6", english: "six", phonetic: "/sɪks/", meaning: "六", tip: "结尾 ks 清楚发出来"),
                .init(display: "7", english: "seven", phonetic: "/ˈsɛvən/", meaning: "七", tip: "双音节，重音在前"),
                .init(display: "8", english: "eight", phonetic: "/eɪt/", meaning: "八", tip: "gh 不发音"),
                .init(display: "9", english: "nine", phonetic: "/naɪn/", meaning: "九", tip: "双鼻音收尾"),
                .init(display: "10", english: "ten", phonetic: "/tɛn/", meaning: "十", tip: "短元音 /ɛ/"),
                .init(display: "11", english: "eleven", phonetic: "/ɪˈlɛvən/", meaning: "十一", tip: "重音在第二音节"),
                .init(display: "12", english: "twelve", phonetic: "/twɛlv/", meaning: "十二", tip: "注意 lv 结尾"),
                .init(display: "13", english: "thirteen", phonetic: "/ˌθɜːrˈtiːn/", meaning: "十三", tip: "与 thirty 注意区分重音！"),
                .init(display: "14", english: "fourteen", phonetic: "/ˌfɔːrˈtiːn/", meaning: "十四", tip: "重音偏后 -teen"),
                .init(display: "15", english: "fifteen", phonetic: "/ˌfɪfˈtiːn/", meaning: "十五", tip: "不是 fiveteen，是 fif-"),
                .init(display: "16", english: "sixteen", phonetic: "/ˌsɪksˈtiːn/", meaning: "十六", tip: "-teen 读长音"),
                .init(display: "17", english: "seventeen", phonetic: "/ˌsɛvənˈtiːn/", meaning: "十七", tip: "重音在 -teen"),
                .init(display: "18", english: "eighteen", phonetic: "/ˌeɪˈtiːn/", meaning: "十八", tip: "只有一个 t"),
                .init(display: "19", english: "nineteen", phonetic: "/ˌnaɪnˈtiːn/", meaning: "十九", tip: "保留 e"),
                .init(display: "20", english: "twenty", phonetic: "/ˈtwɛnti/", meaning: "二十", tip: "美音常轻读为 twen-ny"),
                .init(display: "30", english: "thirty", phonetic: "/ˈθɜːrti/", meaning: "三十", tip: "重音在第一音节"),
                .init(display: "40", english: "forty", phonetic: "/ˈfɔːrti/", meaning: "四十", tip: "拼写没有 u！不是 fourty"),
                .init(display: "50", english: "fifty", phonetic: "/ˈfɪfti/", meaning: "五十", tip: "重音在 fif-"),
                .init(display: "60", english: "sixty", phonetic: "/ˈsɪksti/", meaning: "六十", tip: "短促干脆"),
                .init(display: "70", english: "seventy", phonetic: "/ˈsɛvənti/", meaning: "七十", tip: "重音在第一音节"),
                .init(display: "80", english: "eighty", phonetic: "/ˈeɪti/", meaning: "八十", tip: "美音 t 闪音"),
                .init(display: "90", english: "ninety", phonetic: "/ˈnaɪnti/", meaning: "九十", tip: "保留 e"),
                .init(display: "100", english: "one hundred", phonetic: "/wʌn ˈhʌndrəd/", meaning: "一百", tip: "也可说 a hundred"),
                .init(display: "1,000", english: "one thousand", phonetic: "/wʌn ˈθaʊzənd/", meaning: "一千", tip: "英语每三位进一位")
            ]
        ),

        // 2. Ordinal Numbers
        FoundationTopic(
            id: "ordinal-numbers",
            title: "序数词（顺序与日期）",
            subtitle: "1st–31st，说日期、楼层和排名必用",
            icon: "list.number",
            usageGuide: "口诀：「一二三特殊记，八去 t 九去 e，ve 要用 f 替，ty 变 tie 再加 th」。说日期时前面常加 the，例如 May the fifth / the fifth of May。",
            entries: [
                .init(display: "1st", english: "first", phonetic: "/fɜːrst/", meaning: "第一", tip: "特殊变化，缩写 st"),
                .init(display: "2nd", english: "second", phonetic: "/ˈsɛkənd/", meaning: "第二", tip: "特殊变化，缩写 nd"),
                .init(display: "3rd", english: "third", phonetic: "/θɜːrd/", meaning: "第三", tip: "特殊变化，缩写 rd"),
                .init(display: "4th", english: "fourth", phonetic: "/fɔːrθ/", meaning: "第四", tip: "直接加 th"),
                .init(display: "5th", english: "fifth", phonetic: "/fɪfθ/", meaning: "第五", tip: "ve 变 f 再加 th"),
                .init(display: "6th", english: "sixth", phonetic: "/sɪksθ/", meaning: "第六", tip: "直接加 th"),
                .init(display: "7th", english: "seventh", phonetic: "/ˈsɛvənθ/", meaning: "第七", tip: "直接加 th"),
                .init(display: "8th", english: "eighth", phonetic: "/eɪtθ/", meaning: "第八", tip: "eight 去掉重复的 t"),
                .init(display: "9th", english: "ninth", phonetic: "/naɪnθ/", meaning: "第九", tip: "nine 去掉 e"),
                .init(display: "10th", english: "tenth", phonetic: "/tɛnθ/", meaning: "第十", tip: "直接加 th"),
                .init(display: "11th", english: "eleventh", phonetic: "/ɪˈlɛvənθ/", meaning: "第十一", tip: "注意不是 11st！"),
                .init(display: "12th", english: "twelfth", phonetic: "/twɛlfθ/", meaning: "第十二", tip: "ve 变 f 加 th，不是 12nd"),
                .init(display: "13th", english: "thirteenth", phonetic: "/ˌθɜːrˈtiːnθ/", meaning: "第十三", tip: "注意不是 13rd"),
                .init(display: "15th", english: "fifteenth", phonetic: "/ˌfɪfˈtiːnθ/", meaning: "第十五", tip: "发工资/月中常用"),
                .init(display: "20th", english: "twentieth", phonetic: "/ˈtwɛntiəθ/", meaning: "第二十", tip: "ty 变 tie 加 th"),
                .init(display: "21st", english: "twenty-first", phonetic: "/ˌtwɛnti ˈfɜːrst/", meaning: "第二十一", tip: "只变个位为序数词"),
                .init(display: "22nd", english: "twenty-second", phonetic: "/ˌtwɛnti ˈsɛkənd/", meaning: "第二十二", tip: "缩写 22nd"),
                .init(display: "23rd", english: "twenty-third", phonetic: "/ˌtwɛnti ˈθɜːrd/", meaning: "第二十三", tip: "缩写 23rd"),
                .init(display: "30th", english: "thirtieth", phonetic: "/ˈθɜːrtiəθ/", meaning: "第三十", tip: "ty 变 tie 加 th"),
                .init(display: "31st", english: "thirty-first", phonetic: "/ˌθɜːrti ˈfɜːrst/", meaning: "第三十一", tip: "月底日期常用")
            ]
        ),

        // 3. Weekdays
        FoundationTopic(
            id: "weekdays",
            title: "星期（Monday–Sunday）",
            subtitle: "一周七天发音、缩写与介词用法",
            icon: "calendar.day.timeline.left",
            usageGuide: "星期单词首字母必须永远大写！在「星期几」前面必须使用介词 on（如 on Monday, on Friday morning）；说「每个周一」用 on Mondays。",
            entries: [
                .init(display: "Mon.", english: "Monday", phonetic: "/ˈmʌndeɪ/", meaning: "星期一", tip: "on Monday 在周一"),
                .init(display: "Tue.", english: "Tuesday", phonetic: "/ˈtuːzdeɪ/", meaning: "星期二", tip: "不要和 Thursday 混淆"),
                .init(display: "Wed.", english: "Wednesday", phonetic: "/ˈwɛnzdeɪ/", meaning: "星期三", tip: "字母 d 不发音，读 wenz-day"),
                .init(display: "Thu.", english: "Thursday", phonetic: "/ˈθɜːrzdeɪ/", meaning: "星期四", tip: "th 咬舌音开头"),
                .init(display: "Fri.", english: "Friday", phonetic: "/ˈfraɪdeɪ/", meaning: "星期五", tip: "TGIF = Thank God It's Friday"),
                .init(display: "Sat.", english: "Saturday", phonetic: "/ˈsætərdeɪ/", meaning: "星期六", tip: "美音中 t 倾向闪音"),
                .init(display: "Sun.", english: "Sunday", phonetic: "/ˈsʌndeɪ/", meaning: "星期日", tip: "周末 = on the weekend")
            ]
        ),

        // 4. Months & Seasons
        FoundationTopic(
            id: "months-seasons",
            title: "月份与四季",
            subtitle: "一月到十二月 + 春夏秋冬完整表达",
            icon: "calendar",
            usageGuide: "月份与星期一样，首字母必须大写！只说月份或季节用介词 in（in March, in summer）；如果具体到某一天，要换成 on（on March 5th）。",
            entries: [
                .init(display: "Jan.", english: "January", phonetic: "/ˈdʒænjuəri/", meaning: "一月", tip: "in January"),
                .init(display: "Feb.", english: "February", phonetic: "/ˈfɛbruəri/", meaning: "二月", tip: "拼写注意第一个 r"),
                .init(display: "Mar.", english: "March", phonetic: "/mɑːrtʃ/", meaning: "三月", tip: "也是行进/游行的意思"),
                .init(display: "Apr.", english: "April", phonetic: "/ˈeɪprəl/", meaning: "四月", tip: "重音在 A-"),
                .init(display: "May", english: "May", phonetic: "/meɪ/", meaning: "五月", tip: "没有缩写点"),
                .init(display: "Jun.", english: "June", phonetic: "/dʒuːn/", meaning: "六月", tip: "长元音 /uː/"),
                .init(display: "Jul.", english: "July", phonetic: "/dʒuˈlaɪ/", meaning: "七月", tip: "重音在第二音节 -ly"),
                .init(display: "Aug.", english: "August", phonetic: "/ˈɔːɡəst/", meaning: "八月", tip: "重音在第一音节"),
                .init(display: "Sep.", english: "September", phonetic: "/sɛpˈtɛmbər/", meaning: "九月", tip: "重音在 -tem-"),
                .init(display: "Oct.", english: "October", phonetic: "/ɑːkˈtoʊbər/", meaning: "十月", tip: "重音在 -to-"),
                .init(display: "Nov.", english: "November", phonetic: "/noʊˈvɛmbər/", meaning: "十一月", tip: "重音在 -vem-"),
                .init(display: "Dec.", english: "December", phonetic: "/dɪˈsɛmbər/", meaning: "十二月", tip: "重音在 -cem-"),
                .init(display: "🌸", english: "spring", phonetic: "/sprɪŋ/", meaning: "春天", tip: "in spring（季节通常不大写）"),
                .init(display: "☀️", english: "summer", phonetic: "/ˈsʌmər/", meaning: "夏天", tip: "in summer"),
                .init(display: "🍂", english: "autumn / fall", phonetic: "/ˈɔːtəm/ · /fɔːl/", meaning: "秋天", tip: "美音多用 fall，英音多用 autumn"),
                .init(display: "❄️", english: "winter", phonetic: "/ˈwɪntər/", meaning: "冬天", tip: "in winter")
            ]
        ),

        // 5. Time & Date
        FoundationTopic(
            id: "time-and-date",
            title: "时间与日期常用句",
            subtitle: "整点、半点、一刻与今天/明天/昨天",
            icon: "clock.fill",
            usageGuide: "具体时间点前面用 at（at 7:30）；上午/下午/晚上用 in the morning / afternoon / evening，但夜间 at night 用 at。",
            entries: [
                .init(display: "8:00", english: "eight o'clock", phonetic: "/eɪt əˈklɑːk/", meaning: "八点整", tip: "o'clock 只用于整点"),
                .init(display: "8:15", english: "a quarter past eight", phonetic: "/ə ˈkwɔːrtər pæst eɪt/", meaning: "八点一刻", tip: "也可直接说 eight fifteen"),
                .init(display: "8:30", english: "half past eight", phonetic: "/hæf pæst eɪt/", meaning: "八点半", tip: "美式口语最常说 eight thirty"),
                .init(display: "8:45", english: "a quarter to nine", phonetic: "/ə ˈkwɔːrtər tuː naɪn/", meaning: "差一刻九点", tip: "也可说 eight forty-five"),
                .init(display: "Today", english: "today", phonetic: "/təˈdeɪ/", meaning: "今天", tip: "前面不加介词 on"),
                .init(display: "Tomorrow", english: "tomorrow", phonetic: "/təˈmɑːroʊ/", meaning: "明天", tip: "See you tomorrow!"),
                .init(display: "Yesterday", english: "yesterday", phonetic: "/ˈjɛstərdeɪ/", meaning: "昨天", tip: "动词要用过去式"),
                .init(display: "AM / PM", english: "in the morning / afternoon", phonetic: "/ˈmɔːrnɪŋ/", meaning: "上午 / 下午", tip: "9 AM = nine in the morning")
            ]
        ),

        // 6. Greetings & Survival
        FoundationTopic(
            id: "greetings-survival",
            title: "零基础问候与救场句",
            subtitle: "听不懂、太快了、怎么拼写，开口第一步",
            icon: "hand.wave.fill",
            usageGuide: "初学者开口最大的障碍是「听不懂就慌」。先熟记下面几句救场表达，就能把对话稳稳接下去。",
            entries: [
                .init(display: "Hi", english: "How's it going?", phonetic: "/haʊz ɪt ˈɡoʊɪŋ/", meaning: "最近怎么样？", tip: "回答：Pretty good, thanks!"),
                .init(display: "Pleased", english: "Nice to meet you.", phonetic: "/naɪs tuː miːt juː/", meaning: "很高兴认识你", tip: "回答：Nice to meet you, too."),
                .init(display: "Slow", english: "Could you speak more slowly?", phonetic: "/kʊd juː spiːk mɔːr ˈsloʊli/", meaning: "能说慢一点吗？", tip: "最实用救场句！"),
                .init(display: "Repeat", english: "Could you say that again?", phonetic: "/kʊd juː seɪ ðæt əˈɡɛn/", meaning: "能再说一遍吗？", tip: "礼貌自然，比 What? 好得多"),
                .init(display: "Spell", english: "How do you spell that?", phonetic: "/haʊ duː juː spɛl ðæt/", meaning: "那个怎么拼？", tip: "听清生词或人名神器"),
                .init(display: "Sorry", english: "Excuse me, where is the restroom?", phonetic: "/ɪkˈskjuːz mi/", meaning: "打扰一下，洗手间在哪？", tip: "北美说 restroom，英式说 toilet"),
                .init(display: "Bye", english: "Have a good one!", phonetic: "/hæv ə ɡʊd wʌn/", meaning: "祝你愉快！", tip: "告别高频口语，适合任何时段")
            ]
        )
    ]
}
