/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lrcview

import std.regex.*
import std.fs.*
import std.io.*
import std.collection.*
import std.convert.*
import std.random.*
import ohos.hilog.*
/**
 * 歌词处理工具类
 */
public class LrcUtils {

    private static let PATTERN_LINE_REG = Regex("\\[(\\d{1,2}):(\\d{1,2}).(\\d{1,2})\\]")

    private static let MINUTE_IN_MILLIS = 60000

    private static let SECOND_IN_MILLIS = 1000

    private static let LRC_SUFFIX = ".lrc"

    /**
     * 从文件解析双语歌词
     * @param lrcFiles 歌词文件路径数组
     */
    public static func parseLrcFiles(lrcFiles: Array<String>): ArrayList<LrcEntry> {
        let mainLrcFile = lrcFiles[0]
        let secondLrcFile = lrcFiles[1]
        let mainEntryList = parseSingleLrcFile(mainLrcFile)
        let secondEntryList = parseSingleLrcFile(secondLrcFile)
        if (!mainEntryList.isEmpty() && !secondEntryList.isEmpty()) {
            for (mainEntry in mainEntryList) {
                for (secondEntry in secondEntryList) {
                    if (mainEntry.getTime() == secondEntry.getTime()) {
                        mainEntry.setSecondText(secondEntry.getText())
                    }
                }
            }
        }
        return mainEntryList
    }

    /**
     * 从文件解析歌词
     * @param lrcFile 歌词文件
     */
    private static func parseSingleLrcFile(lrcFile: String): ArrayList<LrcEntry> {
        let entryList = ArrayList<LrcEntry>()
        if (!File.exists(lrcFile)) {
            return entryList
        }
        try (file = File.openRead(lrcFile)){
            println("Test:LrcUtils:lrcFile:" + (lrcFile))
            var line: String
            let bufferReader = StringReader<File>(file)
            do {
                try {
                    line = bufferReader.readln().getOrThrow()
                    println("LrcUtils:line:" + (line))
                    let lrcEntry = parseLine(line)
                    if (lrcEntry.isSome()) {
                    entryList.append(lrcEntry.getOrThrow())
                        }
                } catch (e: NoneValueException) {
                    break
                }
            } while (true)
        } catch (err: Exception) {
            println("LrcUtils: parseSingleLrc err " + err.toString())
        }
        return entryList
    }

    /**
     * 从文本解析双语歌词
     */
    public static func parseLrcTexts(lrcTexts: Array<String>): ArrayList<LrcEntry> {
        if (Int64(lrcTexts.size) == 0 || Int64(lrcTexts[0].size) == 0) {
            return ArrayList<LrcEntry>()
        }
        let mainLrcText = lrcTexts[0]
        Hilog.info(0,"lrcview","mainLrcText:" +mainLrcText.size.toString())
        let mainEntryList = parseSingleLrcText(mainLrcText)
        if (lrcTexts.size > 1) {
            let secondLrcText = lrcTexts[1]
            let secondEntryList = parseSingleLrcText(secondLrcText)
            if (mainEntryList.size > 0 && secondEntryList.size > 0) {
                for (mainEntry in mainEntryList) {
                    for (secondEntry in secondEntryList) {
                        if (mainEntry.getTime() == secondEntry.getTime()) {
                            mainEntry.setSecondText(secondEntry.getText())
                        }
                    }
                }
            }
        }
        Hilog.info(0,"lrcview","mainEntryList:" + mainEntryList.size.toString())
        return mainEntryList
    }

    /**
     * 从文本解析歌词
     */
    private static func parseSingleLrcText(lrcText: String): ArrayList<LrcEntry> {
        let entryList = ArrayList<LrcEntry>()
        var templrcText = lrcText
        if (templrcText.size == 0) {
            return entryList
        }
        if (templrcText.startsWith("﻿")) {
            templrcText = templrcText.replace("﻿", "")
        }
        Hilog.info(0,"lrcview","templrcText:" +templrcText)
        Hilog.info(0,"lrcview","templrcText size:" +templrcText.size.toString())
        let array = templrcText.split("\n")
        Hilog.info(0,"lrcview","array:" +array.size.toString())
        for (line in array) {
            let lrcEntry = parseLine(line)
            if (lrcEntry.isSome()) {
                entryList.append(lrcEntry.getOrThrow())
                Hilog.info(0,"lrcview","lrcEntry single:" + lrcEntry.getOrThrow().getText())
            }
        }
        return entryList
    }

    /**
     * 加载网络歌词 undo
     * @param url 链接地址
     */
    public static func loadUrlLrc(url: String): Unit {
        println("LrcUtils:url:" + (url))
        let downloadFolder = "/storage/emulated/0/Android/data/com.kaihong.myapplication/files/lrc"
        let uuid = getUUID()
        let downloadConfig: String = "{url: \'" + (url) + "\', filePath: \'lrc/temp" + (uuid) + LRC_SUFFIX + "\'}"
        println("LrcUtils:url:" + (url))
    }

    /**
     * 解析一行歌词
     */
    private static func parseLine(line: String): ?LrcEntry {
        var templine = line
        var lrcEntry: LrcEntry
        templine = templine.trimAscii()
        let matcher = PATTERN_LINE_REG.matcher(templine)
        let matcherData:MatchData
        match (matcher.find()) {
            case None => return None
            case Some(matcher) => matcherData = matcher
        }
        if (matcherData.groupNumber() < 3) {
            return None
        }

        let times = matcherData.matchStr(0)
        var text: String = templine.replace(times, "")

        if (text.trimAscii().size == 0) {
            return None
        }
        var min = 0
        var sec = 0
        try {
        min = Int64.parse(matcherData.matchStr(1))
        sec = Int64.parse(matcherData.matchStr(2))
        } catch (e: Exception) {
        Hilog.info(0,"lrcview","Exception "+ e.toString())
            }
        var milString = matcherData.matchStr(3)


        var mil = Int64.parse(milString)
        if (Int64(milString.size) == 2) {
            mil = mil * 10
        }
        var time = min * MINUTE_IN_MILLIS + sec * SECOND_IN_MILLIS + mil
        lrcEntry = LrcEntry(time, text)
        lrcEntry.setShowTime((matcherData.matchStr(1)) + ":" + (matcherData.matchStr(2)))

        return lrcEntry
    }


    /**
     * 生成UUID
     */
    private static func getUUID(): String {
        let hexDigits = "0123456789abcdef".toRuneArray()
        let uuid = Array<Rune>(36, item: r'0')
        for (i in 0..36) {
            uuid[i] = hexDigits[Random().nextInt64(4)]
        }
        uuid[14] = r'4'
        uuid[19] = hexDigits[(Int64(UInt32(uuid[19])) & 0x3) | 0x8]
        uuid[8] = r'-'
        uuid[13] = r'-'
        uuid[18] = r'-'
        uuid[23] = r'-'
        return String(uuid)
    }
}
