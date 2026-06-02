# 打包策略

## 目標使用者體驗

安裝流程應該像一般 Windows App 一樣直覺：

1. 使用者下載 `UXPlayReceiverSetup.exe`。
2. 安裝器複製管理程式與 UxPlay runtime。
3. 如果有內附 Bonjour 且系統尚未安裝，安裝器自動補上。
4. 安裝器建立 mDNS 與 UxPlay legacy ports 所需的防火牆規則。
5. 管理程式開啟後顯示繁體中文環境檢測頁。
6. 使用者在 iPhone 控制中心點選「螢幕鏡像輸出」，選擇接收器名稱。

## Runtime 選擇

第一版先使用 `uxplay-windows` release binaries，因為它已經處理掉許多 Windows dependency 問題。管理程式只從 `bin\uxplay.exe` 啟動核心，不把 runtime 寫死在 UI 裡，之後可以改成新版 FDH2/UxPlay build。

## 檢測流程

檢測順序要貼近 AirPlay 投影常見失敗路徑：

1. 作業系統與 CPU 架構。
2. Runtime 檔案。
3. Bonjour/mDNS 探索。
4. 網路類型。
5. 防火牆規則。
6. UxPlay 執行狀態。
7. AirPlay TCP listener 狀態。

這樣客服與非技術使用者可以有共同描述方式，例如「卡在 Bonjour」、「卡在防火牆」、「UxPlay 有啟動但連接埠沒開」。

## 發佈檢查清單

- 將 `uxplay.exe` 與必要 DLL 放入 `vendor\uxplay`。
- 若授權允許，將 Bonjour 安裝檔放入 `redist`。
- 確認 UxPlay 以 `-p` 啟動，並放行 UDP 5353、UDP 6000/6001/7011、TCP 7000/7001/7100。
- 在建置機安裝 .NET 8 SDK。
- 在建置機安裝 Inno Setup。
- 執行 `scripts\build.ps1`。
- 執行 `iscc packaging\installer.iss`。
- 在乾淨的 Windows 10 與 Windows 11 機器測試。
- 確認 Windows 防火牆開啟時，同一 Wi-Fi 下的 iPhone 仍可找到接收器。
