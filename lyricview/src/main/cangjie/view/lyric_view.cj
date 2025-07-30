/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.view

internal import ohos.base.AppLog
internal import ohos.base.LengthProp
internal import ohos.component.Column
internal import ohos.component.Row
internal import ohos.component.ViewBuilder
internal import ohos.component.Button
internal import ohos.component.If
internal import ohos.component.Text
internal import ohos.component.CustomView
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.r
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import ohos.component.Stack
import ohos.hilog.Hilog
import std.math.*
import lyricview.bean.*
import lyricview.extensions.LyricLineDataSource
import std.collection.*
import ohos.component.*
import ohos.base.*
import ohos.component.*
import std.core.Error
import lyricview.*

@Entry
@Component
public class EntryView {
    var currentLyric: Option<Lyric> = None
    var listAdapter: LyricLineDataSource = LyricLineDataSource(ArrayList<LyricLine>())
    let scroller: Scroller = Scroller()
    @State
    var isLyricEmpty: Bool = true
    @State
    var emptyHint: String = ""
    @State
    var textColor: Color = Color(0xCCCCCC)
    @State
    var textHighlightColor: Color = Color(0xCCCCCC)

    @State
    var textHighlightSize: Float64 = 18.0

    @State
    var isHighlightBold: Bool = false
    @State
    var currentIndex: Int64 = 0
    @State
    var isUserTouching: Bool = false
    @State
    var alignMode: AlignMode  = AlignMode.Center

    @State
    var isLoadingData: Bool = false

    @State
    var mFromUserTouch = false

    var seekUIStyle: String = "listItem"

    @State
    var animDuration: Int64 = 300

    @State
    var cacheSize: Int64 = 0

    var w: Float64 = 0.0 // the width of this view.
    var h: Float64 = 0.0 // the height of this view.

    var centerOffsetSize: Int64 = 0

    @State
    var textSize: Float64 = 16.0
    @State
    var lineSpace: Float64 = 16.0

    @State var sizeValue: String = ""

    @State
    var seekIndex = -1

    var enableSeek: Bool = true

//    private var timerInstance: ?Timer = None

    @State
    var scrollDurationText: String = '00:00'
    var controller:LyricController = LyricController()

    var onSeekAction: (position: Int64) -> Bool = { _=> false}

    var seekUIColor: String = '#000000'
    private var mLastBlankNum: Int64 = 0


    public func getTextAlign(alignMode: AlignMode): TextAlign{
        if(alignMode.toString() == AlignMode.Center.toString()){
            return TextAlign.Center
        } else {
            return TextAlign.Start
        }
    }

    public func getHighlightScaleXY(index: Int64): Float32{
        if(index == this.currentIndex){
            return this.controller.getHighlightScale()
        } else {
            return 1.0
        }
    }

    public func aboutToAppear() {
        this.controller.onDataChangedListener = this.onDataChangedListener
        this.controller.onPositionChangedListener = this.onPositionChangedListener
        this.controller.onInvalidated = this.onInvalidatedListener
        this.getAttrFromController()
    }

    public func onPositionChangedListener(mediaPosition: Int64): Unit{
        this.onPositionChanged(mediaPosition)
    }

    public func onInvalidatedListener(reLayout: Bool): Unit{
        this.getAttrFromController()
        if (reLayout && this.currentIndex > 0) {
            this.animateToIndex(this.currentIndex)
        }
    }

    public func getAttrFromController() {
        this.currentLyric = this.controller.getLyric()
        this.textSize = this.controller.getTextSize()
        this.lineSpace = this.controller.getLineSpace()
        this.textColor = this.controller.getTextColor()
        this.textHighlightColor = this.controller.getHighlightColor()
        this.textHighlightSize = Float64(this.controller.getHighlightScale()) * this.textSize
        this.isHighlightBold = this.controller.isHighlightBold()
        this.animDuration = this.controller.getAnimationDuration()
        this.cacheSize = this.controller.getCacheSize()
        this.emptyHint = this.controller.getEmptyHint()
        this.alignMode = this.controller.getAlignMode()
    }

    public func onPositionChanged(mediaPosition: Int64):Unit {
        if (this.isLyricEmpty) {
            return
        }
        if (this.listAdapter.isEmpty()) {
            return
        }
        let index = this.getIndex(mediaPosition)
        if (index != this.currentIndex) {
            this.animateToIndex(index)
        }
    }

    public func getIndex(position: Int64): Int64 {
        let size = this.listAdapter.totalCount()
        let first: Int64 = this.listAdapter.getData(0).getBeginTime()
        if (position < first) {
            return 0
        }
        let last:Int64 = this.listAdapter.getData(size - 1).getBeginTime()
        if (position > last) {
            return size - 1
        }
        for (i in 0..=this.centerOffsetSize-1) {
            let line = this.listAdapter.getData(i)
            if (position >= line.getBeginTime() && position < line.getNextTime()) {
                return i
            }
        }
        return this.currentIndex
    }

    private func onDataChangedListener(lyric: Lyric):Unit{
//        clearTimeout(this.loadTimeout)
        this.isLoadingData = true
        this.loadData(lyric)
//        this.loadTimeout = setTimeout({_ =>
//            this.isLoadingData = false
//        }, 300)
    }



    func build() {
        Column() {
            Stack() {
                if (this.isLyricEmpty) {
                    Text(this.emptyHint).fontSize(this.textSize).fontColor(this.textColor)
                } else {
                    List(scroller: this.scroller) {
                            LazyForEach(this.listAdapter, itemGeneratorFunc: { item:LyricLine, index:Int64 =>
                              ListItem() {
                                 Stack() {
                                    Text(item.getText()).width(100.percent)
                                        .textAlign(this.getTextAlign(this.alignMode))
                                        .scaleX(getHighlightScaleXY(index))
                                        .scaleY(getHighlightScaleXY(index))
                                        .width(100.percent)
                                        .padding(15)
                                        .animationStart(AnimateParam(
                                        duration: 400,
                                        curve: Curve.EaseIn,
                                        iterations: 1,
                                        playMode: PlayMode.Normal
                                        ))
                                        .fontColor(if(this.currentIndex == index ) { this.textHighlightColor } else { this.textColor})
                                        .fontWeight(if(this.currentIndex == index ) { FontWeight.W700 } else { FontWeight.Normal})
                                        .backgroundColor(Color.WHITE)
                                        .animationEnd()

                                        if (this.seekUIStyle == 'listItem' && index == this.seekIndex && item.getText() != ""
                                            && this.enableSeek && this.isUserTouching) {
                                            Text(this.scrollDurationText)
                                                .fontSize(this.textSize)
                                                .fontColor(Color.BLUE)
                                        }
                                 }.align(Alignment.End)
                                }.padding(8).borderRadius(4)
                                 .backgroundColor(if(this.seekUIStyle == 'listItem' && index == this.seekIndex && item.getText() != ""
                                    && this.enableSeek && this.isUserTouching) {Color.GREEN} else {Color.WHITE})
                                 .onClick({ event =>
                                    if (this.seekUIStyle == 'listItem' && index == this.seekIndex
                                            && item.getText() != "") {
                                        if (this.seekIndex != -1 && this.seekIndex != this.currentIndex) {
                                            this.handleSeekAction();
                                        }
                                    }
                                })
                            }, keyGeneratorFunc: {item:LyricLine, index:Int64 => index.toString() + item.getText()});
                    }.width(100.percent)
                        .height(100.percent)
                        .scrollBar(BarState.Off)
//                        .cachedCount(this.cacheSize)
                        .visibility(if(this.isLoadingData){Visibility.Hidden} else {Visibility.Visible})
                        .onScrollIndex({firstIndex: Int32, lastIndex: Int32 =>
                        BaseLog.info("first" + firstIndex.toString())
                        BaseLog.info("last" + lastIndex.toString())
                        })
                        .onScrollIndex({firstIndex, lastIndex =>
                            var middle = Int64((lastIndex + firstIndex)/2);
                            if (this.isUserTouching) {
                                this.seekIndex = middle
                                let targetPosition = this.listAdapter.getData(middle).getBeginTime()
                                this.scrollDurationText = duration2text(targetPosition)
                            }
                        })
                        .onTouch({event =>
//                            Hilog.info(0,"lrcview","curPlayTime:" + this.curPlayTime.toString())
                            match (event.eventType) {
                                case TouchType.Down =>
                                    this.mFromUserTouch = true;
//                                    if (this.timerInstance.isSome()) {
//                                        this.timerInstance.getOrThrow().cancel();
//                                    }
                                case TouchType.Up =>
//                                    this.timerInstance = Timer.once(Duration.second * 3, {=>
//                                    this.mFromUserTouch = false;
//                                    this.curSeekIndex = -1;
//                                    })
                                        println("TouchType.Up")
                                case _ => println("")
                            }
                        })
                }
                if (this.seekUIStyle == "seekLine") {
                    Row() {
                        Image("@r(app.media.cclyric_play)")
                            .width(24)
                            .height(24)
                            .fillColor(Color.WHITE)
                            .objectFit(ImageFit.Fill)
//                            .clickEffect(ClickEffectLevel.MIDDLE)
                            .onClick({ _=>
                                if (this.seekIndex != -1 && this.seekIndex != this.currentIndex) {
                                    this.handleSeekAction()
                                }
                            })
                        Stack()
                            .height(1)
                            .layoutWeight(1)
                            .backgroundColor(Color.WHITE)
                            .margin(left: 8, right: 8 )
                        Text(this.scrollDurationText)
                            .fontSize(this.textSize)
                            .fontColor(Color.GREEN)
                    }
                    .visibility(if(this.enableSeek && this.isUserTouching){Visibility.Visible} else {Visibility.Hidden})
                    .width(100.percent)
                    .height(100.percent)
//                    .hitTestBehavior(HitTestMode.Transparent)
//                    .transition(TransitionEffect.OPACITY.animation(this.animDuration))
                }

            }.width(100.percent).height(100.percent)
             .onAreaChange({_, new =>
                    this.h = new.height
                    this.w = new.width
                    let lineH = this.textSize + this.lineSpace
                    this.centerOffsetSize = Int64(floor((this.h - lineH) / 2.0 / lineH))
                    if (this.currentLyric.isSome()) {
                        println("VAPXAnimation")
                        this.loadData(this.currentLyric.getOrThrow())
                    }
            })
        }
    }

    public func handleSeekAction() {
//        clearTimeout(this.seekUiHideTimeout);
        let targetPosition:Int64 = this.listAdapter.getData(this.seekIndex).getBeginTime();
        let isPlayerHandled: Bool = this.onSeekAction(targetPosition);
        if (!isPlayerHandled) {
            this.animateToIndex(this.currentIndex);
        }
        this.isUserTouching = false;
    }

    public func loadData(lyric: Lyric) {
        this.currentLyric = lyric
        println("VAPXAnimation")
        if (this.w > 0.0 && this.h > 0.0) {
            if (this.currentLyric.isSome()) {
                this.listAdapter.clear(autoFlush: false)
                let lyricLines = this.currentLyric.getOrThrow().getLyricList()
                let first = lyricLines[0].getBeginTime()
                for (i in 0..=this.centerOffsetSize) {
                    this.listAdapter.addData(LyricLine("","", 0, first), autoFlush: false)
                }
                for (line in lyricLines) {
                	this.listAdapter.addData(line, autoFlush: false)
                }
                let last = lyricLines[lyricLines.size - 1].getNextTime()
                for (i in 0..=this.centerOffsetSize) {
                    this.listAdapter.addData(LyricLine("","", last + i, last + i), autoFlush: false)
                }
                this.listAdapter.notifyDataReload()
            } else {
                this.listAdapter.clear(autoFlush: true)
            }
        }

        this.isLyricEmpty = this.listAdapter.isEmpty()
        this.currentIndex = 0
        this.animateToIndex(0)
    }

    public func animateToIndex(index: Int64) {
        this.currentIndex = index
        if (this.isUserTouching) {
            return
        }
        this.scroller.scrollToIndex(Int32(index))
    }

    public func duration2text(duration: Int64): String {
    let seconds = round(Float64(duration) / 1000.0)
    let minute = floor(seconds / 60.0)
    let second = seconds - minute * 60.0
    let s1 = minute.toString()
    let s2 = if(second >= 10.0){second.toString()} else{"0" + second.toString()}
    return s1 + ":" + s2
}
}
