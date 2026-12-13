# 构建 JCam 10.1

## 构建范围

本仓库用 79 份 Java 源文件和 307 份 Smali 文件生成完整的 classes.dex。相机枚举、取景、主界面和保存流程中的 19 组类沿用发行版的 Smali 实现。app/abi 只供 javac 检查跨语言调用，构建时会排除这些声明。不要把旧版本同名 Java 类再放回编译路径。

构建还会编译清单和资源，替换 JTL、JSR、M9 中的源码以及 OpenCL 内核。文件映射和 SHA-256 见 [source-manifest.json](source-manifest.json)。构建输入包含[已签名的 10.1 APK](https://github.com/y-g-jiang/Jiangtherapee-Cam/releases/download/v10.1/JCam-10.1.apk)。模型、设备专用缓存、Python 解释器和扩展、SDK、相机 NDK 桥接库 libJCamCameraCatalog.so 及其他未重编的库从该包读取。旧版相机桥接库的精确 C++ 快照缺失。不要用不同 JNI 签名的实现替代。

生产签名和训练检查点不在仓库中。发布模型校验值见 [EMA 197000](docs/ema197000.json)、[图输入输出](docs/model-io.json)及 [QNN 缓存](docs/contexts197.json)。JTL、M9 和第三方库的许可见[组件说明](third_party/README.md)。

## 编译与比对

在 Windows 上验证过 Python 3.14、JDK 17、Android API 35 平台、Build Tools 35（D8 8.6.2-dev，构建 abaab469）和 Apktool 2.11.1。Apktool JAR 的 SHA-256 为 56d59c524fc764263ba8d345754d8daf55b1887818b15cd3b594f555d249e2db。依赖 JAR 按 third_party/java-dependencies.json 下载和验证，也可使用 --deps 指定已备齐的目录。

在仓库根目录执行，按实际安装位置设置环境变量。JDK_BIN 指向 java 和 javac 所在的 bin 目录，ANDROID_TOOLS 指向包含 aapt2 和 zipalign 的目录，ANDROID_JAR 和 APKTOOL_JAR 指向相应文件。

~~~powershell
python build.py --runtime-apk ./JCam-10.1.apk --android-jar $env:ANDROID_JAR --tools $env:ANDROID_TOOLS --jdk $env:JDK_BIN --apktool $env:APKTOOL_JAR --check-release
~~~

默认生成 build/JCam-10.1-local.apk。--check-release 复现原清单字符串池顺序，比对 DEX、清单、资源、库、模型和三个运行时 ZIP 的内部文件内容，并检查 16 KiB 对齐。压缩形式、时间戳和签名可不同。完整结果见[构建核对](docs/BUILD_VALIDATION.json)。

修改代码后去掉 --check-release。需要安装时加 --keystore 指向自己的 Android 签名库，按 apksigner 的提示输入口令。默认产物未签名。自行签名的开发包无法直接覆盖官方安装。

## 可选的原生编译

使用 Android NDK r29 的 LLVM 工具目录。首次构建可直接使用发行包中的原生库。修改原生代码时，只重建需要替换的目标，并在上面的命令中加 --native-dir build/native。这个目录下的六个候选库会按文件名替换。

~~~powershell
python tools/native_101.py range fast cms --ndk-bin $env:NDK_BIN
python tools/native_101.py worker --ndk-bin $env:NDK_BIN --litert-include $env:LITERT_HEADERS
python tools/native_101.py raw --ndk-bin $env:NDK_BIN --libraw-src $env:LIBRAW_SRC
python tools/native_101.py n7 --ndk-bin $env:NDK_BIN --libraw-src $env:LIBRAW_SRC --work $env:JCAM_DEPS --runtime-apk ./JCam-10.1.apk
~~~

- range、fast、cms 分别编译 JTL 高光、导出加速和 Little CMS。Little CMS 的断言内含编译时文件名，可用 --source-prefix 复现原始路径前缀。比对时从发行库里读取 lcms2 源文件名并取 native 之前的目录。
- worker 需要 LiteRT 2.4.1 的 C 头文件，包含 litert/c 和 litert/build_common/build_config.h。
- raw 使用 LibRaw 0.22.1。提供 --work 时可复用 native 下对应的目标文件，线程相关部分仍会编译。未指定时从 LibRaw 源码构建。
- n7 使用 OpenCV 头文件和 Vulkan 版 ncnn 构建产物。--work 目录下需有 opencv-dis/include、neural/ncnn-source/src 和 neural/ncnn-vulkan-build。静态库位置见 [native_101.py](tools/native_101.py)。OpenCV 共享库从官方 APK 读取并核对摘要。

## 检查更新提醒

线上通道使用三段版本号 10.1.0，兼容旧客户端。10.1 与 10.1.0 比较相等。运行以下命令检查当前版本比较规则。

~~~powershell
javac -encoding UTF-8 -d build/feed app/src/com/prismraw/camera/LaunchPolicy.java tests/FeedProbe.java
java -cp build/feed com.prismraw.camera.FeedProbe 10.1.0
~~~

可执行 python tests/check_models.py JCam-10.1.apk 核对三份模型、输入输出形状和六份预编译缓存。tests 下的 Android 探针依赖 android.jar，分别覆盖 N7 合成、后端回退、颜色和 EXIF。tests/fixtures.py 依赖 NumPy 和 tifffile。tests/input.py 与 tests/independent.py 用于生成离线 RAW 测试帧，后者生成约 480 MiB 的数据。

旧版构建请使用[此前公开的源码及说明](https://github.com/y-g-jiang/Jiangtherapee-Cam/tree/8678b090634c0dd0e11d93d14178c79ac9f1b541)。
