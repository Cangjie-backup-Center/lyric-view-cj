/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview

/**
 * The helper to get lyric line by media position.
 */
public class LyricHelper {
    private var currentIndex = 0
    private var currentLyric = ""
    private var lrcList: ArrayList<LyricLine> =  ArrayList<LyricLine>()

    private func getIndex(position: Int64): Int64 {
        let first = this.lrcList[0].getBeginTime()
        if (position < first) {
            return 0
        }
        let last = this.lrcList[this.lrcList.size - 1].getBeginTime()
        if (position > last) {
            return this.lrcList.size - 1
        }
        for (i in 0..this.lrcList.size - 1) {
            let line = this.lrcList[i]
            if (position >= line.getBeginTime() && position < line.getNextTime()) {
                return i
            }
        }
        return this.currentIndex
    }

    /**
     * Setup the lyric list.
     * @param data The lyric data.
     */
    public func setLyricData(data: Lyric) {
        this.lrcList = data.getLyricList()
        this.currentIndex = 0
        this.currentLyric = ""
    }

    /**
     * Get the lyric text from current media progress.
     * @param position The position of the player.
     * @returns The lyric text current time.
     */
    public func getLyric(position: Int64): String {
        if (this.lrcList.size == 0) {
            return ""
        }
        let index = this.getIndex(position)
        if (index != this.currentIndex) {
            Hilog.error(0x000000, "lyricview", "next line=${index}")
            this.currentLyric = this.lrcList[index].getText()
            this.currentIndex = index
        }
        return this.currentLyric
    }
}