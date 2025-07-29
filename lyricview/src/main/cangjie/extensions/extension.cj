/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.extensions

public func duration2text(duration: Int64): String {
    let seconds: Int64 = Int64(round(Float64(duration) / 1000.0))
    return seconds2text(seconds)
}

public func seconds2text(seconds: Int64): String {
    let minute: Int64 = seconds / 60
    let second = seconds - minute * 60
    if (second < 10) {
        return "${minute}:0${second}"
    } else {
        return "${minute}:${second}"
    }
}