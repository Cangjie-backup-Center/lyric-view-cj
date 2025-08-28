/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.parse

public class LyricParser <: IParser {
    private static let MINUTE_IN_MILLIS = 60000
    private static let SECOND_IN_MILLIS = 1000

    // [ti:镜听][ar:刀郎][al:山歌寥哉][by:刀郎音乐工作室][offset:0][00:00.00]作词：刀郎[00:01.50]作曲：刀郎[00:03.20]制作人：刀郎[00:05.80]编曲：刀郎[00:08.30][00:19.00]因为梦没有留下种子镜光嘲笑她的发丝
    public func parse(source: String, abilityContext!: ?AbilityContext = Option<AbilityContext>.None): Lyric {
        if(source.isEmpty()) {
            Hilog.error(0x000000,"lyric","The lyrics are empty!")
            return lyricsEmpty(Lyric());
        }
        let newDatas: Array<String> = source.split('[', removeEmpty: true)

        var firstLyric: ArrayList<String> = ArrayList<String>()
        var secondLyric: ArrayList<String> = ArrayList<String>()
        var tempTime: String = ""

        for (i in 0..newDatas.size) {
            var line = newDatas[i]
            let spr: Array<String> = line.split(']')

            let timeline: String = spr[0].replace("[", "")

            if(timeline != tempTime ) {
                tempTime = timeline
                firstLyric.append(line)
            } else {
                secondLyric.append(line)
            }
        }
        var parseLyric = this.parse(firstLyric.toArray(), secondLyric.toArray())
        if(parseLyric.getLyricList().size <= 0){
            return lyricsEmpty(parseLyric);
        }
        return parseLyric;
    }

    public func lyricsEmpty(parseLyric: Lyric): Lyric {
        var lyricLines: ArrayList<LyricLine> = ArrayList<LyricLine>();
        var lyricLine = LyricLine("当前没有歌词", "", 0, 0);
        lyricLines.append(lyricLine);
        parseLyric.setLyricList(lyricLines);
        return parseLyric;
    }

    // Example lyric file:
    // [ti:画心]
    // [ar:张靓颖]
    // [al:432326]
    // [by:]
    // [offset:0]
    // [00:00.10]画心 - 张靓颖
    // [01:05.49]看不穿 是你失落的魂魄

    public func parse(text: Array<String>): Lyric {
        if(text.size == 0) {
            Hilog.error(0x000000,"lyric","The lyrics are empty!")
            return lyricsEmpty(Lyric());
        }
        var lyricLines: ArrayList<LyricLine> = ArrayList<LyricLine>()
        var title = ""
        var artist = ""
        var album = ""
        var by = ""
        var offset = 0

        for (i in 0..text.size) {
            var line = text[i]
            if (line == "" || line == "\n" || line == "\r" || line == "\r\n") {
                Hilog.error(0x000000, "lyric", "the lyric line is empty, carriage return or line feed, line index= ${i}")
                continue
            }
            if (line.indexOf("ti:").isSome()) {
                title = this.parseIdTag(line)
            } else if (line.indexOf("ar:").isSome()) {
                artist = this.parseIdTag(line)
            } else if (line.indexOf("al:").isSome()) {
                album = this.parseIdTag(line)
            } else if (line.indexOf("by:").isSome()) {
                by = this.parseIdTag(line)
            } else if (line.indexOf("offset:").isSome()) {
                offset = Int64.parse(this.parseIdTag(line))
            } else {
                // [01:05.49]看不穿 是你失落的魂魄
                let spr: Array<String> = line.split(']')

                // parse timeline
                let timeline: String = spr[0].replace("[", "")
                let timeStamp: Int64 = this.parseTimeline(timeline)
                if(spr.size < 2 || timeStamp == -1){
                    continue
                }
                 // parse text
                let text = spr[1].replace("\n", "").replace("\r\n", "").replace("\r", "")

                let lyricLine = LyricLine(text, "", timeStamp - offset, -1)
                lyricLines.append(lyricLine)

            }
        }
        for (i in 0..lyricLines.size) {
            let lyricLine = lyricLines[i]
            if (i == lyricLines.size - 1) {
                lyricLine.setNextTime(lyricLine.getBeginTime() + 1000 - offset)
            } else {
                let next = lyricLines[i+1]
                lyricLine.setNextTime(next.getBeginTime())
            }
        }
        let result = Lyric(artist, title, album, by, offset, lyricLines)



        return result
    }

    public func parse(mainLyric: Array<String>, secondLyric: Array<String>): Lyric {
        if(mainLyric.size == 0 && secondLyric.size == 0) {
            Hilog.error(0x000000, "lyric","There is no lyrics information!")
        }
        let firstLy: Lyric = this.parse(mainLyric)
        let secondLy: Lyric = this.parse(secondLyric)
        let firstLrcText: ArrayList<LyricLine> = firstLy.getLyricList()
        let secondLrcText: ArrayList<LyricLine> = secondLy.getLyricList()

        if(firstLrcText.size != 0 && secondLrcText.size != 0) {
            for(firstLrcEntry in firstLrcText) {
                for(secondLrcEntry in secondLrcText) {
                    if(firstLrcEntry.getBeginTime() == secondLrcEntry.getBeginTime()) {
                        firstLrcEntry.setSecondText(secondLrcEntry.getText())
                        break
                    }
                }
            }
        }

        let result: Lyric = Lyric(firstLy.getArtist(), firstLy.getTitle(), firstLy.getAlbum(), firstLy.getBy(), firstLy.getOffset(), firstLrcText)

        return result
    }

    private func parseIdTag(line: String): String {
        let spr = line.split(":")
        let spr1 = spr[1]
        let result = spr1.replace("]", "")
        return result
    }

    private func parseTimeline(timeString: String): Int64 {
        // 00:00.50
        if(!timeString.contains(":")) {
            Hilog.error(0x000000,"lyric","The lyrics format is not standardized.")
            return -1
        }
        let timeStringList: Array<String> = timeString.split(':')
        let minuteString: String = timeStringList[0] //00
        let minute: Int64 = Int64.parse(minuteString)
        let secondStrings: String = timeStringList[1] //00.50
        let secondStringList: Array<String> = secondStrings.split(".")
        let secondString: String = secondStringList[0] //00
        let millionSecondString: String = secondStringList[1] //50
        let seconds: Int64 = Int64.parse(secondString)
        let millionSecond = Int64.parse(millionSecondString)
        return minute * MINUTE_IN_MILLIS + seconds * SECOND_IN_MILLIS + millionSecond // covert to million seconds
    }
}