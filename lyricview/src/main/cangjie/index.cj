/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package lyricview

internal import ohos.base.*
internal import ohos.hilog.Hilog
internal import lyricview.bean.*

internal import std.collection.ArrayList

public enum AlignMode  {
    | Left
    | Center

    public func toString(): String {
        match (this) {
            case Left => "Left"
            case Center => "Center"
        }
    }
}