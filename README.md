# Humanoit Windows Launcher

[繁體中文](#繁體中文) · [English](#english) · [日本語](#日本語)

---

## 繁體中文

[Humanoit](https://github.com/azakhary/humanoit)（瀏覽器 3D 角色編輯器）的非官方 Windows 一鍵啟動器。

### 功能
- 首次執行自動安裝套件、下載角色檔案
- 自動啟動 Companion 與編輯器（單一視窗）
- 自動開啟瀏覽器（優先 Chrome，其次 Edge）
- 可選擇安裝布料模擬（缺少 Git 或 uv 時透過 `winget` 安裝）

### 需求
Windows 10/11、[Node.js](https://nodejs.org/) 22.12 以上、Chrome 或 Edge、網路連線

### 使用方式
1. 下載 [Humanoit](https://github.com/azakhary/humanoit) 原始碼。
2. 將 `start-humanoit.bat` 放到 `package.json` 所在的資料夾。
3. 雙擊執行。首次執行時，按 Enter 使用預設資料夾，閱讀條款後輸入 `I agree`。
4. 在編輯器按 **Connect**，確認網址後按 **Allow connection**。

使用期間請保持黑色視窗開啟，關閉即停止。

### 注意事項
角色檔案包含 Epic Games 的 MetaHuman 資料，下載前請閱讀 [Unreal Engine EULA](https://www.unrealengine.com/eula/unrealengine)。本專案不附帶任何角色檔案。Humanoit 由 Avetis Zakharyan 開發，授權請見原專案。

---

## English

An unofficial one-click Windows launcher for [Humanoit](https://github.com/azakhary/humanoit), a 3D character editor that runs in the browser.

### Features
- Installs packages and downloads character files on first run
- Starts Companion and the editor in a single window
- Opens your browser automatically (Chrome first, then Edge)
- Optional cloth simulation setup (installs Git or uv with `winget` if missing)

### Requirements
Windows 10/11, [Node.js](https://nodejs.org/) 22.12 or newer, Chrome or Edge, an internet connection

### Usage
1. Download the [Humanoit](https://github.com/azakhary/humanoit) source code.
2. Put `start-humanoit.bat` in the folder that contains `package.json`.
3. Double-click it. On first run, press Enter to use the default folder, review the terms and type `I agree`.
4. In the editor, click **Connect**, check the address and click **Allow connection**.

Keep the console window open while you work. Closing it stops Humanoit.

### Notes
The character files include MetaHuman data from Epic Games. Read the [Unreal Engine EULA](https://www.unrealengine.com/eula/unrealengine) before downloading. This project does not include any character files. Humanoit is developed by Avetis Zakharyan; see the original repository for its license.

---

## 日本語

ブラウザで動く3Dキャラクターエディター [Humanoit](https://github.com/azakhary/humanoit) 用の、非公式 Windows ワンクリックランチャーです。

### 機能
- 初回起動時にパッケージのインストールとキャラクターファイルのダウンロードを実行
- Companion とエディターを1つのウィンドウで起動
- ブラウザを自動で開く（Chrome を優先し、次に Edge）
- 布シミュレーションの導入（任意。Git や uv がない場合は `winget` でインストール）

### 必要な環境
Windows 10/11、[Node.js](https://nodejs.org/) 22.12 以降、Chrome または Edge、インターネット接続

### 使い方
1. [Humanoit](https://github.com/azakhary/humanoit) のソースコードをダウンロードします。
2. `package.json` があるフォルダーに `start-humanoit.bat` を置きます。
3. ダブルクリックして実行します。初回は Enter キーで既定のフォルダーを選び、利用規約を確認してから `I agree` と入力します。
4. エディターで **Connect** をクリックし、アドレスを確認して **Allow connection** をクリックします。

使用中は黒いウィンドウを開いたままにしてください。閉じると Humanoit が終了します。

### 注意事項
キャラクターファイルには Epic Games の MetaHuman データが含まれます。ダウンロード前に [Unreal Engine EULA](https://www.unrealengine.com/eula/unrealengine) をお読みください。本プロジェクトにキャラクターファイルは含まれません。Humanoit の開発者は Avetis Zakharyan 氏です。ライセンスは元のリポジトリをご確認ください。
