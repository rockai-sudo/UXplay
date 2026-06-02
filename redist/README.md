# 可選擇內附的安裝元件

正式打包前，可以把允許再散佈的第三方安裝檔放在這裡。

支援的 Bonjour 檔名：

- `Bonjour64.msi`
- `Bonjour.msi`
- `BonjourPSSetup.exe`

安裝器複製檔案後會執行 `scripts/install-prereqs.ps1`。如果 Bonjour 已經存在，會保持原狀；如果沒有內附 Bonjour 安裝檔，管理程式會在檢測頁把 `Bonjour / mDNS` 顯示為阻塞項目。
