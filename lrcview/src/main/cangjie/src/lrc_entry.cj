/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package lrcview

public class LrcEntry {
    private var time: Int64 = 0

    private var text: String

    private var secondText: ?String = None<String>

    private var showTime: ?String = None<String>

    public init(time: Int64, text: String) {
        this.time = time
        this.text = text
    }

    public init(time: Int64, text: String, secondText: String) {
        this.time = time
        this.text = text
        this.secondText = secondText
    }
    public func setTime(time: Int64): Unit {
        this.time = time
    }

    public func getTime(): Int64 {
        return this.time
    }

    public func setText(text: String): Unit {
        this.text = text
    }

    public func getText(): String {
        return this.text
    }

    public func setSecondText(secondText: String): Unit {
        this.secondText = secondText
    }

    public func getSecondText(): ?String {
        return this.secondText
    }

    public func setShowTime(showTime: String): Unit {
        this.showTime = showTime
    }

    public func getShowTime(): ?String {
        return this.showTime
    }

    public func getShowText(): String {
        try {
            let secondTextSome = this.secondText.getOrThrow()
            if (!secondTextSome.isEmpty()){
                return this.text + "\n" + secondTextSome
            } else {
                return this.text
            }
        } catch (e: NoneValueException) {
            return this.text
        }
    }
}
