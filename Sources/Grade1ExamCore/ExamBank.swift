import Foundation

/// Curated Grade 1 (翰林版小一上・資優段考強化版) content banks powering combinatorial exam generation.
public enum ExamBank {

    // MARK: - Handwriting Dictation Pool (翰林版小一上全部 7 課共 77 生字 + 17 基礎字 + 8 注音)

    public static let handwritingPool: [HandwritingItem] = [
        HandwritingItem(id: "hw_8d77", char: "起", isBopomofo: false, ruby: "起(ㄑㄧˇ)", tip: "共 10 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "一（ㄑㄧˇ）走", speakWord: "一起走", lesson: "L1"),
        HandwritingItem(id: "hw_8d70", char: "走", isBopomofo: false, ruby: "走(ㄗㄡˇ)", tip: "共 7 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄗㄡˇ）路", speakWord: "走路", lesson: "L1"),
        HandwritingItem(id: "hw_4f60", char: "你", isBopomofo: false, ruby: "你(ㄋㄧˇ)", tip: "共 7 畫，注意有勾：第4畫橫鉤、第5畫豎鉤。", clue: "（ㄋㄧˇ）好", speakWord: "你好", lesson: "L1"),
        HandwritingItem(id: "hw_5728", char: "在", isBopomofo: false, ruby: "在(ㄗㄞˋ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄗㄞˋ）家", speakWord: "在家", lesson: "L1"),
        HandwritingItem(id: "hw_5de6", char: "左", isBopomofo: false, ruby: "左(ㄗㄨㄛˇ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄗㄨㄛˇ）邊", speakWord: "左邊", lesson: "L1"),
        HandwritingItem(id: "hw_6211", char: "我", isBopomofo: false, ruby: "我(ㄨㄛˇ)", tip: "共 7 畫，注意有勾：第3畫豎鉤、第5畫斜鉤。", clue: "（ㄨㄛˇ）們", speakWord: "我們", lesson: "L1"),
        HandwritingItem(id: "hw_53f3", char: "右", isBopomofo: false, ruby: "右(ㄧㄡˋ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄧㄡˋ）手", speakWord: "右手", lesson: "L1"),
        HandwritingItem(id: "hw_548c", char: "和", isBopomofo: false, ruby: "和(ㄏㄢˋ)", tip: "共 8 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "你（ㄏㄢˋ）我", speakWord: "你和我", lesson: "L1"),
        HandwritingItem(id: "hw_5411", char: "向", isBopomofo: false, ruby: "向(ㄒㄧㄤˋ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄒㄧㄤˋ）前", speakWord: "向前", lesson: "L1"),
        HandwritingItem(id: "hw_524d", char: "前", isBopomofo: false, ruby: "前(ㄑㄧㄢˊ)", tip: "共 9 畫，注意有勾：第5畫橫折鉤、第9畫豎鉤。", clue: "（ㄑㄧㄢˊ）面", speakWord: "前面", lesson: "L1"),
        HandwritingItem(id: "hw_5927", char: "大", isBopomofo: false, ruby: "大(ㄉㄚˋ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄉㄚˋ）象", speakWord: "大象", lesson: "L2"),
        HandwritingItem(id: "hw_98a8", char: "風", isBopomofo: false, ruby: "風(ㄈㄥ)", tip: "共 9 畫，注意有勾：第2畫橫斜鉤。", clue: "大（ㄈㄥ）吹", speakWord: "大風吹", lesson: "L2"),
        HandwritingItem(id: "hw_5439", char: "吹", isBopomofo: false, ruby: "吹(ㄔㄨㄟ)", tip: "共 7 畫，注意有勾：第5畫橫鉤。", clue: "大風（ㄔㄨㄟ）", speakWord: "大風吹", lesson: "L2"),
        HandwritingItem(id: "hw_5011", char: "們", isBopomofo: false, ruby: "們(˙ㄇㄣ)", tip: "共 10 畫，注意有勾：第8畫橫折鉤。", clue: "我（˙ㄇㄣ）", speakWord: "我們", lesson: "L2"),
        HandwritingItem(id: "hw_4f86", char: "來", isBopomofo: false, ruby: "來(ㄌㄞˊ)", tip: "共 8 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "回（ㄌㄞˊ）", speakWord: "回來", lesson: "L2"),
        HandwritingItem(id: "hw_73a9", char: "玩", isBopomofo: false, ruby: "玩(ㄨㄢˊ)", tip: "共 8 畫，注意有勾：第8畫豎彎鉤。", clue: "（ㄨㄢˊ）耍", speakWord: "玩耍", lesson: "L2"),
        HandwritingItem(id: "hw_4e0d", char: "不", isBopomofo: false, ruby: "不(ㄅㄨˋ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄅㄨˋ）要", speakWord: "不要", lesson: "L2"),
        HandwritingItem(id: "hw_505c", char: "停", isBopomofo: false, ruby: "停(ㄊㄧㄥˊ)", tip: "共 11 畫，注意有勾：第9畫橫鉤、第11畫豎鉤。", clue: "（ㄊㄧㄥˊ）止", speakWord: "停止", lesson: "L2"),
        HandwritingItem(id: "hw_7684", char: "的", isBopomofo: false, ruby: "的(˙ㄉㄜ)", tip: "共 8 畫，注意有勾：第7畫橫折鉤。", clue: "我（˙ㄉㄜ）書", speakWord: "我的書", lesson: "L2"),
        HandwritingItem(id: "hw_8dd1", char: "跑", isBopomofo: false, ruby: "跑(ㄆㄠˇ)", tip: "共 12 畫，注意有勾：第12畫豎彎鉤。", clue: "（ㄆㄠˇ）步", speakWord: "跑步", lesson: "L2"),
        HandwritingItem(id: "hw_706b", char: "火", isBopomofo: false, ruby: "火(ㄏㄨㄛˇ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄏㄨㄛˇ）車", speakWord: "火車", lesson: "L3"),
        HandwritingItem(id: "hw_8eca", char: "車", isBopomofo: false, ruby: "車(ㄔㄜ)", tip: "共 7 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "火（ㄔㄜ）", speakWord: "火車", lesson: "L3"),
        HandwritingItem(id: "hw_5c71", char: "山", isBopomofo: false, ruby: "山(ㄕㄢ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "高（ㄕㄢ）", speakWord: "高山", lesson: "L3"),
        HandwritingItem(id: "hw_6d1e", char: "洞", isBopomofo: false, ruby: "洞(ㄉㄨㄥˋ)", tip: "共 9 畫，注意有勾：第5畫橫折鉤。", clue: "山（ㄉㄨㄥˋ）", speakWord: "山洞", lesson: "L3"),
        HandwritingItem(id: "hw_500b", char: "個", isBopomofo: false, ruby: "個(˙ㄍㄜ)", tip: "共 10 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "一（˙ㄍㄜ）人", speakWord: "一個人", lesson: "L3"),
        HandwritingItem(id: "hw_53c8", char: "又", isBopomofo: false, ruby: "又(ㄧㄡˋ)", tip: "共 2 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄧㄡˋ）大又圓", speakWord: "又大又圓", lesson: "L3"),
        HandwritingItem(id: "hw_51fa", char: "出", isBopomofo: false, ruby: "出(ㄔㄨ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄔㄨ）發", speakWord: "出發", lesson: "L3"),
        HandwritingItem(id: "hw_5c0f", char: "小", isBopomofo: false, ruby: "小(ㄒㄧㄠˇ)", tip: "共 3 畫，注意有勾：第1畫豎鉤。", clue: "（ㄒㄧㄠˇ）朋友", speakWord: "小朋友", lesson: "L3"),
        HandwritingItem(id: "hw_5806", char: "堆", isBopomofo: false, ruby: "堆(ㄉㄨㄟ)", tip: "共 11 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "一（ㄉㄨㄟ）書", speakWord: "一堆書", lesson: "L3"),
        HandwritingItem(id: "hw_958b", char: "開", isBopomofo: false, ruby: "開(ㄎㄞ)", tip: "共 12 畫，注意有勾：第6畫橫折鉤。", clue: "（ㄎㄞ）心", speakWord: "開心", lesson: "L3"),
        HandwritingItem(id: "hw_5fc3", char: "心", isBopomofo: false, ruby: "心(ㄒㄧㄣ)", tip: "共 4 畫，注意有勾：第2畫臥鉤。", clue: "開（ㄒㄧㄣ）", speakWord: "開心", lesson: "L3"),
        HandwritingItem(id: "hw_8acb", char: "請", isBopomofo: false, ruby: "請(ㄑㄧㄥˇ)", tip: "共 15 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄑㄧㄥˇ）問", speakWord: "請問", lesson: "L4"),
        HandwritingItem(id: "hw_554f", char: "問", isBopomofo: false, ruby: "問(ㄨㄣˋ)", tip: "共 11 畫，注意有勾：第6畫橫折鉤。", clue: "請（ㄨㄣˋ）", speakWord: "請問", lesson: "L4"),
        HandwritingItem(id: "hw_8349", char: "草", isBopomofo: false, ruby: "草(ㄘㄠˇ)", tip: "共 10 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "小（ㄘㄠˇ）", speakWord: "小草", lesson: "L4"),
        HandwritingItem(id: "hw_5929", char: "天", isBopomofo: false, ruby: "天(ㄊㄧㄢ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄊㄧㄢ）空", speakWord: "天空", lesson: "L4"),
        HandwritingItem(id: "hw_6709", char: "有", isBopomofo: false, ruby: "有(ㄧㄡˇ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄧㄡˇ）趣", speakWord: "有趣", lesson: "L4"),
        HandwritingItem(id: "hw_591a", char: "多", isBopomofo: false, ruby: "多(ㄉㄨㄛ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "很（ㄉㄨㄛ）", speakWord: "很多", lesson: "L4"),
        HandwritingItem(id: "hw_9ad8", char: "高", isBopomofo: false, ruby: "高(ㄍㄠ)", tip: "共 10 畫，注意有勾：第7畫橫折鉤。", clue: "（ㄍㄠ）山", speakWord: "高山", lesson: "L4"),
        HandwritingItem(id: "hw_661f", char: "星", isBopomofo: false, ruby: "星(ㄒㄧㄥ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄒㄧㄥ）星", speakWord: "星星", lesson: "L4"),
        HandwritingItem(id: "hw_5c11", char: "少", isBopomofo: false, ruby: "少(ㄕㄠˇ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "多（ㄕㄠˇ）", speakWord: "多少", lesson: "L4"),
        HandwritingItem(id: "hw_592a", char: "太", isBopomofo: false, ruby: "太(ㄊㄞˋ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄊㄞˋ）陽", speakWord: "太陽", lesson: "L4"),
        HandwritingItem(id: "hw_4e86", char: "了", isBopomofo: false, ruby: "了(˙ㄌㄜ)", tip: "共 2 畫，注意有勾：第2畫彎鉤。", clue: "好（˙ㄌㄜ）", speakWord: "好了", lesson: "L4"),
        HandwritingItem(id: "hw_6c34", char: "水", isBopomofo: false, ruby: "水(ㄕㄨㄟˇ)", tip: "共 4 畫，注意有勾：第1畫豎鉤。", clue: "喝（ㄕㄨㄟˇ）", speakWord: "喝水", lesson: "L4"),
        HandwritingItem(id: "hw_53bb", char: "去", isBopomofo: false, ruby: "去(ㄑㄩˋ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "出（ㄑㄩˋ）", speakWord: "出去", lesson: "L4"),
        HandwritingItem(id: "hw_5f69", char: "彩", isBopomofo: false, ruby: "彩(ㄘㄞˇ)", tip: "共 11 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "七（ㄘㄞˇ）", speakWord: "七彩", lesson: "L5"),
        HandwritingItem(id: "hw_4e0a", char: "上", isBopomofo: false, ruby: "上(ㄕㄤˋ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄕㄤˋ）學", speakWord: "上學", lesson: "L5"),
        HandwritingItem(id: "hw_597d", char: "好", isBopomofo: false, ruby: "好(ㄏㄠˇ)", tip: "共 6 畫，注意有勾：第5畫彎鉤。", clue: "（ㄏㄠˇ）朋友", speakWord: "好朋友", lesson: "L5"),
        HandwritingItem(id: "hw_60f3", char: "想", isBopomofo: false, ruby: "想(ㄒㄧㄤˇ)", tip: "共 13 畫，注意有勾：第11畫臥鉤。", clue: "（ㄒㄧㄤˇ）一想", speakWord: "想一想", lesson: "L5"),
        HandwritingItem(id: "hw_722c", char: "爬", isBopomofo: false, ruby: "爬(ㄆㄚˊ)", tip: "共 8 畫，注意有勾：第5畫橫折鉤、第8畫豎彎鉤。", clue: "（ㄆㄚˊ）山", speakWord: "爬山", lesson: "L5"),
        HandwritingItem(id: "hw_770b", char: "看", isBopomofo: false, ruby: "看(ㄎㄢˋ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄎㄢˋ）書", speakWord: "看書", lesson: "L5"),
        HandwritingItem(id: "hw_6c92", char: "沒", isBopomofo: false, ruby: "沒(ㄇㄟˊ)", tip: "共 7 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄇㄟˊ）有", speakWord: "沒有", lesson: "L5"),
        HandwritingItem(id: "hw_68c9", char: "棉", isBopomofo: false, ruby: "棉(ㄇㄧㄢˊ)", tip: "共 12 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄇㄧㄢˊ）花", speakWord: "棉花", lesson: "L5"),
        HandwritingItem(id: "hw_82b1", char: "花", isBopomofo: false, ruby: "花(ㄏㄨㄚ)", tip: "共 8 畫，注意有勾：第8畫豎彎鉤。", clue: "（ㄏㄨㄚ）朵", speakWord: "花朵", lesson: "L5"),
        HandwritingItem(id: "hw_4e0b", char: "下", isBopomofo: false, ruby: "下(ㄒㄧㄚˋ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄒㄧㄚˋ）課", speakWord: "下課", lesson: "L5"),
        HandwritingItem(id: "hw_6ce1", char: "泡", isBopomofo: false, ruby: "泡(ㄆㄠˋ)", tip: "共 8 畫，注意有勾：第5畫橫折鉤、第8畫豎彎鉤。", clue: "（ㄆㄠˋ）泡", speakWord: "泡泡", lesson: "L5"),
        HandwritingItem(id: "hw_6c60", char: "池", isBopomofo: false, ruby: "池(ㄔˊ)", tip: "共 6 畫，注意有勾：第4畫橫折鉤、第6畫豎彎鉤。", clue: "水（ㄔˊ）", speakWord: "水池", lesson: "L5"),
        HandwritingItem(id: "hw_79cb", char: "秋", isBopomofo: false, ruby: "秋(ㄑㄧㄡ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄑㄧㄡ）天", speakWord: "秋天", lesson: "L6"),
        HandwritingItem(id: "hw_5343", char: "千", isBopomofo: false, ruby: "千(ㄑㄧㄢ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "秋（ㄑㄧㄢ）", speakWord: "秋千", lesson: "L6"),
        HandwritingItem(id: "hw_5b50", char: "子", isBopomofo: false, ruby: "子(ㄗˇ)", tip: "共 3 畫，注意有勾：第2畫彎鉤。", clue: "孩（ㄗˇ）", speakWord: "孩子", lesson: "L6"),
        HandwritingItem(id: "hw_7a7a", char: "空", isBopomofo: false, ruby: "空(ㄎㄨㄥ)", tip: "共 8 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "天（ㄎㄨㄥ）", speakWord: "天空", lesson: "L6"),
        HandwritingItem(id: "hw_8aaa", char: "說", isBopomofo: false, ruby: "說(ㄕㄨㄛ)", tip: "共 14 畫，注意有勾：第14畫豎彎鉤。", clue: "（ㄕㄨㄛ）話", speakWord: "說話", lesson: "L6"),
        HandwritingItem(id: "hw_65e9", char: "早", isBopomofo: false, ruby: "早(ㄗㄠˇ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄗㄠˇ）安", speakWord: "早安", lesson: "L6"),
        HandwritingItem(id: "hw_7530", char: "田", isBopomofo: false, ruby: "田(ㄊㄧㄢˊ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "水（ㄊㄧㄢˊ）", speakWord: "水田", lesson: "L6"),
        HandwritingItem(id: "hw_662f", char: "是", isBopomofo: false, ruby: "是(ㄕˋ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄕˋ）誰", speakWord: "是誰", lesson: "L6"),
        HandwritingItem(id: "hw_8ab0", char: "誰", isBopomofo: false, ruby: "誰(ㄕㄟˊ)", tip: "共 15 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "是（ㄕㄟˊ）", speakWord: "是誰", lesson: "L6"),
        HandwritingItem(id: "hw_966a", char: "陪", isBopomofo: false, ruby: "陪(ㄆㄟˊ)", tip: "共 11 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄆㄟˊ）伴", speakWord: "陪伴", lesson: "L6"),
        HandwritingItem(id: "hw_4ed6", char: "他", isBopomofo: false, ruby: "他(ㄊㄚ)", tip: "共 5 畫，注意有勾：第3畫橫折鉤、第5畫豎彎鉤。", clue: "（ㄊㄚ）們", speakWord: "他們", lesson: "L6"),
        HandwritingItem(id: "hw_56de", char: "回", isBopomofo: false, ruby: "回(ㄏㄨㄟˊ)", tip: "共 7 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄏㄨㄟˊ）音", speakWord: "回音", lesson: "L7"),
        HandwritingItem(id: "hw_97f3", char: "音", isBopomofo: false, ruby: "音(ㄧㄣ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "回（ㄧㄣ）", speakWord: "回音", lesson: "L7"),
        HandwritingItem(id: "hw_5230", char: "到", isBopomofo: false, ruby: "到(ㄉㄠˋ)", tip: "共 8 畫，注意有勾：第8畫豎鉤。", clue: "（ㄉㄠˋ）達", speakWord: "到達", lesson: "L7"),
        HandwritingItem(id: "hw_8c37", char: "谷", isBopomofo: false, ruby: "谷(ㄍㄨˇ)", tip: "共 7 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "山（ㄍㄨˇ）", speakWord: "山谷", lesson: "L7"),
        HandwritingItem(id: "hw_53eb", char: "叫", isBopomofo: false, ruby: "叫(ㄐㄧㄠˋ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄐㄧㄠˋ）聲", speakWord: "叫聲", lesson: "L7"),
        HandwritingItem(id: "hw_4eba", char: "人", isBopomofo: false, ruby: "人(ㄖㄣˊ)", tip: "共 2 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄖㄣˊ）口", speakWord: "人口", lesson: "L7"),
        HandwritingItem(id: "hw_55ce", char: "嗎", isBopomofo: false, ruby: "嗎(˙ㄇㄚ)", tip: "共 13 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "好（˙ㄇㄚ）", speakWord: "好嗎", lesson: "L7"),
        HandwritingItem(id: "hw_4e5f", char: "也", isBopomofo: false, ruby: "也(ㄧㄝˇ)", tip: "共 3 畫，注意有勾：第1畫橫折鉤、第3畫豎彎鉤。", clue: "我（ㄧㄝˇ）要", speakWord: "我也要", lesson: "L7"),
        HandwritingItem(id: "hw_7b11", char: "笑", isBopomofo: false, ruby: "笑(ㄒㄧㄠˋ)", tip: "共 10 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "大（ㄒㄧㄠˋ）", speakWord: "大笑", lesson: "L7"),
        HandwritingItem(id: "hw_54c8", char: "哈", isBopomofo: false, ruby: "哈(ㄏㄚ)", tip: "共 9 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄏㄚ）哈大笑", speakWord: "哈哈大笑", lesson: "L7"),
        HandwritingItem(id: "hw_6728", char: "木", isBopomofo: false, ruby: "木(ㄇㄨˋ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "樹（ㄇㄨˋ）", speakWord: "樹木", lesson: "基礎"),
        HandwritingItem(id: "hw_65e5", char: "日", isBopomofo: false, ruby: "日(ㄖˋ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "生（ㄖˋ）", speakWord: "生日", lesson: "基礎"),
        HandwritingItem(id: "hw_6708", char: "月", isBopomofo: false, ruby: "月(ㄩㄝˋ)", tip: "共 4 畫，注意有勾：第2畫橫折鉤。", clue: "（ㄩㄝˋ）亮", speakWord: "月亮", lesson: "基礎"),
        HandwritingItem(id: "hw_624b", char: "手", isBopomofo: false, ruby: "手(ㄕㄡˇ)", tip: "共 4 畫，注意有勾：第4畫豎鉤。", clue: "拍（ㄕㄡˇ）", speakWord: "拍手", lesson: "基礎"),
        HandwritingItem(id: "hw_5973", char: "女", isBopomofo: false, ruby: "女(ㄋㄩˇ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄋㄩˇ）生", speakWord: "女生", lesson: "基礎"),
        HandwritingItem(id: "hw_65b9", char: "方", isBopomofo: false, ruby: "方(ㄈㄤ)", tip: "共 4 畫，注意有勾：第3畫橫折鉤。", clue: "正（ㄈㄤ）形", speakWord: "正方形", lesson: "基礎"),
        HandwritingItem(id: "hw_6bd4", char: "比", isBopomofo: false, ruby: "比(ㄅㄧˇ)", tip: "共 4 畫，注意有勾：第2畫豎提、第4畫豎彎鉤。", clue: "（ㄅㄧˇ）賽", speakWord: "比賽", lesson: "基礎"),
        HandwritingItem(id: "hw_96e8", char: "雨", isBopomofo: false, ruby: "雨(ㄩˇ)", tip: "共 8 畫，注意有勾：第3畫橫折鉤。", clue: "下（ㄩˇ）天", speakWord: "下雨天", lesson: "基礎"),
        HandwritingItem(id: "hw_8033", char: "耳", isBopomofo: false, ruby: "耳(ㄦˇ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄦˇ）朵", speakWord: "耳朵", lesson: "基礎"),
        HandwritingItem(id: "hw_53e3", char: "口", isBopomofo: false, ruby: "口(ㄎㄡˇ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "門（ㄎㄡˇ）", speakWord: "門口", lesson: "基礎"),
        HandwritingItem(id: "hw_4e2d", char: "中", isBopomofo: false, ruby: "中(ㄓㄨㄥ)", tip: "共 4 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄓㄨㄥ）間", speakWord: "中間", lesson: "基礎"),
        HandwritingItem(id: "hw_571f", char: "土", isBopomofo: false, ruby: "土(ㄊㄨˇ)", tip: "共 3 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "泥（ㄊㄨˇ）", speakWord: "泥土", lesson: "基礎"),
        HandwritingItem(id: "hw_9580", char: "門", isBopomofo: false, ruby: "門(ㄇㄣˊ)", tip: "共 8 畫，注意有勾：第6畫橫折鉤。", clue: "大（ㄇㄣˊ）", speakWord: "大門", lesson: "基礎"),
        HandwritingItem(id: "hw_767d", char: "白", isBopomofo: false, ruby: "白(ㄅㄞˊ)", tip: "共 5 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄅㄞˊ）雲", speakWord: "白雲", lesson: "基礎"),
        HandwritingItem(id: "hw_81ea", char: "自", isBopomofo: false, ruby: "自(ㄗˋ)", tip: "共 6 畫，照標楷體筆順由上到下、由左到右寫端正。", clue: "（ㄗˋ）己", speakWord: "自己", lesson: "基礎"),
        HandwritingItem(id: "hw_9ce5", char: "鳥", isBopomofo: false, ruby: "鳥(ㄋㄧㄠˇ)", tip: "共 11 畫，注意有勾：第7畫豎折折鉤。", clue: "小（ㄋㄧㄠˇ）", speakWord: "小鳥", lesson: "基礎"),
        HandwritingItem(id: "hw_99ac", char: "馬", isBopomofo: false, ruby: "馬(ㄇㄚˇ)", tip: "共 10 畫，注意有勾：第6畫豎折折鉤。", clue: "騎（ㄇㄚˇ）", speakWord: "騎馬", lesson: "基礎"),
        HandwritingItem(id: "hw_zy_yu", char: "ㄩˇ", isBopomofo: true, ruby: "雨(ㄩˇ)", tip: "橫向寫出注音並記得加上聲調。", clue: "下（雨）", speakWord: "下雨", lesson: "注音"),
        HandwritingItem(id: "hw_zy_mao", char: "ㄇㄠ", isBopomofo: true, ruby: "貓(ㄇㄠ)", tip: "橫向寫出注音並記得加上聲調。", clue: "小（貓）", speakWord: "小貓", lesson: "注音"),
        HandwritingItem(id: "hw_zy_ba", char: "ㄅㄚˋ", isBopomofo: true, ruby: "爸(ㄅㄚˋ)", tip: "橫向寫出注音並記得加上聲調。", clue: "（爸）爸", speakWord: "爸爸", lesson: "注音"),
        HandwritingItem(id: "hw_zy_da", char: "ㄉㄚˋ", isBopomofo: true, ruby: "大(ㄉㄚˋ)", tip: "橫向寫出注音並記得加上聲調。", clue: "（大）樹", speakWord: "大樹", lesson: "注音"),
        HandwritingItem(id: "hw_zy_shu", char: "ㄕㄨ", isBopomofo: true, ruby: "書(ㄕㄨ)", tip: "橫向寫出注音並記得加上聲調。", clue: "（書）包", speakWord: "書包", lesson: "注音"),
        HandwritingItem(id: "hw_zy_che", char: "ㄔㄜ", isBopomofo: true, ruby: "車(ㄔㄜ)", tip: "橫向寫出注音並記得加上聲調。", clue: "公（車）", speakWord: "公車", lesson: "注音"),
        HandwritingItem(id: "hw_zy_cao", char: "ㄘㄠˇ", isBopomofo: true, ruby: "草(ㄘㄠˇ)", tip: "橫向寫出注音並記得加上聲調。", clue: "（草）地", speakWord: "草地", lesson: "注音"),
        HandwritingItem(id: "hw_zy_feng", char: "ㄈㄥ", isBopomofo: true, ruby: "風(ㄈㄥ)", tip: "橫向寫出注音並記得加上聲調。", clue: "微（風）", speakWord: "微風", lesson: "注音")
    ]

    // MARK: - Chinese Tone Items (含一～四聲與輕聲陷阱)

    public struct ToneItem: Sendable {
        public let wordRuby: String
        public let targetCharRuby: String
        public let toneIndex: Int // 0=一聲, 1=二聲, 2=三聲, 3=四聲
        public let zhuyin: String
    }

    public static let toneItems: [ToneItem] = [
        ToneItem(wordRuby: "請(ㄑㄧㄥˇ)問(ㄨㄣˋ)", targetCharRuby: "請(ㄑㄧㄥˇ)", toneIndex: 2, zhuyin: "ㄑㄧㄥˇ"),
        ToneItem(wordRuby: "老(ㄌㄠˇ)師(ㄕ)", targetCharRuby: "老(ㄌㄠˇ)", toneIndex: 2, zhuyin: "ㄌㄠˇ"),
        ToneItem(wordRuby: "快(ㄎㄨㄞˋ)樂(ㄌㄜˋ)", targetCharRuby: "快(ㄎㄨㄞˋ)", toneIndex: 3, zhuyin: "ㄎㄨㄞˋ"),
        ToneItem(wordRuby: "公(ㄍㄨㄥ)園(ㄩㄢˊ)", targetCharRuby: "園(ㄩㄢˊ)", toneIndex: 1, zhuyin: "ㄩㄢˊ"),
        ToneItem(wordRuby: "太(ㄊㄞˋ)陽(ㄧㄤˊ)", targetCharRuby: "陽(ㄧㄤˊ)", toneIndex: 1, zhuyin: "ㄧㄤˊ"),
        ToneItem(wordRuby: "早(ㄗㄠˇ)安(ㄢ)", targetCharRuby: "早(ㄗㄠˇ)", toneIndex: 2, zhuyin: "ㄗㄠˇ"),
        ToneItem(wordRuby: "飛(ㄈㄟ)機(ㄐㄧ)", targetCharRuby: "飛(ㄈㄟ)", toneIndex: 0, zhuyin: "ㄈㄟ"),
        ToneItem(wordRuby: "大(ㄉㄚˋ)樹(ㄕㄨˋ)", targetCharRuby: "樹(ㄕㄨˋ)", toneIndex: 3, zhuyin: "ㄕㄨˋ"),
        ToneItem(wordRuby: "西(ㄒㄧ)瓜(ㄍㄨㄚ)", targetCharRuby: "瓜(ㄍㄨㄚ)", toneIndex: 0, zhuyin: "ㄍㄨㄚ"),
        ToneItem(wordRuby: "白(ㄅㄞˊ)雲(ㄩㄣˊ)", targetCharRuby: "白(ㄅㄞˊ)", toneIndex: 1, zhuyin: "ㄅㄞˊ"),
        ToneItem(wordRuby: "學(ㄒㄩㄝˊ)校(ㄒㄧㄠˋ)", targetCharRuby: "校(ㄒㄧㄠˋ)", toneIndex: 3, zhuyin: "ㄒㄧㄠˋ"),
        ToneItem(wordRuby: "書(ㄕㄨ)包(ㄅㄠ)", targetCharRuby: "書(ㄕㄨ)", toneIndex: 0, zhuyin: "ㄕㄨ"),
        ToneItem(wordRuby: "朋(ㄆㄥˊ)友(ㄧㄡˇ)", targetCharRuby: "朋(ㄆㄥˊ)", toneIndex: 1, zhuyin: "ㄆㄥˊ"),
        ToneItem(wordRuby: "蘋(ㄆㄧㄥˊ)果(ㄍㄨㄛˇ)", targetCharRuby: "果(ㄍㄨㄛˇ)", toneIndex: 2, zhuyin: "ㄍㄨㄛˇ"),
        ToneItem(wordRuby: "教(ㄐㄧㄠˋ)室(ㄕˋ)", targetCharRuby: "室(ㄕˋ)", toneIndex: 3, zhuyin: "ㄕˋ"),
        ToneItem(wordRuby: "春(ㄔㄨㄣ)天(ㄊㄧㄢ)", targetCharRuby: "春(ㄔㄨㄣ)", toneIndex: 0, zhuyin: "ㄔㄨㄣ"),
        ToneItem(wordRuby: "鉛(ㄑㄧㄢ)筆(ㄅㄧˇ)", targetCharRuby: "鉛(ㄑㄧㄢ)", toneIndex: 0, zhuyin: "ㄑㄧㄢ"),
        ToneItem(wordRuby: "彩(ㄘㄞˇ)虹(ㄏㄨㄥˊ)", targetCharRuby: "虹(ㄏㄨㄥˊ)", toneIndex: 1, zhuyin: "ㄏㄨㄥˊ")
    ]

    // MARK: - Chinese Pronunciation / Confusable Zhuyin (易混淆注音辨析)

    public struct ZhuyinQuizItem: Sendable {
        public let plainWord: String
        public let plainTarget: String
        public let options: [String]
        public let answerIndex: Int
        public let explainRuby: String
    }

    public static let zhuyinQuizItems: [ZhuyinQuizItem] = [
        ZhuyinQuizItem(plainWord: "朋友", plainTarget: "朋", options: ["ㄆㄥˊ", "ㄆㄣˊ", "ㄅㄥˊ", "ㄅㄣˊ"], answerIndex: 0, explainRuby: "「朋(ㄆㄥˊ)」是(ㄕˋ) ㄆ + ㄥ 二(ㄦˋ)聲(ㄕㄥ)，不(ㄅㄨˊ)是(ㄕˋ) ㄣ 喔(˙ㄛ)！"),
        ZhuyinQuizItem(plainWord: "蘋果", plainTarget: "蘋", options: ["ㄆㄧㄥˊ", "ㄆㄧㄣˊ", "ㄅㄧㄥˊ", "ㄅㄧㄣˊ"], answerIndex: 0, explainRuby: "「蘋(ㄆㄧㄥˊ)」是(ㄕˋ) ㄆㄧㄥˊ，跟(ㄍㄣ)「平」同(ㄊㄨㄥˊ)音(ㄧㄣ)！"),
        ZhuyinQuizItem(plainWord: "鉛筆", plainTarget: "鉛", options: ["ㄑㄧㄢ", "ㄑㄧㄤ", "ㄐㄧㄢ", "ㄒㄧㄢ"], answerIndex: 0, explainRuby: "「鉛(ㄑㄧㄢ)」念(ㄋㄧㄢˋ) ㄑㄧㄢ，不(ㄅㄨˋ)要(ㄧㄠˋ)念(ㄋㄧㄢˋ)成(ㄔㄥˊ) ㄧㄢˊ 喔(˙ㄛ)！"),
        ZhuyinQuizItem(plainWord: "森林", plainTarget: "森", options: ["ㄙㄣ", "ㄙㄥ", "ㄕㄣ", "ㄕㄥ"], answerIndex: 0, explainRuby: "「森(ㄙㄣ)」是(ㄕˋ)平(ㄆㄧㄥˊ)舌(ㄕㄜˊ)音(ㄧㄣ) ㄙ + ㄣ！"),
        ZhuyinQuizItem(plainWord: "蜻蜓", plainTarget: "蜻", options: ["ㄑㄧㄥ", "ㄑㄧㄣ", "ㄐㄧㄥ", "ㄔㄧㄥ"], answerIndex: 0, explainRuby: "「蜻(ㄑㄧㄥ)」讀(ㄉㄨˊ)作(ㄗㄨㄛˋ) ㄑㄧㄥ 一(ㄧ)聲(ㄕㄥ)！"),
        ZhuyinQuizItem(plainWord: "蝴蝶", plainTarget: "蝴", options: ["ㄏㄨˊ", "ㄈㄨˊ", "ㄏㄨˇ", "ㄎㄨˊ"], answerIndex: 0, explainRuby: "「蝴(ㄏㄨˊ)」是(ㄕˋ) ㄏㄨˊ，不(ㄅㄨˊ)是(ㄕˋ) ㄈㄨˊ 喔(˙ㄛ)！"),
        ZhuyinQuizItem(plainWord: "蜘蛛", plainTarget: "蜘", options: ["ㄓ", "ㄗ", "ㄔ", "ㄘ"], answerIndex: 0, explainRuby: "「蜘(ㄓ)」是(ㄕˋ)翹(ㄑㄧㄠˋ)舌(ㄕㄜˊ)音(ㄧㄣ) ㄓ！"),
        ZhuyinQuizItem(plainWord: "香蕉", plainTarget: "香", options: ["ㄒㄧㄤ", "ㄒㄧㄢ", "ㄑㄧㄤ", "ㄐㄧㄤ"], answerIndex: 0, explainRuby: "「香(ㄒㄧㄤ)」是(ㄕˋ) ㄒㄧㄤ（後(ㄏㄡˋ)鼻(ㄅㄧˊ)音(ㄧㄣ) ㄤ）！")
    ]

    // MARK: - Chinese Homophone Fill-in-the-Blank (同音／形近字，選項不附注音真考認字！)

    public struct FillBlankItem: Sendable {
        public let sentenceRuby: String
        public let optionsPlain: [String]
        public let answerIndex: Int
        public let explainRuby: String
    }

    public static let fillBlankItems: [FillBlankItem] = [
        FillBlankItem(sentenceRuby: "「山(ㄕㄢ)谷(ㄍㄨˇ)裡(ㄌㄧˇ)傳(ㄔㄨㄢˊ)來(ㄌㄞˊ)陣(ㄓㄣˋ)陣(ㄓㄣˋ)回(ㄏㄨㄟˊ)＿＿。」", optionsPlain: ["音", "因", "陰", "暗"], answerIndex: 0, explainRuby: "聲(ㄕㄥ)音(ㄧㄣ)反(ㄈㄢˇ)彈(ㄊㄢˊ)回(ㄏㄨㄟˊ)來(ㄌㄞˊ)叫(ㄐㄧㄠˋ)「回(ㄏㄨㄟˊ)音(ㄧㄣ)」！"),
        FillBlankItem(sentenceRuby: "「天(ㄊㄧㄢ)上(ㄕㄤˋ)的(˙ㄉㄜ)太(ㄊㄞˋ)＿＿照(ㄓㄠˋ)著(˙ㄓㄜ)大(ㄉㄚˋ)地(ㄉㄧˋ)。」", optionsPlain: ["羊", "陽", "洋", "養"], answerIndex: 1, explainRuby: "發(ㄈㄚ)出(ㄔㄨ)光(ㄍㄨㄤ)和(ㄏㄢˋ)熱(ㄖㄜˋ)的(˙ㄉㄜ)是(ㄕˋ)「太(ㄊㄞˋ)陽(ㄧㄤˊ)」！"),
        FillBlankItem(sentenceRuby: "「我(ㄨㄛˇ)背(ㄅㄟ)著(˙ㄓㄜ)書(ㄕㄨ)包(ㄅㄠ)去(ㄑㄩˋ)學(ㄒㄩㄝˊ)＿＿。」", optionsPlain: ["笑", "校", "小", "效"], answerIndex: 1, explainRuby: "上(ㄕㄤˋ)課(ㄎㄜˋ)的(˙ㄉㄜ)地(ㄉㄧˋ)方(ㄈㄤ)是(ㄕˋ)「學(ㄒㄩㄝˊ)校(ㄒㄧㄠˋ)」！"),
        FillBlankItem(sentenceRuby: "「草(ㄘㄠˇ)地(ㄉㄧˋ)上(ㄕㄤˋ)開(ㄎㄞ)滿(ㄇㄢˇ)漂(ㄆㄧㄠˋ)亮(ㄌㄧㄤˋ)的(˙ㄉㄜ)小(ㄒㄧㄠˇ)＿＿。」", optionsPlain: ["畫", "花", "話", "華"], answerIndex: 1, explainRuby: "草(ㄘㄠˇ)地(ㄉㄧˋ)上(ㄕㄤˋ)會(ㄏㄨㄟˋ)開(ㄎㄞ)「小(ㄒㄧㄠˇ)花(ㄏㄨㄚ)」！"),
        FillBlankItem(sentenceRuby: "「小(ㄒㄧㄠˇ)明(ㄇㄧㄥˊ)開(ㄎㄞ)心(ㄒㄧㄣ)得(˙ㄉㄜ)哈(ㄏㄚ)哈(ㄏㄚ)大(ㄉㄚˋ)＿＿。」", optionsPlain: ["校", "笑", "小", "效"], answerIndex: 1, explainRuby: "開(ㄎㄞ)心(ㄒㄧㄣ)的(˙ㄉㄜ)表(ㄅㄧㄠˇ)情(ㄑㄧㄥˊ)是(ㄕˋ)「大(ㄉㄚˋ)笑(ㄒㄧㄠˋ)」！"),
        FillBlankItem(sentenceRuby: "「天(ㄊㄧㄢ)亮(ㄌㄧㄤˋ)起(ㄑㄧˇ)床(ㄔㄨㄤˊ)要(ㄧㄠˋ)說(ㄕㄨㄛ)＿＿安(ㄢ)。」", optionsPlain: ["找", "早", "草", "澡"], answerIndex: 1, explainRuby: "清(ㄑㄧㄥ)晨(ㄔㄣˊ)打(ㄉㄚˇ)招(ㄓㄠ)呼(ㄏㄨ)說(ㄕㄨㄛ)「早(ㄗㄠˇ)安(ㄢ)」！"),
        FillBlankItem(sentenceRuby: "「明(ㄇㄧㄥˊ)天(ㄊㄧㄢ)我(ㄨㄛˇ)們(˙ㄇㄣ)＿＿去(ㄑㄩˋ)公(ㄍㄨㄥ)園(ㄩㄢˊ)玩(ㄨㄢˊ)。」", optionsPlain: ["在", "再", "載", "宅"], answerIndex: 1, explainRuby: "又(ㄧㄡˋ)一(ㄧ)次(ㄘˋ)的(˙ㄉㄜ)意(ㄧˋ)思(˙ㄙ)要(ㄧㄠˋ)用(ㄩㄥˋ)「再(ㄗㄞˋ)」！"),
        FillBlankItem(sentenceRuby: "「這(ㄓㄜˋ)隻(ㄓ)小(ㄒㄧㄠˇ)貓(ㄇㄠ)長(ㄓㄤˇ)得(˙ㄉㄜ)好(ㄏㄠˇ)＿＿老(ㄌㄠˇ)虎(ㄏㄨˇ)。」", optionsPlain: ["象", "像", "向", "相"], answerIndex: 1, explainRuby: "長(ㄓㄤˇ)得(˙ㄉㄜ)相(ㄒㄧㄤ)似(ㄙˋ)要(ㄧㄠˋ)用(ㄩㄥˋ)「像(ㄒㄧㄤˋ)」！"),
        FillBlankItem(sentenceRuby: "「公(ㄍㄨㄥ)車(ㄔㄜ)上(ㄕㄤˋ)的(˙ㄉㄜ)＿＿位(ㄨㄟˋ)要(ㄧㄠˋ)讓(ㄖㄤˋ)給(ㄍㄟˇ)老(ㄌㄠˇ)爺(ㄧㄝˊ)爺(˙ㄧㄝ)。」", optionsPlain: ["坐", "座", "做", "作"], answerIndex: 1, explainRuby: "椅(ㄧˇ)子(˙ㄗ)位(ㄨㄟˋ)置(˙ㄓ)叫(ㄐㄧㄠˋ)「座(ㄗㄨㄛˋ)位(ㄨㄟˋ)」！"),
        FillBlankItem(sentenceRuby: "「今(ㄐㄧㄣ)天(ㄊㄧㄢ)的(˙ㄉㄜ)天(ㄊㄧㄢ)＿＿真(ㄓㄣ)晴(ㄑㄧㄥˊ)朗(ㄌㄤˇ)。」", optionsPlain: ["汽", "氣", "器", "奇"], answerIndex: 1, explainRuby: "晴(ㄑㄧㄥˊ)天(ㄊㄧㄢ)、雨(ㄩˇ)天(ㄊㄧㄢ)是(ㄕˋ)「天(ㄊㄧㄢ)氣(ㄑㄧˋ)」！"),
        FillBlankItem(sentenceRuby: "「我(ㄨㄛˇ)一(ㄧ)直(ㄓˊ)＿＿家(ㄐㄧㄚ)裡(ㄌㄧˇ)等(ㄉㄥˇ)媽(ㄇㄚ)媽(˙ㄇㄚ)回(ㄏㄨㄟˊ)來(ㄌㄞˊ)。」", optionsPlain: ["再", "在", "載", "才"], answerIndex: 1, explainRuby: "表(ㄅㄧㄠˇ)示(ㄕˋ)地(ㄉㄧˋ)點(ㄉㄧㄢˇ)「在(ㄗㄞˋ)哪(ㄋㄚˇ)裡(ㄌㄧˇ)」用(ㄩㄥˋ)「在(ㄗㄞˋ)」！"),
        FillBlankItem(sentenceRuby: "「寫(ㄒㄧㄝˇ)完(ㄨㄢˊ)＿＿業(ㄧㄝˋ)才(ㄘㄞˊ)可(ㄎㄜˇ)以(ㄧˇ)看(ㄎㄢˋ)書(ㄕㄨ)。」", optionsPlain: ["做", "作", "坐", "座"], answerIndex: 1, explainRuby: "老(ㄌㄠˇ)師(ㄕ)出(ㄔㄨ)的(˙ㄉㄜ)功(ㄍㄨㄥ)課(ㄎㄜˋ)叫(ㄐㄧㄠˋ)「作(ㄗㄨㄛˋ)業(ㄧㄝˋ)」！")
    ]

    // MARK: - Opposite Words (相反詞) & Radical/Stroke (部首與筆畫)

    public struct OppositeItem: Sendable {
        public let wordRuby: String
        public let answerRuby: String
        public let wrongsRuby: [String]
    }

    public static let oppositeItems: [OppositeItem] = [
        OppositeItem(wordRuby: "早(ㄗㄠˇ)", answerRuby: "晚(ㄨㄢˇ)", wrongsRuby: ["高(ㄍㄠ)", "近(ㄐㄧㄣˋ)", "開(ㄎㄞ)"]),
        OppositeItem(wordRuby: "冷(ㄌㄥˇ)", answerRuby: "熱(ㄖㄜˋ)", wrongsRuby: ["濕(ㄕ)", "重(ㄓㄨㄥˋ)", "暗(ㄢˋ)"]),
        OppositeItem(wordRuby: "遠(ㄩㄢˇ)", answerRuby: "近(ㄐㄧㄣˋ)", wrongsRuby: ["長(ㄔㄤˊ)", "高(ㄍㄠ)", "慢(ㄇㄢˋ)"]),
        OppositeItem(wordRuby: "輕(ㄑㄧㄥ)", answerRuby: "重(ㄓㄨㄥˋ)", wrongsRuby: ["薄(ㄅㄛˊ)", "短(ㄉㄨㄢˇ)", "冷(ㄌㄥˇ)"]),
        OppositeItem(wordRuby: "寬(ㄎㄨㄢ)", answerRuby: "窄(ㄓㄞˇ)", wrongsRuby: ["高(ㄍㄠ)", "多(ㄉㄨㄛ)", "快(ㄎㄨㄞˋ)"]),
        OppositeItem(wordRuby: "乾(ㄍㄢ)", answerRuby: "濕(ㄕ)", wrongsRuby: ["黑(ㄏㄟ)", "新(ㄒㄧㄣ)", "硬(ㄧㄥˋ)"]),
        OppositeItem(wordRuby: "硬(ㄧㄥˋ)", answerRuby: "軟(ㄖㄨㄢˇ)", wrongsRuby: ["亮(ㄌㄧㄤˋ)", "大(ㄉㄚˋ)", "空(ㄎㄨㄥ)"]),
        OppositeItem(wordRuby: "淺(ㄑㄧㄢˇ)", answerRuby: "深(ㄕㄣ)", wrongsRuby: ["短(ㄉㄨㄢˇ)", "少(ㄕㄠˇ)", "低(ㄉㄧ)"])
    ]

    public struct RadicalStrokeItem: Sendable {
        public let promptRuby: String
        public let optionsRuby: [String]
        public let answerIndex: Int
        public let explainRuby: String
    }

    public static let radicalStrokeItems: [RadicalStrokeItem] = [
        RadicalStrokeItem(promptRuby: "「花、草、芽」這(ㄓㄜˋ)三(ㄙㄢ)個(˙ㄍㄜ)字(ㄗˋ)都(ㄉㄡ)屬(ㄕㄨˇ)於(ㄩˊ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)部(ㄅㄨˋ)首(ㄕㄡˇ)？", optionsRuby: ["艸(ㄘㄠˇ)部(ㄅㄨˋ)", "木(ㄇㄨˋ)部(ㄅㄨˋ)", "水(ㄕㄨㄟˇ)部(ㄅㄨˋ)", "口(ㄎㄡˇ)部(ㄅㄨˋ)"], answerIndex: 0, explainRuby: "跟(ㄍㄣ)花(ㄏㄨㄚ)草(ㄘㄠˇ)植(ㄓˊ)物(ㄨˋ)有(ㄧㄡˇ)關(ㄍㄨㄢ)的(˙ㄉㄜ)多(ㄉㄨㄛ)半(ㄅㄢˋ)是(ㄕˋ)「艸(ㄘㄠˇ)部(ㄅㄨˋ)（艹）」！"),
        RadicalStrokeItem(promptRuby: "「河、海、湖」這(ㄓㄜˋ)三(ㄙㄢ)個(˙ㄍㄜ)字(ㄗˋ)都(ㄉㄡ)屬(ㄕㄨˇ)於(ㄩˊ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)部(ㄅㄨˋ)首(ㄕㄡˇ)？", optionsRuby: ["水(ㄕㄨㄟˇ)部(ㄅㄨˋ)", "土(ㄊㄨˇ)部(ㄅㄨˋ)", "火(ㄏㄨㄛˇ)部(ㄅㄨˋ)", "日(ㄖˋ)部(ㄅㄨˋ)"], answerIndex: 0, explainRuby: "左(ㄗㄨㄛˇ)邊(ㄅㄧㄢ)有(ㄧㄡˇ)「氵」，代(ㄉㄞˋ)表(ㄅㄧㄠˇ)跟(ㄍㄣ)水(ㄕㄨㄟˇ)有(ㄧㄡˇ)關(ㄍㄨㄢ)，是(ㄕˋ)「水(ㄕㄨㄟˇ)部(ㄅㄨˋ)」！"),
        RadicalStrokeItem(promptRuby: "「樹、林、橋」這(ㄓㄜˋ)三(ㄙㄢ)個(˙ㄍㄜ)字(ㄗˋ)都(ㄉㄡ)屬(ㄕㄨˇ)於(ㄩˊ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)部(ㄅㄨˋ)首(ㄕㄡˇ)？", optionsRuby: ["木(ㄇㄨˋ)部(ㄅㄨˋ)", "艸(ㄘㄠˇ)部(ㄅㄨˋ)", "手(ㄕㄡˇ)部(ㄅㄨˋ)", "心(ㄒㄧㄣ)部(ㄅㄨˋ)"], answerIndex: 0, explainRuby: "跟(ㄍㄣ)樹(ㄕㄨˋ)木(ㄇㄨˋ)有(ㄧㄡˇ)關(ㄍㄨㄢ)，都(ㄉㄡ)是(ㄕˋ)「木(ㄇㄨˋ)部(ㄅㄨˋ)」喔(˙ㄛ)！"),
        RadicalStrokeItem(promptRuby: "「吃、吹、唱」這(ㄓㄜˋ)三(ㄙㄢ)個(˙ㄍㄜ)字(ㄗˋ)都(ㄉㄡ)跟(ㄍㄣ)嘴(ㄗㄨㄟˇ)巴(˙ㄅㄚ)有(ㄧㄡˇ)關(ㄍㄨㄢ)，是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)部(ㄅㄨˋ)首(ㄕㄡˇ)？", optionsRuby: ["口(ㄎㄡˇ)部(ㄅㄨˋ)", "手(ㄕㄡˇ)部(ㄅㄨˋ)", "言(ㄧㄢˊ)部(ㄅㄨˋ)", "目(ㄇㄨˋ)部(ㄅㄨˋ)"], answerIndex: 0, explainRuby: "左(ㄗㄨㄛˇ)邊(ㄅㄧㄢ)都(ㄉㄡ)有(ㄧㄡˇ)「口」，所(ㄙㄨㄛˇ)以(ㄧˇ)是(ㄕˋ)「口(ㄎㄡˇ)部(ㄅㄨˋ)」！"),
        RadicalStrokeItem(promptRuby: "「水」這(ㄓㄜˋ)個(˙ㄍㄜ)字(ㄗˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)畫(ㄏㄨㄚˋ)？", optionsRuby: ["3 畫(ㄏㄨㄚˋ)", "4 畫(ㄏㄨㄚˋ)", "5 畫(ㄏㄨㄚˋ)", "6 畫(ㄏㄨㄚˋ)"], answerIndex: 1, explainRuby: "「水」的(˙ㄉㄜ)筆(ㄅㄧˇ)畫(ㄏㄨㄚˋ)：豎(ㄕㄨˋ)鉤(ㄍㄡ)、橫(ㄏㄥˊ)撇(ㄆㄧㄝˇ)、撇(ㄆㄧㄝˇ)、捺(ㄋㄚˋ)，共(ㄍㄨㄥˋ) 4 畫(ㄏㄨㄚˋ)！"),
        RadicalStrokeItem(promptRuby: "「心」這(ㄓㄜˋ)個(˙ㄍㄜ)字(ㄗˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)畫(ㄏㄨㄚˋ)？", optionsRuby: ["3 畫(ㄏㄨㄚˋ)", "4 畫(ㄏㄨㄚˋ)", "5 畫(ㄏㄨㄚˋ)", "6 畫(ㄏㄨㄚˋ)"], answerIndex: 1, explainRuby: "「心」共(ㄍㄨㄥˋ) 4 畫(ㄏㄨㄚˋ)：點(ㄉㄧㄢˇ)、臥(ㄨㄛˋ)鉤(ㄍㄡ)、點(ㄉㄧㄢˇ)、點(ㄉㄧㄢˇ)！"),
        RadicalStrokeItem(promptRuby: "「田」這(ㄓㄜˋ)個(˙ㄍㄜ)字(ㄗˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)畫(ㄏㄨㄚˋ)？", optionsRuby: ["4 畫(ㄏㄨㄚˋ)", "5 畫(ㄏㄨㄚˋ)", "6 畫(ㄏㄨㄚˋ)", "7 畫(ㄏㄨㄚˋ)"], answerIndex: 1, explainRuby: "「田」：豎(ㄕㄨˋ)、橫(ㄏㄥˊ)折(ㄓㄜˊ)、橫(ㄏㄥˊ)、豎(ㄕㄨˋ)、橫(ㄏㄥˊ)，共(ㄍㄨㄥˋ) 5 畫(ㄏㄨㄚˋ)！"),
        RadicalStrokeItem(promptRuby: "「女」這(ㄓㄜˋ)個(˙ㄍㄜ)字(ㄗˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)畫(ㄏㄨㄚˋ)？", optionsRuby: ["2 畫(ㄏㄨㄚˋ)", "3 畫(ㄏㄨㄚˋ)", "4 畫(ㄏㄨㄚˋ)", "5 畫(ㄏㄨㄚˋ)"], answerIndex: 1, explainRuby: "「女」：撇(ㄆㄧㄝˇ)點(ㄉㄧㄢˇ)、撇(ㄆㄧㄝˇ)、橫(ㄏㄥˊ)，共(ㄍㄨㄥˋ) 3 畫(ㄏㄨㄚˋ)！")
    ]

    // MARK: - Measure Words (易混淆量詞組合池)

    public struct MeasurePair: Sendable {
        public let nounRuby: String
        public let correctUnitRuby: String
        public let wrongUnitsRuby: [String]
    }

    public static let measurePairs: [MeasurePair] = [
        MeasurePair(nounRuby: "小(ㄒㄧㄠˇ)羊(ㄧㄤˊ)", correctUnitRuby: "隻(ㄓ)", wrongUnitsRuby: ["條(ㄊㄧㄠˊ)", "座(ㄗㄨㄛˋ)", "輛(ㄌㄧㄤˋ)"]),
        MeasurePair(nounRuby: "故(ㄍㄨˋ)事(˙ㄕ)書(ㄕㄨ)", correctUnitRuby: "本(ㄅㄣˇ)", wrongUnitsRuby: ["張(ㄓㄤ)", "顆(ㄎㄜ)", "枝(ㄓ)"]),
        MeasurePair(nounRuby: "大(ㄉㄚˋ)樹(ㄕㄨˋ)", correctUnitRuby: "棵(ㄎㄜ)", wrongUnitsRuby: ["顆(ㄎㄜ)", "朵(ㄉㄨㄛˇ)", "本(ㄅㄣˇ)"]),
        MeasurePair(nounRuby: "鉛(ㄑㄧㄢ)筆(ㄅㄧˇ)", correctUnitRuby: "枝(ㄓ)", wrongUnitsRuby: ["隻(ㄓ)", "張(ㄓㄤ)", "根(ㄍㄣ)"]),
        MeasurePair(nounRuby: "蘋(ㄆㄧㄥˊ)果(ㄍㄨㄛˇ)", correctUnitRuby: "顆(ㄎㄜ)", wrongUnitsRuby: ["棵(ㄎㄜ)", "朵(ㄉㄨㄛˇ)", "把(ㄅㄚˇ)"]),
        MeasurePair(nounRuby: "衣(ㄧ)服(ㄈㄨˊ)", correctUnitRuby: "件(ㄐㄧㄢˋ)", wrongUnitsRuby: ["雙(ㄕㄨㄤ)", "張(ㄓㄤ)", "條(ㄊㄧㄠˊ)"]),
        MeasurePair(nounRuby: "金(ㄐㄧㄣ)魚(ㄩˊ)", correctUnitRuby: "條(ㄊㄧㄠˊ)", wrongUnitsRuby: ["件(ㄐㄧㄢˋ)", "顆(ㄎㄜ)", "張(ㄓㄤ)"]),
        MeasurePair(nounRuby: "球(ㄑㄧㄡˊ)鞋(ㄒㄧㄝˊ)", correctUnitRuby: "雙(ㄕㄨㄤ)", wrongUnitsRuby: ["件(ㄐㄧㄢˋ)", "頂(ㄉㄧㄥˇ)", "把(ㄅㄚˇ)"]),
        MeasurePair(nounRuby: "白(ㄅㄞˊ)雲(ㄩㄣˊ)", correctUnitRuby: "朵(ㄉㄨㄛˇ)", wrongUnitsRuby: ["顆(ㄎㄜ)", "條(ㄊㄧㄠˊ)", "張(ㄓㄤ)"]),
        MeasurePair(nounRuby: "公(ㄍㄨㄥ)車(ㄔㄜ)", correctUnitRuby: "輛(ㄌㄧㄤˋ)", wrongUnitsRuby: ["艘(ㄙㄡ)", "架(ㄐㄧㄚˋ)", "座(ㄗㄨㄛˋ)"]),
        MeasurePair(nounRuby: "雨(ㄩˇ)傘(ㄙㄢˇ)", correctUnitRuby: "把(ㄅㄚˇ)", wrongUnitsRuby: ["頂(ㄉㄧㄥˇ)", "枝(ㄓ)", "件(ㄐㄧㄢˋ)"]),
        MeasurePair(nounRuby: "帽(ㄇㄠˋ)子(˙ㄗ)", correctUnitRuby: "頂(ㄉㄧㄥˇ)", wrongUnitsRuby: ["把(ㄅㄚˇ)", "件(ㄐㄧㄢˋ)", "雙(ㄕㄨㄤ)"]),
        MeasurePair(nounRuby: "橋(ㄑㄧㄠˊ)", correctUnitRuby: "座(ㄗㄨㄛˋ)", wrongUnitsRuby: ["輛(ㄌㄧㄤˋ)", "艘(ㄙㄡ)", "棵(ㄎㄜ)"]),
        MeasurePair(nounRuby: "彩(ㄘㄞˇ)虹(ㄏㄨㄥˊ)", correctUnitRuby: "道(ㄉㄠˋ)", wrongUnitsRuby: ["顆(ㄎㄜ)", "頂(ㄉㄧㄥˇ)", "朵(ㄉㄨㄛˇ)"])
    ]

    // MARK: - Reading Comprehension Stories (4 stories, 4 Qs each with inference!)

    public static let readingStories: [ReadingStory] = [
        ReadingStory(
            id: "story_park",
            titleRuby: "閱(ㄩㄝˋ)讀(ㄉㄨˊ)測(ㄘㄜˋ)驗(ㄧㄢˋ)：公(ㄍㄨㄥ)園(ㄩㄢˊ)玩(ㄨㄢˊ)耍(ㄕㄨㄚˇ)",
            passageRuby: "早(ㄗㄠˇ)上(ㄕㄤˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)公(ㄍㄨㄥ)公(ㄍㄨㄥ)出(ㄔㄨ)來(ㄌㄞˊ)了(˙ㄌㄜ)，小(ㄒㄧㄠˇ)羊(ㄧㄤˊ)和(ㄏㄢˋ)小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)一(ㄧ)起(ㄑㄧˇ)去(ㄑㄩˋ)公(ㄍㄨㄥ)園(ㄩㄢˊ)玩(ㄨㄢˊ)。他(ㄊㄚ)們(˙ㄇㄣ)先(ㄒㄧㄢ)排(ㄆㄞˊ)隊(ㄉㄨㄟˋ)溜(ㄌㄧㄡ)七(ㄑㄧ)彩(ㄘㄞˇ)滑(ㄏㄨㄚˊ)梯(ㄊㄧ)，再(ㄗㄞˋ)去(ㄑㄩˋ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)。輪(ㄌㄨㄣˊ)到(ㄉㄠˋ)小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)時(ㄕˊ)，他(ㄊㄚ)小(ㄒㄧㄠˇ)心(ㄒㄧㄣ)翼(ㄧˋ)翼(ㄧˋ)抓(ㄓㄨㄚ)緊(ㄐㄧㄣˇ)繩(ㄕㄥˊ)子(˙ㄗ)，盪(ㄉㄤˋ)得(˙ㄉㄜ)高(ㄍㄠ)高(ㄍㄠ)的(˙ㄉㄜ)，開(ㄎㄞ)心(ㄒㄧㄣ)得(˙ㄉㄜ)對(ㄉㄨㄟˋ)白(ㄅㄞˊ)雲(ㄩㄣˊ)大(ㄉㄚˋ)喊(ㄏㄢˇ)：「早(ㄗㄠˇ)安(ㄢ)！」",
            questions: [
                ExamQuestion(id: "sp1", subject: .chinese, promptRuby: "小(ㄒㄧㄠˇ)羊(ㄧㄤˊ)和(ㄏㄢˋ)誰(ㄕㄟˊ)一(ㄧ)起(ㄑㄧˇ)去(ㄑㄩˋ)公(ㄍㄨㄥ)園(ㄩㄢˊ)？", optionsRuby: ["小(ㄒㄧㄠˇ)貓(ㄇㄠ)", "小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)", "小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)", "小(ㄒㄧㄠˇ)鳥(ㄋㄧㄠˇ)"], answerIndex: 1, explainRuby: "故(ㄍㄨˋ)事(˙ㄕ)開(ㄎㄞ)頭(ㄊㄡˊ)說(ㄕㄨㄛ)「小(ㄒㄧㄠˇ)羊(ㄧㄤˊ)和(ㄏㄢˋ)小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)」一(ㄧ)起(ㄑㄧˇ)去(ㄑㄩˋ)公(ㄍㄨㄥ)園(ㄩㄢˊ)。"),
                ExamQuestion(id: "sp2", subject: .chinese, promptRuby: "他(ㄊㄚ)們(˙ㄇㄣ)在(ㄗㄞˋ)公(ㄍㄨㄥ)園(ㄩㄢˊ)的(˙ㄉㄜ)遊(ㄧㄡˊ)玩(ㄨㄢˊ)順(ㄕㄨㄣˋ)序(ㄒㄩˋ)是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", optionsRuby: ["先(ㄒㄧㄢ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)，再(ㄗㄞˋ)溜(ㄌㄧㄡ)滑(ㄏㄨㄚˊ)梯(ㄊㄧ)", "先(ㄒㄧㄢ)溜(ㄌㄧㄡ)滑(ㄏㄨㄚˊ)梯(ㄊㄧ)，再(ㄗㄞˋ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)", "先(ㄒㄧㄢ)玩(ㄨㄢˊ)沙(ㄕㄚ)坑(ㄎㄥ)，再(ㄗㄞˋ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)", "只(ㄓˇ)有(ㄧㄡˇ)溜(ㄌㄧㄡ)滑(ㄏㄨㄚˊ)梯(ㄊㄧ)"], answerIndex: 1, explainRuby: "文(ㄨㄣˊ)章(ㄓㄤ)寫(ㄒㄧㄝˇ)「先(ㄒㄧㄢ)排(ㄆㄞˊ)隊(ㄉㄨㄟˋ)溜(ㄌㄧㄡ)滑(ㄏㄨㄚˊ)梯(ㄊㄧ)，再(ㄗㄞˋ)去(ㄑㄩˋ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)」！"),
                ExamQuestion(id: "sp3", subject: .chinese, promptRuby: "從(ㄘㄨㄥˊ)故(ㄍㄨˋ)事(˙ㄕ)裡(ㄌㄧˇ)可(ㄎㄜˇ)以(ㄧˇ)看(ㄎㄢˋ)出(ㄔㄨ)小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)是(ㄕˋ)個(˙ㄍㄜ)什(ㄕㄣˊ)麼(˙ㄇㄜ)樣(ㄧㄤˋ)的(˙ㄉㄜ)孩(ㄏㄞˊ)子(˙ㄗ)？", optionsRuby: ["愛(ㄞˋ)搶(ㄑㄧㄤˇ)第(ㄉㄧˋ)一(ㄧ)", "注(ㄓㄨˋ)意(ㄧˋ)安(ㄢ)全(ㄑㄩㄢˊ)又(ㄧㄡˋ)會(ㄏㄨㄟˋ)排(ㄆㄞˊ)隊(ㄉㄨㄟˋ)", "不(ㄅㄨˋ)喜(ㄒㄧˇ)歡(ㄏㄨㄢ)出(ㄔㄨ)門(ㄇㄣˊ)", "很(ㄏㄣˇ)容(ㄖㄨㄥˊ)易(ㄧˋ)生(ㄕㄥ)氣(ㄑㄧˋ)"], answerIndex: 1, explainRuby: "他(ㄊㄚ)會(ㄏㄨㄟˋ)排(ㄆㄞˊ)隊(ㄉㄨㄟˋ)，而(ㄦˊ)且(ㄑㄧㄝˇ)盪(ㄉㄤˋ)秋(ㄑㄧㄡ)千(ㄑㄧㄢ)時(ㄕˊ)會(ㄏㄨㄟˋ)抓(ㄓㄨㄚ)緊(ㄐㄧㄣˇ)繩(ㄕㄥˊ)子(˙ㄗ)，很(ㄏㄣˇ)守(ㄕㄡˇ)規(ㄍㄨㄟ)矩(ㄐㄩˇ)！"),
                ExamQuestion(id: "sp4", subject: .chinese, promptRuby: "這(ㄓㄜˋ)個(˙ㄍㄜ)故(ㄍㄨˋ)事(˙ㄕ)發(ㄈㄚ)生(ㄕㄥ)在(ㄗㄞˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)時(ㄕˊ)間(ㄐㄧㄢ)和(ㄏㄢˋ)天(ㄊㄧㄢ)氣(ㄑㄧˋ)？", optionsRuby: ["早(ㄗㄠˇ)上(ㄕㄤˋ)晴(ㄑㄧㄥˊ)天(ㄊㄧㄢ)", "早(ㄗㄠˇ)上(ㄕㄤˋ)下(ㄒㄧㄚˋ)雨(ㄩˇ)", "晚(ㄨㄢˇ)上(ㄕㄤˋ)晴(ㄑㄧㄥˊ)天(ㄊㄧㄢ)", "下(ㄒㄧㄚˋ)午(ㄨˇ)刮(ㄍㄨㄚ)風(ㄈㄥ)"], answerIndex: 0, explainRuby: "太(ㄊㄞˋ)陽(ㄧㄤˊ)出(ㄔㄨ)來(ㄌㄞˊ)而(ㄦˊ)且(ㄑㄧㄝˇ)喊(ㄏㄢˇ)「早(ㄗㄠˇ)安(ㄢ)」，所(ㄙㄨㄛˇ)以(ㄧˇ)是(ㄕˋ)早(ㄗㄠˇ)上(ㄕㄤˋ)晴(ㄑㄧㄥˊ)天(ㄊㄧㄢ)！")
            ]
        ),
        ReadingStory(
            id: "story_rabbit",
            titleRuby: "閱(ㄩㄝˋ)讀(ㄉㄨˊ)測(ㄘㄜˋ)驗(ㄧㄢˋ)：種(ㄓㄨㄥˋ)紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)",
            passageRuby: "小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)在(ㄗㄞˋ)門(ㄇㄣˊ)口(ㄎㄡˇ)種(ㄓㄨㄥˋ)了(˙ㄌㄜ)三(ㄙㄢ)顆(ㄎㄜ)紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)。他(ㄊㄚ)每(ㄇㄟˇ)天(ㄊㄧㄢ)早(ㄗㄠˇ)上(ㄕㄤˋ)都(ㄉㄡ)用(ㄩㄥˋ)水(ㄕㄨㄟˇ)壺(ㄏㄨˊ)澆(ㄐㄧㄠ)水(ㄕㄨㄟˇ)，還(ㄏㄞˊ)請(ㄑㄧㄥˇ)太(ㄊㄞˋ)陽(ㄧㄤˊ)公(ㄍㄨㄥ)公(ㄍㄨㄥ)照(ㄓㄠˋ)一(ㄧ)照(ㄓㄠˋ)。過(ㄍㄨㄛˋ)了(˙ㄌㄜ)很(ㄏㄣˇ)久(ㄐㄧㄡˇ)，紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)又(ㄧㄡˋ)大(ㄉㄚˋ)又(ㄧㄡˋ)紅(ㄏㄨㄥˊ)，小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)沒(ㄇㄟˊ)有(ㄧㄡˇ)自(ㄗˋ)己(ㄐㄧˇ)偷(ㄊㄡ)吃(ㄔ)，而(ㄦˊ)是(ㄕˋ)請(ㄑㄧㄥˇ)小(ㄒㄧㄠˇ)熊(ㄒㄩㄥˊ)和(ㄏㄢˋ)小(ㄒㄧㄠˇ)松(ㄙㄨㄥ)鼠(ㄕㄨˇ)一(ㄧ)起(ㄑㄧˇ)來(ㄌㄞˊ)分(ㄈㄣ)享(ㄒㄧㄤˇ)。",
            questions: [
                ExamQuestion(id: "sr1", subject: .chinese, promptRuby: "紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)長(ㄓㄤˇ)大(ㄉㄚˋ)需(ㄒㄩ)要(ㄧㄠˋ)故(ㄍㄨˋ)事(˙ㄕ)裡(ㄌㄧˇ)哪(ㄋㄚˇ)兩(ㄌㄧㄤˇ)樣(ㄧㄤˋ)幫(ㄅㄤ)忙(ㄇㄤˊ)？", optionsRuby: ["水(ㄕㄨㄟˇ)和(ㄏㄢˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)", "雪(ㄒㄩㄝˇ)和(ㄏㄢˋ)風(ㄈㄥ)", "糖(ㄊㄤˊ)果(ㄍㄨㄛˇ)和(ㄏㄢˋ)冰(ㄅㄧㄥ)塊(ㄎㄨㄞˋ)", "月(ㄩㄝˋ)亮(ㄌㄧㄤˋ)和(ㄏㄢˋ)星(ㄒㄧㄥ)星(ㄒㄧㄥ)"], answerIndex: 0, explainRuby: "小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)每(ㄇㄟˇ)天(ㄊㄧㄢ)澆(ㄐㄧㄠ)水(ㄕㄨㄟˇ)，還(ㄏㄞˊ)請(ㄑㄧㄥˇ)太(ㄊㄞˋ)陽(ㄧㄤˊ)照(ㄓㄠˋ)一(ㄧ)照(ㄓㄠˋ)。"),
                ExamQuestion(id: "sr2", subject: .chinese, promptRuby: "最(ㄗㄨㄟˋ)後(ㄏㄡˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)隻(ㄓ)小(ㄒㄧㄠˇ)動(ㄉㄨㄥˋ)物(ㄨˋ)一(ㄧ)起(ㄑㄧˇ)吃(ㄔ)紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)？", optionsRuby: ["2 隻(ㄓ)", "3 隻(ㄓ)", "4 隻(ㄓ)", "1 隻(ㄓ)"], answerIndex: 1, explainRuby: "小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)＋小(ㄒㄧㄠˇ)熊(ㄒㄩㄥˊ)＋小(ㄒㄧㄠˇ)松(ㄙㄨㄥ)鼠(ㄕㄨˇ)＝ 3 隻(ㄓ)！"),
                ExamQuestion(id: "sr3", subject: .chinese, promptRuby: "這(ㄓㄜˋ)篇(ㄆㄧㄢ)故(ㄍㄨˋ)事(˙ㄕ)最(ㄗㄨㄟˋ)想(ㄒㄧㄤˇ)告(ㄍㄠˋ)訴(ㄙㄨˋ)我(ㄨㄛˇ)們(˙ㄇㄣ)什(ㄕㄣˊ)麼(˙ㄇㄜ)道(ㄉㄠˋ)理(ㄌㄧˇ)？", optionsRuby: ["早(ㄗㄠˇ)起(ㄑㄧˇ)很(ㄏㄣˇ)累(ㄌㄟˋ)", "用(ㄩㄥˋ)心(ㄒㄧㄣ)照(ㄓㄠˋ)顧(ㄍㄨˋ)並(ㄅㄧㄥˋ)懂(ㄉㄨㄥˇ)得(˙ㄉㄜ)分(ㄈㄣ)享(ㄒㄧㄤˇ)最(ㄗㄨㄟˋ)開(ㄎㄞ)心(ㄒㄧㄣ)", "紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)要(ㄧㄠˋ)藏(ㄘㄤˊ)起(ㄑㄧˇ)來(ㄌㄞˊ)", "種(ㄓㄨㄥˋ)菜(ㄘㄞˋ)不(ㄅㄨˋ)用(ㄩㄥˋ)澆(ㄐㄧㄠ)水(ㄕㄨㄟˇ)"], answerIndex: 1, explainRuby: "小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)每(ㄇㄟˇ)天(ㄊㄧㄢ)認(ㄖㄣˋ)真(ㄓㄣ)照(ㄓㄠˋ)顧(ㄍㄨˋ)，最(ㄗㄨㄟˋ)後(ㄏㄡˋ)還(ㄏㄞˊ)請(ㄑㄧㄥˇ)朋(ㄆㄥˊ)友(ㄧㄡˇ)分(ㄈㄣ)享(ㄒㄧㄤˇ)！"),
                ExamQuestion(id: "sr4", subject: .chinese, promptRuby: "故(ㄍㄨˋ)事(˙ㄕ)裡(ㄌㄧˇ)小(ㄒㄧㄠˇ)兔(ㄊㄨˋ)子(˙ㄗ)種(ㄓㄨㄥˋ)了(˙ㄌㄜ)幾(ㄐㄧˇ)顆(ㄎㄜ)紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)？", optionsRuby: ["2 顆(ㄎㄜ)", "3 顆(ㄎㄜ)", "4 顆(ㄎㄜ)", "5 顆(ㄎㄜ)"], answerIndex: 1, explainRuby: "第(ㄉㄧˋ)一(ㄧ)句(ㄐㄩˋ)說(ㄕㄨㄛ)種(ㄓㄨㄥˋ)了(˙ㄌㄜ)「三(ㄙㄢ)顆(ㄎㄜ)紅(ㄏㄨㄥˊ)蘿(ㄌㄨㄛˊ)蔔(˙ㄅㄛ)」！")
            ]
        ),
        ReadingStory(
            id: "story_rain",
            titleRuby: "閱(ㄩㄝˋ)讀(ㄉㄨˊ)測(ㄘㄜˋ)驗(ㄧㄢˋ)：下(ㄒㄧㄚˋ)雨(ㄩˇ)天(ㄊㄧㄢ)",
            passageRuby: "下(ㄒㄧㄚˋ)午(ㄨˇ)烏(ㄨ)雲(ㄩㄣˊ)遮(ㄓㄜ)住(ㄓㄨˋ)了(˙ㄌㄜ)太(ㄊㄞˋ)陽(ㄧㄤˊ)，滴(ㄉㄧ)答(ㄉㄚ)滴(ㄉㄧ)答(ㄉㄚ)下(ㄒㄧㄚˋ)起(ㄑㄧˇ)大(ㄉㄚˋ)雨(ㄩˇ)。小(ㄒㄧㄠˇ)美(ㄇㄟˇ)沒(ㄇㄟˊ)有(ㄧㄡˇ)慌(ㄏㄨㄤ)張(ㄓㄤ)，撐(ㄔㄥ)起(ㄑㄧˇ)書(ㄕㄨ)包(ㄅㄠ)裡(ㄌㄧˇ)的(˙ㄉㄜ)黃(ㄏㄨㄤˊ)色(ㄙㄜˋ)摺(ㄓㄜˊ)傘(ㄙㄢˇ)，穿(ㄔㄨㄢ)上(ㄕㄤˋ)雨(ㄩˇ)鞋(ㄒㄧㄝˊ)慢(ㄇㄢˋ)慢(ㄇㄢˋ)走(ㄗㄡˇ)。雨(ㄩˇ)停(ㄊㄧㄥˊ)了(˙ㄌㄜ)，太(ㄊㄞˋ)陽(ㄧㄤˊ)又(ㄧㄡˋ)露(ㄌㄨˋ)出(ㄔㄨ)臉(ㄌㄧㄢˇ)，天(ㄊㄧㄢ)邊(ㄅㄧㄢ)出(ㄔㄨ)現(ㄒㄧㄢˋ)了(˙ㄌㄜ)一(ㄧ)道(ㄉㄠˋ)七(ㄑㄧ)彩(ㄘㄞˇ)彩(ㄘㄞˇ)虹(ㄏㄨㄥˊ)！",
            questions: [
                ExamQuestion(id: "sw1", subject: .chinese, promptRuby: "為(ㄨㄟˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)下(ㄒㄧㄚˋ)雨(ㄩˇ)前(ㄑㄧㄢˊ)天(ㄊㄧㄢ)空(ㄎㄨㄥ)變(ㄅㄧㄢˋ)暗(ㄢˋ)了(˙ㄌㄜ)？", optionsRuby: ["因(ㄧㄣ)為(ㄨㄟˋ)烏(ㄨ)雲(ㄩㄣˊ)遮(ㄓㄜ)住(ㄓㄨˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)", "因(ㄧㄣ)為(ㄨㄟˋ)晚(ㄨㄢˇ)上(ㄕㄤˋ)到(ㄉㄠˋ)了(˙ㄌㄜ)", "因(ㄧㄣ)為(ㄨㄟˋ)停(ㄊㄧㄥˊ)電(ㄉㄧㄢˋ)了(˙ㄌㄜ)", "因(ㄧㄣ)為(ㄨㄟˋ)下(ㄒㄧㄚˋ)雪(ㄒㄩㄝˇ)了(˙ㄌㄜ)"], answerIndex: 0, explainRuby: "故(ㄍㄨˋ)事(˙ㄕ)說(ㄕㄨㄛ)「烏(ㄨ)雲(ㄩㄣˊ)遮(ㄓㄜ)住(ㄓㄨˋ)了(˙ㄌㄜ)太(ㄊㄞˋ)陽(ㄧㄤˊ)」！"),
                ExamQuestion(id: "sw2", subject: .chinese, promptRuby: "小(ㄒㄧㄠˇ)美(ㄇㄟˇ)下(ㄒㄧㄚˋ)雨(ㄩˇ)時(ㄕˊ)的(˙ㄉㄜ)表(ㄅㄧㄠˇ)現(ㄒㄧㄢˋ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)樣(ㄧㄤˋ)？", optionsRuby: ["大(ㄉㄚˋ)哭(ㄎㄨ)跑(ㄆㄠˇ)回(ㄏㄨㄟˊ)家(ㄐㄧㄚ)", "很(ㄏㄣˇ)鎮(ㄓㄣˋ)定(ㄉㄧㄥˋ)，撐(ㄔㄥ)傘(ㄙㄢˇ)慢(ㄇㄢˋ)慢(ㄇㄢˋ)走(ㄗㄡˇ)", "忘(ㄨㄤˋ)記(ㄐㄧˋ)帶(ㄉㄞˋ)傘(ㄙㄢˇ)", "淋(ㄌㄧㄣˊ)雨(ㄩˇ)玩(ㄨㄢˊ)水(ㄕㄨㄟˇ)"], answerIndex: 1, explainRuby: "她(ㄊㄚ)沒(ㄇㄟˊ)有(ㄧㄡˇ)慌(ㄏㄨㄤ)張(ㄓㄤ)，還(ㄏㄞˊ)慢(ㄇㄢˋ)慢(ㄇㄢˋ)走(ㄗㄡˇ)注(ㄓㄨˋ)意(ㄧˋ)安(ㄢ)全(ㄑㄩㄢˊ)！"),
                ExamQuestion(id: "sw3", subject: .chinese, promptRuby: "「滴(ㄉㄧ)答(ㄉㄚ)滴(ㄉㄧ)答(ㄉㄚ)」是(ㄕˋ)模(ㄇㄛˊ)仿(ㄈㄤˇ)什(ㄕㄣˊ)麼(˙ㄇㄜ)的(˙ㄉㄜ)聲(ㄕㄥ)音(ㄧㄣ)？", optionsRuby: ["風(ㄈㄥ)吹(ㄔㄨㄟ)的(˙ㄉㄜ)聲(ㄕㄥ)音(ㄧㄣ)", "雨(ㄩˇ)滴(ㄉㄧ)落(ㄌㄨㄛˋ)下(ㄒㄧㄚˋ)的(˙ㄉㄜ)聲(ㄕㄥ)音(ㄧㄣ)", "小(ㄒㄧㄠˇ)鳥(ㄋㄧㄠˇ)叫(ㄐㄧㄠˋ)聲(ㄕㄥ)", "時(ㄕˊ)鐘(ㄓㄨㄥ)打(ㄉㄚˇ)鈴(ㄌㄧㄥˊ)"], answerIndex: 1, explainRuby: "「滴(ㄉㄧ)答(ㄉㄚ)」是(ㄕˋ)雨(ㄩˇ)水(ㄕㄨㄟˇ)掉(ㄉㄧㄠˋ)下(ㄒㄧㄚˋ)來(ㄌㄞˊ)的(˙ㄉㄜ)擬(ㄋㄧˇ)聲(ㄕㄥ)詞(ㄘˊ)！"),
                ExamQuestion(id: "sw4", subject: .chinese, promptRuby: "彩(ㄘㄞˇ)虹(ㄏㄨㄥˊ)出(ㄔㄨ)現(ㄒㄧㄢˋ)在(ㄗㄞˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)時(ㄕˊ)候(˙ㄏㄡ)？", optionsRuby: ["正(ㄓㄥˋ)在(ㄗㄞˋ)下(ㄒㄧㄚˋ)大(ㄉㄚˋ)雨(ㄩˇ)時(ㄕˊ)", "雨(ㄩˇ)停(ㄊㄧㄥˊ)太(ㄊㄞˋ)陽(ㄧㄤˊ)出(ㄔㄨ)來(ㄌㄞˊ)後(ㄏㄡˋ)", "下(ㄒㄧㄚˋ)雨(ㄩˇ)以(ㄧˇ)前(ㄑㄧㄢˊ)", "晚(ㄨㄢˇ)上(ㄕㄤˋ)睡(ㄕㄨㄟˋ)覺(ㄐㄧㄠˋ)時(ㄕˊ)"], answerIndex: 1, explainRuby: "雨(ㄩˇ)停(ㄊㄧㄥˊ)而(ㄦˊ)且(ㄑㄧㄝˇ)太(ㄊㄞˋ)陽(ㄧㄤˊ)露(ㄌㄨˋ)出(ㄔㄨ)臉(ㄌㄧㄢˇ)，就(ㄐㄧㄡˋ)看(ㄎㄢˋ)見(ㄐㄧㄢˋ)彩(ㄘㄞˇ)虹(ㄏㄨㄥˊ)了(˙ㄌㄜ)！")
            ]
        ),
        ReadingStory(
            id: "story_ant",
            titleRuby: "閱(ㄩㄝˋ)讀(ㄉㄨˊ)測(ㄘㄜˋ)驗(ㄧㄢˋ)：小(ㄒㄧㄠˇ)螞(ㄇㄚˇ)蟻(ㄧˇ)搬(ㄅㄢ)米(ㄇㄧˇ)",
            passageRuby: "一(ㄧ)隻(ㄓ)小(ㄒㄧㄠˇ)螞(ㄇㄚˇ)蟻(ㄧˇ)在(ㄗㄞˋ)路(ㄌㄨˋ)邊(ㄅㄧㄢ)發(ㄈㄚ)現(ㄒㄧㄢˋ)一(ㄧ)塊(ㄎㄨㄞˋ)好(ㄏㄠˇ)大(ㄉㄚˋ)的(˙ㄉㄜ)餅(ㄅㄧㄥˇ)乾(ㄍㄢ)。牠(ㄊㄚ)先(ㄒㄧㄢ)用(ㄩㄥˋ)力(ㄌㄧˋ)推(ㄊㄨㄟ)，可(ㄎㄜˇ)是(ㄕˋ)餅(ㄅㄧㄥˇ)乾(ㄍㄢ)太(ㄊㄞˋ)重(ㄓㄨㄥˋ)了(˙ㄌㄜ)，一(ㄧ)動(ㄉㄨㄥˋ)也(ㄧㄝˇ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)。小(ㄒㄧㄠˇ)螞(ㄇㄚˇ)蟻(ㄧˇ)趕(ㄍㄢˇ)緊(ㄐㄧㄣˇ)跑(ㄆㄠˇ)回(ㄏㄨㄟˊ)家(ㄐㄧㄚ)，叫(ㄐㄧㄠˋ)來(ㄌㄞˊ)五(ㄨˇ)隻(ㄓ)同(ㄊㄨㄥˊ)伴(ㄅㄢˋ)。大(ㄉㄚˋ)家(ㄐㄧㄚ)一(ㄧ)起(ㄑㄧˇ)喊(ㄏㄢˇ)「嘿(ㄏㄟ)咻(ㄒㄧㄡ)！」終(ㄓㄨㄥ)於(ㄩˊ)把(ㄅㄚˇ)餅(ㄅㄧㄥˇ)乾(ㄍㄢ)搬(ㄅㄢ)回(ㄏㄨㄟˊ)洞(ㄉㄨㄥˋ)裡(ㄌㄧˇ)了(˙ㄌㄜ)。",
            questions: [
                ExamQuestion(id: "sa1", subject: .chinese, promptRuby: "一(ㄧ)開(ㄎㄞ)始(ㄕˇ)小(ㄒㄧㄠˇ)螞(ㄇㄚˇ)蟻(ㄧˇ)為(ㄨㄟˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)推(ㄊㄨㄟ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)餅(ㄅㄧㄥˇ)乾(ㄍㄢ)？", optionsRuby: ["餅(ㄅㄧㄥˇ)乾(ㄍㄢ)太(ㄊㄞˋ)重(ㄓㄨㄥˋ)了(˙ㄌㄜ)", "牠(ㄊㄚ)睡(ㄕㄨㄟˋ)著(ㄓㄠˊ)了(˙ㄌㄜ)", "天(ㄊㄧㄢ)黑(ㄏㄟ)看(ㄎㄢˋ)不(ㄅㄨˊ)見(ㄐㄧㄢˋ)", "下(ㄒㄧㄚˋ)大(ㄉㄚˋ)雨(ㄩˇ)"], answerIndex: 0, explainRuby: "餅(ㄅㄧㄥˇ)乾(ㄍㄢ)又(ㄧㄡˋ)大(ㄉㄚˋ)又(ㄧㄡˋ)重(ㄓㄨㄥˋ)，一(ㄧ)隻(ㄓ)螞(ㄇㄚˇ)蟻(ㄧˇ)推(ㄊㄨㄟ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)！"),
                ExamQuestion(id: "sa2", subject: .chinese, promptRuby: "最(ㄗㄨㄟˋ)後(ㄏㄡˋ)一(ㄧ)共(ㄍㄨㄥˋ)有(ㄧㄡˇ)幾(ㄐㄧˇ)隻(ㄓ)螞(ㄇㄚˇ)蟻(ㄧˇ)一(ㄧ)起(ㄑㄧˇ)搬(ㄅㄢ)餅(ㄅㄧㄥˇ)乾(ㄍㄢ)？", optionsRuby: ["4 隻(ㄓ)", "5 隻(ㄓ)", "6 隻(ㄓ)", "7 隻(ㄓ)"], answerIndex: 2, explainRuby: "原(ㄩㄢˊ)本(ㄅㄣˇ) 1 隻(ㄓ)＋叫(ㄐㄧㄠˋ)來(ㄌㄞˊ) 5 隻(ㄓ)＝ 6 隻(ㄓ)！（別(ㄅㄧㄝˊ)忘(ㄨㄤˋ)記(ㄐㄧˋ)原(ㄩㄢˊ)本(ㄅㄣˇ)那(ㄋㄚˋ)一(ㄧ)隻(ㄓ)喔(˙ㄛ)！）"),
                ExamQuestion(id: "sa3", subject: .chinese, promptRuby: "這(ㄓㄜˋ)個(˙ㄍㄜ)故(ㄍㄨˋ)事(˙ㄕ)教(ㄐㄧㄠ)我(ㄨㄛˇ)們(˙ㄇㄣ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", optionsRuby: ["遇(ㄩˋ)到(ㄉㄠˋ)困(ㄎㄨㄣˋ)難(ㄋㄢˊ)就(ㄐㄧㄡˋ)放(ㄈㄤˋ)棄(ㄑㄧˋ)", "團(ㄊㄨㄢˊ)結(ㄐㄧㄝˊ)合(ㄏㄜˊ)作(ㄗㄨㄛˋ)力(ㄌㄧˋ)量(ㄌㄧㄤˋ)大(ㄉㄚˋ)", "餅(ㄅㄧㄥˇ)乾(ㄍㄢ)要(ㄧㄠˋ)丟(ㄉㄧㄡ)路(ㄌㄨˋ)邊(ㄅㄧㄢ)", "一(ㄧ)個(˙ㄍㄜ)人(ㄖㄣˊ)比(ㄅㄧˇ)較(ㄐㄧㄠˋ)快(ㄎㄨㄞˋ)"], answerIndex: 1, explainRuby: "大(ㄉㄚˋ)家(ㄐㄧㄚ)一(ㄧ)起(ㄑㄧˇ)合(ㄏㄜˊ)作(ㄗㄨㄛˋ)，就(ㄐㄧㄡˋ)能(ㄋㄥˊ)完(ㄨㄢˊ)成(ㄔㄥˊ)困(ㄎㄨㄣˋ)難(ㄋㄢˊ)的(˙ㄉㄜ)事(ㄕˋ)情(˙ㄑㄧㄥ)！"),
                ExamQuestion(id: "sa4", subject: .chinese, promptRuby: "「一(ㄧ)動(ㄉㄨㄥˋ)也(ㄧㄝˇ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)」的(˙ㄉㄜ)意(ㄧˋ)思(˙ㄙ)是(ㄕˋ)？", optionsRuby: ["跑(ㄆㄠˇ)得(˙ㄉㄜ)很(ㄏㄣˇ)快(ㄎㄨㄞˋ)", "完(ㄨㄢˊ)全(ㄑㄩㄢˊ)推(ㄊㄨㄟ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)", "一(ㄧ)直(ㄓˊ)跳(ㄊㄧㄠˋ)來(ㄌㄞˊ)跳(ㄊㄧㄠˋ)去(ㄑㄩˋ)", "變(ㄅㄧㄢˋ)成(ㄔㄥˊ)碎(ㄙㄨㄟˋ)片(ㄆㄧㄢˋ)"], answerIndex: 1, explainRuby: "「一(ㄧ)動(ㄉㄨㄥˋ)也(ㄧㄝˇ)不(ㄅㄨˋ)動(ㄉㄨㄥˋ)」表(ㄅㄧㄠˇ)示(ㄕˋ)完(ㄨㄢˊ)全(ㄑㄩㄢˊ)沒(ㄇㄟˊ)有(ㄧㄡˇ)移(ㄧˊ)動(ㄉㄨㄥˋ)！")
            ]
        )
    ]

    // MARK: - Life (生活・高鑑別度 16 題池)

    public static let lifeQuestions: [ExamQuestion] = [
        ExamQuestion(id: "l1", subject: .life, promptRuby: "早(ㄗㄠˇ)上(ㄕㄤˋ)面(ㄇㄧㄢˋ)對(ㄉㄨㄟˋ)東(ㄉㄨㄥ)邊(ㄅㄧㄢ)太(ㄊㄞˋ)陽(ㄧㄤˊ)站(ㄓㄢˋ)著(˙ㄓㄜ)，你(ㄋㄧˇ)的(˙ㄉㄜ)影(ㄧㄥˇ)子(˙ㄗ)會(ㄏㄨㄟˋ)落(ㄌㄨㄛˋ)在(ㄗㄞˋ)哪(ㄋㄚˇ)邊(ㄅㄧㄢ)？", optionsRuby: ["前(ㄑㄧㄢˊ)面(ㄇㄧㄢˋ)（東(ㄉㄨㄥ)邊(ㄅㄧㄢ)）", "後(ㄏㄡˋ)面(ㄇㄧㄢˋ)（西(ㄒㄧ)邊(ㄅㄧㄢ)）", "左(ㄗㄨㄛˇ)邊(ㄅㄧㄢ)（北(ㄅㄟˇ)邊(ㄅㄧㄢ)）", "右(ㄧㄡˋ)邊(ㄅㄧㄢ)（南(ㄋㄢˊ)邊(ㄅㄧㄢ)）"], answerIndex: 1, explainRuby: "影(ㄧㄥˇ)子(˙ㄗ)會(ㄏㄨㄟˋ)落(ㄌㄨㄛˋ)在(ㄗㄞˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)的(˙ㄉㄜ)反(ㄈㄢˇ)方(ㄈㄤ)向(ㄒㄧㄤˋ)，早(ㄗㄠˇ)上(ㄕㄤˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)在(ㄗㄞˋ)東(ㄉㄨㄥ)邊(ㄅㄧㄢ)，影(ㄧㄥˇ)子(˙ㄗ)在(ㄗㄞˋ)西(ㄒㄧ)邊(ㄅㄧㄢ)！"),
        ExamQuestion(id: "l2", subject: .life, promptRuby: "下(ㄒㄧㄚˋ)午(ㄨˇ)快(ㄎㄨㄞˋ)下(ㄒㄧㄚˋ)課(ㄎㄜˋ)時(ㄕˊ)和(ㄏㄢˋ)中(ㄓㄨㄥ)午(ㄨˇ)比(ㄅㄧˇ)較(ㄐㄧㄠˋ)，操(ㄘㄠ)場(ㄔㄤˇ)上(ㄕㄤˋ)旗(ㄑㄧˊ)桿(ㄍㄢ)的(˙ㄉㄜ)影(ㄧㄥˇ)子(˙ㄗ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)變(ㄅㄧㄢˋ)化(ㄏㄨㄚˋ)？", optionsRuby: ["變(ㄅㄧㄢˋ)得(˙ㄉㄜ)比(ㄅㄧˇ)中(ㄓㄨㄥ)午(ㄨˇ)更(ㄍㄥˋ)長(ㄔㄤˊ)", "變(ㄅㄧㄢˋ)得(˙ㄉㄜ)比(ㄅㄧˇ)中(ㄓㄨㄥ)午(ㄨˇ)更(ㄍㄥˋ)短(ㄉㄨㄢˇ)", "完(ㄨㄢˊ)全(ㄑㄩㄢˊ)消(ㄒㄧㄠ)失(ㄕ)不(ㄅㄨˊ)見(ㄐㄧㄢˋ)", "長(ㄔㄤˊ)度(ㄉㄨˋ)一(ㄧ)模(ㄇㄛˊ)一(ㄧ)樣(ㄧㄤˋ)"], answerIndex: 0, explainRuby: "太(ㄊㄞˋ)陽(ㄧㄤˊ)越(ㄩㄝˋ)斜(ㄒㄧㄝˊ)（早(ㄗㄠˇ)上(ㄕㄤˋ)、傍(ㄅㄤˋ)晚(ㄨㄢˇ)），影(ㄧㄥˇ)子(˙ㄗ)就(ㄐㄧㄡˋ)越(ㄩㄝˋ)長(ㄔㄤˊ)；中(ㄓㄨㄥ)午(ㄨˇ)影(ㄧㄥˇ)子(˙ㄗ)最(ㄗㄨㄟˋ)短(ㄉㄨㄢˇ)！"),
        ExamQuestion(id: "l3", subject: .life, promptRuby: "下(ㄒㄧㄚˋ)面(ㄇㄧㄢˋ)哪(ㄋㄚˇ)一(ㄧ)樣(ㄧㄤˋ)「金(ㄐㄧㄣ)屬(ㄕㄨˇ)」東(ㄉㄨㄥ)西(˙ㄒㄧ)會(ㄏㄨㄟˋ)被(ㄅㄟˋ)磁(ㄘˊ)鐵(ㄊㄧㄝˇ)吸(ㄒㄧ)住(ㄓㄨˋ)？", optionsRuby: ["鋁(ㄌㄩˇ)製(ㄓˋ)易(ㄧˋ)開(ㄎㄞ)罐(ㄍㄨㄢˋ)", "鐵(ㄊㄧㄝˇ)製(ㄓˋ)迴(ㄏㄨㄟˊ)紋(ㄨㄣˊ)針(ㄓㄣ)", "銅(ㄊㄨㄥˊ)製(ㄓˋ)電(ㄉㄧㄢˋ)線(ㄒㄧㄢˋ)", "銀(ㄧㄣˊ)色(ㄙㄜˋ)錫(ㄒㄧˊ)箔(ㄅㄛˊ)紙(ㄓˇ)"], answerIndex: 1, explainRuby: "磁(ㄘˊ)鐵(ㄊㄧㄝˇ)不(ㄅㄨˋ)是(ㄕˋ)所(ㄙㄨㄛˇ)有(ㄧㄡˇ)金(ㄐㄧㄣ)屬(ㄕㄨˇ)都(ㄉㄡ)會(ㄏㄨㄟˋ)吸(ㄒㄧ)，只(ㄓˇ)吸(ㄒㄧ)鐵(ㄊㄧㄝˇ)等(ㄉㄥˇ)特(ㄊㄜˋ)定(ㄉㄧㄥˋ)金(ㄐㄧㄣ)屬(ㄕㄨˇ)（迴(ㄏㄨㄟˊ)紋(ㄨㄣˊ)針(ㄓㄣ)）！"),
        ExamQuestion(id: "l4", subject: .life, promptRuby: "綠(ㄌㄩˋ)豆(ㄉㄡˋ)種(ㄓㄨㄥˇ)子(˙ㄗ)「發(ㄈㄚ)芽(ㄧㄚˊ)」前(ㄑㄧㄢˊ)，哪(ㄋㄚˇ)一(ㄧ)組(ㄗㄨˇ)條(ㄊㄧㄠˊ)件(ㄐㄧㄢˋ)是(ㄕˋ)必(ㄅㄧˋ)要(ㄧㄠˋ)的(˙ㄉㄜ)？", optionsRuby: ["水(ㄕㄨㄟˇ)分(ㄈㄣ)和(ㄏㄢˋ)空(ㄎㄨㄥ)氣(ㄑㄧˋ)", "肥(ㄈㄟˊ)料(ㄌㄧㄠˋ)和(ㄏㄢˋ)土(ㄊㄨˇ)壤(ㄖㄤˇ)", "強(ㄑㄧㄤˊ)烈(ㄌㄧㄝˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)和(ㄏㄢˋ)風(ㄈㄥ)", "冰(ㄅㄧㄥ)水(ㄕㄨㄟˇ)和(ㄏㄢˋ)砂(ㄕㄚ)子(˙ㄗ)"], answerIndex: 0, explainRuby: "綠(ㄌㄩˋ)豆(ㄉㄡˋ)發(ㄈㄚ)芽(ㄧㄚˊ)只(ㄓˇ)要(ㄧㄠˋ)水(ㄕㄨㄟˇ)、空(ㄎㄨㄥ)氣(ㄑㄧˋ)和(ㄏㄢˋ)適(ㄕˋ)當(ㄉㄤ)溫(ㄨㄣ)度(ㄉㄨˋ)，不(ㄅㄨˋ)一(ㄧ)定(ㄉㄧㄥˋ)需(ㄒㄩ)要(ㄧㄠˋ)土(ㄊㄨˇ)和(ㄏㄢˋ)肥(ㄈㄟˊ)料(ㄌㄧㄠˋ)喔(˙ㄛ)！"),
        ExamQuestion(id: "l5", subject: .life, promptRuby: "把(ㄅㄚˇ)手(ㄕㄡˇ)輕(ㄑㄧㄥ)輕(ㄑㄧㄥ)放(ㄈㄤˋ)在(ㄗㄞˋ)正(ㄓㄥˋ)在(ㄗㄞˋ)「響(ㄒㄧㄤˇ)」的(˙ㄉㄜ)鼓(ㄍㄨˇ)面(ㄇㄧㄢˋ)上(ㄕㄤˋ)，會(ㄏㄨㄟˋ)感(ㄍㄢˇ)覺(ㄐㄩㄝˊ)到(ㄉㄠˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", optionsRuby: ["鼓(ㄍㄨˇ)面(ㄇㄧㄢˋ)在(ㄗㄞˋ)震(ㄓㄣˋ)動(ㄉㄨㄥˋ)", "鼓(ㄍㄨˇ)面(ㄇㄧㄢˋ)完(ㄨㄢˊ)全(ㄑㄩㄢˊ)靜(ㄐㄧㄥˋ)止(ㄓˇ)", "鼓(ㄍㄨˇ)面(ㄇㄧㄢˋ)變(ㄅㄧㄢˋ)得(˙ㄉㄜ)很(ㄏㄣˇ)冰(ㄅㄧㄥ)", "鼓(ㄍㄨˇ)面(ㄇㄧㄢˋ)吹(ㄔㄨㄟ)出(ㄔㄨ)強(ㄑㄧㄤˊ)風(ㄈㄥ)"], answerIndex: 0, explainRuby: "聲(ㄕㄥ)音(ㄧㄣ)是(ㄕˋ)由(ㄧㄡˊ)物(ㄨˋ)體(ㄊㄧˇ)「震(ㄓㄣˋ)動(ㄉㄨㄥˋ)」產(ㄔㄢˇ)生(ㄕㄥ)的(˙ㄉㄜ)！"),
        ExamQuestion(id: "l6", subject: .life, promptRuby: "過(ㄍㄨㄛˋ)馬(ㄇㄚˇ)路(ㄌㄨˋ)時(ㄕˊ)看(ㄎㄢˋ)到(ㄉㄠˋ)「小(ㄒㄧㄠˇ)綠(ㄌㄩˋ)人(ㄖㄣˊ)」開(ㄎㄞ)始(ㄕˇ)閃(ㄕㄢˇ)爍(ㄕㄨㄛˋ)，代(ㄉㄞˋ)表(ㄅㄧㄠˇ)什(ㄕㄣˊ)麼(˙ㄇㄜ)意(ㄧˋ)思(˙ㄙ)？", optionsRuby: ["還(ㄏㄞˊ)沒(ㄇㄟˊ)過(ㄍㄨㄛˋ)的(˙ㄉㄜ)要(ㄧㄠˋ)停(ㄊㄧㄥˊ)在(ㄗㄞˋ)路(ㄌㄨˋ)邊(ㄅㄧㄢ)等(ㄉㄥˇ)下(ㄒㄧㄚˋ)一(ㄧ)次(ㄘˋ)", "一(ㄧ)定(ㄉㄧㄥˋ)要(ㄧㄠˋ)快(ㄎㄨㄞˋ)速(ㄙㄨˋ)衝(ㄔㄨㄥ)出(ㄔㄨ)去(ㄑㄩˋ)過(ㄍㄨㄛˋ)馬(ㄇㄚˇ)路(ㄌㄨˋ)", "站(ㄓㄢˋ)在(ㄗㄞˋ)斑(ㄅㄢ)馬(ㄇㄚˇ)線(ㄒㄧㄢˋ)中(ㄓㄨㄥ)間(ㄐㄧㄢ)休(ㄒㄧㄡ)息(ㄒㄧˊ)", "可(ㄎㄜˇ)以(ㄧˇ)慢(ㄇㄢˋ)慢(ㄇㄢˋ)散(ㄙㄢˋ)步(ㄅㄨˋ)走(ㄗㄡˇ)過(ㄍㄨㄛˋ)去(ㄑㄩˋ)"], answerIndex: 0, explainRuby: "綠(ㄌㄩˋ)人(ㄖㄣˊ)閃(ㄕㄢˇ)爍(ㄕㄨㄛˋ)表(ㄅㄧㄠˇ)示(ㄕˋ)秒(ㄇㄧㄠˇ)數(ㄕㄨˋ)快(ㄎㄨㄞˋ)結(ㄐㄧㄝˊ)束(ㄕㄨˋ)，還(ㄏㄞˊ)沒(ㄇㄟˊ)跨(ㄎㄨㄚˋ)出(ㄔㄨ)去(ㄑㄩˋ)就(ㄐㄧㄡˋ)要(ㄧㄠˋ)等(ㄉㄥˇ)下(ㄒㄧㄚˋ)一(ㄧ)輪(ㄌㄨㄣˊ)喔(˙ㄛ)！"),
        ExamQuestion(id: "l7", subject: .life, promptRuby: "下(ㄒㄧㄚˋ)面(ㄇㄧㄢˋ)哪(ㄋㄚˇ)一(ㄧ)樣(ㄧㄤˋ)屬(ㄕㄨˇ)於(ㄩˊ)「有(ㄧㄡˇ)害(ㄏㄞˋ)／需(ㄒㄩ)特(ㄊㄜˋ)殊(ㄕㄨ)回(ㄏㄨㄟˊ)收(ㄕㄡ)」，不(ㄅㄨˋ)能(ㄋㄥˊ)丟(ㄉㄧㄡ)進(ㄐㄧㄣˋ)一(ㄧ)般(ㄅㄢ)垃(ㄌㄜˋ)圾(ㄙㄜˋ)桶(ㄊㄨㄥˇ)？", optionsRuby: ["廢(ㄈㄟˋ)電(ㄉㄧㄢˋ)池(ㄔˊ)", "衛(ㄨㄟˋ)生(ㄕㄥ)紙(ㄓˇ)", "落(ㄌㄨㄛˋ)葉(ㄧㄝˋ)", "用(ㄩㄥˋ)過(ㄍㄨㄛˋ)的(˙ㄉㄜ)口(ㄎㄡˇ)罩(ㄓㄠˋ)"], answerIndex: 0, explainRuby: "廢(ㄈㄟˋ)電(ㄉㄧㄢˋ)池(ㄔˊ)含(ㄏㄢˊ)重(ㄓㄨㄥˋ)金(ㄐㄧㄣ)屬(ㄕㄨˇ)，要(ㄧㄠˋ)交(ㄐㄧㄠ)給(ㄍㄟˇ)回(ㄏㄨㄟˊ)收(ㄕㄡ)處(ㄔㄨˋ)（如(ㄖㄨˊ)超(ㄔㄠ)商(ㄕㄤ)或(ㄏㄨㄛˋ)資(ㄗ)源(ㄩㄢˊ)回(ㄏㄨㄟˊ)收(ㄕㄡ)車(ㄔㄜ)）！"),
        ExamQuestion(id: "l8", subject: .life, promptRuby: "使(ㄕˇ)用(ㄩㄥˋ)剪(ㄐㄧㄢˇ)刀(ㄉㄠ)遞(ㄉㄧˋ)給(ㄍㄟˇ)同(ㄊㄨㄥˊ)學(ㄒㄩㄝˊ)時(ㄕˊ)，正(ㄓㄥˋ)確(ㄑㄩㄝˋ)的(˙ㄉㄜ)拿(ㄋㄚˊ)法(ㄈㄚˇ)是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", optionsRuby: ["握(ㄨㄛˋ)住(ㄓㄨˋ)合(ㄏㄜˊ)起(ㄑㄧˇ)的(˙ㄉㄜ)刀(ㄉㄠ)刃(ㄖㄣˋ)，把(ㄅㄚˇ)握(ㄨㄛˋ)柄(ㄅㄧㄥˇ)遞(ㄉㄧˋ)給(ㄍㄟˇ)對(ㄉㄨㄟˋ)方(ㄈㄤ)", "握(ㄨㄛˋ)住(ㄓㄨˋ)握(ㄨㄛˋ)柄(ㄅㄧㄥˇ)，刀(ㄉㄠ)尖(ㄐㄧㄢ)朝(ㄔㄠˊ)向(ㄒㄧㄤˋ)對(ㄉㄨㄟˋ)方(ㄈㄤ)", "張(ㄓㄤ)開(ㄎㄞ)剪(ㄐㄧㄢˇ)刀(ㄉㄠ)輕(ㄑㄧㄥ)輕(ㄑㄧㄥ)拋(ㄆㄠ)過(ㄍㄨㄛˋ)去(ㄑㄩˋ)", "邊(ㄅㄧㄢ)跑(ㄆㄠˇ)邊(ㄅㄧㄢ)遞(ㄉㄧˋ)給(ㄍㄟˇ)對(ㄉㄨㄟˋ)方(ㄈㄤ)"], answerIndex: 0, explainRuby: "把(ㄅㄚˇ)刀(ㄉㄠ)刃(ㄖㄣˋ)合(ㄏㄜˊ)起(ㄑㄧˇ)握(ㄨㄛˋ)在(ㄗㄞˋ)自(ㄗˋ)己(ㄐㄧˇ)手(ㄕㄡˇ)裡(ㄌㄧˇ)，將(ㄐㄧㄤ)安(ㄢ)全(ㄑㄩㄢˊ)的(˙ㄉㄜ)握(ㄨㄛˋ)柄(ㄅㄧㄥˇ)朝(ㄔㄠˊ)向(ㄒㄧㄤˋ)同(ㄊㄨㄥˊ)學(ㄒㄩㄝˊ)才(ㄘㄞˊ)安(ㄢ)全(ㄑㄩㄢˊ)！"),
        ExamQuestion(id: "l9", subject: .life, promptRuby: "想(ㄒㄧㄤˇ)知(ㄓ)道(ㄉㄠˋ)這(ㄓㄜˋ)杯(ㄅㄟ)飲(ㄧㄣˇ)料(ㄌㄧㄠˋ)是(ㄕˋ)「甜(ㄊㄧㄢˊ)的(˙ㄉㄜ)」還(ㄏㄞˊ)是(ㄕˋ)「酸(ㄙㄨㄢ)的(˙ㄉㄜ)」，要(ㄧㄠˋ)用(ㄩㄥˋ)哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)感(ㄍㄢˇ)官(ㄍㄨㄢ)？", optionsRuby: ["舌(ㄕㄜˊ)頭(ㄊㄡˊ)（味(ㄨㄟˋ)覺(ㄐㄩㄝˊ)）", "耳(ㄦˇ)朵(˙ㄉㄨㄛ)（聽(ㄊㄧㄥ)覺(ㄐㄩㄝˊ)）", "眼(ㄧㄢˇ)睛(ㄐㄧㄥ)（視(ㄕˋ)覺(ㄐㄩㄝˊ)）", "手(ㄕㄡˇ)指(ㄓˇ)（觸(ㄔㄨˋ)覺(ㄐㄩㄝˊ)）"], answerIndex: 0, explainRuby: "酸(ㄙㄨㄢ)、甜(ㄊㄧㄢˊ)、苦(ㄎㄨˇ)、鹹(ㄒㄧㄢˊ)要(ㄧㄠˋ)靠(ㄎㄠˋ)「舌(ㄕㄜˊ)頭(ㄊㄡˊ)的(˙ㄉㄜ)味(ㄨㄟˋ)覺(ㄐㄩㄝˊ)」來(ㄌㄞˊ)分(ㄈㄣ)辨(ㄅㄧㄢˋ)！"),
        ExamQuestion(id: "l10", subject: .life, promptRuby: "在(ㄗㄞˋ)教(ㄐㄧㄠˋ)室(ㄕˋ)看(ㄎㄢˋ)書(ㄕㄨ)寫(ㄒㄧㄝˇ)字(ㄗˋ)時(ㄕˊ)，哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)做(ㄗㄨㄛˋ)法(ㄈㄚˇ)對(ㄉㄨㄟˋ)眼(ㄧㄢˇ)睛(ㄐㄧㄥ)最(ㄗㄨㄟˋ)好(ㄏㄠˇ)？", optionsRuby: ["眼(ㄧㄢˇ)睛(ㄐㄧㄥ)離(ㄌㄧˊ)書(ㄕㄨ)本(ㄅㄣˇ)約(ㄩㄝ) 35 公(ㄍㄨㄥ)分(ㄈㄣ)，光(ㄍㄨㄤ)線(ㄒㄧㄢˋ)充(ㄔㄨㄥ)足(ㄗㄨˊ)", "離(ㄌㄧˊ)書(ㄕㄨ)本(ㄅㄣˇ)越(ㄩㄝˋ)近(ㄐㄧㄣˋ)越(ㄩㄝˋ)好(ㄏㄠˇ)，字(ㄗˋ)才(ㄘㄞˊ)清(ㄑㄧㄥ)楚(ㄔㄨˇ)", "只(ㄓˇ)開(ㄎㄞ)小(ㄒㄧㄠˇ)夜(ㄧㄝˋ)燈(ㄉㄥ)寫(ㄒㄧㄝˇ)作(ㄗㄨㄛˋ)業(ㄧㄝˋ)", "用(ㄩㄥˋ)眼(ㄧㄢˇ) 1 小(ㄒㄧㄠˇ)時(ㄕˊ)不(ㄅㄨˋ)休(ㄒㄧㄡ)息(ㄒㄧˊ)"], answerIndex: 0, explainRuby: "保(ㄅㄠˇ)持(ㄔˊ) 35 公(ㄍㄨㄥ)分(ㄈㄣ)距(ㄐㄩˋ)、充(ㄔㄨㄥ)足(ㄗㄨˊ)光(ㄍㄨㄤ)線(ㄒㄧㄢˋ)、每(ㄇㄟˇ) 30 分(ㄈㄣ)鐘(ㄓㄨㄥ)休(ㄒㄧㄡ)息(ㄒㄧˊ)看(ㄎㄢˋ)遠(ㄩㄢˇ)方(ㄈㄤ)！"),
        ExamQuestion(id: "l11", subject: .life, promptRuby: "冬(ㄉㄨㄥ)天(ㄊㄧㄢ)去(ㄑㄩˋ)戶(ㄏㄨˋ)外(ㄨㄞˋ)時(ㄕˊ)，「洋(ㄧㄤˊ)蔥(ㄘㄨㄥ)式(ㄕˋ)穿(ㄔㄨㄢ)法(ㄈㄚˇ)」有(ㄧㄡˇ)什(ㄕㄣˊ)麼(˙ㄇㄜ)優(ㄧㄡ)點(ㄉㄧㄢˇ)？", optionsRuby: ["方(ㄈㄤ)便(ㄅㄧㄢˋ)隨(ㄙㄨㄟˊ)溫(ㄨㄣ)度(ㄉㄨˋ)增(ㄗㄥ)減(ㄐㄧㄢˇ)衣(ㄧ)服(ㄈㄨˊ)", "一(ㄧ)定(ㄉㄧㄥˋ)要(ㄧㄠˋ)穿(ㄔㄨㄢ)十(ㄕˊ)件(ㄐㄧㄢˋ)才(ㄘㄞˊ)行(ㄒㄧㄥˊ)", "只(ㄓˇ)穿(ㄔㄨㄢ)一(ㄧ)件(ㄐㄧㄢˋ)超(ㄔㄠ)厚(ㄏㄡˋ)外(ㄨㄞˋ)套(ㄊㄠˋ)", "夏(ㄒㄧㄚˋ)天(ㄊㄧㄢ)也(ㄧㄝˇ)要(ㄧㄠˋ)這(ㄓㄜˋ)樣(ㄧㄤˋ)穿(ㄔㄨㄢ)"], answerIndex: 0, explainRuby: "內(ㄋㄟˋ)層(ㄘㄥˊ)透(ㄊㄡˋ)氣(ㄑㄧˋ)、中(ㄓㄨㄥ)層(ㄘㄥˊ)保(ㄅㄠˇ)暖(ㄋㄨㄢˇ)、外(ㄨㄞˋ)層(ㄘㄥˊ)防(ㄈㄤˊ)風(ㄈㄥ)，進(ㄐㄧㄣˋ)出(ㄔㄨ)室(ㄕˋ)內(ㄋㄟˋ)外(ㄨㄞˋ)好(ㄏㄠˇ)穿(ㄔㄨㄢ)脫(ㄊㄨㄛ)！"),
        ExamQuestion(id: "l12", subject: .life, promptRuby: "拿(ㄋㄚˊ)一(ㄧ)個(˙ㄍㄜ)沒(ㄇㄟˊ)有(ㄧㄡˇ)標(ㄅㄧㄠ)示(ㄕˋ)的(˙ㄉㄜ)寶(ㄅㄠˇ)特(ㄊㄜˋ)瓶(ㄆㄧㄥˊ)準(ㄓㄨㄣˇ)備(ㄅㄟˋ)丟(ㄉㄧㄡ)回(ㄏㄨㄟˊ)收(ㄕㄡ)，最(ㄗㄨㄟˋ)後(ㄏㄡˋ)一(ㄧ)步(ㄅㄨˋ)最(ㄗㄨㄟˋ)好(ㄏㄠˇ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)做(ㄗㄨㄛˋ)？", optionsRuby: ["倒(ㄉㄠˋ)乾(ㄍㄢ)淨(ㄐㄧㄥˋ)、稍(ㄕㄠ)微(ㄨㄟˊ)沖(ㄔㄨㄥ)洗(ㄒㄧˇ)並(ㄅㄧㄥˋ)壓(ㄧㄚ)扁(ㄅㄧㄢˇ)", "留(ㄌㄧㄡˊ)一(ㄧ)半(ㄅㄢˋ)飲(ㄧㄣˇ)料(ㄌㄧㄠˋ)在(ㄗㄞˋ)裡(ㄌㄧˇ)面(ㄇㄧㄢˋ)", "和(ㄏㄢˋ)廚(ㄔㄨˊ)餘(ㄩˊ)綁(ㄅㄤˇ)在(ㄗㄞˋ)一(ㄧ)起(ㄑㄧˇ)", "丟(ㄉㄧㄡ)進(ㄐㄧㄣˋ)一(ㄧ)般(ㄅㄢ)垃(ㄌㄜˋ)圾(ㄙㄜˋ)"], answerIndex: 0, explainRuby: "回(ㄏㄨㄟˊ)收(ㄕㄡ)寶(ㄅㄠˇ)特(ㄊㄜˋ)瓶(ㄆㄧㄥˊ)前(ㄑㄧㄢˊ)要(ㄧㄠˋ)「洗(ㄒㄧˇ)淨(ㄐㄧㄥˋ)、壓(ㄧㄚ)扁(ㄅㄧㄢˇ)」，減(ㄐㄧㄢˇ)少(ㄕㄠˇ)空(ㄎㄨㄥ)間(ㄐㄧㄢ)又(ㄧㄡˋ)乾(ㄍㄢ)淨(ㄐㄧㄥˋ)！"),
        ExamQuestion(id: "l13", subject: .life, promptRuby: "發(ㄈㄚ)生(ㄕㄥ)地(ㄉㄧˋ)震(ㄓㄣˋ)時(ㄕˊ)，在(ㄗㄞˋ)教(ㄐㄧㄠˋ)室(ㄕˋ)裡(ㄌㄧˇ)的(˙ㄉㄜ)「保(ㄅㄠˇ)命(ㄇㄧㄥˋ)三(ㄙㄢ)步(ㄅㄨˋ)驟(ㄗㄡˋ)」是(ㄕˋ)？", optionsRuby: ["趴(ㄆㄚ)下(ㄒㄧㄚˋ)、掩(ㄧㄢˇ)護(ㄏㄨˋ)、穩(ㄨㄣˇ)住(ㄓㄨˋ)", "尖(ㄐㄧㄢ)叫(ㄐㄧㄠˋ)、跳(ㄊㄧㄠˋ)窗(ㄔㄨㄤ)、推(ㄊㄨㄟ)擠(ㄐㄧˇ)", "立(ㄌㄧˋ)刻(ㄎㄜˋ)搭(ㄉㄚ)電(ㄉㄧㄢˋ)梯(ㄊㄧ)下(ㄒㄧㄚˋ)樓(ㄌㄡˊ)", "站(ㄓㄢˋ)在(ㄗㄞˋ)玻(ㄅㄛ)璃(ㄌㄧˊ)窗(ㄔㄨㄤ)旁(ㄆㄤˊ)邊(ㄅㄧㄢ)"], answerIndex: 0, explainRuby: "地(ㄉㄧˋ)震(ㄓㄣˋ)時(ㄕˊ)記(ㄐㄧˋ)得(˙ㄉㄜ)「趴(ㄆㄚ)下(ㄒㄧㄚˋ)、掩(ㄧㄢˇ)護(ㄏㄨˋ)、穩(ㄨㄣˇ)住(ㄓㄨˋ)」，遠(ㄩㄢˇ)離(ㄌㄧˊ)玻(ㄅㄛ)璃(ㄌㄧˊ)和(ㄏㄢˋ)電(ㄉㄧㄢˋ)梯(ㄊㄧ)！"),
        ExamQuestion(id: "l14", subject: .life, promptRuby: "春(ㄔㄨㄣ)、夏(ㄒㄧㄚˋ)、秋(ㄑㄧㄡ)、冬(ㄉㄨㄥ)四(ㄙˋ)季(ㄐㄧˋ)中(ㄓㄨㄥ)，哪(ㄋㄚˇ)一(ㄧ)個(˙ㄍㄜ)季(ㄐㄧˋ)節(ㄐㄧㄝˊ)最(ㄗㄨㄟˋ)常(ㄔㄤˊ)看(ㄎㄢˋ)到(ㄉㄠˋ)樹(ㄕㄨˋ)葉(ㄧㄝˋ)轉(ㄓㄨㄢˇ)黃(ㄏㄨㄤˊ)落(ㄌㄨㄛˋ)下(ㄒㄧㄚˋ)？", optionsRuby: ["秋(ㄑㄧㄡ)天(ㄊㄧㄢ)", "春(ㄔㄨㄣ)天(ㄊㄧㄢ)", "夏(ㄒㄧㄚˋ)天(ㄊㄧㄢ)", "每(ㄇㄟˇ)天(ㄊㄧㄢ)早(ㄗㄠˇ)上(ㄕㄤˋ)"], answerIndex: 0, explainRuby: "秋(ㄑㄧㄡ)天(ㄊㄧㄢ)天(ㄊㄧㄢ)氣(ㄑㄧˋ)轉(ㄓㄨㄢˇ)涼(ㄌㄧㄤˊ)，很(ㄏㄣˇ)多(ㄉㄨㄛ)落(ㄌㄨㄛˋ)葉(ㄧㄝˋ)樹(ㄕㄨˋ)會(ㄏㄨㄟˋ)變(ㄅㄧㄢˋ)黃(ㄏㄨㄤˊ)掉(ㄉㄧㄠˋ)葉(ㄧㄝˋ)子(˙ㄗ)！"),
        ExamQuestion(id: "l15", subject: .life, promptRuby: "肥(ㄈㄟˊ)皂(ㄗㄠˋ)泡(ㄆㄠˋ)泡(˙ㄆㄠ)吹(ㄔㄨㄟ)出(ㄔㄨ)來(ㄌㄞˊ)後(ㄏㄡˋ)，為(ㄨㄟˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)在(ㄗㄞˋ)太(ㄊㄞˋ)陽(ㄧㄤˊ)下(ㄒㄧㄚˋ)會(ㄏㄨㄟˋ)彩(ㄘㄞˇ)色(ㄙㄜˋ)閃(ㄕㄢˇ)閃(ㄕㄢˇ)發(ㄈㄚ)亮(ㄌㄧㄤˋ)？", optionsRuby: ["因(ㄧㄣ)為(ㄨㄟˋ)光(ㄍㄨㄤ)線(ㄒㄧㄢˋ)照(ㄓㄠˋ)到(ㄉㄠˋ)泡(ㄆㄠˋ)泡(˙ㄆㄠ)薄(ㄅㄛˊ)膜(ㄇㄛˊ)", "因(ㄧㄣ)為(ㄨㄟˋ)肥(ㄈㄟˊ)皂(ㄗㄠˋ)裡(ㄌㄧˇ)有(ㄧㄡˇ)螢(ㄧㄥˊ)光(ㄍㄨㄤ)筆(ㄅㄧˇ)", "因(ㄧㄣ)為(ㄨㄟˋ)水(ㄕㄨㄟˇ)本(ㄅㄣˇ)來(ㄌㄞˊ)就(ㄐㄧㄡˋ)是(ㄕˋ)七(ㄑㄧ)彩(ㄘㄞˇ)的(˙ㄉㄜ)", "因(ㄧㄣ)為(ㄨㄟˋ)吹(ㄔㄨㄟ)氣(ㄑㄧˋ)太(ㄊㄞˋ)用(ㄩㄥˋ)力(ㄌㄧˋ)"], answerIndex: 0, explainRuby: "陽(ㄧㄤˊ)光(ㄍㄨㄤ)照(ㄓㄠˋ)在(ㄗㄞˋ)泡(ㄆㄠˋ)泡(˙ㄆㄠ)的(˙ㄉㄜ)水(ㄕㄨㄟˇ)膜(ㄇㄛˊ)上(ㄕㄤˋ)會(ㄏㄨㄟˋ)產(ㄔㄢˇ)生(ㄕㄥ)漂(ㄆㄧㄠˋ)亮(ㄌㄧㄤˋ)的(˙ㄉㄜ)彩(ㄘㄞˇ)色(ㄙㄜˋ)反(ㄈㄢˇ)光(ㄍㄨㄤ)！"),
        ExamQuestion(id: "l16", subject: .life, promptRuby: "早(ㄗㄠˇ)上(ㄕㄤˋ)剛(ㄍㄤ)刷(ㄕㄨㄚ)完(ㄨㄢˊ)牙(ㄧㄚˊ)，下(ㄒㄧㄚˋ)面(ㄇㄧㄢˋ)哪(ㄋㄚˇ)一(ㄧ)種(ㄓㄨㄥˇ)刷(ㄕㄨㄚ)牙(ㄧㄚˊ)習(ㄒㄧˊ)慣(ㄍㄨㄢˋ)才(ㄘㄞˊ)正(ㄓㄥˋ)確(ㄑㄩㄝˋ)？", optionsRuby: ["每(ㄇㄟˇ)顆(ㄎㄜ)牙(ㄧㄚˊ)齒(ㄔˇ)內(ㄋㄟˋ)外(ㄨㄞˋ)和(ㄏㄢˋ)咬(ㄧㄠˇ)合(ㄏㄜˊ)面(ㄇㄧㄢˋ)都(ㄉㄡ)刷(ㄕㄨㄚ)到(ㄉㄠˋ)", "只(ㄓˇ)刷(ㄕㄨㄚ)門(ㄇㄣˊ)牙(ㄧㄚˊ) 10 秒(ㄇㄧㄠˇ)鐘(ㄓㄨㄥ)", "吃(ㄔ)完(ㄨㄢˊ)甜(ㄊㄧㄢˊ)點(ㄉㄧㄢˇ)不(ㄅㄨˋ)用(ㄩㄥˋ)漱(ㄕㄨˋ)口(ㄎㄡˇ)", "只(ㄓˇ)在(ㄗㄞˋ)早(ㄗㄠˇ)上(ㄕㄤˋ)刷(ㄕㄨㄚ)，睡(ㄕㄨㄟˋ)前(ㄑㄧㄢˊ)不(ㄅㄨˋ)刷(ㄕㄨㄚ)"], answerIndex: 0, explainRuby: "早(ㄗㄠˇ)晚(ㄨㄢˇ)和(ㄏㄢˋ)飯(ㄈㄢˋ)後(ㄏㄡˋ)都(ㄉㄡ)要(ㄧㄠˋ)認(ㄖㄣˋ)真(ㄓㄣ)刷(ㄕㄨㄚ)牙(ㄧㄚˊ)，每(ㄇㄟˇ)一(ㄧ)面(ㄇㄧㄢˋ)都(ㄉㄡ)不(ㄅㄨˋ)能(ㄋㄥˊ)漏(ㄌㄡˋ)掉(ㄉㄧㄠˋ)！")
    ]

    // MARK: - English Expanded Pools (小一進階：34 單字 + 自然發音 + 拼字 + 14 句型 + 數字 11–20)

    public struct EnglishVocab: Sendable {
        public let emoji: String
        public let word: String
        public let zhHintRuby: String
        public let phonicsStart: String
    }

    public static let englishVocab: [EnglishVocab] = [
        // Animals
        EnglishVocab(emoji: "🐱", word: "cat", zhHintRuby: "小(ㄒㄧㄠˇ)貓(ㄇㄠ)", phonicsStart: "c"),
        EnglishVocab(emoji: "🐶", word: "dog", zhHintRuby: "小(ㄒㄧㄠˇ)狗(ㄍㄡˇ)", phonicsStart: "d"),
        EnglishVocab(emoji: "🐦", word: "bird", zhHintRuby: "小(ㄒㄧㄠˇ)鳥(ㄋㄧㄠˇ)", phonicsStart: "b"),
        EnglishVocab(emoji: "🐟", word: "fish", zhHintRuby: "魚(ㄩˊ)", phonicsStart: "f"),
        EnglishVocab(emoji: "🐰", word: "rabbit", zhHintRuby: "兔(ㄊㄨˋ)子(˙ㄗ)", phonicsStart: "r"),
        EnglishVocab(emoji: "🐻", word: "bear", zhHintRuby: "熊(ㄒㄩㄥˊ)", phonicsStart: "b"),
        EnglishVocab(emoji: "🦁", word: "lion", zhHintRuby: "獅(ㄕ)子(˙ㄗ)", phonicsStart: "l"),
        EnglishVocab(emoji: "🐵", word: "monkey", zhHintRuby: "猴(ㄏㄡˊ)子(˙ㄗ)", phonicsStart: "m"),
        EnglishVocab(emoji: "🐸", word: "frog", zhHintRuby: "青(ㄑㄧㄥ)蛙(ㄨㄚ)", phonicsStart: "f"),
        EnglishVocab(emoji: "🐢", word: "turtle", zhHintRuby: "烏(ㄨ)龜(ㄍㄨㄟ)", phonicsStart: "t"),
        // Food & Fruits
        EnglishVocab(emoji: "🍎", word: "apple", zhHintRuby: "蘋(ㄆㄧㄥˊ)果(ㄍㄨㄛˇ)", phonicsStart: "a"),
        EnglishVocab(emoji: "🍌", word: "banana", zhHintRuby: "香(ㄒㄧㄤ)蕉(ㄐㄧㄠ)", phonicsStart: "b"),
        EnglishVocab(emoji: "🍊", word: "orange", zhHintRuby: "柳(ㄌㄧㄡˇ)丁(ㄉㄧㄥ)", phonicsStart: "o"),
        EnglishVocab(emoji: "🥛", word: "milk", zhHintRuby: "牛(ㄋㄧㄡˊ)奶(ㄋㄞˇ)", phonicsStart: "m"),
        EnglishVocab(emoji: "🥚", word: "egg", zhHintRuby: "雞(ㄐㄧ)蛋(ㄉㄢˋ)", phonicsStart: "e"),
        EnglishVocab(emoji: "🎂", word: "cake", zhHintRuby: "蛋(ㄉㄢˋ)糕(ㄍㄠ)", phonicsStart: "c"),
        // Nature
        EnglishVocab(emoji: "🌞", word: "sun", zhHintRuby: "太(ㄊㄞˋ)陽(ㄧㄤˊ)", phonicsStart: "s"),
        EnglishVocab(emoji: "🌙", word: "moon", zhHintRuby: "月(ㄩㄝˋ)亮(ㄌㄧㄤˋ)", phonicsStart: "m"),
        EnglishVocab(emoji: "⭐", word: "star", zhHintRuby: "星(ㄒㄧㄥ)星(ㄒㄧㄥ)", phonicsStart: "s"),
        EnglishVocab(emoji: "🌧️", word: "rain", zhHintRuby: "下(ㄒㄧㄚˋ)雨(ㄩˇ)", phonicsStart: "r"),
        EnglishVocab(emoji: "🌸", word: "flower", zhHintRuby: "花(ㄏㄨㄚ)朵(ㄉㄨㄛˇ)", phonicsStart: "f"),
        EnglishVocab(emoji: "🌳", word: "tree", zhHintRuby: "大(ㄉㄚˋ)樹(ㄕㄨˋ)", phonicsStart: "t"),
        // School & Transport
        EnglishVocab(emoji: "📖", word: "book", zhHintRuby: "書(ㄕㄨ)本(ㄅㄣˇ)", phonicsStart: "b"),
        EnglishVocab(emoji: "✏️", word: "pencil", zhHintRuby: "鉛(ㄑㄧㄢ)筆(ㄅㄧˇ)", phonicsStart: "p"),
        EnglishVocab(emoji: "📏", word: "ruler", zhHintRuby: "尺(ㄔˇ)", phonicsStart: "r"),
        EnglishVocab(emoji: "🎒", word: "bag", zhHintRuby: "書(ㄕㄨ)包(ㄅㄠ)", phonicsStart: "b"),
        EnglishVocab(emoji: "🚗", word: "car", zhHintRuby: "汽(ㄑㄧˋ)車(ㄔㄜ)", phonicsStart: "c"),
        EnglishVocab(emoji: "🚌", word: "bus", zhHintRuby: "公(ㄍㄨㄥ)車(ㄔㄜ)", phonicsStart: "b"),
        EnglishVocab(emoji: "🚲", word: "bike", zhHintRuby: "腳(ㄐㄧㄠˇ)踏(ㄊㄚˋ)車(ㄔㄜ)", phonicsStart: "b"),
        // Body
        EnglishVocab(emoji: "👀", word: "eye", zhHintRuby: "眼(ㄧㄢˇ)睛(ㄐㄧㄥ)", phonicsStart: "e"),
        EnglishVocab(emoji: "👂", word: "ear", zhHintRuby: "耳(ㄦˇ)朵(˙ㄉㄨㄛ)", phonicsStart: "e"),
        EnglishVocab(emoji: "👃", word: "nose", zhHintRuby: "鼻(ㄅㄧˊ)子(˙ㄗ)", phonicsStart: "n"),
        EnglishVocab(emoji: "👄", word: "mouth", zhHintRuby: "嘴(ㄗㄨㄟˇ)巴(˙ㄅㄚ)", phonicsStart: "m"),
        EnglishVocab(emoji: "✋", word: "hand", zhHintRuby: "手(ㄕㄡˇ)", phonicsStart: "h")
    ]

    public struct SpellingItem: Sendable {
        public let emoji: String
        public let masked: String
        public let answer: String
        public let wrongs: [String]
        public let fullWord: String
    }

    public static let spellingItems: [SpellingItem] = [
        SpellingItem(emoji: "🍎", masked: "a _ p l e", answer: "p", wrongs: ["b", "d", "q"], fullWord: "apple"),
        SpellingItem(emoji: "🐟", masked: "f _ s h", answer: "i", wrongs: ["a", "e", "o"], fullWord: "fish"),
        SpellingItem(emoji: "📖", masked: "b _ o k", answer: "o", wrongs: ["a", "u", "e"], fullWord: "book"),
        SpellingItem(emoji: "🚗", masked: "c _ r", answer: "a", wrongs: ["e", "o", "u"], fullWord: "car"),
        SpellingItem(emoji: "🚌", masked: "b _ s", answer: "u", wrongs: ["a", "o", "i"], fullWord: "bus"),
        SpellingItem(emoji: "🐶", masked: "d _ g", answer: "o", wrongs: ["a", "u", "e"], fullWord: "dog"),
        SpellingItem(emoji: "🐱", masked: "c _ t", answer: "a", wrongs: ["e", "i", "u"], fullWord: "cat"),
        SpellingItem(emoji: "🌞", masked: "s _ n", answer: "u", wrongs: ["a", "o", "e"], fullWord: "sun"),
        SpellingItem(emoji: "🥛", masked: "m _ l k", answer: "i", wrongs: ["e", "a", "u"], fullWord: "milk"),
        SpellingItem(emoji: "✋", masked: "h a _ d", answer: "n", wrongs: ["m", "r", "u"], fullWord: "hand"),
        SpellingItem(emoji: "🌳", masked: "t _ e e", answer: "r", wrongs: ["l", "n", "f"], fullWord: "tree"),
        SpellingItem(emoji: "🐸", masked: "f r _ g", answer: "o", wrongs: ["a", "u", "e"], fullWord: "frog"),
        SpellingItem(emoji: "✏️", masked: "p e _ c i l", answer: "n", wrongs: ["m", "u", "r"], fullWord: "pencil"),
        SpellingItem(emoji: "🎂", masked: "c _ k e", answer: "a", wrongs: ["e", "o", "i"], fullWord: "cake")
    ]

    public struct GreetingItem: Sendable {
        public let promptRuby: String
        public let correct: String
        public let wrongs: [String]
        public let explainRuby: String
    }

    public static let greetings: [GreetingItem] = [
        GreetingItem(promptRuby: "早(ㄗㄠˇ)上(ㄕㄤˋ)跟(ㄍㄣ)老(ㄌㄠˇ)師(ㄕ)問(ㄨㄣˋ)好(ㄏㄠˇ)，英(ㄧㄥ)文(ㄨㄣˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)說(ㄕㄨㄛ)？", correct: "Good morning!", wrongs: ["Good afternoon!", "Good night!", "Goodbye!"], explainRuby: "早(ㄗㄠˇ)安(ㄢ)是(ㄕˋ) Good morning！"),
        GreetingItem(promptRuby: "下(ㄒㄧㄚˋ)午(ㄨˇ)見(ㄐㄧㄢˋ)到(ㄉㄠˋ)老(ㄌㄠˇ)師(ㄕ)，英(ㄧㄥ)文(ㄨㄣˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)說(ㄕㄨㄛ)？", correct: "Good afternoon!", wrongs: ["Good morning!", "Good night!", "Thank you!"], explainRuby: "午(ㄨˇ)安(ㄢ)是(ㄕˋ) Good afternoon！"),
        GreetingItem(promptRuby: "睡(ㄕㄨㄟˋ)覺(ㄐㄧㄠˋ)前(ㄑㄧㄢˊ)說(ㄕㄨㄛ)「晚(ㄨㄢˇ)安(ㄢ)」，英(ㄧㄥ)文(ㄨㄣˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)說(ㄕㄨㄛ)？", correct: "Good night!", wrongs: ["Good evening!", "Good afternoon!", "Hello!"], explainRuby: "晚(ㄨㄢˇ)安(ㄢ)是(ㄕˋ) Good night！"),
        GreetingItem(promptRuby: "別(ㄅㄧㄝˊ)人(ㄖㄣˊ)說(ㄕㄨㄛ)「Thank you!」，你(ㄋㄧˇ)要(ㄧㄠˋ)回(ㄏㄨㄟˊ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "You're welcome!", wrongs: ["I'm sorry.", "How are you?", "Sit down!"], explainRuby: "「不(ㄅㄨˊ)客(ㄎㄜˋ)氣(˙ㄑㄧ)」英(ㄧㄥ)文(ㄨㄣˊ)是(ㄕˋ) You're welcome！"),
        GreetingItem(promptRuby: "老(ㄌㄠˇ)師(ㄕ)說(ㄕㄨㄛ)「Open your book.」是(ㄕˋ)叫(ㄐㄧㄠˋ)你(ㄋㄧˇ)做(ㄗㄨㄛˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "打開課本", wrongs: ["合上課本", "起立站好", "舉手發言"], explainRuby: "Open your book = 打(ㄉㄚˇ)開(ㄎㄞ)課(ㄎㄜˋ)本(ㄅㄣˇ)！"),
        GreetingItem(promptRuby: "老(ㄌㄠˇ)師(ㄕ)說(ㄕㄨㄛ)「Raise your hand.」是(ㄕˋ)叫(ㄐㄧㄠˋ)你(ㄋㄧˇ)做(ㄗㄨㄛˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "舉手", wrongs: ["坐下", "安靜", "起立"], explainRuby: "Raise your hand = 舉(ㄐㄩˇ)手(ㄕㄡˇ)！"),
        GreetingItem(promptRuby: "別(ㄅㄧㄝˊ)人(ㄖㄣˊ)問(ㄨㄣˋ)「How old are you?」，最(ㄗㄨㄟˋ)適(ㄕˋ)合(ㄏㄜˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)回(ㄏㄨㄟˊ)？", correct: "I'm seven.", wrongs: ["I'm fine.", "It's red.", "My name is Tom."], explainRuby: "How old are you? 問(ㄨㄣˋ)年(ㄋㄧㄢˊ)齡(ㄌㄧㄥˊ)，回(ㄏㄨㄟˊ) I'm seven.（我(ㄨㄛˇ)七(ㄑㄧ)歲(ㄙㄨㄟˋ)）！"),
        GreetingItem(promptRuby: "別(ㄅㄧㄝˊ)人(ㄖㄣˊ)問(ㄨㄣˋ)「What color is it?」，最(ㄗㄨㄟˋ)適(ㄕˋ)合(ㄏㄜˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)回(ㄏㄨㄟˊ)？", correct: "It's blue.", wrongs: ["It's a cat.", "I'm eight.", "Stand up."], explainRuby: "What color is it? 問(ㄨㄣˋ)顏(ㄧㄢˊ)色(ㄙㄜˋ)，回(ㄏㄨㄟˊ) It's blue.（它(ㄊㄚ)是(ㄕˋ)藍(ㄌㄢˊ)色(ㄙㄜˋ)）！"),
        GreetingItem(promptRuby: "別(ㄅㄧㄝˊ)人(ㄖㄣˊ)問(ㄨㄣˋ)「How are you?」，最(ㄗㄨㄟˋ)適(ㄕˋ)合(ㄏㄜˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)回(ㄏㄨㄟˊ)？", correct: "I'm fine, thank you.", wrongs: ["I'm seven.", "It's a dog.", "Close your book."], explainRuby: "How are you? 問(ㄨㄣˋ)近(ㄐㄧㄣˋ)況(ㄎㄨㄤˋ)，回(ㄏㄨㄟˊ) I'm fine, thank you.（我(ㄨㄛˇ)很(ㄏㄣˇ)好(ㄏㄠˇ)，謝(ㄒㄧㄝˋ)謝(˙ㄒㄧㄝ)）！"),
        GreetingItem(promptRuby: "「Be quiet, please.」是(ㄕˋ)請(ㄑㄧㄥˇ)大(ㄉㄚˋ)家(ㄐㄧㄚ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)做(ㄗㄨㄛˋ)？", correct: "請安靜", wrongs: ["請排隊", "請起立", "請畫圖"], explainRuby: "Be quiet, please = 請(ㄑㄧㄥˇ)保(ㄅㄠˇ)持(ㄔˊ)安(ㄢ)靜(ㄐㄧㄥˋ)！"),
        GreetingItem(promptRuby: "「Close your book.」的(˙ㄉㄜ)意(ㄧˋ)思(˙ㄙ)是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "合上課本", wrongs: ["打開課本", "拿出鉛筆", "看著黑板"], explainRuby: "Close your book = 合(ㄏㄜˊ)上(ㄕㄤˋ)課(ㄎㄜˋ)本(ㄅㄣˇ)！"),
        GreetingItem(promptRuby: "想(ㄒㄧㄤˇ)問(ㄨㄣˋ)「這(ㄓㄜˋ)是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？」，英(ㄧㄥ)文(ㄨㄣˊ)怎(ㄗㄣˇ)麼(˙ㄇㄜ)說(ㄕㄨㄛ)？", correct: "What is it?", wrongs: ["Who are you?", "How old are you?", "Where is it?"], explainRuby: "問(ㄨㄣˋ)東(ㄉㄨㄥ)西(˙ㄒㄧ)是(ㄕˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)用(ㄩㄥˋ) What is it?！"),
        GreetingItem(promptRuby: "老(ㄌㄠˇ)師(ㄕ)說(ㄕㄨㄛ)「Sit down, please.」是(ㄕˋ)請(ㄑㄧㄥˇ)你(ㄋㄧˇ)做(ㄗㄨㄛˋ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "請坐下", wrongs: ["請起立", "請舉手", "請翻頁"], explainRuby: "Sit down = 坐(ㄗㄨㄛˋ)下(ㄒㄧㄚˋ)，Stand up = 起(ㄑㄧˇ)立(ㄌㄧˋ)！"),
        GreetingItem(promptRuby: "不(ㄅㄨˋ)小(ㄒㄧㄠˇ)心(ㄒㄧㄣ)撞(ㄓㄨㄤˋ)到(ㄉㄠˋ)同(ㄊㄨㄥˊ)學(ㄒㄩㄝˊ)，要(ㄧㄠˋ)說(ㄕㄨㄛ)什(ㄕㄣˊ)麼(˙ㄇㄜ)？", correct: "I'm sorry.", wrongs: ["Thank you.", "You're welcome.", "Good job!"], explainRuby: "「對(ㄉㄨㄟˋ)不(ㄅㄨˋ)起(ㄑㄧˇ)」是(ㄕˋ) I'm sorry.！")
    ]

    public static let numberWords = [
        "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
        "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen", "eighteen", "nineteen", "twenty"
    ]

    public static let confusableLetterGroups: [[Character]] = [
        ["b", "d", "p", "q"],
        ["m", "n", "u", "w"],
        ["i", "j", "l", "t"],
        ["g", "p", "q", "y"],
        ["f", "t", "r", "k"],
        ["c", "e", "o", "a"]
    ]
}
