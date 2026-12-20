# my-app

基于 Flutter 的跨平台 App 开发项目，支持 Android、iOS、Web 与桌面端。

## 环境要求

- Flutter SDK：3.3 及以上（Dart 3.3+）
- Android Studio / Xcode（按需配置对应平台）

## 快速开始

```bash
git clone https://github.com/hui185489219/my-app.git
cd my-app
flutter pub get
flutter run
```

## 常用命令

| 命令 | 说明 |
|---|---|
| flutter pub get | 获取依赖包 |
| flutter run | 调试运行到已连接设备 |
| flutter build apk | 构建 Android APK |
| flutter build ios | 构建 iOS 包（需 macOS） |
| flutter test | 运行测试 |

## 目录结构

```
lib/
  main.dart          # 应用入口
  app/               # 路由、主题、全局配置
  features/          # 业务功能模块
  core/              # 工具、常量、网络、通用组件
  widgets/           # 可复用 UI 组件
assets/
  images/            # 图片资源
  icons/             # 图标资源
```

## 仓库地址

https://github.com/hui185489219/my-app
