# AC Power Supply 開發 Wiki

[專案首頁](../README.md)

這裡是專案規格、架構和設計依據的總目錄。從下表可直接跳到各頁的相關段落。

## 建議閱讀順序

1. 先看[用途與範圍](PROJECT_REQUIREMENTS.md#mission-and-scope)，了解電源如何用來重現供電環境與校正 DUT（待測設備）。
2. 再看[系統方塊圖](ARCHITECTURE.md#candidate-architecture)與[安全計畫](SAFETY_AND_COMPLIANCE.md)，了解各電路的責任，以及製造、上電前需要哪些審查。
3. 要開始工作時，從[開發路線](ROADMAP.md)確認目前階段，再查[跨裝置設定](DEVELOPMENT_ENVIRONMENT.md)及[工作包範本](../work-packages/TEMPLATE.md)。

## 主題索引

| 主題 | 可直接查閱 |
|---|---|
| 規格基線 | [需求與驗證方式](PROJECT_REQUIREMENTS.md#product-requirements) · [目前待定事項](PROJECT_REQUIREMENTS.md#open-decisions-required-before-topology-freeze) |
| 市電與輸出 | [電壓、頻率與功率需求](PROJECT_REQUIREMENTS.md#output-and-power) · [各地市電資料與端點依據](PROJECT_REQUIREMENTS.md#regional-supply-references-for-out-003-and-out-004) |
| LED 驅動器與 DUT 校正 | [浪湧需求](PROJECT_REQUIREMENTS.md#inrush) · [XLG-75-L-AB 與參考儀表](PROJECT_REQUIREMENTS.md#dut-calibration-and-reference-instruments) · [校正操作安全](SAFETY_AND_COMPLIANCE.md#calibrating-the-dut-safely) |
| 架構與 KiCad | [主功率路徑](ARCHITECTURE.md#main-power-path) · [控制與保護路徑](ARCHITECTURE.md#control-and-protection-paths) · [上電與故障狀態](ARCHITECTURE.md#control-states-minimum) · [分頁責任](ARCHITECTURE.md#partition-responsibilities) · [KiCad 專案入口](../hardware/ac_power_supply/README.md) |
| 設計決策 | [ADR 索引](decisions/README.md) · [ADR-0001 功率轉換架構](decisions/0001-power-conversion-architecture.md) |
| 電氣與控制介面 | [電氣網域與命名](INTERFACE_CONTROL.md#electrical-domains-and-naming) · [可程式控制命令](INTERFACE_CONTROL.md#programmable-command-model-candidate) · [功率級控制訊號](INTERFACE_CONTROL.md#power-stage-control-interface-to-be-quantified) |
| 安全與驗證 | [保護與安全需求](PROJECT_REQUIREMENTS.md#protection-and-safety) · [安全文件與證據](SAFETY_AND_COMPLIANCE.md#required-safety-artifacts-before-topology-freeze) · [人員審查關卡](SAFETY_AND_COMPLIANCE.md#human-review-gates) |
| 開發環境與資源 | [環境與跨裝置流程](DEVELOPMENT_ENVIRONMENT.md) · [工具與第三方資源](TOOLING_AND_LIBRARIES.md) |
| 協作與實作 | [Codex／Claude Code 分工](AI_COLLABORATION.md#default-responsibility-split) · [工作包範本](../work-packages/TEMPLATE.md) · [交付格式](AI_COLLABORATION.md#handoff-format-from-claude-code) |

## 文件維護

需求編號及狀態集中在[需求基線](PROJECT_REQUIREMENTS.md#product-requirements)。架構選擇及取捨集中在[設計決策紀錄（ADR）](decisions/README.md)。工作包與其他頁面引用這兩處，方便在規格變更時追到原始依據。

新增頁面時，從此目錄加入連結，新頁也要提供返回目錄的入口。跨頁引用使用相對路徑，內容較長時直接連到相關標題並保留需求編號。更名檔案、標題或移動章節時，一併更新指向該處的連結。

架構圖和狀態圖用 Markdown 內的 Mermaid 區塊維護，修改後可直接在 GitHub 的 Markdown 預覽核對。圖旁保留文字說明和介面引用，方便用純文字閱讀的同事理解。需要網頁版時，可從同一份 Markdown 產生 HTML。[GitHub 圖表文件](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams)
