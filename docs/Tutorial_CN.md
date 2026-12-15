# Unity 插件使用指南

[中文首页](../README_CN.md) · [安装方式](Installation.md) · [English](Tutorial.md)

## 查看第一个模型

1. 在 Unity 6000.6.8f1 打开 URP 工程。用 Package Manager 从磁盘安装插件，等待编译结束。
2. 从 [Ply TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply/data_download_link.md) 下载静态 PLY 文件，通过 **MLS → Add 3DGS from File…** 导入，在 Scene 视图查看模型。
3. 通过 **MLS → Gaussian Splat Options → Composite Color** 调节饱和度和对比度。保存场景以保留设置。

## 播放自己的序列

从 [Ply Sequence TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply_sequence/data_download_link.md) 下载 PLY 序列。在 **MLS → Add 4DGS from PLY or SOG Files…** 中多选同一目录下的帧，例如 frame_0001.ply、frame_0002.ply。插件按文件名中的数字排序。编辑模式预览首帧，进入 Play 模式查看动画。

## 用 Timeline 控制播放

在 Splat Player 上关闭 **Play On Start**。新建 **Splat Timeline Track** 并绑定该播放器，添加 **Splat Timeline Clip**。拖动片段边缘调整时长，通过 **Source Frame Offset** 指定起始帧。

## 在 PICO 上运行

宿主工程需配置 XR 运行环境和 XR 相机。切换到 Android，选择 ARM64 和 Vulkan。工具导入的模型存放在 Assets/StreamingAssets/Splats 下。序列首次播放前需要解包，大序列可能需要更长时间。

## 看不到模型时

先检查当前质量档位使用的 Universal Renderer 是否包含 **MLSLabs Splat Render Feature**，再确认相机朝向和图形 API。切换 API 或更新原生库后重启 Unity。Windows 编辑器未登录时会显示登录窗口和水印，有效会员通过联网验证后可隐藏水印。

[随包说明与更多设置](../Packages/com.mlslabs.mlslabsrender-pro/README.md)
