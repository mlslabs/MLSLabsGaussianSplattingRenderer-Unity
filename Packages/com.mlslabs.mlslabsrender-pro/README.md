# MLSLabsRenderer-Pro

要求 Unity 6000.6.8f1 和相应的 URP 或 HDRP 17.6.0。Windows x64 支持 Vulkan、Direct3D 11 和 Direct3D 12，PICO Android ARM64 使用 URP 和 Vulkan。头显场景的 XR 相机和 XR 运行环境由宿主项目配置。

公开版 1.0.3 支持静态 PLY、SPZ、SOG 和 PLY／SOG 帧序列。序列默认按累计播放时间选帧，PLY 序列支持原生预取和 GPU 帧缓存。公开包不包含 MLS 文件解析器、MLS GPU 求值 Shader 或 C# MLS 播放组件。

## Windows 快速开始

1. 如果使用 .tgz，打开 **Window → Package Manager**，通过 **Install package from tarball** 安装。如果使用 .unitypackage，先启用项目所需的渲染管线和 Timeline 6.6.0，再通过 **Assets → Import Package → Custom Package…** 导入。
2. URP 项目导入后会在 Graphics 和各个 Quality 档位使用的可编辑 Universal Renderer 上添加 **MLSLabs Splat Render Feature**。MSAA 和后处理由项目设置管理。Windows 单眼相机启用 MSAA 时，插件会在需要时为高斯 Pass 准备单采样纹理。在 **Edit → Project Settings → Player** 确认 Windows 图形 API。切换 API 或更新已加载的原生 DLL 后，重开 Unity。
3. 用 **MLS → Add 3DGS from File…** 选择 PLY、SPZ 或使用无损 WebP 的单文件 SOG v2/v3。序列用 **Add 4DGS from PLY or SOG Files…** 从同一目录多选帧文件，按文件名的数字顺序播放。每组序列集中存放在 `Assets/StreamingAssets/Splats/Sequences/序列名`。再次导入同一组帧时复用已有目录。两种工具新建的对象使用 X 旋转 180°、X 缩放 -1。编辑模式会在 Scene 视图显示静态模型或序列首帧。点击 **Play** 后可播放 4DGS 序列。

通过 **MLS → Gaussian Splat Options** 打开当前场景共用的高斯渲染设置。在 **画质（Quality）→ 画质预设（Preset）** 中选择原始画质、均衡或高性能。手动调整画质参数后，数值未匹配任何预设时会显示“自定义”。在编辑模式修改并保存场景即可保留设置。窗口顶部的 **Language / 语言** 可选择跟随 Unity、English 或简体中文。

在 URP 中，选中当前质量档位使用的 Renderer 资源，展开 **MLSLabs Splat Render Feature**。**Render After Volume Effects** 默认勾选，高斯在 Volume 后处理之后绘制。取消勾选时，高斯会参与色调映射、泛光等后处理。开启时，不写入深度的透明物体可能无法遮挡高斯。

切换到 Android 构建平台，在 **MLS → 高斯渲染选项 → 高级设置（Advanced）** 里可找到 **2×2 贡献掩码与转置（2×2 contribution mask）**。新建配置默认关闭，已有场景保留原选择。开启后，远景帧率可能提高，贴近模型时帧率可能下降。主要看近景时建议关闭。

在 **MLS → 高斯渲染选项 → 颜色调整（Color）** 中设置饱和度和对比度。高斯中间纹理默认在 Windows 使用 RGBA16F，在 Android 使用 RGBA8。

静态 PLY、SPZ、SOG 在 Unity 主线程读取和解码。GPU 上传由渲染流程执行，远程文件的网络下载使用 UnityWebRequest。4DGS 序列的原生缓存继续独立预取后续帧。

修改 **Sequence Files** 会重新载入序列。在 Play 模式中，修改 **Sequence Fps** 会从当前播放位置调整速度。
打开已保存的场景或退出 Play 模式时，编辑器会自动恢复序列首帧预览。
Windows Direct3D 12 会根据高斯在屏幕上实际覆盖的 Tile 数量异步扩充配对缓冲区。贴近单个模型或单独播放序列时也能触发扩容。关闭其他模型后，已分配的容量可以继续使用。扩容生效前，当前帧先绘制容量内的高斯。

Windows 编辑器导入插件后，未登录时会打开登录窗口，空场景的 Scene 视图也会显示水印。可通过 **MLS → MLS Labs 账号** 打开中文登录窗口，支持账号密码和短信验证码。会员有效且完成联网鉴权后隐藏水印。

## Timeline

为场景里的 **Splat Player** 选择帧文件，并关闭 **Play On Start**。在 Timeline 中添加 **Splat Timeline Track**，绑定该播放器，再添加 **Splat Timeline Clip**。新片段默认覆盖该素材的全部时长，时长等于素材帧数除以素材帧率。进入 Unity Play 模式后，Timeline 会按源帧率驱动播放，片段的 **Source Frame Offset** 可以指定从第几帧开始。编辑模式固定预览序列首帧。

## PICO

XR 相机、手柄和 XR 运行环境由宿主工程配置。

打包到 PICO 时，切到 Android，构建目标使用 ARM64。用 **3DGS** 按钮导入的静态 PLY、SPZ 或 SOG 会复制到 `Assets/StreamingAssets/Splats`，随 APK 打包。重复导入同一源文件时会优先复用已有副本。**Source Path** 会记录包内相对路径，例如 `streamingassets://Splats/大厅/大厅.ply`。需要读取用户另行放到设备上的文件时，可在 **Android Source Path** 手动填写设备路径，或填写相对于 `Application.persistentDataPath` 的路径。

导入的 4DGS 序列通过 **Sequence Files** 保存每帧的包内相对路径。请保留 StreamingAssets 下的序列文件，以便播放器在设备上读取。


Render After Volume Effects 默认开启。高斯在 URP 的 Volume 后处理之后绘制。需要原来的透明物体绘制顺序时，可以在 Renderer Feature 中关闭此项。


首次导入后，编辑器主工具栏会显示单文件和多文件两个图标，分别用于导入 3DGS 模型和 4DGS 帧序列。鼠标悬停可查看提示，工具栏右键菜单可隐藏或恢复按钮。


插件导入后识别项目已有的渲染管线包，无需再安装另一套。首次导入时，Unity 会重新编译以启用对应接入。切换项目的活动管线后自动使用对应的接入。HDRP 通过自动注册的 Custom Pass 渲染。使用 HDRP 时，在 **MLS → 高斯渲染选项 → 高级设置（Advanced）** 中切换 **在后处理之后渲染（After post-processing）**，默认勾选。保存场景即可保留设置。手动添加的 Custom Pass 仍由所属 Volume 的 Injection Point 控制。


Direct3D 11 兼容模式使用同一显卡上的 Direct3D 12 计算管线与共享纹理，需要支持 Direct3D 12、Shader Model 6 和跨 API 共享围栏的驱动。无需切换工程图形 API。
