# lrcview-cj

#### 项目介绍
    该组件是一个可关联音乐播放器的自定义歌词组件

#### 项目演示

![demo](./screenshot/demo_1.gif)


##### 基础用法
   ```cangjie
   LrcView(model: LrcViewModel, curPlayTime: Int64);
   
   

   ```   

#### 接口及属性
| **属性**              | **必填** | **说明**                    |
|---------------------| :------: |---------------------------|
| url: LrcViewModel   |    是    | 歌词的配置项目                   |
| curPlayTime: Number |    是    | 当前播放时间，通过@Prop的外部参数控制歌词播放 |


#### 版权和许可信息

```
Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```


    