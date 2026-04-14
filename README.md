# Flutter Calculator

一个基于 Flutter 的跨平台计算器示例项目，支持基础四则运算、连续运算、输入修正、除零提示，以及基于主题色动态生成的数字按钮配色。

## 项目结构

```text
.
├── calculator_app/          # Flutter 应用源码
│   ├── lib/main.dart        # 应用入口、计算器 UI 与交互逻辑
│   ├── test/widget_test.dart # 小部件测试
│   ├── android/             # Android 工程配置
│   ├── ios/                 # iOS 工程配置
│   └── ohos/                # OpenHarmony 工程配置
└── openspec/                # OpenSpec 规格与归档变更
    ├── specs/               # 已归档同步后的主规格
    └── changes/archive/     # 已完成变更归档
```

## 功能概览

- 数字输入：支持 `0` 到 `9`，自动处理前导零。
- 小数输入：每个操作数只允许一个小数点，首位小数自动显示为 `0.`。
- 四则运算：支持加、减、乘、除。
- 连续运算：输入新运算符时会先结算上一组运算。
- 等号计算：点击 `=` 输出当前运算结果。
- 清空与回退：`C` 重置全部状态，`⌫` 删除当前输入末位。
- 除零保护：除以零时展示错误提示，并保留上一有效显示值。
- 动态数字按钮颜色：数字按钮背景色由数字值和当前 `ColorScheme` 确定，前景色根据背景亮度自动选择黑色或白色。
- 非数字按钮样式保持语义化：清空、回退、运算符、等号、小数点保留各自原有样式和行为。

## 技术栈

- Flutter
- Dart
- Material 3
- `flutter_test`
- OpenSpec

当前 `calculator_app/pubspec.yaml` 要求 Dart SDK：

```text
>=3.4.0 <4.0.0
```

## 本地运行

进入 Flutter 应用目录：

```sh
cd calculator_app
```

获取依赖：

```sh
flutter pub get
```

运行应用：

```sh
flutter run
```

指定平台运行示例：

```sh
flutter run -d ios
flutter run -d android
```

可用设备可通过以下命令查看：

```sh
flutter devices
```

## 测试

运行全部测试：

```sh
cd calculator_app
flutter test
```

如果依赖已经解析完成，并且不希望测试过程改写 `pubspec.lock`：

```sh
flutter test --no-pub
```

当前测试覆盖：

- 按钮网格标签与顺序保持稳定。
- 数字按钮使用确定性的动态背景色。
- 数字按钮前景色按背景亮度选择，保证可读性。
- 主题色变化后数字按钮颜色会重新计算。
- 非数字按钮颜色保持不变。
- 多位数字输入、回退、清空。
- 小数点输入限制。
- 连续运算与等号计算。
- 除零错误提示。

## OpenSpec

本项目使用 OpenSpec 记录需求、设计和归档后的规格。

查看当前 active changes：

```sh
openspec list
```

查看已同步规格：

```sh
openspec list --specs
```

严格验证全部规格：

```sh
openspec validate --all --strict
```

当前主规格：

- `flutter-calculator-basic-ops`：定义计算器核心输入、四则运算、错误处理、清空和回退行为。
- `calculator-dynamic-digit-button-colors`：定义数字按钮动态配色、可读前景色和非数字按钮样式保持要求。

已归档变更：

- `2026-04-14-flutter-cross-platform-calculator`
- `2026-04-14-dynamic-number-button-colors`

## 主要文件

- `calculator_app/lib/main.dart`：计算器页面、状态管理、按钮渲染和动态颜色规则。
- `calculator_app/test/widget_test.dart`：核心行为和 UI 样式小部件测试。
- `openspec/specs/flutter-calculator-basic-ops/spec.md`：基础计算器行为规格。
- `openspec/specs/calculator-dynamic-digit-button-colors/spec.md`：动态数字按钮颜色规格。

## 开发注意事项

- 保持计算逻辑和按钮渲染逻辑变更可测试。
- 修改按钮布局时同步更新网格顺序测试。
- 修改数字按钮颜色公式时同步检查确定性、主题响应和前景色可读性测试。
- 非数字按钮具有语义色，不应被数字按钮动态配色规则影响。
- OpenSpec 变更完成后应归档，并运行 `openspec validate --all --strict`。
