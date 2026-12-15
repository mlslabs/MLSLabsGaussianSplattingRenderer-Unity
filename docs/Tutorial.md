# Unity plugin guide

[Overview](../README.md) · [Installation options](Installation.md) · [简体中文](Tutorial_CN.md)

## Inspect the sample

1. Open a URP project in Unity 6000.6.8f1. Install the package from disk and wait for compilation to finish.
2. Download a static PLY file from [Ply TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply/data_download_link.md). Open it via **MLS → Add 3DGS from File…** and inspect it in the Scene view.
3. Adjust saturation and contrast under **MLS → Gaussian Splat Options → Composite Color**. Save the scene to keep your changes.

## Play a sequence

Download a sequence from [Ply Sequence TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply_sequence/data_download_link.md). Choose **MLS → Add 4DGS from PLY or SOG Files…** and select numbered frames from one folder, such as frame_0001.ply and frame_0002.ply. The player sorts filenames numerically. Edit mode previews the first frame. Enter Play mode for playback.

## Control playback in Timeline

Disable **Play On Start** on the Splat Player. Bind a new **Splat Timeline Track** to that player and add a **Splat Timeline Clip**. Trim the clip to adjust duration and set **Source Frame Offset** to skip frames at the start.

## Deploy to PICO

Configure the XR runtime and camera in the host project. Target Android ARM64 with Vulkan. The importer stores models under Assets/StreamingAssets/Splats. Allow extra time for large sequences to unpack on first playback.

## If the model is missing

Check the active quality level's Universal Renderer for **MLSLabs Splat Render Feature**, then check the camera direction and graphics API. Restart Unity after replacing a native library or changing graphics APIs. The Windows editor shows a sign-in window and watermark when signed out. Hiding the watermark requires an active membership and online verification.
