# LrcView API

## UI使用接口

### class LrcView

LrcView预览自定义组件

```cangjie
/
歌词显示自定义控件
/
@Component
public class LrcView {
@Prop @Watch[onUpdateTime] var curPlayTime: Int64
@State var lrcEntryList: ArrayList<LrcEntry>
@State var curIndex: Int64
@State var curSeekIndex: Int64
@State var mFromUserTouch: Bool
@State var mCurShowTime: String
@State var model: LrcViewModel
}
```

```cangjie
/
歌词视图模型配置
/
public struct LrcViewModel {
public init()
public init(lrcText!: String)
public var url: ?String
public var filePath: ?String
public var lrcText: ?String
public var offset: Int64
public var normalTextSize: Int64
public var selectedTextSize: Int64
public var seekTextSize: Int64
public var normalTextColor: Color
public var selectedTextColor: Color
public var seekTextColor: Color
public var onSeekPlayTimeCallback: (playTime: Int64)->Unit
}
```

```cangjie
/
歌词处理工具类
/
public class LrcUtils {
/
从文件解析双语歌词
@param lrcFiles 歌词文件路径数组
/
public static func parseLrcFiles(lrcFiles: Array<String>): ArrayList<LrcEntry>
/
从文本解析双语歌词
/
public static func parseLrcTexts(lrcTexts: Array<String>): ArrayList<LrcEntry>
/
加载网络歌词 undo
@param url 链接地址
/
public static func loadUrlLrc(url: String): Unit
}
```