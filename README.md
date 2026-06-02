# UXPlay 投影接收器 for Windows

這是一個以 UxPlay / uxplay-windows 為核心的 Windows 一鍵安裝包骨架，目標是讓一般使用者安裝後可以直接用 iPhone、iPad 或 Mac 進行 AirPlay 螢幕鏡像投影。

## 目標

安裝包需要做到：

- 安裝 UxPlay runtime 檔案。
- 加入 AirPlay / mDNS 所需的 Windows 防火牆規則。
- 啟動一個小型 Windows 管理程式。
- 顯示繁體中文環境檢測頁，讓使用者知道投影卡在哪個環節。

## 專案結構

- `src/UXPlayReceiver.Manager` - .NET WinForms 管理程式與環境檢測介面。
- `packaging/installer.iss` - Inno Setup 一鍵安裝包腳本。
- `scripts/build.ps1` - 發佈管理程式。
- `scripts/prepare-vendor.ps1` - 打包前整理 `vendor/uxplay` runtime 檔案。
- `vendor/uxplay` - 放入 `uxplay.exe` 與必要 DLL。
- `redist` - 可選擇放入 Bonjour 安裝檔。
- `THIRD_PARTY_NOTICES.md` - 第三方 runtime 與重新散佈注意事項。

## 建議 runtime 來源

第一版公開包建議先使用 `leapbtw/uxplay-windows` release binaries。它已經針對 Windows 做過整合，並符合多數使用者需要的 Bonjour/mDNS 流程。之後若要追新版功能，可以再把 runtime 換成 FDH2/UxPlay 的新建置版本。

## 建置方式

1. 將 runtime 檔案放進 `vendor/uxplay`：
   - `uxplay.exe`
   - 必要 DLL
   - upstream release 內附的其他 helper 檔案

2. 發佈管理程式：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build.ps1
```

如果只想驗證管理介面的編譯結果，尚未準備 runtime 時可以執行：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build.ps1 -AllowMissingRuntime
```

此模式產生的檔案不能接收 AirPlay 投影，也不應對外發布。

3. 使用 Inno Setup 建立安裝包：

```powershell
iscc .\packaging\installer.iss
```

安裝包會輸出到 `dist\installer`。

## 環境檢測項目

管理程式會檢查：

- Windows 版本與 CPU 架構。
- `bin\uxplay.exe` 是否存在。
- Bonjour Service 是否已安裝且正在執行。
- 目前網路類型是否適合區網投影。
- UDP 5353、UDP 6000/6001/7011、TCP 7000/7001/7100 防火牆規則是否存在。
- UxPlay 是否正在執行。
- AirPlay 預期 TCP 連接埠是否正在監聽。

介面提供「啟動投影」、「停止投影」、「重啟投影」、「重新檢測」、「修復防火牆」等操作。

## 第三方元件

此 repository 不直接提交 UxPlay runtime 或 Bonjour 安裝檔。正式發布前，請先閱讀 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)，確認第三方元件版本、授權與重新散佈條件。
