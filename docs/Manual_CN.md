[首页](../README_CN.md) · [English](Manual.md) · [Android 打包指南](Android_CN.md)

# MLSLabsRenderer-Pro · Unity 使用手册

> 本手册基于 1.0.1。使用解压目录时请参阅[本地安装说明](Installation.md)。

[简介](#section-1) · [快速入门](#section-2) · [系统要求](#section-3) · [插件下载与安装](#section-4) · [示例数据](#section-5) · [在 Unity 项目中使用](#section-6) · [新建工程](#section-7) · [中英文切换](#section-8) · [账号登录](#section-9) · [导入静态高斯泼溅模型](#section-10) · [导入动画高斯泼溅（4DGS／体积视频）模型](#section-11) · [通过 Unity Timeline 控制播放](#section-12) · [Windows 平台打包](#section-13) · [渲染与加载设置](#section-14)

<a name="section-1"></a>

## 简介

MLSLabsRenderer-Pro-1.0.1 是马栏山音视频实验室开发的 Unity URP 插件，可在场景中渲染静态 3D 高斯泼溅模型，也可播放逐帧高斯序列。

- 静态 3DGS  读取 PLY、SPZ 和 SOG 模型。

- 动态 4DGS  播放 PLY 或 SOG 帧序列，支持按源帧率播放和循环。

- Timeline 集成  使用高斯轨道和片段安排播放时间与起始帧。

- 平台支持  支持 Windows x64 和使用 Vulkan 的 PICO Android ARM64。

<a name="section-2"></a>

## 快速入门

<a name="section-3"></a>

### 系统要求

- Unity 编辑器  Unity 6.6（6000.6.8f1）。

- 工程依赖  Universal Render Pipeline 17.6.0，Timeline 6.6.0。

- 图形 API  Windows 使用 Vulkan 或 Direct3D 12，PICO Android 使用 Vulkan。

<a name="section-4"></a>

### 插件下载与安装

**1.** 取得 MLSLabs 提供的 MLSLabsRenderer-Pro-1.0.1 签名安装包（.tgz）。

**2.** 在 Unity 中打开 Window → Package Management → Package Manager（入口见图一）。

![图一　打开 Package Manager](images/Manual/01.png)

*图一　打开 Package Manager*

**3.** 点击左上角的＋，选择 Install package from tarball…（图二），选中插件包（文件选择窗口见图三）。

![图二　选择从压缩包安装](images/Manual/02.png)

*图二　选择从压缩包安装*

![图三　选择插件压缩包](images/Manual/03.png)

*图三　选择插件压缩包*

**4.** 若出现第三方来源提示，核对发布方和下载来源后，点击 Install Anyway。安装完成后，可在插件详情页核对签名信息，界面见图四。

![图四　插件详情与签名信息](images/Manual/04.png)

*图四　插件详情与签名信息*

**5.** 确认项目使用 URP。若切换了图形 API，或替换了已加载的原生插件，请重启 Unity。

<a name="section-5"></a>

### 示例数据

建议到 [Ply TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply/data_download_link.md) 下载静态 PLY 文件，到 [Ply Sequence TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply_sequence/data_download_link.md) 下载 PLY 序列文件。下载后，可通过本插件将文件导入 Unity 进行实时渲染。

<a name="section-6"></a>

## 在 Unity 项目中使用

打开 URP 工程和目标场景。插件安装后会尝试为当前 URP 添加 MLSLabs Splat Render Feature 。可在 URP Renderer 的 Renderer Features 列表中检查。

<a name="section-7"></a>

### 新建工程

新建工程时选择图五框出的 Universal 3D 模板。

![图五　选择 Universal 3D 模板](images/Manual/05.png)

*图五　选择 Universal 3D 模板*

<a name="section-8"></a>

### 中英文切换

插件安装后可根据Unity使用的语言进行中英文切换。

<a name="section-9"></a>

### 账号登录

Windows 编辑器登录入口位于 MLS → MLS Labs 账号（图六）。在图七的登录窗口完成联网鉴权且会员有效时，水印会隐藏。

![图六　打开 MLS Labs 账号菜单](images/Manual/06.png)

*图六　打开 MLS Labs 账号菜单*

![图七　账号登录窗口](images/Manual/07.png)

*图七　账号登录窗口*

<a name="section-10"></a>

### 导入静态高斯泼溅模型

点击顶部工具栏的 3DGS 按钮（图八），也可以使用 MLS → Add 3DGS from File…（图九）。

![图八　工具栏上的 3DGS 导入按钮](images/Manual/08.png)

*图八　工具栏上的 3DGS 导入按钮*

![图九　MLS 菜单中的 3DGS 导入命令](images/Manual/09.png)

*图九　MLS 菜单中的 3DGS 导入命令*

在图十的文件窗口中选择 .ply、.spz 或 .sog 文件。

![图十　选择静态模型文件](images/Manual/10.png)

*图十　选择静态模型文件*

导入后，Unity会复制一份ply文件位于\Assets\StreamingAssets\Splats目录下，Hierarchy 会出现带 Splat Player 的对象（图十一）。选中对象后按 F，可在 Scene 视图聚焦。

![图十一　导入后的静态模型与场景对象](images/Manual/11.png)

*图十一　导入后的静态模型与场景对象*

使用 Transform 调整位置、旋转和缩放。通过菜单导入的对象默认绕 X 轴旋转 180°，X 轴缩放为 −1。也可手动创建 GameObject，添加 Splat Player，再在 Source Path 填入模型文件路径。

<a name="section-11"></a>

### 导入动画高斯泼溅（4DGS／体积视频）模型

点击顶部工具栏的 4DGS 按钮（图十二），也可以使用 MLS → Add 4DGS from PLY or SOG Files…（图十三）。

![图十二　工具栏上的 4DGS 导入按钮](images/Manual/12.png)

*图十二　工具栏上的 4DGS 导入按钮*

![图十三　MLS 菜单中的 4DGS 导入命令](images/Manual/13.png)

*图十三　MLS 菜单中的 4DGS 导入命令*

参考图十四，在同一目录多选 PLY 或 SOG 帧文件，例如 frame_0001.ply、frame_0002.ply。插件按文件名的数字顺序排列所选帧。

![图十四　批量选择序列帧文件](images/Manual/14.png)

*图十四　批量选择序列帧文件*

选择导入后生成的对象（图十五），在 Splat Player 中查看 Sequence Files。编辑模式可预览第一帧。

![图十五　导入后的序列对象与首帧预览](images/Manual/15.png)

*图十五　导入后的序列对象与首帧预览*

按素材设定 Sequence Fps。启用 Play On Start 后，点击 Unity 顶部的 Play 即可播放。用 Loop 控制是否循环。这些选项集中在图十六框出的区域。

![图十六　序列播放设置](images/Manual/16.png)

*图十六　序列播放设置*

<a name="section-12"></a>

### 通过 Unity Timeline 控制播放

选择要添加 Timeline 的对象，打开 Window → Sequencing → Timeline（图十七），为 Playable Director 创建或关联 Timeline 资产。如果需要新建资产，点击 Timeline 窗口里的 Create（图十八），再在保存窗口确认路径（图十九）。

![图十七　打开 Timeline 窗口](images/Manual/17.png)

*图十七　打开 Timeline 窗口*

![图十八　创建 Timeline 资产](images/Manual/18.png)

*图十八　创建 Timeline 资产*

![图十九　保存 Timeline 资产](images/Manual/19.png)

*图十九　保存 Timeline 资产*

添加 Splat Timeline Track（添加菜单见图二十），将场景中的 Splat Player 拖入轨道的绑定槽（图二十一）。也可以用图二十二中的对象选择器完成绑定。

![图二十　添加 Splat Timeline Track](images/Manual/20.png)

*图二十　添加 Splat Timeline Track*

![图二十一　轨道的 Splat Player 绑定槽](images/Manual/21.png)

*图二十一　轨道的 Splat Player 绑定槽*

![图二十二　在对象选择器中绑定播放器](images/Manual/22.png)

*图二十二　在对象选择器中绑定播放器*

右键轨道，在轨道上添加 Splat Timeline Clip（图二十三），设置片段开始位置和长度（图二十四）。用 Source Frame Offset 指定要跳过的源帧数，0 表示从第一帧开始。

![图二十三　添加 Splat Timeline Clip](images/Manual/23.png)

*图二十三　添加 Splat Timeline Clip*

![图二十四　调整 Timeline 片段的位置和长度](images/Manual/24.png)

*图二十四　调整 Timeline 片段的位置和长度*

![图二十五　Playable Director 播放设置](images/Manual/25.png)

*图二十五　Playable Director 播放设置*

进入 Unity Play 模式，启动 Playable Director（图二十五），即可按片段时间播放。

<a name="section-13"></a>

### Windows 平台打包

**1.** 在 Edit → Project Settings（图二十六） → Player → Other Settings 中确认 Windows 使用 Vulkan 或 Direct3D 12。Graphics APIs 列表的位置见图二十七。

![图二十六　打开 Project Settings](images/Manual/26.png)

*图二十六　打开 Project Settings*

![图二十七　检查 Windows 图形 API](images/Manual/27.png)

*图二十七　检查 Windows 图形 API*

**2.** 在 File → Build Profiles（入口见图二十八）中选择 Windows（图二十九），加入所需场景。可先打开场景列表（图三十），再用 Add Open Scenes 加入当前场景（图三十一）。

![图二十八　打开 Build Profiles](images/Manual/28.png)

*图二十八　打开 Build Profiles*

![图二十九　选择 Windows 构建平台](images/Manual/29.png)

*图二十九　选择 Windows 构建平台*

![图三十　打开构建场景列表](images/Manual/30.png)

*图三十　打开构建场景列表*

![图三十一　将当前场景加入构建列表](images/Manual/31.png)

*图三十一　将当前场景加入构建列表*

**3.** 确认模型和序列帧已部署到目标机可访问的位置，且 Source Path 或所选帧路径有效，然后点击 Build（图三十二）。

![图三十二　执行 Windows 构建](images/Manual/32.png)

*图三十二　执行 Windows 构建*

**4.** 按上面的 Windows 构建步骤点击 Build。如果程序名为 test66.exe，ply文件为WenChangGe.ply，构建后可在输出目录找到下列文件，见图三十三。

~~~text
test66.exe
test66_Data/StreamingAssets/Splats/WenChangGe/WenChangGe.ply
~~~

![图三十三　Windows 构建输出中的 PLY 文件](images/Manual/33.png)

*图三十三　Windows 构建输出中的 PLY 文件*

**5.** 将整个 Windows 构建输出目录压缩后分发，目录示例见图三十四。验收时在另一台电脑解压，运行test66.exe，确认启动后能看到模型。

![图三十四　分发时需保留的 Windows 构建输出目录](images/Manual/34.png)

*图三十四　分发时需保留的 Windows 构建输出目录*

<a name="section-14"></a>

### 渲染与加载设置

从 MLS 菜单打开 Gaussian Splat Options（图三十五），就能在图三十六的面板里调整渲染和颜色设置。

![图三十五　打开 Gaussian Splat Options](images/Manual/35.png)

*图三十五　打开 Gaussian Splat Options*

![图三十六　高斯渲染与颜色设置面板](images/Manual/36.png)

*图三十六　高斯渲染与颜色设置面板*

- Tile Mobile Optimizations：启用 Tile 优化，减少空 Tile 的着色开销，并启用外围抽稀设置。

- Tile Peripheral Level：控制画面外围的高斯抽稀程度。0 关闭抽稀，3 抽稀最强，画面中心不受影响。

- Tile Slice Splats：设置长 Tile 列表每段处理的高斯数量，0 关闭分段。PICO 的 Tile Stable GPU 使用独立的分段设置。

- Tile Keep Opacity：保护不透明度达到阈值的高斯，使其跳过外围抽稀。设为 0 时关闭保护。

- Composite Color  在 Gaussian Splat Options 中调整 Saturation 和 Contrast。

- Render After Volume Effects  在 Project → Settings选中对应的 Renderer，往下找到 Renderer Features，展开 MLSLabs Splat Render Feature。设置高斯与 Volume 后处理的顺序。该开关的位置见图三十七。

![图三十七　设置 Render After Volume Effects](images/Manual/37.png)

*图三十七　设置 Render After Volume Effects*

[首页](../README_CN.md) · [English](Manual.md) · [Android 打包指南](Android_CN.md)
