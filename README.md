# postkeeper

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Known Issue
- `MainView` 尚未處理非同步取得Postcard可能出現的錯誤

## Mock 資料

開發時可使用 `flutter run --dart-define=USE_MOCK=true` 啟動 mock 資料。此設定僅在 debug 模式生效；修改只保留在記憶體，重新啟動後重設。地點搜尋仍使用 Google Places。
