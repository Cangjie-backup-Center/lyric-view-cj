/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.bean

public class Lyric {
    private var artist: String = ""
    private var title: String = ""
    private var album: String = ""
    private var by: String = ""
    private var offset: Int64 = 0
    private var lyricList: ArrayList<LyricLine> = ArrayList<LyricLine>()

    protected init(){}

    protected init(artist: String, title: String, album: String, by: String, offset: Int64, lyricList: ArrayList<LyricLine>) {
        this.artist = artist
        this.title = title
        this.album = album
        this.by = by
        this.offset = offset
        this.lyricList = lyricList
    }

    public func getArtist(): String {
        return this.artist
    }
    public func getTitle(): String {
        return this.title
    }
    public func getAlbum(): String {
        return this.album
    }
    public func setTitle(title:String): Unit {
        this.title = title
    }
    public func getBy(): String {
        return this.by
    }
    public func getOffset(): Int64 {
        return this.offset
    }
    public func getLyricList(): ArrayList<LyricLine> {
        return this.lyricList
    }
    public func setLyricList(lyricLines: ArrayList<LyricLine>): Unit {
        this.lyricList.add(all: lyricLines);
    }
}