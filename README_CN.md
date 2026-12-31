[English](README.md) | **中文**

<div align="center">
  <a href="https://mlslabs.com.cn/"><img src="Media/image/mlslabs.png" height="126" alt="MLSLabs"></a>
  <p><strong>MLSLabsRenderer-Pro （Unity 3D 高斯渲染插件）</strong></p>
  <p><a href="https://mls4dlive.cn/"><strong>官方网站 · mls4dlive</strong></a></p>
  <p>面向 Unity URP 和 HDRP 的高性能 3D 高斯泼溅与 4D 体积视频插件。<br>使用原生 Tile 渲染管线实时显示高斯场景，通过 Timeline 控制体积视频播放。</p>
  <p><img src="Media/image/unity-6000.6.svg" alt="Unity 6000.6"> <img src="Media/image/3dgs.svg" alt="Topic 3DGS"> <img src="Media/image/4dgs.svg" alt="Topic 4DGS"> <img src="Media/image/platform.svg" alt="Platform Windows + Android"> </p>
  <p>
<a href="#downloads"><strong>下载与安装包</strong></a> •
<a href="https://www.bilibili.com/video/BV1NcUTziETV/"><strong>教学视频（Unity）</strong></a> •
<a href="docs/Manual_CN.md"><strong>使用手册</strong></a> •
<a href="docs/Android_CN.md"><strong>Android 打包指南</strong></a> •
<a href="#docs"><strong>文档</strong></a> •
<a href="#installation"><strong>安装</strong></a> •
<a href="https://discord.com/channels/1485158006705623062/1485158007464788133"><strong>Discord 社区</strong></a>
  </p>
  <a href="Media/video/unity-demo.mp4"><img src="Media/image/unity-demo.gif" width="720" alt="播放 Unity 4DGS 演示视频"></a>
  <p>
<a href="#application-cases"><strong>应用案例</strong></a> •
<a href="#introduction"><strong>简介</strong></a> •
<a href="#features"><strong>核心特性</strong></a> •
<a href="#project-structure"><strong>项目结构</strong></a> •
<a href="#roadmap"><strong>路线图</strong></a> •
<a href="#release-notes"><strong>版本记录</strong></a>
  </p>
</div>

---

<a name="application-cases"></a>

## 3DGS 与 4DGS 应用案例

[观看案例视频 · 4DGS 与 VR 电影制作](https://youtu.be/wN7Sm6GbV7U)

---

<a name="introduction"></a>

## 简介

**MLSLabsRenderer-Pro** 由[马栏山音视频实验室](https://mlslabs.com.cn/)开发，面向在 Unity 中制作三维重建场景、体积视频和沉浸式体验的团队。插件将静态高斯模型和逐帧采集的动态序列作为场景对象管理，支持在 Scene 视图中定位、旋转、缩放和预览。

插件通过 URP Renderer Feature 或 HDRP Custom Pass 接入相机渲染流程。原生渲染器按屏幕分块处理高斯点，播放器负责帧序列预取与缓存。制作动态镜头时，可以把体积视频、相机运动和场景动画放在同一条时间轴上。

---

<a name="project-structure"></a>

## 项目结构

```text
MLSLabsGaussianSplattingRenderer-Unity/
├── Media/image/
├── Packages/com.mlslabs.mlslabsrender-pro/
│   ├── Editor/
│   ├── Runtime/
│   └── package.json
├── TestData/ply/README.md
├── docs/
├── README.md
└── README_CN.md
```

## 仓库结构

在 [Packages](Packages/com.mlslabs.mlslabsrender-pro/) 中可以找到编辑器工具、运行时组件和原生库。文档截图位于 docs/images，首页素材位于 Media/image。

- [Unity User Guide](docs/Manual.md) · [Unity 使用手册](docs/Manual_CN.md)
- [Android Build Guide](docs/Android.md) · [Android 打包指南](docs/Android_CN.md)

<a name="features"></a>

### 核心特性

- **高性能静态 3DGS**　支持实时渲染标准 PLY 模型。在 NVIDIA GeForce RTX 5070 上以 4K 分辨率渲染 500 万个高斯点时，URP 可达 130+ FPS，HDRP 可达 100+ FPS。

<img src="Media/image/WenChangGe.png" width="1000" alt="Unity 中的文昌阁 3DGS 渲染效果">

- **动态 4DGS 播放**　按文件名数字顺序加载 PLY 或 SOG 帧序列，支持循环、源帧率控制和首帧预览。在 NVIDIA GeForce RTX 5070 上播放每帧 10 万个高斯点的序列时，渲染帧率可达 500+ FPS。
- **Timeline 集成**　将 Splat Player 绑定到 Splat Timeline Track。拖动片段设定播放区间，用 Source Frame Offset 指定素材起始帧。
- **压缩模型**　支持 SPZ 和单文件 SOG 静态模型。SOG v2/v3 读取无损 WebP 数据，可减少模型分发时的存储占用。
- **Android 移动端**　支持Android设备渲染高斯，25万+高斯点，60+ FPS（在REDMI K80上测试）。
- **VR 头显**　PICO 4 Ultra Enterprise 一体机渲染 25 万个以上高斯点时可达 45+ FPS，也支持 PC 串流播放。

---

<a name="downloads"></a>

## 下载与示例

[查看 Unity 插件目录](Packages/com.mlslabs.mlslabsrender-pro/) · [离线安装包使用说明](docs/Installation.md) · [下载测试数据](TestData/ply/README.md)

**Pro 1.0.3 · Unity 6000.6 · URP / HDRP 17.6.0** · [Tag](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-Unity/tree/Pro_v1.0.3_Unity6000.6) · [Releases](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-Unity/releases)

DX11 兼容模式要求显卡与驱动支持 Direct3D 12、Shader Model 6 和跨 API 共享围栏。

<a name="docs"></a>

## 使用文档

下载并解压仓库，保留完整的 [UPM 插件目录](Packages/com.mlslabs.mlslabsrender-pro)。本地安装后，请将该目录保留在原位置。

### 1. 环境要求

**显卡与设备要求**

- **操作系统**: Windows 10 或 11 (64位)
- **Unity版本**: 6000.6（URP 或 HDRP 17.6.0）
- **图形 API**: DirectX 11、DirectX 12 或 Vulkan。
- **显卡**: 需支持 DirectX 11 的以下系列或更新型号：
  - **NVIDIA**: GeForce RTX 20 系列及以上。
  - **AMD**: Radeon RX 6000 系列及以上。
  - **移动端（Android）**: Mali-G68/G71/G72/G76/G77/G78/G7xx 系列，或 Adreno 5xx/6xx/7xx 系列。

<a name="installation"></a>

### 2. 安装

1. 在 Unity 中打开 **Window → Package Manager**。
2. 点击 **+ → Install package from disk…**，选择 [package.json](Packages/com.mlslabs.mlslabsrender-pro/package.json)。
3. 等待编译完成，点击 **MLS → Add 3DGS from File…**，选择下载的 PLY 文件，在 Scene 视图查看模型。

已有 .tgz 或 .unitypackage 时，请参阅[安装指南](docs/Installation.md)。同一工程只选一种安装方式。

### 3. 使用手册与打包指南

- **使用手册** · [English](docs/Manual.md) · [简体中文](docs/Manual_CN.md)
- **Android 打包指南** · [English](docs/Android.md) · [简体中文](docs/Android_CN.md)
- **快速入门** · [English](docs/Tutorial.md) · [简体中文](docs/Tutorial_CN.md)

### 4. 组件与参数

[播放器、时间轴与渲染设置](docs/Components.md)

**渲染参数**　通过 MLS → Gaussian Splat Options 调整饱和度、对比度和移动端渲染选项。Render After Volume Effects 控制高斯渲染与 URP 后处理的先后顺序。

---

<a name="roadmap"></a>

## 路线图（专业版）

以下为待确认的研发方向，尚未确定发布版本。

- [ ] **高级光照**　评估点光源、平行光和自阴影对高斯场景的影响。
- [ ] **移动端性能**　对比不同视野边缘采样设置下的画质与双眼渲染耗时。

---

<a name="release-notes"></a>

## 版本记录

**Pro 1.0.3 · Unity 6000.6 · URP / HDRP 17.6.0**

1. **Windows 渲染**　使用 NVIDIA GeForce RTX 5070 在 4K 分辨率下渲染 500 万个高斯点，URP 可达 130+ FPS，HDRP 可达 100+ FPS。
2. **VR 渲染**　PICO 4 Ultra 渲染十万级高斯点时可达 60+ FPS。
3. **菜单与设置**　新增原始画质、均衡和高性能三档画质预设，支持自定义渲染参数。优化了中英文参数说明和模型属性面板。

**Pro 1.0.2 · Unity 6000.6 · URP / HDRP 17.6.0**

1. 新增 Unity 2022.3 和 Unity 2021.3 的 URP 支持。
2. 新增 Unity 6000.6、2022.3 和 2021.3 的 HDRP 支持。
3. 新增 Windows DirectX 11 图形 API 支持。

**Pro 1.0.1 · Unity 6.6 · URP 17**

1. **静态模型**　通过 MLS 菜单导入 PLY、SOG 和 SPZ，使用 Transform 调整场景中的位置、旋转和缩放。
2. **体积视频**　批量选择序列帧，通过 Splat Player 或 Timeline 设定播放时机。
3. **资源管理**　导入的模型随 StreamingAssets 目录打包，支持将 Windows 构建输出复制到其他电脑运行。
4. **平台适配**　Windows x64 使用 Vulkan 或 Direct3D 12，PICO 使用 Android ARM64 和 Vulkan。
5. **账号与水印**　Windows 编辑器登录后，有效会员通过联网验证可隐藏水印。

<!-- 在此补充历史版本号、性能变化、功能更新、兼容性及修复记录。 -->
