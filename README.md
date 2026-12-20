# my-app

基于 **Flutter** 的跨平台 App 工程，采用分层架构，支持 Android、iOS、Web 与桌面端。

## 技术栈

| 分类 | 选型 | 说明 |
|---|---|---|
| 状态管理 | flutter_riverpod | 响应式状态，Provider 注入 |
| 路由 | go_router | 声明式路由，支持 404 |
| 网络 | dio | 拦截器、超时、统一封装 |
| 依赖注入 | get_it | 全局单例服务容器 |
| 本地存储 | shared_preferences | 轻量键值存储 |
| 测试 | flutter_test + mocktail | Widget 测试与 mock |
| 规范 | flutter_lints | 静态检查规则 |

## 环境要求

- Flutter SDK：3.3 及以上（Dart 3.3+）
- Android Studio / Xcode（按需配置对应平台）

## 快速开始

```bash
git clone https://github.com/hui185489219/my-app.git
cd my-app

# 补齐各平台脚手架（android/ios/web 等）
flutter create .

flutter pub get
flutter run
```

## 常用命令

| 命令 | 说明 |
|---|---|
| `flutter pub get` | 获取依赖包 |
| `flutter run` | 调试运行到已连接设备 |
| `flutter analyze` | 静态检查 |
| `flutter test` | 运行测试 |
| `flutter build apk` | 构建 Android APK |
| `flutter build ios` | 构建 iOS 包（需 macOS） |

## 目录结构

```
lib/
  main.dart                  # 入口：初始化绑定、DI、ProviderScope
  app/
    app.dart                 # 根组件 MaterialApp.router
    theme/app_theme.dart     # 明暗主题
    router/app_router.dart   # 路由表
  core/
    constants/               # 常量、路由路径
    network/                 # Dio 客户端、结果封装
    di/                      # get_it 服务定位器
    utils/                   # 日志等工具
  features/
    home/                    # 首页模块（controller + page）
    detail/                  # 详情页模块
  widgets/
    common_button.dart       # 通用组件
assets/
  images/                   # 图片资源
  icons/                    # 图标资源
test/
  widget_test.dart          # Widget 测试
```

## 新增业务模块约定

在 `lib/features/` 下新建模块，结构统一为：

```
features/<module>/presentation/   # 页面与 Controller
features/<module>/data/           # 数据模型、仓库
features/<module>/domain/        # 业务逻辑（可选）
```

## 仓库地址

https://github.com/hui185489219/my-app
