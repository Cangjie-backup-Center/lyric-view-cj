/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package lyricview.parse

public interface IParser {
    public func parse(source: String, abilityContext!: ?AbilityContext): Lyric

}