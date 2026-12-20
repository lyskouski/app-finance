[اللغة العربية (AR)](./about_ar.md) |
[Azərbaycanlı (AZ)](./about_az.md) |
[Latsinka (BE)](./about_be_EU.md) |
[Тарашкевіца (BE)](./about_be.md) |
[Čeština (CS)](./about_cs.md) |
[Deutsch (DE)](./about_de.md) |
[English (EN-US)](./about_en.md) |
[Español (ES)](./about_es.md) |
[فارسی (FA)](./about_fa.md) |
[Français (FR)](./about_fr.md) |
[हिंदी (HI-IN)](./about_hi.md) |
[Bahasa Indonesia (ID)](./about_id.md) |
[Italiano (IT)](./about_it.md) |
日本語 (JA) |
[ქართული (KA-GE)](./about_ka.md) |
[한국어 (KO)](./about_ko.md) |
[Nederlandse (NL)](./about_nl.md) |
[Polski (PL)](./about_pl.md) |
[Português Europeu (PT)](./about_pt.md) |
[Português Brasileiro (PTB)](./about_pt_BR.md) |
[Limba română (RO)](./about_ro.md) |
[Русский (RU)](./about_ru.md) |
[Türk dili (TR)](./about_tr.md) |
[Українська (UK-UA)](./about_uk.md) |
[简体中文 (ZH-CN)](./about_zh.md) |
[繁體中文 (ZH-TW)](./about_zh_TW.md) |

---

**Fingrom** オープンソースのクロスプラットフォーム財務会計アプリケーション。
このソリューションの目標は、直感的、効率的、包括的な財務会計アプリケーションを作成することです。
これにより、誰もが取り残されることなく、ユーザーが簡単に財務を管理できるようになります。

[![ビデオを見る](../images/presentation_en.png)](https://youtu.be/sNTbpILLsOw)

### 機能
- 会計（口座タイプ、通貨/暗号通貨）
  - メインページの`/`シンボル(名前)によるシンプルなグループ化
  - 合計、日付、タイトルによる並べ替え
  - 取引ログ
  - 更新日による金額の凍結（過去の履歴のインポート）
- 予算カテゴリー
  - メインページの`/`-シンボル(名前)によるシンプルなグループ化
  - 合計、日付、タイトルによる並べ替え
  - 限度額の再設定
    - 毎月月初に更新
    - 月ごとに設定可能な限度額
    - 収入との関係 (0.0 ... 1.0)
  - または、使用済み金額を表示することにより制限なし
  - さまざまなタイムライン: 週ごと、月ごと、年ごと
  - 週と月の開始日をカスタマイズ可能
  - 予算概要：負の値を無視するオプション
- 請求書、振込、収入（請求書）
  - 定期的なお支払い（ホームウィジェット付き）
  - フィルタリング
  - 予算カテゴリの仮定／予測
  - 請求書の分割
- 目標の定義
- 為替レート、サマリーのデフォルト通貨
- 指標
  - 予算
    - 予測（モンテカルロ・シミュレーションを使用）
    - 月ごとの予算上限と支出
  - 口座
    - ローソク足（OHLC）チャート
    - フローチャート: カテゴリー別の収入と支出
    - 収入の健康レーダー
    - 通貨分布
  - 手形
    - YTD支出
    - カテゴリー別バーレース
  - 目標ゲージチャート
  - 通貨ヒストリカルチャート
- デバイス間の同期（P2P）
- WebDavまたは直接ファイルを介したリカバリ
- CSVファイル、QIFファイル、OFXファイル、MT940ファイル、camt.053ファイルから請求書や請求書をインポート
- 他のアプリの `CSV` エクスポートからのインポート: Ivy Wallet, Cashew, YNAB, Mint, Monefy, Spendee, Wallet by BudgetBakers, Firefly III, Actual Budget, Toshl, Bluecoins, Goodbudget
- 汎用連携
  - Financial Transaction Services (FinTS 4.1)
  - SimpleFIN Bridge (US)
  - Enable Banking (EU)
  - Plaid (US, CA, UK, EU)
- 直接連携
  - Teller (US)
  - Wise API (Global)
  - Investec Programmable Banking（南アフリカ）
  - Monzo Developer API（英国）
  - Starling Bank Personal Access（英国）
  - Akahu Personal App（ニュージーランド）
  - Up Banking API（オーストラリア）
  - PrivatBank Autoclient（ウクライナ）
  - monobank Personal API（ウクライナ）
- 通知パーサー (Android)：銀行・決済アプリの通知から取引を作成
- AI アシスタント (MCP、デスクトップ)：Claude などのアシスタントが口座・予算・目標・取引を読み取り、許可すれば支出・収入・振替を追加できるローカルサーバー
- Excel の `XLSX` ファイルにエクスポート
- データの暗号化
- ローカライゼーション
- セキュリティ
  - ワンタイムパスワードによる保護
  - リカバリーコード
  - 生体認証
- ユーザーエクスペリエンス
  - 設定可能なメインページ（幅×高さのセットごとに複数の設定が可能）
  - レスポンシブ＆アダプティブデザイン
    - アダプティブ・ナビゲーション・パネル（上、下、右）とタブ（上、左）
  - テーマモード(ダーク、ライト、システム)とパレット定義(システム、カスタム、パーソナル -- カラーセレクター)
  - アカウント、予算、通貨の最後の選択を保持
  - フォーム上でフォーカスされた要素への自動スクロール
  - メインページでのセクションの展開/折りたたみ
  - スワイプによる編集と削除アクションへのクイックアクセス
  - 設定 "からズームイン/ズームアウト(60%から200%まで)
  - ショートカット

| 説明                                | ショートカット                   |
| ----------------------------------- | ------------------------------ |
| ナビゲーション ドロワーを開く / 閉じる | `Shift` + `Enter`              |
| 上へ移動                             | `上`                           |
| 下へ移動                             | `ダウン`                       |
| 選択した項目を開く                    | `Enter`                       |
| ズームイン                           | `Ctrl` + `+`                   |
| ズームイン (マウス使用)               | `Ctrl` + `スクロールダウン`     |
| ズームアウト                         | `Ctrl` + `-`                   |
| ズームアウト (マウス使用)             | `Ctrl` + `上にスクロール`       |
| ズームをリセット                      | `Ctrl` + `0`                  |
| 新しいトランザクションを追加           | `Ctrl` + `N`                  |
| 戻る                                | `Ctrl` + `Backspace`           |
<!--
| 選択した項目を編集                   | `Ctrl` + `E`                   |
| 選択した項目を削除                   | `Ctrl` + `D`                   |
-->
