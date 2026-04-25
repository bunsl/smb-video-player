# SMB Video Player for Android (TV Box)

一款专为 Android 电视盒子设计的 SMB 网络视频播放器，支持播放局域网 Samba 共享文件夹中的视频文件。

## 主要功能

### 网络功能
- **SMB 协议支持**: 自动扫描局域网内的 SMB 服务器
- **树状目录浏览**: 按照文件夹结构展示视频目录
- **认证支持**: 支持匿名访问和用户名/密码认证
- **多服务器管理**: 可保存多个 SMB 服务器配置

### 视频播放
- **多格式支持**: MP4、MKV、AVI、RMVB、FLV、WMV、TS、MOV 等主流格式
- **硬件解码**: 优先使用硬件解码器，降低 CPU 占用
- **画质优化**: 支持 HDR、4K、H.265/HEVC 硬解
- **字幕支持**: 内置字幕显示，支持 SRT、ASS 等格式

### 播放控制
- **变速播放**: 支持 0.5x - 3.0x 播放速度调节
- **播放模式**: 顺序播放、循环播放、单曲循环
- **播放历史**: 自动记录播放进度，支持续播
- **播放列表**: 文件夹内自动连续播放

### TV 盒子适配
- **遥控器优化**: 完全支持方向键导航（D-pad）
- **焦点管理**: 清晰的焦点指示器
- **大字体 UI**: 适合远距离观看
- **简捷操作**: 最少的按键次数完成常用操作

## 界面设计

### 主题风格
- **深色主题**: 专为电视观看环境优化
- **现代卡片式布局**: 美观的 Material Design 风格
- **海报墙模式**: 视频缩略图展示
- **沉浸式全屏**: 播放时自动隐藏状态栏

## 系统要求

- Android 5.0 (API 21) 及以上
- 支持 SMB 协议的局域网环境
- 推荐 2GB 以上内存
- 支持硬件解码的 SoC

## 权限需求

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
<uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

## 技术栈

- **语言**: Kotlin
- **架构**: MVVM + Repository 模式
- **UI**: Jetpack Compose (TV 优化)
- **SMB 库**: jcifs-ng 或 smbj
- **播放器**: ExoPlayer (Google 官方播放器)
- **依赖注入**: Hilt
- **协程**: Kotlin Coroutines

## 项目结构

```
app/
├── src/main/
│   ├── java/com/voidplayer/smbplayer/
│   │   ├── data/              # 数据层
│   │   │   ├── model/         # 数据模型
│   │   │   ├── repository/    # 仓库
│   │   │   └── smb/           # SMB 网络层
│   │   ├── ui/                # UI 层
│   │   │   ├── browser/       # 文件浏览
│   │   │   ├── player/        # 视频播放
│   │   │   ├── server/        # 服务器管理
│   │   │   └── theme/         # 主题样式
│   │   ├── service/           # 后台服务
│   │   ├── util/              # 工具类
│   │   └── MainActivity.kt
│   ├── res/                   # 资源文件
│   └── AndroidManifest.xml
├── build.gradle.kts
└── proguard-rules.pro
```

## 构建说明

### 环境要求
- JDK 17 或更高
- Android SDK API 35
- Android Studio Koala 或更高版本

### 构建步骤

1. 克隆项目
```bash
git clone https://github.com/yourusername/smb-video-player.git
cd smb-video-player
```

2. 构建 Debug APK
```bash
./gradlew assembleDebug
```

3. 构建 Release APK
```bash
./gradlew assembleRelease
```

4. 安装到设备
```bash
adb install app/build/outputs/apk/debug/app-debug.apk
```

## 使用说明

### 首次使用
1. 打开应用后，点击 "添加服务器"
2. 输入 SMB 服务器地址（如 `192.168.1.100`）
3. 配置共享文件夹路径
4. 输入用户名密码（如需要）
5. 保存后进入浏览界面

### 遥控器操作
- **方向键**: 导航选择
- **确认键**: 打开/播放
- **返回键**: 返回上一级
- **菜单键**: 打开设置
- **播放/暂停键**: 控制播放
- **快进/快退键**: 进度调节

## 截图

> 待添加

## 许可证

MIT License

## 致谢

- [ExoPlayer](https://github.com/google/ExoPlayer) - Google 出品的优秀播放器
- [jcifs-ng](https://github.com/AgNO3/jcifs-ng) - SMB 协议实现
- [Jetpack Compose for TV](https://developer.android.com/training/tv/start) - Android TV 开发框架
