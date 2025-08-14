/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*
import ohos.component.*
import cj_res_entry.app

@Entry
@Component
class TestLyricViewCase {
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

    protected func aboutToAppear(): Unit {
        this
            .lyricController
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
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear textSize: ${this.lyricController.getTextSize()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear cacheSize:${this.lyricController.getCacheSize()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear textColor:${this.lyricController.getTextColor().toUInt32()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear highlightColor:${this.lyricController.getHighlightColor().toUInt32()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear lineSpace:${this.lyricController.getLineSpace()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear highlightScale:${this.lyricController.getHighlightScale()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear EmptyHint:${this.lyricController.getEmptyHint()}")
        Hilog.error(0x000001, "TestLyricViewCase aboutToAppear",
            "TestLyricViewCase aboutToAppear AlignMode:${this.lyricController.getAlignMode().toString()}")
    }

    private func test() {
        this.mediaPosition = 0
        this.timerInstance = Timer.repeat(
            Duration.Zero,
            1 * Duration.second,
            {
                =>
                this.mediaPosition += 1000
                var updatePosition = this.lyricController.updatePosition(this.mediaPosition)
                Hilog.error(0x000001, "test updatePosition", "test updatePosition:${updatePosition}")
                let endDuration = if (this.lyric.isNone()) {
                    this.emptyDuration
                } else {
                    this
                        .lyric
                        .getOrThrow()
                        .getLyricList()[this
                            .lyric
                            .getOrThrow()
                            .getLyricList()
                            .size - 1]
                        .getBeginTime()
                }
                if (this.mediaPosition >= endDuration + 1000) {
                    this.timerInstance.getOrThrow().cancel()
                }
            }
        )
    }

    func build() {
        Column() {
            Button('test-aboutToAppear').fontSize(16).margin(left: 16).onClick({
                => aboutToAppear()
            }).width(220)

            Button('test()').fontSize(16).margin(left: 16).onClick({
                => test()
            }).width(220)

            Button('test play')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        this.testIndex++
                        this.lyric = this.parser.parse(testLrcArray)
                        Hilog.error(0x000001, "testcase",
                            "artist:${this.lyric.getOrThrow().getArtist()} title:${this.lyric.getOrThrow().getTitle()} album:${this.lyric.getOrThrow().getAlbum()} by:${this.lyric.getOrThrow().getBy()} offset:${this.lyric.getOrThrow().getOffset()}"
                        )
                        this.title = this.lyric.getOrThrow().getTitle()
                        this.lyricController.setLyric(this.lyric.getOrThrow())
                        Hilog.error(0x000001, "play get lyric",
                            "play get lyric:${this.lyricController.getLyric().isSome()}")
                        if (!this.timerInstance.isNone()) {
                            this.timerInstance.getOrThrow().cancel()
                        }
                        this.mediaPosition = 0
                        this.test()
                    }
                )
                .width(220)

            Button('test color')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        this.i++
                        if (this.i % 2 == 0) {
                            this.lyricController.setTextColor(Color(0x80ffffff)).setHighlightColor(Color(0xffffffff))
                            Hilog.error(0x000001, "play get lyric",
                                "play get TextColor:${this.lyricController.getTextColor().toUInt32()}")
                            Hilog.error(0x000001, "play get lyric",
                                "play get HighlightColor:${this.lyricController.getHighlightColor().toUInt32()}")
                        } else {
                            this.lyricController.setTextColor(Color(0x80e3d052)).setHighlightColor(Color(0xe3d052))

                            Hilog.error(0x000001, "play get lyric",
                                "play get TextColor:${this.lyricController.getTextColor().toUInt32()}")
                            Hilog.error(0x000001, "play get lyric",
                                "play get HighlightColor:${this.lyricController.getHighlightColor().toUInt32()}")
                        }
                    }
                )
                .width(220)

            Button('test size')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        this.j++
                        if (this.j % 2 == 0) {
                            this.lyricController.setTextSize(12.0).setLineSpace(12.0)
                            Hilog.error(0x000001, "play get lyric",
                                "play get TextSize:${this.lyricController.getTextSize()}")
                            Hilog.error(0x000001, "play get lyric",
                                "play get LineSpace:${this.lyricController.getLineSpace()}")
                        } else {
                            this.lyricController.setTextSize(18.0).setLineSpace(18.0)

                            Hilog.error(0x000001, "play get lyric",
                                "play get TextSize:${this.lyricController.getTextSize()}")
                            Hilog.error(0x000001, "play get lyric",
                                "play get LineSpace:${this.lyricController.getLineSpace()}")
                        }
                    }
                )
                .width(220)

            Button('test clear')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        let lyric: Option<Lyric> = None
                        this.lyricController.setLyric(lyric)

                        Hilog.error(0x000001, "play get lyric",
                            "play get Lyric is none:${this.lyricController.getLyric().isSome()}")
                    }
                )
                .width(220)

            Button('get SliderChangeMode')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        var sliderChangeMode = getSliderChangeMode(SliderChangeMode.End)
                        Hilog.error(0x000001, "test sliderChangeMode", "test sliderChangeMode:${sliderChangeMode}")
                    }
                )
                .width(220)

            Button('test get mode')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        var mode = getMode(SliderChangeMode.End)
                        Hilog.error(0x000001, "test mode", "test mode:${mode}")
                    }
                )
                .width(220)

            Button('get HighlightScaleXY')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        var mode = getMode(SliderChangeMode.End)
                        Hilog.error(0x000001, "test mode", "test mode:${mode}")
                    }
                )
                .width(220)

            Button('get AnimationDuration')
                .fontSize(16)
                .margin(left: 16)
                .onClick(
                    {
                        =>
                        this.lyricController.setAnimationDuration(123)
                        Hilog.error(0x000001, "test AnimationDuration", "test AnimationDuration:${this.lyricController.getAnimationDuration()}")
                    }
                )
                .width(220)

        }.width(100.percent).justifyContent(FlexAlign.Center).margin(top: 36)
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
