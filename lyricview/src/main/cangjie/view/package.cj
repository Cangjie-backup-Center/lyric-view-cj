/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.view
internal import ohos.base.*
internal import ohos.hilog.Hilog
internal import lyricview.bean.*
internal import std.sync.*
internal import std.math.*
internal import ohos.component.*
internal import ohos.state_manage.*

internal import std.collection.ArrayList

public enum AlignMode  {
    | Left
    | Center

    public func toString(): String {
        Hilog.info(0x000001, "-----AlignMode-toString-----", "-----AlignMode-toString------")
        match (this) {
            case Left => "Left"
            case Center => "Center"
        }
    }
}