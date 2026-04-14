## Context

现有代码库缺乏一个可复用的 Flutter 计算器示例，移动端 Demo 场景依旧依赖原生实现。团队需要一份结构清晰的 Flutter 页面来演示 Material 3 组件、跨平台状态管理与输入校验。目标是在单一代码库中，通过同一套 widget 支撑 Android 与 iOS 构建，减少重复 demo 的维护成本。

## Goals / Non-Goals

**Goals:**
- 提供一个在 Android 与 iOS 上行为一致的 Flutter 计算器。
- 支持加、减、乘、除、小数点与清空操作，并覆盖错误提示（例如除零）。
- 采用清晰的状态管理与可扩展布局，方便后续添加记忆或历史功能。
- 提供可测试的业务逻辑，便于编写单元/小部件测试。

**Non-Goals:**
- 不实现科学计算、函数运算或历史记录等高级功能。
- 不引入第三方状态管理库（如 Bloc、Riverpod），先采用 StatefulWidget。
- 不重构现有原生模块，Flutter 页面以新增形式集成。

## Decisions

1. **状态管理方式：StatefulWidget + 内部状态**  
   - 逻辑简单，直接在 `_CalculatorPageState` 中维护显示值、操作符、操作数。  
   - 备选：使用 `ChangeNotifier` 或 Bloc，但对当前需求过度设计。

2. **UI 布局：`GridView.builder` 生成按键**  
   - 容易在不同屏幕尺寸上保持一致；新增/调整按键时仅修改数据源。  
   - 备选：`Table` 或 `Wrap`，但对固定网格需要更多手动约束。

3. **输入解析：使用 `double` 与字符串显示**  
   - 通过 `double.tryParse` 计算，显示层保留未提交的小数输入。  
   - 备选：借助 `Decimal`/`BigInt`，但当前精度需求有限。

4. **错误处理：`ScaffoldMessenger` SnackBar**  
   - 提供轻量反馈，无需额外弹窗。  
   - 备选：对显示屏直接渲染错误文本，但会打断数值输入。

5. **构建集成：沿用现有 Flutter 项目结构**  
   - 通过 `main.dart` 定义 `runApp`，在现有 `android/`、`ios/` 目录下直接构建，无需新增平台代码。

## Risks / Trade-offs

- **除零提示仅 Snackbar** → 若在无 Scaffold 场景复用会失效；可通过可注入的错误回调缓解。
- **使用 `double` 可能带来浮点精度误差** → 后续可替换为 `Decimal` 实现，当前场景接受微小误差。
- **StatefulWidget 状态集中** → 当功能扩展时可能变复杂；可通过提炼 `CalculatorController` 类或引入状态管理库减轻。

## Migration Plan

1. 在 `lib/main.dart` 中实现新的 `CalculatorApp` 与 `CalculatorPage`。
2. 运行 `flutter pub get`（若新增依赖）并执行 `flutter test` 确认逻辑。
3. 针对 Android 执行 `flutter build apk`，针对 iOS 执行 `flutter build ios --simulator`，验证界面与交互。
4. 若需发布，将新的入口集成到现有导航或 Demo 菜单，再执行常规打包流程。
5. 回滚策略：保留旧版本 `main.dart`，若发现问题直接还原或切回原始入口。

## Open Questions

1. 需要将计算器嵌入现有应用导航还是作为独立示例应用？  
2. 是否需要国际化（多语言按钮标签、提示）？  
3. 将来是否需要记录操作历史或支持横屏专用布局？
