[Home](../README.md) · [简体中文](Manual_CN.md) · [Android Build Guide](Android.md)

# MLSLabsRenderer-Pro · Unity User Guide

> This guide covers 1.0.1. See [installation options](Installation.md) for the unpacked package.

[Introduction](#section-1) · [Quick Start](#section-2) · [System Requirements](#section-3) · [Download and Install](#section-4) · [Sample Data](#section-5) · [Use the Plug-in in a Unity Project](#section-6) · [Create a Project](#section-7) · [Switch Between English and Chinese](#section-8) · [Sign In](#section-9) · [Import a Static Gaussian Splat Model](#section-10) · [Import an Animated Gaussian Splat Sequence (4DGS or Volumetric Video)](#section-11) · [Control Playback with Unity Timeline](#section-12) · [Build for Windows](#section-13) · [Rendering and Loading Settings](#section-14)

<a name="section-1"></a>

## Introduction

MLSLabsRenderer-Pro-1.0.1 is a Unity URP plug-in developed by the Malanshan Audiovisual Laboratory. It renders static 3D Gaussian splat models and plays frame-by-frame Gaussian splat sequences.

- Static 3DGS. Load PLY, SPZ, and SOG models.

- Animated 4DGS. Play PLY or SOG frame sequences at their source frame rate, with optional looping.

- Timeline integration. Use splat tracks and clips to set playback timing and the starting frame.

- Supported platforms. Windows x64 and PICO Android ARM64 with Vulkan.

<a name="section-2"></a>

## Quick Start

<a name="section-3"></a>

### System Requirements

- Unity Editor. Unity 6.6 (6000.6.8f1).

- Project dependencies. Universal Render Pipeline 17.6.0 and Timeline 6.6.0.

- Graphics API. Use Vulkan or Direct3D 12 on Windows and Vulkan on PICO Android.

<a name="section-4"></a>

### Download and Install

**1.** Obtain the signed MLSLabsRenderer-Pro-1.0.1 installation package (.tgz) from MLSLabs.

**2.** In Unity, open Window → Package Management → Package Manager (Figure 1).

![Figure 1. Open Package Manager](images/Manual/01.png)

*Figure 1. Open Package Manager*

**3.** Click + in the upper-left corner, choose Install package from tarball… (Figure 2), and select the installation package (Figure 3).

![Figure 2. Choose Install package from tarball](images/Manual/02.png)

*Figure 2. Choose Install package from tarball*

![Figure 3. Select the installation package](images/Manual/03.png)

*Figure 3. Select the installation package*

**4.** If Unity displays a third-party source warning, verify the publisher and download source, then select Install Anyway. After installation, check the signature information on the package details page (Figure 4).

![Figure 4. Package details and signature information](images/Manual/04.png)

*Figure 4. Package details and signature information*

**5.** Confirm that your project uses URP. Restart Unity if you changed the graphics API or replaced a native plug-in that was already loaded.

<a name="section-5"></a>

### Sample Data

Download static PLY files from [Ply TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply/data_download_link.md) and PLY sequences from [Ply Sequence TestData Dir](https://github.com/mlslabs/MLSLabsGaussianSplattingRenderer-UE/blob/Pro_2.0_ue5.5/TestData/ply_sequence/data_download_link.md). Import them into Unity with the plug-in for real-time rendering.

<a name="section-6"></a>

## Use the Plug-in in a Unity Project

Open your URP project and the target scene. On installation, the plug-in attempts to add MLSLabs Splat Render Feature to the active URP renderer. Check the renderer's Renderer Features list to confirm.

<a name="section-7"></a>

### Create a Project

**1.** When creating a project, select the Universal 3D template shown in Figure 5.

![Figure 5. Select the Universal 3D template](images/Manual/05.png)

*Figure 5. Select the Universal 3D template*

<a name="section-8"></a>

### Switch Between English and Chinese

The plug-in uses English or Chinese according to the Unity Editor's language setting.

<a name="section-9"></a>

### Sign In

In the Windows Editor, select MLS → MLS Labs Account (Figure 6). Sign in online in the window shown in Figure 7. The plug-in hides the watermark after it verifies an active membership.

![Figure 6. Open the MLS Labs Account menu](images/Manual/06.png)

*Figure 6. Open the MLS Labs Account menu*

![Figure 7. MLS Labs Account sign-in window](images/Manual/07.png)

*Figure 7. MLS Labs Account sign-in window*

<a name="section-10"></a>

### Import a Static Gaussian Splat Model

**1.** Click 3DGS on the main toolbar (Figure 8) or choose MLS → Add 3DGS from File… (Figure 9).

![Figure 8. 3DGS import button on the toolbar](images/Manual/08.png)

*Figure 8. 3DGS import button on the toolbar*

![Figure 9. 3DGS import command in the MLS menu](images/Manual/09.png)

*Figure 9. 3DGS import command in the MLS menu*

**2.** In the file picker (Figure 10), select a .ply, .spz, or .sog file.

![Figure 10. Select a static model file](images/Manual/10.png)

*Figure 10. Select a static model file*

**3.** When you import a PLY, Unity copies it to Assets/StreamingAssets/Splats. A GameObject with a Splat Player component appears in the Hierarchy (Figure 11). Select the GameObject and press F to frame it in the Scene view.

![Figure 11. Imported static model and its GameObject](images/Manual/11.png)

*Figure 11. Imported static model and its GameObject*

Use Transform to adjust the position, rotation, and scale. Objects imported through the menu are rotated 180° around the X axis and have an X scale of −1 by default. You can also create a GameObject manually, add Splat Player, and enter the model's file path in Source Path.

<a name="section-11"></a>

### Import an Animated Gaussian Splat Sequence (4DGS or Volumetric Video)

**1.** Click 4DGS on the main toolbar (Figure 12) or choose MLS → Add 4DGS from PLY or SOG Files… (Figure 13).

![Figure 12. 4DGS import button on the toolbar](images/Manual/12.png)

*Figure 12. 4DGS import button on the toolbar*

![Figure 13. 4DGS import command in the MLS menu](images/Manual/13.png)

*Figure 13. 4DGS import command in the MLS menu*

**2.** Select multiple PLY or SOG frames from the same folder, such as frame_0001.ply and frame_0002.ply (Figure 14). The plug-in sorts the selected frames by the numbers in their filenames.

![Figure 14. Select multiple frames for a sequence](images/Manual/14.png)

*Figure 14. Select multiple frames for a sequence*

**3.** Select the imported GameObject (Figure 15) and check Sequence Files in Splat Player. You can preview the first frame in Edit mode.

![Figure 15. Imported sequence object and first-frame preview](images/Manual/15.png)

*Figure 15. Imported sequence object and first-frame preview*

**4.** Set Sequence Fps to match the source material. Enable Play On Start, then click Play at the top of Unity to start playback. Use Loop to control whether the sequence repeats. These settings are shown in Figure 16.

![Figure 16. Sequence playback settings](images/Manual/16.png)

*Figure 16. Sequence playback settings*

<a name="section-12"></a>

### Control Playback with Unity Timeline

**1.** Select the GameObject you want to control and open Window → Sequencing → Timeline (Figure 17). Create or assign a Timeline asset for the Playable Director. To create a new asset, click Create in the Timeline window (Figure 18) and confirm its location in the save dialog (Figure 19).

![Figure 17. Open the Timeline window](images/Manual/17.png)

*Figure 17. Open the Timeline window*

![Figure 18. Create a Timeline asset](images/Manual/18.png)

*Figure 18. Create a Timeline asset*

![Figure 19. Save the Timeline asset](images/Manual/19.png)

*Figure 19. Save the Timeline asset*

**2.** Add a Splat Timeline Track (Figure 20). Drag the scene's Splat Player into the track's binding slot (Figure 21) or bind it using the object picker (Figure 22).

![Figure 20. Add a Splat Timeline Track](images/Manual/20.png)

*Figure 20. Add a Splat Timeline Track*

![Figure 21. Splat Player binding slot on the track](images/Manual/21.png)

*Figure 21. Splat Player binding slot on the track*

![Figure 22. Bind the player using the object picker](images/Manual/22.png)

*Figure 22. Bind the player using the object picker*

**3.** Right-click the track and add a Splat Timeline Clip (Figure 23). Set the clip's start time and duration (Figure 24). Set Source Frame Offset to the number of source frames to skip. Use 0 to start at the first frame.

![Figure 23. Add a Splat Timeline Clip](images/Manual/23.png)

*Figure 23. Add a Splat Timeline Clip*

![Figure 24. Set the Timeline clip's position and duration](images/Manual/24.png)

*Figure 24. Set the Timeline clip's position and duration*

![Figure 25. Playable Director playback settings](images/Manual/25.png)

*Figure 25. Playable Director playback settings*

Enter Play mode in Unity and start the Playable Director (Figure 25). The sequence plays at the times specified by the clips.

<a name="section-13"></a>

### Build for Windows

**1.** Open Edit → Project Settings (Figure 26), then select Player → Other Settings. In Graphics APIs (Figure 27), confirm that Windows uses Vulkan or Direct3D 12.

![Figure 26. Open Project Settings](images/Manual/26.png)

*Figure 26. Open Project Settings*

![Figure 27. Check the Windows graphics API](images/Manual/27.png)

*Figure 27. Check the Windows graphics API*

**2.** Open File → Build Profiles (Figure 28) and select Windows (Figure 29). Open the scene list (Figure 30) and add the scenes you want to build. Use Add Open Scenes to add the currently open scene (Figure 31).

![Figure 28. Open Build Profiles](images/Manual/28.png)

*Figure 28. Open Build Profiles*

![Figure 29. Select Windows as the build platform](images/Manual/29.png)

*Figure 29. Select Windows as the build platform*

![Figure 30. Open the build scene list](images/Manual/30.png)

*Figure 30. Open the build scene list*

![Figure 31. Add the current scene to the build scene list](images/Manual/31.png)

*Figure 31. Add the current scene to the build scene list*

**3.** Confirm that the model and sequence frames are in a location the target computer can access and that Source Path or the selected frame paths are valid. Then click Build (Figure 32).

![Figure 32. Build the Windows player](images/Manual/32.png)

*Figure 32. Build the Windows player*

**4.** Click Build as described above. If your executable is test66.exe and your PLY is WenChangGe.ply, the build output contains the following files (Figure 33).

~~~text
test66.exe
test66_Data/StreamingAssets/Splats/WenChangGe/WenChangGe.ply
~~~

![Figure 33. PLY file in the Windows build output](images/Manual/33.png)

*Figure 33. PLY file in the Windows build output*

**5.** Zip the entire Windows build output folder for distribution (Figure 34). To verify the build, unzip it on another computer, run test66.exe, and confirm that the model appears at launch.

![Figure 34. Windows build output folder to distribute](images/Manual/34.png)

*Figure 34. Windows build output folder to distribute*

<a name="section-14"></a>

### Rendering and Loading Settings

Open MLS → Gaussian Splat Options (Figure 35) to adjust the rendering and color settings in the panel shown in Figure 36.

![Figure 35. Open Gaussian Splat Options](images/Manual/35.png)

*Figure 35. Open Gaussian Splat Options*

![Figure 36. Gaussian splat rendering and color settings](images/Manual/36.png)

*Figure 36. Gaussian splat rendering and color settings*

- Tile Mobile Optimizations. Enables Tile optimizations that reduce shading work for empty tiles and allow peripheral thinning.

- Tile Peripheral Level. Controls how aggressively splats are thinned at the edges of the view. Set it to 0 to disable thinning or 3 for the strongest thinning. The center of the view is unaffected.

- Tile Slice Splats. Sets how many splats to process in each chunk of a long tile list. Set it to 0 to disable chunking. Tile Stable GPU on PICO uses a separate chunking setting.

- Tile Keep Opacity. Keeps splats whose opacity meets or exceeds the threshold from being thinned at the edges of the view. Set it to 0 to disable this protection.

- Composite Color. Adjust Saturation and Contrast in Gaussian Splat Options.

- Render After Volume Effects. In the Project window, open Settings and select the renderer you want to configure. Under Renderer Features, expand MLSLabs Splat Render Feature. Use the option shown in Figure 37 to set when splats are drawn relative to Volume post-processing.

![Figure 37. Set Render After Volume Effects](images/Manual/37.png)

*Figure 37. Set Render After Volume Effects*

[Home](../README.md) · [简体中文](Manual_CN.md) · [Android Build Guide](Android.md)
