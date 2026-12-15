# Installation · 安装指南

[English overview](../README.md) · [中文首页](../README_CN.md)

Use one installation method per project. Remove the legacy package com.mlslabs.splat-player before upgrading.

每个工程只选一种安装方式。旧版用户请先移除 com.mlslabs.splat-player。

| Format / 格式 | Unity menu / 菜单 | Select / 选择 |
| --- | --- | --- |
| Local UPM | Window → Package Manager → + → Install package from disk… | Packages/com.mlslabs.mlslabsrender-pro/package.json |
| Tarball | Window → Package Manager → + → Install package from tarball… | MLSLabsRenderer-Pro-1.0.1.tgz |
| Asset package | Assets → Import Package → Custom Package… | MLSLabsRenderer-Pro-1.0.1.unitypackage |

For the asset package, install URP 17.6.0 and Timeline 6.6.0 first. Keep all plugin files selected during import.

使用 .unitypackage 时，先安装 URP 17.6.0 和 Timeline 6.6.0。导入时保留全部插件文件。

File names illustrate version 1.0.1. Select the archive you actually downloaded.

表中以 1.0.1 为例，安装时请选择实际下载的文件。

## Verify rendering · 检查渲染

Check the active Universal Renderer for **MLSLabs Splat Render Feature**. Restart Unity after changing the graphics API or replacing a loaded native library.

检查当前质量档位使用的 Universal Renderer 是否包含 **MLSLabs Splat Render Feature**。切换图形 API 或替换已加载的原生库后，请重启 Unity。
