# lib 結構硬規則（Index-First）

本文件是 `lib/` 目錄的結構硬規則。
目標是避免命名漂移、跨層耦合與隨意直連內部檔案。

## 1. 入口規則

- 每個層級目錄必須有 `index.dart` 作為對外入口。
- 跨層引用時，優先 import 該層 `index.dart`。
- 禁止跨層直接 import 其他層的內部檔案路徑。

## 2. 專案層規則

- `lib/projects/<project>/` 對外入口為 `index.dart`。
- `lib/main_<project>.dart` 只能 import 對應 `lib/projects/<project>/index.dart`。
- `lib/projects/<project>/register.dart` 負責將 project modules 交給共用 assembly。
- `lib/projects/<project>/modules/<module>/` 為模組單位。
- module 內 `pages/widgets/services/models/router` 各子層需有 `index.dart`。

## 3. 匯入邊界規則

- 允許：
  - 同層內部最小必要直連
  - 子層透過同模組子層 `index.dart` 導入
- 禁止：
  - `main.dart`、`world.dart` 直連模組內深層檔案
  - `project_a` 直連 `project_b` 內部實作（反之亦同）

## 4. 命名規則

- 檔名：`snake_case.dart`
- 類名：`PascalCase`
- 禁止為了區分專案加 `B`、`A` 這類臨時後綴；以目錄邊界區分。

## 5. 啟動規則

- 專案選擇來源只允許 `FLUTTER_PROJECT`（由 `.env` 或外部環境傳入）。
- 啟動 target 必須是 `lib/main_<project>.dart`。
- 平台核心 (`core` / `world`) 不得持有專案裁決邏輯。

## 6. 變更規則

- 新增結構前先對齊本文件。
- 若需破例，必須先更新本文件再實作。
