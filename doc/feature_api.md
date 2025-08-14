# lyric-view-cj

## 介绍

lyric-view-cj 是一个可关联音乐播放器的自定义歌词组件。

## 1 关联音乐播放器的自定义歌词组件

前置条件：NA

场景：

1. 从文件解析双语歌词
2. 从文本解析双语歌词
3. 歌词滚动显示
4. 滑动查看歌词
5. 设置拖动歌词时选中歌词的字体颜色
6. 设置拖动歌词时时间线的颜色
7. 设置拖动歌词时右侧时间字体颜色
8. 设置播放按钮点击监听器
9. 设置歌词控件点击监听器
10. 设置歌词为空时屏幕中央显示的文字，如“暂无歌词”
11. 将歌词滚动到指定时间
12. 滑动歌词触发媒体播放跳转至歌词时间戳位置
13. 支持自定义样式

### 1.1 主要接口

#### 1.1.1 LyricLine

```
public open class LyricLine {
    /**
     * 单行歌词数据结构
     *
     * 参数 text - 第一种语言歌词内容
     * 参数 secondText - 第二种语言歌词内容
     * 参数 beginTime - 当前行歌词起始时间戳
     * 参数 nextTime - 下一行歌词起始时间戳
     */
    public init(text: String, secondText: String, beginTime: Int64, nextTime: Int64)}

    /**
     * 获取当前行歌词起始时间戳
     *
     * 返回值 Int64 - 当前行歌词起始时间戳
     */
    public func getNextTime(): Int64 
    
    /**
     * 获取下一行歌词起始时间戳
     *
     * 返回值 Int64 - 下一行歌词起始时间戳
     */
    public func getBeginTime(): Int64
    
    /**
     * 获取第一种语言歌词内容
     *
     * 返回值 String - 第一种语言歌词内容
     */
    public func getText(): String
    
    /**
     * 获取第二种语言歌词内容
     *
     * 返回值 String - 第二种语言歌词内容
     */
    public func getSecondText(): String

    /**
     * 单行歌词数据结构信息字符串形式
     *
     * 返回值 String - 单行歌词数据结构信息
     */
    public func toString(): String

}
```
#### 1.1.2 Lyric

```
public class Lyric {

    /**
     * 歌词数据结构
     *
     * 参数 artist - 艺术家
     * 参数 title - 	标题
     * 参数 album - 专辑
     * 参数 by - 作
     * 参数 offset - 时间戳偏移量
     * 参数 lyricList - 歌词行数组
     */
    public init(artist: String, title: String, album: String, by: String, offset: Int64, lyricList: ArrayList<LyricLine>) 
    /**
     * 获取歌词艺术家
     *
     * 返回值 String - 歌词艺术家
     */
    public func getArtist(): String 
    
    /**
     * 获取标题
     *
     * 返回值 String - 标题
     */
    public func getTitle(): String
    
    /**
     * 获取专辑
     *
     * 返回值 String - 专辑
     */
    public func getAlbum(): String
    
    /**
     * 获取作者
     *
     * 返回值 String - 作者
     */
    public func getBy(): String
    
    /**
     * 获取时间戳偏移量
     *
     * 返回值 String - 时间戳偏移量
     */
    public func getOffset(): Int64
    
    /**
     * 获取歌词行数组
     *
     * 返回值 String - 歌词行数组
     */
    public func getLyricList(): ArrayList<LyricLine> 
```

#### 1.1.3 LyricParser

```
public class LyricParser  {

    /**
     * 解析本地歌词
     * 例如 [ti:镜听][ar:刀郎][al:山歌寥哉][by:刀郎音乐工作室][offset:0][00:00.00]作词：刀郎[00:01.50]作曲：刀郎[00:03.20]制作人：刀郎[00:05.80]编曲：刀郎[00:08.30][00:19.00]因为梦没有留下种子镜光嘲笑她的发丝
     *
     * 参数 source - 字符串格式的歌词
     * 返回值 Lyric - 歌词数据结构
     */
    public func parse(source: String): Lyric 

   
    /**
     * 解析本地歌词
     *  例如：
     *  [ti:画心]
     *  [ar:张靓颖]
     *  [al:432326]
     *  [by:]
     *  [offset:0]
     *  [00:00.10]画心 - 张靓颖
     *  [01:05.49]看不穿 是你失落的魂魄
     *
     * 参数 text - 字符串数组格式的歌词
     * 返回值 Lyric - 歌词数据结构
     */
    public func parse(text: Array<String>): Lyric
    
    /**
     * 解析双语字符串数组格式的本地歌词
     *
     * 参数 mainLyric - 第一种语言歌词
     * 参数 secondLyric - 第二种语言歌词
     * 返回值 Lyric - 歌词数据结构
     */
    public func parse(mainLyric: Array<String>, secondLyric: Array<String>): Lyric
}

```
#### 1.1.4 FileParser

```
public class FileParser{
    /**
     * 解析文件歌词
     *
     * 参数 source - 文件地址
     * 参数 abilityContext - 上下文
     * 返回值 Lyric - 歌词数据结构
     */
    public func parse(source: String, abilityContext!: ?AbilityContext): Lyric
    
    /**
     * 解析文件歌词
     *
     * 参数 mainLyrFile - 第一种语言文件地址
     * 参数 secondLyrFile - 第一种语言文件地址
     * 参数 abilityContext - 上下文
     * 返回值 Lyric - 歌词数据结构
     */
    public func parse(mainLyrFile: String, secondLyrFile: String, abilityContext!: ?AbilityContext): Lyric
}
```
#### 1.1.5 LyricController LyricView 组件控制器

```

public class LyricController {
    
    /**
     * 设置歌词内容，需要通过提供的 LyricParser 或者自定义 IParser 解析歌词。
     *
     * 参数 lyric - 歌词
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setLyric(lyric: Lyric): LyricController 

    /**
     * 更新媒体播放进度，组件会自动刷新歌词显示。
     *
     * 参数 mediaPosition - 媒体播放进度(单位 ms)
     * 返回值 Unit
     */
    public func updatePosition(mediaPosition: Int64): Unit

    /**
     * 获取歌词信息
     *
     * 返回值 ?Lyric - 歌词信息
     */
    public func getLyric(): ?Lyric

    /**
     * 设置歌词文本普通颜色，默认为黑色。
     *
     * 参数 color -  文本普通颜色
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setTextColor(color: Color): LyricController 

    /**
     * 获取歌词文本普通颜色，默认为黑色。
     *
     * 返回值 Color - 歌词文本普通颜色
     */
    public func getTextColor(): Color 

    /**
     * 设置歌词文本尺寸，默认为 18 vp。
     *
     * 参数 textSize - 歌词文本尺寸
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setTextSize(textSize: Float64): LyricController 

    /**
     * 获取歌词文本尺寸，默认为 18 vp。
     *
     * 返回值 Float64 - 歌词文本尺寸
     */
    public func getTextSize(): Float64

    /**
     * 设置歌词文本聚焦颜色，当前播放的歌词属于聚焦状态，默认为黑色。
     *
     * 参数 color - 歌词文本聚焦颜色
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setHighlightColor(color: Color): LyricController 

    /**
     * 获取歌词文本聚焦颜色，当前播放的歌词属于聚焦状态，默认为黑色。
     * 返回值 Color - 歌词文本聚焦颜色
     */
    public func getHighlightColor(): Color

    /**
     * 设置歌词文本聚焦缩放，当前播放的歌词属于聚焦状态，默认为 1.2f。
     *
     * 参数 scale - 歌词文本聚焦缩放
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setHighlightScale(scale: Float32): LyricController 

    /**
     * 获取歌词文本聚焦缩放
     * 返回值 The scale of focused lyric.
     */
    public func getHighlightScale(): Float32 

    /**
     * 设置焦点歌词是否加粗，默认 true
     *
     * 参数 isBold - 是否加粗
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setHighlightBold(isBold: Bool): LyricController

    /**
     * 判断焦点歌词是否加粗
     *
     * 返回值 Bool - 焦点歌词是否加粗
     */
    public func isHighlightBold(): Bool 

    /**
     * 设置歌词行间距，默认为 16vp。
     *
     * 参数 lineSpace - 歌词行间距
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setLineSpace(lineSpace: Float64): LyricController

    /**
     * 获取歌词行间距
     * 返回值 Float64 - 歌词行间距
     */
    public func getLineSpace(): Float64 

    /**
     * 设置歌词滚动动效时长，默认为 300 ms。
     *
     * 参数 duration - 歌词滚动动效时长
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setAnimationDuration(duration: Int32): LyricController 

    /**
     * 获取歌词滚动时长
     * 返回值 Int32 - 歌词滚动时长
     */
    public func getAnimationDuration(): Int32 

    /**
     * 设置歌词绘制的缓存量，在屏幕外会预绘制一定数量的歌词，提升上下滑动的显示性能，默认为 4 行。
     *
     * 参数 cacheSize - 歌词绘制的缓存量
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setCacheSize(cacheSize: Int32): LyricController 

    /**
     * 获取歌词绘制的缓存量
     * 返回值 Int32 - 歌词绘制的缓存量
     */
    public func getCacheSize(): Int32

    /**
     * 设置无歌词时的提示语，默认为`--`。
     *
     * 参数 hint - 无歌词时的提示语
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setEmptyHint(hint: String): LyricController

    /**
     * 获取无歌词时的提示语
     * 返回值 String - The hint text when is no lyric to display.
     */
    public func getEmptyHint(): String

    /**
     * 设置歌词显示模式，目前支持居中显示和居左显示。
     *
     * 参数 align - 歌词显示模式，默认 left
     * 返回值 LyricController - LyricView 组件控制器
     */
    public func setAlignMode(align: AlignMode): LyricController

    /**
     * 获取歌词显示模式
     *
     * 返回值 AlignMode - 歌词显示模式
     */
    public func getAlignMode(): AlignMode 

    /**
     * 主动刷新重绘
     */
    public func invalidate()
}
```
#### 1.1.6 LyricHelper 歌词工具类

支持根据媒体播放进度查询当前歌词，可以用于构建自己的单行歌词显示组件。

```
public class LyricHelper {

    /**
     * 设置歌词数据。
     *
     * 参数 data - 歌词数据
     */
    public func setLyricData(data: Lyric)

    /**
     * 根据媒体播放进度，查询当前的歌词内容，返回当前歌词行文本。
     *
     * 参数 position - 媒体播放进度
     * 返回值 String - 当前歌词行文本
     */
    public func getLyric(position: Int64): String
}
```
#### 1.1.3 LyricView

```cangjie
@Component
public class LyricView {
// 歌词组件控制器   
@State var controller:LyricController = LyricController()

    // 是否支持滑动歌词 seek 操作，默认 true 
    @State var enableSeek: Bool 

    //  滑动歌词 seek 界面的按钮和文本颜色，默认 0x000000
    @State var seekUIColor: Color

    // 滑动歌词 seek 界面的中间定位线颜色，默认 0x000000           
    @State var seekLineColor: Color

    // 滑动歌词 seek 样式，默认 listItem            
    @State var seekUIStyle: String        

    // 滑动歌词 seek 回调，返回 true 表示用户消费该事件   
    @State var onSeekAction: (position: Int64) -> Bool         
}
```
