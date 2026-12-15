[首页](../README_CN.md) · [English](Android.md) · [Unity 使用手册](Manual_CN.md)

# MLSLabsRenderer-Pro · PICO VR APK 打包指南

> 本手册基于 1.0.1。使用解压目录时请参阅[本地安装说明](Installation.md)。

[开始前准备](#section-1) · [1. 安装 Android 组件](#section-2) · [2. 新建或准备 VR 工程](#section-3) · [3. 配置 Android 构建与 XR](#section-4) · [4. 导入高斯泼溅素材](#section-5) · [将 PLY 随 APK 打包](#section-6) · [5. 配置 Android 并生成 APK](#section-7) · [6. 在 PICO 头显上安装并测试](#section-8) · [在头显里验证](#section-9)

本教程演示如何将使用 MLSLabsRenderer-Pro-1.0.1 的 Unity URP 场景打包为 Android APK，并在 PICO 头显上验证 3DGS 和 4DGS。

<a name="section-1"></a>

## 开始前准备

- Windows 电脑、Unity 6.6（示例为 6000.6.8f1）和 URP 17.6。

- MLSLabsRenderer-Pro-1.0.1 安装包、可用于测试的高斯素材。

- PICO 头显、一根 USB 数据线，以及与头显型号兼容的 PICO OpenXR SDK。

<a name="section-2"></a>

## 1. 安装 Android 组件

在 Unity Hub → 安装 找到当前工程使用的 Unity 编辑器，点击齿轮或更多菜单，选择 添加模块，入口见图一。

![图一　在 Unity Hub 打开添加模块菜单](images/Android/01.png)

*图一　在 Unity Hub 打开添加模块菜单*

勾选 Android Build Support，展开后同时勾选 Android SDK & NDK Tools 和 OpenJDK（勾选项可对照图二），等待安装完成。

![图二　勾选 Android 构建组件](images/Android/02.png)

*图二　勾选 Android 构建组件*

<a name="section-3"></a>

## 2. 新建或准备 VR 工程

新建工程时选择 Universal 3D 模板（图三）。用 Window → Package Manager 安装 MLSLabsRenderer-Pro-1.0.1 和适用于目标设备的 PICO OpenXR SDK。

![图三　选择 Universal 3D 模板](images/Android/03.png)

*图三　选择 Universal 3D 模板*

安装 MLSLabsRenderer-Pro-1.0.1 和适用于目标设备的 PICO OpenXR SDK（如果发现PICO SDK报错，PICO OpenXR SDK在Unity6.6需要在SDK的\SpatialAudio\Runtime.cs修改GetInstanceID()为GetEntityId().ToString()，安装完成后重启unity）安装结果可在 Package Manager 中核对，界面见图四。

![图四　在 Package Manager 核对插件与 PICO SDK](images/Android/04.png)

*图四　在 Package Manager 核对插件与 PICO SDK*

<a name="section-4"></a>

## 3. 配置 Android 构建与 XR

打开 File → Build Profiles（图五），选择或添加 Android 配置（图六），点击 Switch Profile，确认 Android 显示 Active（图七）。

![图五　打开 Build Profiles](images/Android/05.png)

*图五　打开 Build Profiles*

![图六　添加 Android 构建配置](images/Android/06.png)

*图六　添加 Android 构建配置*

![图七　切换并启用 Android 配置](images/Android/07.png)

*图七　切换并启用 Android 配置*

打开 Edit → Project Settings（入口见图八） → XR Plug-in Management → Android，勾选 Initialize XR on Startup 和 OpenXR（图九），启用 PICO XR 功能组。按头显型号添加手柄交互配置，并检查 Project Validation。也可从 PICO 菜单打开 Portal（图十），查看 SDK 配置检查结果（图十一）。

![图八　打开 Project Settings](images/Android/08.png)

*图八　打开 Project Settings*

![图九　启用 Android 的 XR 加载器](images/Android/09.png)

*图九　启用 Android 的 XR 加载器*

![图十　从 PICO 菜单打开 Portal](images/Android/10.png)

*图十　从 PICO 菜单打开 Portal*

![图十一　检查 PICO SDK 项目配置](images/Android/11.png)

*图十一　检查 PICO SDK 项目配置*

在启动场景放入 XR Origin 和跟随头部的相机。需要手柄时，使用带手柄的 XR Origin 或接入工程自己的控制器配置，PICO SDK提供了手柄创建DEMO，但是需要把自带的重力取消。手柄跟踪的添加入口见图十二，添加后可对照图十三检查 Hierarchy 中的 XR Origin。

![图十二　通过 PICO Building Blocks 添加手柄跟踪](images/Android/12.png)

*图十二　通过 PICO Building Blocks 添加手柄跟踪*

![图十三　检查场景中的 XR Origin](images/Android/13.png)

*图十三　检查场景中的 XR Origin*

在图十四标出的 Gravity Provider 中取消勾选 Use Gravity，即可关闭重力。

![图十四　关闭 Gravity Provider 的重力选项](images/Android/14.png)

*图十四　关闭 Gravity Provider 的重力选项*

应用移动时，可对照图十五检查 Dynamic Move Provider 的移动输入设置。

![图十五　检查 Dynamic Move Provider 的移动配置](images/Android/15.png)

*图十五　检查 Dynamic Move Provider 的移动配置*

<a name="section-5"></a>

## 4. 导入高斯泼溅素材

<a name="section-6"></a>

### 将 PLY 随 APK 打包

在顶部 MLS 菜单选择 Add 3DGS from File… 导入一个 PLY、SPZ 或 SOG 模型，或选择 Add 4DGS from PLY or SOG Files… 多选序列帧。导入后，Hierarchy 中会出现带 Splat Player 的对象。以下以单个静态模型为例，将 000000.ply 放入工程的 Assets/StreamingAssets 文件夹，见图十六。

![图十六　将 PLY 放入 StreamingAssets](images/Android/16.png)

*图十六　将 PLY 放入 StreamingAssets*

在启动场景中选中带有 Splat Player 的 3DGS 对象。将 Source Path 填为 000000.ply，并将 Android Source Path 填为 streamingassets://000000.ply，见图十七。

![图十七　在 Splat Player 设置 APK 内的 PLY 路径](images/Android/17.png)

*图十七　在 Splat Player 设置 APK 内的 PLY 路径*

按第五节构建 APK，再用 Build And Run 或第六节的安装步骤在头显上启动。模型应随应用出现。

<a name="section-7"></a>

## 5. 配置 Android 并生成 APK

打开 Edit → Project Settings（图十八） → Player → Android → Other Settings（图十九）。在 Rendering 关闭 Auto Graphics API，在 Graphics APIs 中只保留 Vulkan，设置可对照图二十。

![图十八　从 Edit 菜单进入项目设置](images/Android/18.png)

*图十八　从 Edit 菜单进入项目设置*

![图十九　打开 Android Player 的 Other Settings](images/Android/19.png)

*图十九　打开 Android Player 的 Other Settings*

![图二十　关闭自动图形 API 并保留 Vulkan](images/Android/20.png)

*图二十　关闭自动图形 API 并保留 Vulkan*

在 Configuration 把 Scripting Backend 设为 IL2CPP（图二十一），在 Target Architectures 勾选 ARM64（图二十二）。在 Identification（图二十三） 填写包名，例如 com.mlslabs.testvr。SDK API 级别按目标头显、已安装的 SDK 和发布渠道要求配置。

![图二十一　将脚本后端设为 IL2CPP](images/Android/21.png)

*图二十一　将脚本后端设为 IL2CPP*

![图二十二　选择 ARM64 架构](images/Android/22.png)

*图二十二　选择 ARM64 架构*

![图二十三　设置应用包名和 SDK 级别](images/Android/23.png)

*图二十三　设置应用包名和 SDK 级别*

确认 XR 相机实际使用的 URP Renderer 启用了 MLSLabs Splat Render Feature，并检查当前质量档是否使用了另一套 URP Asset。在 MLS → Gaussian Splat Options（图二十四） 可检查 Tile Raster 是否勾选，对应开关见图二十五。

![图二十四　打开 Gaussian Splat Options](images/Android/24.png)

*图二十四　打开 Gaussian Splat Options*

![图二十五　检查 Tile Raster 与移动端优化](images/Android/25.png)

*图二十五　检查 Tile Raster 与移动端优化*

Tile Mobile Optimizations是针对移动设备做的优化，可在对视觉效果影响较小的前提下提升帧率。

回到 File → Build Profiles → Android。在当前配置的 Scene List（添加入口见图二十六） 加入并启用 VR 场景，将启动场景放在第一位（图二十七）。

![图二十六　在构建配置中添加 Scene List](images/Android/26.png)

*图二十六　在构建配置中添加 Scene List*

![图二十七　启用要打包的 VR 场景](images/Android/27.png)

*图二十七　启用要打包的 VR 场景*

点击 Build（图二十八） 并保存为 APK；如果 Unity Console 显示 Gradle 无法解析 :launcher:releaseRuntimeClasspath，同时出现 dl.google.com 连接失败或超时，说明 Gradle 无法从 Google Maven 获取构建依赖。可在网络恢复后重新构建。如果本机已缓存所需依赖，也可勾选 Export Project 导出 Gradle 工程，再使用 --offline 执行 :launcher:assembleRelease 生成 APK。

![图二十八　确认导出选项并构建 APK](images/Android/28.png)

*图二十八　确认导出选项并构建 APK*

<a name="section-8"></a>

## 6. 在 PICO 头显上安装并测试

在头显开启开发者模式和 USB 调试，用 USB 数据线连接电脑。头显弹出授权窗口时，允许当前电脑调试。

可在 Unity 的 Android 构建配置中使用 Build And Run（图二十九） 安装并运行。

![图二十九　用 Build And Run 安装并启动](images/Android/29.png)

*图二十九　用 Build And Run 安装并启动*

已有 APK 时，在 APK 所在目录打开终端，用以下命令检查设备并安装。

~~~text
adb devices
adb install -r "MyVRProject.apk"
~~~

也可直接将apk安装包传输至头显存储中进行安装。

<a name="section-9"></a>

### 在头显里验证

![图三十　在 PICO 头显中查看高斯模型](images/Android/30.jpg)

*图三十　在 PICO 头显中查看高斯模型*

查看头部转动时画面是否正确跟随，再确认静态 3DGS 可见、4DGS 会逐帧播放。头显中的画面可参考图三十一。若能看到 XR 场景但模型空白，先检查 Android 路径、文件名和读取权限，再查 Vulkan 和 URP Renderer Feature。若打开的是旧场景，检查当前 Android 配置的 Scene List。

[首页](../README_CN.md) · [English](Android.md) · [Unity 使用手册](Manual_CN.md)
