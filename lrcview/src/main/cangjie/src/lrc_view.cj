/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lrcview

import std.sync.*
import std.time.*
import std.collection.*

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.hilog.*
@Component
public class LrcView {
    @Prop @Watch[onUpdateTime] var curPlayTime:Int64
    @State var lrcEntryList: ArrayList<LrcEntry> = ArrayList<LrcEntry>()
    @State var curIndex = -1
    @State var curSeekIndex = -1
    @State var mFromUserTouch = false
    @State var mCurShowTime: String = ""

    private var mScroller: Scroller = Scroller()
    private var mSrcLength: Int64 = 0
    private var mLastBlankNum: Int64 = 0
    private var timerInstance: ?Timer = None
    private var curTime: Int64 = 0

    @State var model:LrcViewModel = LrcViewModel()

    func build() {
    Stack( Alignment.Center ) {
      List(scroller: this.mScroller) {
        ForEach(this.lrcEntryList, itemGeneratorFunc: { item:LrcEntry, index:Int64 =>
          ListItem() {
            Text(item.getText())
              .animationStart(AnimateParam(
                duration: 400,
                curve: Curve.EaseIn,
                iterations: 1,
                playMode: PlayMode.Normal
              ))
              .width(100.percent)
              .padding(15)
              .fontSize(if(this.curIndex == index ) { this.model.selectedTextSize } else { if(this.curSeekIndex == index) { this.model.seekTextSize } else { this.model.normalTextSize}})
              .fontColor(if(this.curIndex == index ) { this.model.selectedTextColor } else { if(this.curSeekIndex == index) { this.model.seekTextColor } else { this.model.normalTextColor}})
              .fontWeight(if(this.curIndex == index ) { FontWeight.W700 } else { FontWeight.Normal})
              .textAlign(TextAlign.Center)
              .backgroundColor(Color.WHITE)
              .animationEnd()
}
        }, keyGeneratorFunc: {item:LrcEntry, index:Int64 => index.toString() + item.getText()});
      }
      .listDirection(Axis.Vertical)
      .edgeEffect(EdgeEffect.Spring)
      .onTouch({event =>
                Hilog.info(0,"lrcview","curPlayTime:" + this.curPlayTime.toString())
                match (event.eventType) {
                        case TouchType.Down =>
                            this.mFromUserTouch = true;
                            if (this.timerInstance.isSome()) {
                            this.timerInstance.getOrThrow().cancel();}
                        case TouchType.Up =>
                            this.timerInstance = Timer.once(Duration.second * 3, {=>
                            this.mFromUserTouch = false;
                            this.curSeekIndex = -1;
                          })
                        case _ => println("")
        }
                        }      )
      .onScrollIndex({firstIndex, lastIndex =>
        var middle = (lastIndex + firstIndex)/2;
        if (this.mFromUserTouch && this.curSeekIndex != Int64(middle)) {
            this.curSeekIndex = Int64(middle);
        }
        if (this.lrcEntryList.size >= Int64(middle + 1)){
            var lrcEntry = this.lrcEntryList[Int64(middle)];
            var showTime = lrcEntry.getShowTime().getOrThrow()
            if (showTime.size > 0) {
                this.mCurShowTime = showTime;
            }
            var time = lrcEntry.getTime();
            if (time > 0) {
                this.curTime = time;
            }
        }
        if (this.lrcEntryList.size == this.mSrcLength) {
          this.mLastBlankNum = Int64(lastIndex) - Int64(firstIndex) - Int64(this.model.offset);
          for (index in 0 .. this.mLastBlankNum) {
            this.lrcEntryList.append(LrcEntry(0, ''));
          }
        }
      })

      if (this.mFromUserTouch) {
        Row() {
          Blank().layoutWeight(1)
          Row() {
            Image("@r(app.media.play_icon)").width(15).height(15).margin(top: 0, bottom: 0, left: 5, right: 2 )
            Text(this.mCurShowTime).fontSize(12).fontColor(Color(0xfff)).margin(top: 0, bottom: 0, left: 2, right: 5)
          }
          .alignItems(VerticalAlign.Center)
          .padding(4)
          .borderRadius(999)
          .backgroundColor(Color(0xccc))
          .margin(left: 10, right: 10, top: 0, bottom: 50)
          .onClick({ event =>
              this.model.onSeekPlayTimeCallback(this.curTime);
          })
        }.width(100.percent)
      }
    }
    .onAppear({=>
      var data: ArrayList<LrcEntry>;
      if (this.model.filePath.isSome() && this.model.filePath.getOrThrow().size > 0) {
        //本地文件路径
        data = LrcUtils.parseLrcFiles([this.model.filePath.getOrThrow()]);
        this.handleLrcEntryList(data);
      } else if (this.model.lrcText.isSome() && this.model.lrcText.getOrThrow().size > 0) {
        //歌词文本
        Hilog.info(0,"lrcview","lrcText:" + this.model.lrcText.getOrThrow())
        Hilog.info(0,"lrcview","lrcText:" + this.model.lrcText.getOrThrow().size.toString())
        data = LrcUtils.parseLrcTexts([this.model.lrcText.getOrThrow()]);
        Hilog.info(0,"lrcview","data:" + data.size.toString())

        this.handleLrcEntryList(data);
      } else if (this.model.url.isSome() &&this.model.url.getOrThrow().size > 0) {
        //网络歌词
//        LrcUtils.loadUrlLrc(this.url).then(data => {
//          for (let index = 0; index < this.offset; index++) {
//            data.unshift(new LrcEntry(0, ''));
//          }
//          this.mSrcLength = data.length;
//          this.lrcEntryList = data;
//        }).catch(err => {
//          console.log('Test:err ' + JSON.stringify(err));
//        })
      } else {
        Hilog.info(0,"lrcview",'Test: at least one of filepath, url and lrcText is not empty');
      }
        Hilog.info(0,"lrcview","ForEach:" +this.lrcEntryList.size.toString())
    })
    .width(100.percent).height(100.percent).backgroundColor(Color.WHITE)
  }
    /**
     * 处理歌词数据
     * @param data
     */
    private func handleLrcEntryList(data: ArrayList<LrcEntry>): Unit {
        if (data.size > 0) {
            for (index in 0..this.model.offset) {
                data.insert(0, LrcEntry(0, ""))
            }
            this.mSrcLength = Int64(data.size)
            this.lrcEntryList = data
            Hilog.info(0,"lrcview","data.size:" + data.size.toString())
        } else {
            Hilog.info(0,"lrcview","Test:lrcEntry[] is null.")
        }
    }

    /**
     * 二分法查找当前时间应该显示的行数
     */
    private func findShowLine(time: Int64): Int64 {
        Hilog.info(0,"lrcview","findShowLine:" + time.toString())
        var left = this.model.offset
        var right = Int64(this.lrcEntryList.size) - this.mLastBlankNum
        while (left <= right) {
            let middle = (left + right) / 2
            let middleTime = this.lrcEntryList[middle].getTime()
            if (time < middleTime) {
                right = middle - 1
            } else {
                if (middle + 1 >= Int64(this.lrcEntryList.size) - this.mLastBlankNum || time < this.lrcEntryList[middle + 1].getTime()) {
                    return middle
                }
                left = middle + 1
            }
        }
        return right - 1
    }

    /**
     * 更新时间
     */
    func onUpdateTime(): Unit {
        Hilog.info(0,"lrcview","onUpdateTime:" + this.curIndex.toString())

        if (this.lrcEntryList.size > 0) {
            let line = this.findShowLine(this.curPlayTime)
            if (this.curIndex != line) {
                this.curIndex = line
                if (!this.mFromUserTouch) {
                    this.mScroller.scrollToIndex(Int32(this.curIndex - this.model.offset))
                }
            }
        }
    }
}

public struct LrcViewModel {
    public init() {
    }
    public init(lrcText!: String) {
        this.lrcText = lrcText
    }
    public var url: ?String = None
    public var filePath: ?String = None
    public var lrcText: ?String = None
    public var offset = 2
    public var normalTextSize = 16
    public var selectedTextSize = 20
    public var seekTextSize = 16
    public var normalTextColor = Color(0x666666)
    public var selectedTextColor = Color.BLUE
    public var seekTextColor = Color.BLACK
    public var onSeekPlayTimeCallback: (playTime: Int64)->Unit = {playTime=>}
}