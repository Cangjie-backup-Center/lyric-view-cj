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
            try {
                let resourceManager = ResourceManager.getResourceManager(getStageContext(context))
                let value: Array<UInt8> = resourceManager.getRawFileContent(file)
                var lrc: String = unsafe { String.fromUtf8Unchecked(value)}

                let isCR = lrc.indexOf("\r").isSome() && lrc.indexOf("\n").isNone() // mac
                let isLF = lrc.indexOf("\n").isSome() && lrc.indexOf("\r").isNone()// unix
                let isCRLF = lrc.indexOf("\r\n").isSome() // windows

                if (isCR) {
                    lrcArray = lrc.split("\r")
                } else if (isLF) {
                    lrcArray = lrc.split("\n")
                } else if (isCRLF) {
                    lrcArray = lrc.split("\r\n")
                } else {
                    lrcArray = [lrc]
                }
                return lrcArray
            } catch (e: Exception) {
                let message = e.message
                Hilog.error(0x000000,"parseFileToString Exception","parseFileToString Exception, message: ${message}.")
            }
        }
        return lrcArray
    }
}