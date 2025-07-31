/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Entry
@Component
public class TestCase {
    func build() {
        Row {
            Column {
                Button("extension").onClick {
                    evt =>
                        let result1: String = duration2text(201)
                        let result2: String = duration2text(2011)
                        let result3: String = seconds2text(201)
                        let result4: String = seconds2text(2011)
                        Hilog.error(0x000000,"testcase","${result1}--${result2}--${result3}--${result4}")
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("parse text").onClick {
                    evt =>
                        let lyric: Lyric = LyricParser().parse(testLrcText)
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("parse double text").onClick {
                    evt =>
                        let lyric: Lyric = LyricParser().parse(testLrcText2)
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("parse text ").onClick {
                    evt =>
                        let lyric: Lyric = LyricParser().parse(testLrcText3)
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("parse Array<String>").onClick {
                    evt =>
                        let lyric: Lyric = LyricParser().parse(testLrcArray)
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("FileParser one").onClick {
                    evt =>
                        let lyric: Lyric = FileParser().parse("send_it_cn.lrc", abilityContext: AppStorage.get("globalAbilityContext"))
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

                Button("FileParser double").onClick {
                    evt =>
                        let lyric: Lyric = FileParser().parse("send_it_cn.lrc","send_it_en.lrc", abilityContext: AppStorage.get("globalAbilityContext"))
                        Hilog.error(0x000000,"testcase", "artist:${lyric.getArtist()} title:${lyric.getTitle()} album:${lyric.getAlbum()} by:${lyric.getBy()} offset:${lyric.getOffset()}")
                        for(item in lyric.getLyricList()) {
                            Hilog.error(0x000000,"testcase","text:${item.getText()} secondText:${item.getSecondText()} beginTime:${item.getBeginTime()} nextTime:${item.getNextTime()}")
                        }
                }.shape(ShapeType.Normal)
                .stateEffect(true)
                .borderRadius(8)
                .backgroundColor(0x317aff)
                .width(180)

            }.width(100.percent)
        }.height(100.percent)
    }
}