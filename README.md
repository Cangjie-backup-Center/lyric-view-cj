<div align="center">
<h1>lrcview-cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.56.4-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

#### 介绍
    该组件是一个可关联音乐播放器的自定义歌词组件

### 特性

- 🚀 可关联音乐播放器的自定义歌词组件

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


## 约束与限制

1. 当前基于 deveco-studio-5.0.3.910 版本实现

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。


    