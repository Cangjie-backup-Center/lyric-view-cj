/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.parse

public class FileParser <: IParser {
    private let parser = LyricParser()

    public func parse(source: String, abilityContext!: ?AbilityContext): Lyric {
        let resule: Array<String> = this.parseFileToString(source, abilityContext)
        return this.parser.parse(resule)
    }

    public func parse(mainLyrFile: String, secondLyrFile: String, abilityContext!: ?AbilityContext): Lyric {
        let mainLyr: Array<String> = this.parseFileToString(mainLyrFile, abilityContext)
        let secondLyr: Array<String> = this.parseFileToString(secondLyrFile, abilityContext)
        return this.parser.parse(mainLyr, secondLyr)
    }

    private func parseFileToString(file: String, abilityContext: ?AbilityContext): Array<String> {
        var lrcArray = Array<String>()
        if(let Some(context) <- abilityContext) {
            let resourceManager = ResourceManager.getResourceManager(getStageContext(context))
            let value: Array<UInt8> = resourceManager.getRawFileContent(file)
            var lrc: String = unsafe { String.fromUtf8Unchecked(value)}

            let isCR = lrc.indexOf("\r").isSome() && lrc.indexOf("\n").isNone() // mac
            let isLF = lrc.indexOf("\n").isSome() && lrc.indexOf("\r").isNone()// unix
            let isCRLF = lrc.indexOf("\r\n").isSome() // windows

            if (isCR) {
                Hilog.warn(0x000000, "lyric", "isCR mac")
                lrcArray = lrc.split("\r")
            } else if (isLF) {
                Hilog.warn(0x000000, "lyric", "isLF unix")
                lrcArray = lrc.split("\n")
            } else if (isCRLF) {
                Hilog.warn(0x000000, "lyric", "isCRLF windows")
                lrcArray = lrc.split("\r\n")
            } else {
                lrcArray = [lrc]
            }
            return lrcArray
        }
        return lrcArray
    }
}