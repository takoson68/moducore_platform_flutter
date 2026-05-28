# DineCore Flutter 移植計劃執行書

## 文件定位

本文件是 `lib/projects/dineCore/` 的移植執行書。

目標是在已完成的 Flutter Runtime 小閉環之上，建立獨立的 DineCore App Project，不改寫 `project_a`，也不把 DineCore 業務邏輯放入 `core/`。

## 移植原則

- `dineCore` 是獨立 Project World，對應 `tenantId = dineCore`。
- 專案入口固定為 `lib/main_dineCore.dart`。
- 啟動方式由 `.env` 或外部環境變數 `FLUTTER_PROJECT=dineCore` 決定。
- `lib/projects/dineCore/` 擁有自己的 layout、modules、project config 與移植文件。
- `core/` 只提供 runtime、container、contracts、services、stores，不承載 DineCore 業務語意。
- 模組之間不得直接依賴彼此內部實作；共享事實必須經 API / contract 邊界。
- Layout 只反映 module activation 結果，不自行裁決 module 是否存在。

## 世界觀對齊檢討

本移植計劃符合目前世界觀，理由如下：

- Project selection：DineCore 只透過 `FLUTTER_PROJECT=dineCore` 與 `lib/main_dineCore.dart` 被選中，不引入 runtime project switch。
- Project isolation：DineCore 只新增於 `lib/projects/dineCore/`，不改寫 `project_a` 或 `project_b` 作為替代。
- Build-time resolution：啟動腳本仍依 project-specific entrypoint fail fast，不新增中央 `ProjectRegistry`。
- Core boundary：`core/` 只提供 runtime、container、contracts、services、stores，不承載餐廳、訂單、菜單、桌位等業務語意。
- Module boundary：DineCore modules 先以 declaration 進入世界，後續頁面與資料流不得跨 module 直接讀寫內部狀態。
- API authority：顧客端與商家端共享事實需經 API / contract 邊界，不以 module store 或 layout state 當作跨模組真相。
- Layout boundary：DineCore layout 只能消費 activation 後的 routes/pages/nav/ui slots，不決定 module 是否存在或可見。

需要持續防守的風險：

- 不得把 DineCore project-level service 變成跨模組業務中心。
- 不得為了讓顧客端與商家端快速互通而共享 module store。
- 不得把 Vue 的 `import.meta.glob` 或動態掃描語意搬成 Flutter runtime registry。
- 不得讓 layout 直接寫死完整業務流程，layout 只做 shell 與 navigation projection。

## 參考來源

主要參考：

- `_專案參考/frontend/projects/dineCore/project.config.js`
- `_專案參考/frontend/projects/dineCore/modules/index.js`
- `_專案參考/frontend/projects/dineCore/docs/完成的舊檔案/DINECORE_MODULE_MAP.md`
- `_專案參考/frontend/projects/dineCore/docs/完成的舊檔案/DINECORE_CURRENT_STATE.md`
- `_workPace/實作文件/Runtime小閉環.md`

## 目標 Project Config

第一階段 DineCore Flutter project config 應對齊下列語意：

```text
name: dineCore
title: DineCore
tenantId: dineCore
description: 餐廳手機點餐與員工工作台專案
```

預計模組地圖：

```text
顧客端：
- entry
- menu
- cart
- checkout
- order_tracker

商家端：
- staff_auth
- counter
- kitchen
- dashboard
- reports
- audit_close
- menu_admin
- table_admin
- restaurant_map_editor
```

Flutter 檔案命名可使用 `snake_case`，但 project id 暫依既有參考與使用者指定保留 `dineCore`。

## 里程碑

### D0：Project Scaffold 建立

狀態：已完成（2026-05-28）

目的：
- 建立獨立 `lib/projects/dineCore/`。
- 建立 `lib/main_dineCore.dart`。
- 保留 `project_a` 不被改造成 DineCore。

完成標準：
- `FLUTTER_PROJECT=dineCore` 可解析到 `lib/main_dineCore.dart`。
- `dineCore` project config 可被讀取。
- `core/` 無 DineCore 業務邏輯。

驗證：
```bash
flutter analyze
flutter test
flutter build macos --debug --target lib/main_dineCore.dart
```

紀錄：
```text
日期：2026-05-28
執行者：AI
完成內容：以 lib/projects/_template 建立 lib/projects/dineCore/，建立 lib/main_dineCore.dart，補上 DineCore project config 與本移植計劃執行書。
驗證結果：flutter analyze 通過；flutter test 通過（18 tests）；flutter build macos --debug --target lib/main_dineCore.dart 通過。
補充：為保留使用者指定的 project id 與目錄名稱 dineCore，lib/main_dineCore.dart 加入 file_names lint 例外。
阻塞：無
```

### D1：DineCore Module Map 對齊

狀態：已完成（2026-05-28）

目的：
- 將目前模板的 `home/settings` scaffold 收斂為 DineCore module map。
- 先建立 module declaration，不急著搬完整 UI。

工作項目：
- 移除模板語意的 `home`、`settings` module declaration。
- 建立顧客端 module placeholder：`entry`、`menu`、`cart`、`checkout`、`order_tracker`。
- 建立商家端 module placeholder：`staff_auth`、`counter`、`kitchen`、`dashboard`、`reports`、`audit_close`、`menu_admin`、`table_admin`、`restaurant_map_editor`。
- 確認 `ProjectConfig.modules` 與 `collectProjectModules()` 一致。
- 每個 placeholder 只提供最小 page / route / descriptor，不先搬完整 Vue UI。

完成標準：
- 啟動後 active modules 與 DineCore module map 一致，且不再出現模板 `home/settings`。
- 移除任一 module declaration 不影響其他 module 編譯。
- Layout 導航來自 activation 結果。
- 測試覆蓋 `ProjectConfig.modules` 與 DineCore module declaration 完全一致。

紀錄：
```text
日期：2026-05-28
執行者：AI
完成內容：移除 DineCore 的模板 home/settings module declaration，建立 14 個 DineCore placeholder modules，並以共用 DineCorePlaceholderPage 作為最小頁面投影。
模組清單：entry、menu、cart、checkout、order_tracker、staff_auth、counter、kitchen、dashboard、reports、audit_close、menu_admin、table_admin、restaurant_map_editor。
驗證結果：flutter analyze 通過；flutter test 通過（18 tests）；flutter build macos --debug --target lib/main_dineCore.dart 通過。
阻塞：無。flutter analyze 首次在 sandbox 內因 macOS ephemeral 權限失敗，改以授權執行後通過。
```

### D2：DineCore Layout Shell

狀態：已完成（2026-05-28）

目的：
- 建立 DineCore App 的顧客端 / 商家端 shell 邊界。
- 對齊 Vue 參考的 `layout/LayoutRoot.vue` 語意，但不照搬 Vue 技術細節。

工作項目：
- 顧客端 shell：桌號入口、菜單、購物車、訂單狀態入口。
- 商家端 shell：員工登入狀態、工作台導航、角色可見入口。
- 空狀態與模組缺席狀態需合法呈現。

完成標準：
- Layout 不直接 import module 深層內部實作。
- Layout 不裁決 module visibility。
- 手機優先顧客端與桌機/平板商家端有明確呈現策略。

紀錄：
```text
日期：2026-05-28
執行者：AI
完成內容：建立 DineCore 專屬 shell，將 activation 後的 pages 依 module id 分為顧客端、商家端與其他區塊；寬版使用側欄導航，窄版使用上方分組導航；內容區只顯示目前選取的 active module page。
完成檔案：lib/projects/dineCore/layout/app_shell.dart、lib/projects/dineCore/layout/layout_root.dart、lib/projects/dineCore/layout/theme.dart、test/widget_test.dart
驗證結果：flutter analyze 通過；flutter test 通過（19 tests）；flutter build macos --debug --target lib/main_dineCore.dart 通過。
阻塞：無
```

### D3：顧客端第一條業務閉環

狀態：已完成（2026-05-28）

目的：
- 先完成 DineCore 的最小可操作顧客端閉環。

流程：
```text
entry -> menu -> cart -> checkout -> order_tracker
```

工作項目：
- `entry`：桌號入口與 session placeholder。
- `menu`：菜單列表 mock data。
- `cart`：加入餐點與本批餐點確認。
- `checkout`：送出 mock order。
- `order_tracker`：顯示送出結果與狀態。

完成標準：
- 顧客可在 Flutter app 內完成一次 mock 點餐流程。
- 狀態不跨 module 直接讀寫，必要共享資料先經 project API / contract 邊界封裝。
- 測試涵蓋至少一條成功流程。

紀錄：
```text
日期：2026-05-28
執行者：AI
完成內容：建立 DineCoreGuestOrderingFlow 作為 project-level mock flow 邊界，透過 DineCoreGuestFlowScope 提供給顧客端 modules；完成 entry、menu、cart、checkout、order_tracker 五個顧客端頁面，支援入桌、加菜、查看購物車、送出 mock order、追蹤訂單。
完成檔案：lib/projects/dineCore/services/guest_ordering_flow.dart、lib/projects/dineCore/services/index.dart、lib/projects/dineCore/modules/entry/entry_page.dart、lib/projects/dineCore/modules/menu/menu_page.dart、lib/projects/dineCore/modules/cart/cart_page.dart、lib/projects/dineCore/modules/checkout/checkout_page.dart、lib/projects/dineCore/modules/order_tracker/order_tracker_page.dart、test/widget_test.dart
驗證結果：flutter analyze 通過；flutter test 通過（20 tests）；flutter build macos --debug --target lib/main_dineCore.dart 通過。
阻塞：無
```

### D4：商家端工作台第一版

狀態：待執行

目的：
- 建立員工側最小工作台，接住顧客端 mock order。

工作項目：
- `staff_auth`：員工登入 placeholder。
- `counter`：訂單列表與明細 placeholder。
- `kitchen`：待製作訂單看板 placeholder。
- `dashboard`：營運摘要 placeholder。

完成標準：
- 商家端可看到 D3 建立的 mock order 投影。
- 員工側權限判斷使用單一 auth state。
- 商家端 modules 缺席時 layout 不崩潰。
- 商家端讀取訂單投影不得直接讀顧客端 module store。

### D5：API Boundary 與資料模型對齊

狀態：待執行

目的：
- 把 D3/D4 的 mock flow 收斂到可替換的 API contract 邊界。

工作項目：
- 定義 DineCore project-level API adapter 位置。
- 對齊 Vue 參考的 guest ordering session、cart、checkout、staff session 概念。
- 區分正式資料、前端狀態投影與暫時 UI 狀態。

完成標準：
- 不以 module store 作為跨模組事實來源。
- 後續切 real API 不需要改動 module UI 的主要流程。
- API 失敗狀態有可恢復呈現。

### D6：回歸測試與移植檢查

狀態：待執行

目的：
- 確認 DineCore 移植沒有破壞 Flutter Runtime 小閉環。

驗證：
```bash
flutter analyze
flutter test
flutter build macos --debug --target lib/main_dineCore.dart
FLUTTER_PROJECT=dineCore ./run_flutter.sh macos
```

完成標準：
- Runtime 小閉環測試仍通過。
- DineCore scaffold 與主要 mock flow 測試通過。
- `project_a`、`project_b` 仍可分析與測試。

## 下一步

接著執行 D4：商家端工作台第一版。

D4 應讓 staff_auth、counter、kitchen、dashboard 先讀取 D3 產生的 mock order 投影，但不得直接讀顧客端 module store；資料仍需經 DineCore project-level flow / contract 邊界取得。
