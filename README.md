**English** | [中文](README_CN.md)

<div align="center">
  <a href="https://mlslabs.com.cn/"><img src="Media/image/mlslabs.png" height="126" alt="MLSLabs"></a>
  <p><strong>MLSLabsRenderer-Pro (3D Gaussian Splatting Unity Plugin)</strong></p>
  <p><a href="https://mls4dlive.cn/"><strong>Official Website · mls4dlive</strong></a></p>
  <p>View 3D Gaussian splats and play 4D volumetric video in Unity URP and HDRP.<br>Sequence clips in Timeline and explore scenes on Windows and PICO.</p>
  <p><img src="Media/image/unity-6000.6.svg" alt="Unity 6000.6"> <img src="Media/image/3dgs.svg" alt="Topic 3DGS"> <img src="Media/image/4dgs.svg" alt="Topic 4DGS"> <img src="Media/image/platform.svg" alt="Platform Windows + Android"> </p>
  <p>
<a href="#downloads"><strong>Downloads</strong></a> •
<a href="https://www.youtube.com/watch?v=TcdkgnEYezU"><strong>Unity tutorial</strong></a> •
<a href="docs/Manual.md"><strong>User Guide</strong></a> •
<a href="docs/Android.md"><strong>Android Guide</strong></a> •
<a href="#docs"><strong>Docs</strong></a> •
<a href="#installation"><strong>Installation</strong></a> •
<a href="https://discord.com/channels/1485158006705623062/1485158007464788133"><strong>Discord</strong></a>
  </p>
  <a href="Media/video/unity-demo.mp4"><img src="Media/image/unity-demo.gif" width="720" alt="Play the Unity 4DGS demo"></a>
  <p>
<a href="#application-cases"><strong>Applications</strong></a> •
<a href="#introduction"><strong>Introduction</strong></a> •
<a href="#features"><strong>Features</strong></a> •
<a href="#project-structure"><strong>Project Structure</strong></a> •
<a href="#roadmap"><strong>Roadmap</strong></a> •
<a href="#release-notes"><strong>Release Notes</strong></a>
  </p>
</div>

---

<a name="application-cases"></a>

## 3DGS & 4DGS Application Cases

[Watch the case study · 4DGS and VR filmmaking](https://youtu.be/wN7Sm6GbV7U)

---

<a name="introduction"></a>

## Introduction

[MaLanShan Audio & Video Laboratory](https://mlslabs.com.cn/) developed **MLSLabsRenderer-Pro** for teams building reconstructed scenes, volumetric video and immersive experiences in Unity. Static splats and animated sequences appear as scene objects that you can frame, rotate and scale in the Scene view.

A URP Renderer Feature or HDRP Custom Pass connects the native renderer to the camera. The renderer groups splats by screen tile, while the player prefetches and caches PLY frames. Use one Timeline to synchronize volumetric clips with camera moves and scene animation.

---

<a name="project-structure"></a>

## Project Structure

~~~text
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
~~~

## Repository layout

The [UPM folder](Packages/com.mlslabs.mlslabsrender-pro/) contains editor tools, runtime components and native libraries. Guide screenshots live in docs/images and homepage assets in Media/image.

- [Unity User Guide](docs/Manual.md) · [Unity 使用手册](docs/Manual_CN.md)
- [Android Build Guide](docs/Android.md) · [Android 打包指南](docs/Android_CN.md)

<a name="features"></a>

### Features

- **High-performance static 3DGS** — At 4K, an NVIDIA GeForce RTX 5070 renders 5 million Gaussian splats at 130+ FPS in URP and 100+ FPS in HDRP.

<img src="Media/image/WenChangGe.png" width="1000" alt="WenChangGe rendered with 3DGS in Unity">

- **Dynamic 4DGS playback** — Play PLY or SOG frames in numeric filename order with first-frame preview, looping and source frame rate control. On an NVIDIA GeForce RTX 5070, sequences with 100,000 splats per frame render at 500+ FPS.
- **Timeline integration** — Bind a Splat Player to a Splat Timeline Track. Trim each clip and set Source Frame Offset to choose the first source frame.
- **Compressed models** — Import SPZ and single-file SOG assets. SOG v2/v3 uses lossless WebP to reduce the storage needed for distribution.
- **Android rendering** — The REDMI K80 renders 250,000+ Gaussian splats at 60+ FPS.
- **Standalone VR** — The PICO 4 Ultra Enterprise renders 250,000+ Gaussian splats at 45+ FPS in standalone mode. PC streaming is also supported.

---

<a name="downloads"></a>

## Downloads and samples

[Unity package](Packages/com.mlslabs.mlslabsrender-pro/) · [Offline installation](docs/Installation.md) · [Download test data](TestData/ply/README.md)

**Pro 1.0.3 · Unity 6000.6 · URP / HDRP 17.6.0** · [Tag](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-Unity/tree/Pro_v1.0.3_Unity6000.6) · [Releases](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-Unity/releases)

DX11 compatibility mode requires a GPU and driver that support Direct3D 12, Shader Model 6 and cross-API shared fences.

<a name="docs"></a>

## Docs

Download and extract the repository. Keep the entire [UPM folder](Packages/com.mlslabs.mlslabsrender-pro) in place after installation.

### 1. Requirements

**Graphics and devices**

- **Operating system** — Windows 10 or 11 (64-bit)
- **Unity** — 6000.6 (URP or HDRP 17.6.0)
- **Graphics API** — DirectX 11, DirectX 12 or Vulkan
- **Desktop graphics** — DirectX 11-capable graphics hardware from the following families or newer
    - **NVIDIA** — GeForce RTX 20 series or later
    - **AMD** — Radeon RX 6000 series or later
- **Android GPUs** — Mali-G68/G71/G72/G76/G77/G78/G7xx or Adreno 5xx/6xx/7xx

<a name="installation"></a>

### 2. Installation

1. Open **Window → Package Manager** in Unity.
2. Choose **+ → Install package from disk…** and select [package.json](Packages/com.mlslabs.mlslabsrender-pro/package.json).
3. After compilation, choose **MLS → Add 3DGS from File…** and open the downloaded PLY file in the Scene view.

For .tgz or .unitypackage files, follow the [installation guide](docs/Installation.md). Use one method per project.

### 3. Manuals and Build Guides

- **User Guide** · [English](docs/Manual.md) · [简体中文](docs/Manual_CN.md)
- **Android Build Guide** · [English](docs/Android.md) · [简体中文](docs/Android_CN.md)
- **Quick start** · [English](docs/Tutorial.md) · [简体中文](docs/Tutorial_CN.md)

### 4. Component Reference

[Player, Timeline and rendering settings](docs/Components.md)

**Rendering controls** — Open MLS → Gaussian Splat Options to adjust saturation, contrast and mobile rendering. Render After Volume Effects controls when splats draw relative to URP post-processing.

---

<a name="roadmap"></a>

## Roadmap (Pro Version)

The following ideas are under review and have no assigned release date.

- [ ] **Advanced lighting** — Evaluate point lights, directional lights and self-shadowing for Gaussian scenes.
- [ ] **Mobile performance** — Compare image quality and stereo frame time across peripheral sampling settings.

---

<a name="release-notes"></a>

## Release Notes

**Pro 1.0.3 · Unity 6000.6 · URP / HDRP 17.6.0**

1. **Windows rendering** — At 4K, an NVIDIA GeForce RTX 5070 renders 5 million Gaussian splats at 130+ FPS in URP and 100+ FPS in HDRP.
2. **VR rendering** — The PICO 4 Ultra renders 100,000+ Gaussian splats at 60+ FPS.
3. **Menus and settings** — Choose Full Quality, Balanced or Performance, or customize individual rendering parameters. This update also improves the model Inspector and parameter descriptions in English and Chinese.

**Pro 1.0.2 · Unity 6000.6 · URP / HDRP 17.6.0**

1. Added URP support for Unity 2022.3 and 2021.3.
2. Added HDRP support for Unity 6000.6, 2022.3 and 2021.3.
3. Added support for DirectX 11 on Windows.

**Pro 1.0.1 · Unity 6.6 · URP 17**

1. **Static assets** — Import PLY, SOG and SPZ from the MLS menu and position them using Transform.
2. **Volumetric video** — Select multiple frames and schedule playback with Splat Player or Timeline.
3. **Asset deployment** — Bundle imported assets under StreamingAssets and distribute the complete Windows build folder.
4. **Platforms** — Use Vulkan or Direct3D 12 on Windows x64 and Vulkan on PICO Android ARM64.
5. **Accounts** — Sign in with an active membership to hide the Windows editor watermark after online verification.

<!-- Add earlier versions, benchmark changes, features, compatibility notes and fixes here. -->
