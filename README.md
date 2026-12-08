# Programmable AC Power Supply

[開發 Wiki · 規格總目錄](docs/README.md) · [KiCad 專案說明](hardware/ac_power_supply/README.md)

以 KiCad 10 設計的單相、可程式控制 AC 電源。目標是覆蓋全球常見市電輸出，暫定連續輸出上限 1 kVA，並能供應 LED 驅動器的高峰值啟動電流。

本機提供可重現的供電條件，用來採集 DUT 電力資料並與外接參考儀表比對。安全保護與操作人員防護優先於內建量測精度。

> **安全狀態：架構草案，禁止製造或接上市電。** 目前檔案只建立需求、架構分頁與驗證框架；任何實體打樣前，必須完成危害分析、絕緣協調、元件額定值、熱設計與合格人員審查。

## 目前基線

- 單相正弦波輸出可分別設定電壓與頻率，穩態設計範圍為 **90–270 Vrms、42–65 Hz**，用於模擬全球常見低壓供電及其容差。
- 輸出預設至少包含 100 V / 50 Hz、110 V / 60 Hz、120 V / 60 Hz、230 V / 50 Hz；更多地區可用自訂設定點重現。
- 暫定連續輸出上限為 1,000 VA。若在 90 Vrms 提供滿額輸出，需約 11.11 Arms；實際電流上限與降額曲線待定。
- 負載浪湧目標源自 MEAN WELL XLG-75-L-AB。原廠在 230 Vac 冷啟動標示典型 50 A 峰值，約 300 µs 為半峰值脈寬。整組 DUT 的波形及重複測試條件待確認。
- 控制協定基線：SCPI-like command model；USB CDC 為 MVP 候選，Ethernet / RS-485 尚未定案。
- 架構候選：輸入保護與 EMI → PFC / DC link → 隔離 DC/DC → SPWM inverter → LC filter → 輸出保護與量測。

完整規格與狀態見[需求基線](docs/PROJECT_REQUIREMENTS.md)。系統方塊圖與分頁責任見[架構說明](docs/ARCHITECTURE.md)。

## 專案入口

- [開發 Wiki 的主題索引](docs/README.md#主題索引)
- [KiCad 專案檔](hardware/ac_power_supply/ac_power_supply.kicad_pro)
- [安全與法規](docs/SAFETY_AND_COMPLIANCE.md)
- Notion：[AC Power Supply｜個人專案知識庫（非公司專案）](https://app.notion.com/p/43034fb1d7ac81e08bfbf296acd6dcb8)

## 快速驗證

PowerShell：

```powershell
./scripts/verify-kicad.ps1
```

驗證腳本會尋找 KiCad 10 `kicad-cli`，執行 ERC / DRC，並將報告放在未版控的 `build/kicad/`。空白或骨架頁面通過 ERC/DRC，只代表檔案結構有效，不代表電氣設計安全或正確。

## 變更規則

1. 需求或架構變更先更新[需求基線](docs/PROJECT_REQUIREMENTS.md)或[架構決策紀錄](docs/decisions/README.md)，再改 KiCad。
2. Claude Code 的細節實作必須由已批准的工作包驅動。格式見[工作包範本](work-packages/TEMPLATE.md)。
3. 不得把 KiCad DRC 數值當作安規認證；暫定間距必須在工作環境與適用標準確定後重算。
4. 任何「可製造」狀態都需要獨立的人類工程審查與實測證據。
