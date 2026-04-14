## Why

现有项目缺少一款统一的跨平台计算器示例，难以在 Android 与 iOS 上快速验证 Flutter UI 及状态管理的实践效果。通过实现一个包含四则运算、清空与小数点功能的计算器，可提供教学与演示用途的基线应用，方便团队在移动端演示 Flutter 能力。

## What Changes

- 新增一个 Flutter 页面/应用入口，提供加、减、乘、除、小数点及清空功能。
- 支持在 Android 与 iOS 上构建与运行，确保操作体验一致。
- 定义输入校验与错误提示（如除数为 0）。
- 预留后续扩展（如历史记录）所需的状态管理结构。

## Capabilities

### New Capabilities
- `flutter-calculator-basic-ops`: 提供跨平台 Flutter UI、状态管理与四则运算逻辑的基础计算器，涵盖按键布局、输入控制与错误处理。

### Modified Capabilities
- *None.*

## Impact

- Flutter 主入口与 widget 结构需要扩展。
- 构建配置须确保 Android 与 iOS 目标可用。
- 需要新的单元/小部件测试覆盖基本运算与输入规则。
