[Home](../README.md) · [简体中文](Android_CN.md) · [Unity User Guide](Manual.md)

# MLSLabsRenderer-Pro · Android Build Guide for PICO VR

> This guide covers 1.0.1. See [installation options](Installation.md) for the unpacked package.

[Before you begin](#section-1) · [1. Install the Android build modules](#section-2) · [2. Create or prepare a VR project](#section-3) · [3. Set up Android and XR](#section-4) · [4. Import Gaussian splat assets](#section-5) · [Bundle a PLY file with the APK](#section-6) · [5. Configure Android and build the APK](#section-7) · [6. Install and test on a PICO headset](#section-8) · [Verify on the headset](#section-9)

This guide shows how to build a Unity URP scene that uses MLSLabsRenderer-Pro 1.0.1 as an Android APK, then verify 3DGS and 4DGS playback on a PICO headset.

<a name="section-1"></a>

## Before you begin

- A Windows PC with Unity 6.6 (6000.6.8f1 in this guide) and URP 17.6.

- The MLSLabsRenderer-Pro 1.0.1 package and Gaussian splat assets for testing.

- A PICO headset, a USB data cable, and a PICO OpenXR SDK version compatible with your headset.

<a name="section-2"></a>

## 1. Install the Android build modules

**1.** In Unity Hub → Installs, find the Unity Editor version your project uses. Open the gear or more options menu and choose Add modules (Figure 1).

![Figure 1 Open the Add modules menu in Unity Hub](images/Android/01.png)

*Figure 1 Open the Add modules menu in Unity Hub*

**2.** Select Android Build Support. Expand it, select Android SDK & NDK Tools and OpenJDK (Figure 2), and wait for installation to finish.

![Figure 2 Select the Android build modules](images/Android/02.png)

*Figure 2 Select the Android build modules*

<a name="section-3"></a>

## 2. Create or prepare a VR project

**1.** For a new project, select the Universal 3D template (Figure 3). Open Window → Package Manager and install MLSLabsRenderer-Pro 1.0.1 and the PICO OpenXR SDK for your target device.

![Figure 3 Select the Universal 3D template](images/Android/03.png)

*Figure 3 Select the Universal 3D template*

If the PICO OpenXR SDK reports a spatial audio error in Unity 6.6, replace GetInstanceID() with GetEntityId().ToString() in the SDK’s \SpatialAudio\Runtime.cs file. Restart Unity after installation, then verify both packages in Package Manager (Figure 4).

![Figure 4 Verify the plugin and PICO SDK in Package Manager](images/Android/04.png)

*Figure 4 Verify the plugin and PICO SDK in Package Manager*

<a name="section-4"></a>

## 3. Set up Android and XR

**1.** Open File → Build Profiles (Figure 5). Select or add an Android build profile (Figure 6), click Switch Profile, and confirm that Android is marked Active (Figure 7).

![Figure 5 Open Build Profiles](images/Android/05.png)

*Figure 5 Open Build Profiles*

![Figure 6 Add an Android build profile](images/Android/06.png)

*Figure 6 Add an Android build profile*

![Figure 7 Switch to the Android build profile](images/Android/07.png)

*Figure 7 Switch to the Android build profile*

**2.** Open Edit → Project Settings (Figure 8), then go to XR Plug-in Management → Android. Select Initialize XR on Startup and OpenXR (Figure 9), then enable the PICO XR feature group. Add the controller interaction profile for your headset and check Project Validation. You can also open Portal from the PICO menu (Figure 10) to review the SDK setup checks (Figure 11).

![Figure 8 Open Project Settings](images/Android/08.png)

*Figure 8 Open Project Settings*

![Figure 9 Enable the Android XR loader](images/Android/09.png)

*Figure 9 Enable the Android XR loader*

![Figure 10 Open Portal from the PICO menu](images/Android/10.png)

*Figure 10 Open Portal from the PICO menu*

![Figure 11 Review the PICO SDK project setup](images/Android/11.png)

*Figure 11 Review the PICO SDK project setup*

**3.** Add an XR Origin with a head-tracked camera to the startup scene. For controller input, use an XR Origin with controllers or connect your project’s existing controller setup. If you use the PICO SDK controller demo, disable its built-in gravity. Use PICO Building Blocks to add controller tracking (Figure 12), then verify the XR Origin in the Hierarchy (Figure 13).

![Figure 12 Add controller tracking with PICO Building Blocks](images/Android/12.png)

*Figure 12 Add controller tracking with PICO Building Blocks*

![Figure 13 Verify the XR Origin in the scene](images/Android/13.png)

*Figure 13 Verify the XR Origin in the scene*

To disable gravity, clear Use Gravity in the Gravity Provider shown in Figure 14.

![Figure 14 Disable gravity in Gravity Provider](images/Android/14.png)

*Figure 14 Disable gravity in Gravity Provider*

If your project uses continuous movement, check the movement input settings in Dynamic Move Provider (Figure 15).

![Figure 15 Check movement settings in Dynamic Move Provider](images/Android/15.png)

*Figure 15 Check movement settings in Dynamic Move Provider*

<a name="section-5"></a>

## 4. Import Gaussian splat assets

<a name="section-6"></a>

### Bundle a PLY file with the APK

**1.** From the MLS menu, choose Add 3DGS from File… to import one PLY, SPZ, or SOG model. To import a sequence, choose Add 4DGS from PLY or SOG Files… and select multiple frame files. A GameObject with a Splat Player component appears in the Hierarchy. For this static-model example, put 000000.ply in the project’s Assets/StreamingAssets folder (Figure 16).

![Figure 16 Place the PLY file in StreamingAssets](images/Android/16.png)

*Figure 16 Place the PLY file in StreamingAssets*

**2.** In the startup scene, select the 3DGS GameObject with the Splat Player component. Set Source Path to 000000.ply and Android Source Path to streamingassets://000000.ply (Figure 17).

![Figure 17 Set the APK’s bundled PLY path in Splat Player](images/Android/17.png)

*Figure 17 Set the APK’s bundled PLY path in Splat Player*

**3.** Build the APK as described in Section 5. Use Build And Run or follow the installation steps in Section 6. The model should appear when the app launches on the headset.

<a name="section-7"></a>

## 5. Configure Android and build the APK

**1.** Open Edit → Project Settings (Figure 18), then go to Player → Android → Other Settings (Figure 19). Under Rendering, turn off Auto Graphics API. In Graphics APIs, keep only Vulkan (Figure 20).

![Figure 18 Open Project Settings from the Edit menu](images/Android/18.png)

*Figure 18 Open Project Settings from the Edit menu*

![Figure 19 Open Other Settings for the Android Player](images/Android/19.png)

*Figure 19 Open Other Settings for the Android Player*

![Figure 20 Disable Auto Graphics API and use Vulkan](images/Android/20.png)

*Figure 20 Disable Auto Graphics API and use Vulkan*

**2.** Under Configuration, set Scripting Backend to IL2CPP (Figure 21) and select ARM64 under Target Architectures (Figure 22). Under Identification (Figure 23), enter a package name such as com.mlslabs.testvr. Set the SDK API levels to match your target headset, installed SDK, and distribution requirements.

![Figure 21 Set Scripting Backend to IL2CPP](images/Android/21.png)

*Figure 21 Set Scripting Backend to IL2CPP*

![Figure 22 Select the ARM64 architecture](images/Android/22.png)

*Figure 22 Select the ARM64 architecture*

![Figure 23 Set the application package name and SDK levels](images/Android/23.png)

*Figure 23 Set the application package name and SDK levels*

**3.** Verify that the URP Renderer used by the XR camera includes MLSLabs Splat Render Feature. Check whether the active quality level uses a different URP Asset. Open MLS → Gaussian Splat Options (Figure 24) and check that Tile Raster is enabled (Figure 25).

![Figure 24 Open Gaussian Splat Options](images/Android/24.png)

*Figure 24 Open Gaussian Splat Options*

![Figure 25 Check Tile Raster and mobile optimizations](images/Android/25.png)

*Figure 25 Check Tile Raster and mobile optimizations*

Tile Mobile Optimizations can improve frame rates on mobile devices with a small impact on visual quality.

**4.** Return to File → Build Profiles → Android. Add and enable the VR scene in the active profile’s Scene List (Figure 26). Place the startup scene first (Figure 27).

![Figure 26 Add a Scene List to the build profile](images/Android/26.png)

*Figure 26 Add a Scene List to the build profile*

![Figure 27 Enable the VR scene for the build](images/Android/27.png)

*Figure 27 Enable the VR scene for the build*

**5.** Click Build (Figure 28) and save the APK. If the Unity Console reports that Gradle cannot resolve :launcher:releaseRuntimeClasspath and shows a connection error or timeout for dl.google.com, Gradle cannot retrieve the build dependencies from Google Maven. Retry when the connection is available. If the required dependencies are already cached locally, select Export Project to export the Gradle project, then run :launcher:assembleRelease with --offline to build the APK.

![Figure 28 Confirm the export settings and build the APK](images/Android/28.png)

*Figure 28 Confirm the export settings and build the APK*

<a name="section-8"></a>

## 6. Install and test on a PICO headset

**1.** Enable developer mode and USB debugging on the headset, then connect it to your PC with a USB data cable. When prompted on the headset, authorize the PC for debugging.

**2.** In Unity’s Android build profile, choose Build And Run to install and launch the app (Figure 29).

![Figure 29 Install and launch with Build And Run](images/Android/29.png)

*Figure 29 Install and launch with Build And Run*

If you already have the APK, open a terminal in the folder containing it. Run the following commands to check the connection and install the app.

~~~text
adb devices
adb install -r "MyVRProject.apk"
~~~

You can also copy the APK to the headset’s storage and install it from there.

<a name="section-9"></a>

### Verify on the headset

![Figure 30 View the Gaussian splat model on the PICO headset](images/Android/30.jpg)

*Figure 30 View the Gaussian splat model on the PICO headset*

Turn your head and confirm that the view tracks your movement. Verify that the static 3DGS model is visible and that the 4DGS sequence advances through its frames. See Figure 30 for an example. If the XR scene appears but the model is missing, check the Android path, file name, and read permissions first, then verify Vulkan and the URP Renderer Feature. If the app opens an older scene, check the Scene List for the active Android build profile.

[Home](../README.md) · [简体中文](Android_CN.md) · [Unity User Guide](Manual.md)
