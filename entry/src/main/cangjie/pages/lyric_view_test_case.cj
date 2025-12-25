/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*
import ohos.component.*
import std.collection.ArrayList
import ohos.router.Router

@Entry
@Component
class LyricViewTestCase {
    @State
    var mediaPosition: Int64 = 0
    var lyric: Option<Lyric> = None
    @State
    var lyricController: LyricController = LyricController()
    var testIndex = 0
    var testTimer = -1
    var emptyDuration: Int64 = 60 * 1000
    var parser: LyricParser = LyricParser()
    @State
    var title: String = ""
    @State
    var isV2: Bool = true
    var i = 0
    var j = 0
    private var timerInstance: ?Timer = None

    protected func aboutToAppear():Unit {
        Router.getParams()
        this.lyricController
            .setTextSize(18.0)
            .setCacheSize(4)
            .setTextColor(Color(0x7cffffff))
            .setHighlightColor(Color(0xffffffff))
            .setLineSpace(18.0)
            .setHighlightScale(1.3)
            .setHighlightBold(true)
            .setHighlightBold(false)
            .setEmptyHint("当前没有歌词")
            .setAlignMode(AlignMode.Center)
    }

    public func cbFn(mediaPositionT: Int64): Unit {
        this.mediaPosition = mediaPositionT
    }

    func build() {
        Column() {
            Text(this.title).margin(16).fontColor(Color(0xffffff)).fontSize(24).fontColor(Color(0x80ffffff))
            Row() {
                LyricView(
                    controller: this.lyricController,
                    enableSeek: true,
                    seekUIColor: Color(0xffd4d4d4),
                    seekLineColor: Color(0xffffffff),
                    seekUIStyle: "listItem",
                    onSeekAction: {
                        position =>
                        this.mediaPosition = position
                        return true
                    }
                )
            }.width(100.percent).layoutWeight(1)

            Column() {
                Row() {
                    Text('centerMode').fontColor(Color(0xffffff)).fontSize(16).padding(4)
                    Toggle(ToggleType.SwitchType, isOn: true).onChange(
                        {
                            isOn => if (isOn) {
                                this.lyricController.setAlignMode(AlignMode.Center)
                            } else {
                                this.lyricController.setAlignMode(AlignMode.Left)
                            }
                        })
                }

                Row() {
                    Button('play')
                        .fontSize(16)
                        .margin(left: 16)
                        .onClick(
                            {
                                =>
                                this.testIndex++
                                this.lyric = this.parser.parse(testLrcArray)
                                if (let Some(currentLyric) <- this.lyric) {
                                    this.title = currentLyric.getTitle()
                                    this.lyricController.setLyric(currentLyric)
                                }
                                if (let Some(timerInstance) <- this.timerInstance) {
                                    timerInstance.cancel()
                                }
                                this.mediaPosition = 0
                                this.timerInstance = this.lyricController.lyricsScrolling(cbFn)
                            }
                        )

                    Button('color')
                        .fontSize(16)
                        .margin(left: 16)
                        .onClick(
                            {
                                =>
                                this.i++
                                if (this.i % 2 == 0) {
                                    this
                                        .lyricController
                                        .setTextColor(Color(0x80ffffff))
                                        .setHighlightColor(Color(0xffffffff))
                                } else {
                                    this
                                        .lyricController
                                        .setTextColor(Color(0x80e3d052))
                                        .setHighlightColor(Color(0xe3d052))
                                }
                            }
                        )

                    Button('size')
                        .fontSize(16)
                        .margin(left: 16)
                        .onClick(
                            {
                                =>
                                this.j++
                                if (this.j % 2 == 0) {
                                    this.lyricController.setTextSize(12.0).setLineSpace(12.0)
                                } else {
                                    this.lyricController.setTextSize(18.0).setLineSpace(18.0)
                                }
                            }
                        )

                    Button('clear')
                        .fontSize(16)
                        .margin(left: 16)
                        .onClick(
                            {
                                =>
                                let lyric: Option<Lyric> = None
                                this.lyricController.setLyric(lyric)
                            }
                        )
                }.width(100.percent).justifyContent(FlexAlign.SpaceBetween).margin(top: 16)
            }.width(100.percent).justifyContent(FlexAlign.Center).margin(top: 36)

            Slider(
                style: SliderStyle.InSet,
                max: if (let Some(lyric) <- this.lyric) {
                    Float64(lyric.getLyricList()[lyric.getLyricList().size - 1].getBeginTime())
                } else {
                    Float64(this.emptyDuration)
                },
                value: Float64(this.mediaPosition)
            )
                .blockColor(Color(0xfffafafa))
                .trackColor(Color(0xffffff))
                .width(100.percent)
                .onChange(
                    {
                        value: Float64, mode: SliderChangeMode => if (getSliderChangeMode(mode) || getMode(mode) == 3) {
                            this.mediaPosition = Int64(value)
                            this.lyricController.updatePosition(this.mediaPosition)
                        }
                    })
            Text(Int64(round(Float64(this.mediaPosition / 1000))).toString() + "s")
                .fontColor(Color(0xffffff))
                .fontSize(18)
                .margin(top: 16)
        }.linearGradient(
                angle: 360.0,
                colors: [(Color(0xff2e3030), 0.0), (Color(0x662e3030), 1.0)]
            )
            .padding(16)
            .width(100.percent)
            .height(100.percent)
            .justifyContent(FlexAlign.Center)
    }

    public func getSliderChangeMode(that: SliderChangeMode): Bool {
        match (that) {
            case SliderChangeMode.End => true
            case _ => false
        }
    }

    public func getMode(that: SliderChangeMode): Int64 {
        match (that) {
            case SliderChangeMode.Begin => 1
            case SliderChangeMode.Moving => 2
            case SliderChangeMode.End => 3
            case _ => 4
        }
    }
}
