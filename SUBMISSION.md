# TERRA — Stories of Our World（Mac） — 申請前チェック

状態: App Store 提出準備（品質向上・本番アイコン・審査項目の静的確認まで）。**このLinux環境ではXcodeビルドをしていません。**

対象プラットフォーム: **macOS のみ**（iOSターゲットなし）

## このブランチで入れたこと
- 本番アプリアイコン `terra_1024.png`（1024×1024 / RGB / アルファなし）を `AppIcon.appiconset` に配置し、macOS用の 16〜512pt（@1x/@2x）を生成
- UI/UX とゲームフィールの品質向上（詳細はPR本文）
- `PrivacyInfo.xcprivacy` に UserDefaults（`CA92.1`）を申告
- 設定・About・ヘルプメニューからサポート / プライバシーポリシー（givetex.org）へ遷移
- セーブデータを v2 で一括保存。旧 v1 セーブも読み込み可能
- テストの人数前提を 7 人に修正
- `AppStore_Metadata.md` を追加

## Mac / Xcode での手順
1. `git fetch && git checkout cursor/app-store-quality-up-1fd3`（マージ後は提出用ブランチ）
2. `cd TERRA && xcodegen generate`
3. `open TERRA.xcodeproj` → ターゲット TERRA → Signing で Team を確認（`7R927F3U4V` が入っています）
4. My Mac で Run。確認点:
   - 初回: スプラッシュ → オンボーディング → 「君はどこからきた？」→ メニュー
   - 日本語 / English / Auto の切り替えでメニュー文言が変わること
   - 世界地図から物語を最後まで進め、解放バナーとスコア加算が出ること
   - 同じ物語の再プレイでスコアが二重加算されないこと
   - 設定の文字サイズ・ハイコントラスト・Reduce Motion
   - Settings の Support / Privacy Policy がブラウザで開くこと
   - アプリ再起動後も完了物語・スコア・音声設定が残ること
   - BGM/SFX ファイルは未同梱。無音でも落ちないこと
5. Product > Archive → Validate App
   - App Sandbox、アイコン、Privacy Manifest の警告がないか
6. Distribute → App Store Connect
   - Version 1.0.0 / Build 1
   - Bundle ID `world.terraapp.TERRA`
7. App Store Connect に `AppStore_Metadata.md` の文言、サポートURL、プライバシーURL、スクリーンショットを入れる

## 本人の作業として残っているもの
- Mac 上での Xcode ビルド、実機確認、Archive / Validate
- スクリーンショット撮影（`MARKETING/screenshot_brief_for_local_agent.md`）
- App Store Connect の価格設定（GiveTex掲載は無料予定）
- 必要なら BGM / 効果音ファイルの追加（無くても動作する）
- 証明書・プロビジョニング（Team 設定）
