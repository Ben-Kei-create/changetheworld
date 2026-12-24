# TERRA — Stories of Our World（Mac） — 申請前チェック

状態: 申請直前の準備まで（2026-12-24, Claude）。**このブランチはまだXcodeでビルドしていません。**

## このブランチで直したこと
- Package.swift（SwiftPMの実行ファイル）のままでは Mac App Store 用にアーカイブできないため、XcodeGen の TERRA/project.yml で macOS アプリのターゲットを追加（Package.swift は残しています）
- アプリアイコンが空だったので、仮アイコン（深い宇宙に地球）を16〜1024pxの全サイズで追加
- Info.plist：Bundle ID とバージョンを設定値から取るように、暗号化申告 NO を追加、著作権表記を「TERRA Studio」から「Fumiaki Mogi」に
- ブランチは一番新しい claude/pensive-fermat-gte652 を元にしています

## Xcodeでのビルド手順
1. `git clone https://github.com/Ben-Kei-create/changetheworld.git && cd changetheworld && git checkout claude/submission-prep`（既にあるなら `git fetch && git checkout claude/submission-prep`）
2. cd TERRA && xcodegen generate
3. `open TERRA.xcodeproj`（TERRA フォルダ内） → 実機かシミュレータで起動確認
4. 確認点：
- 6人の物語が最初から最後まで進むか
- 日本語・英語の切り替え
- BGM・効果音ファイルが無いので無音で動く（落ちないこと）
- Archive → Validate App で App Sandbox・アイコンの警告が出ないか
5. Product > Archive → Distribute（バージョン 1.0.0 / ビルド 1、Bundle ID `world.terraapp.TERRA`）

## 本人の作業として残っているもの
- cd TERRA してから xcodegen generate
- BGM・効果音（PHYSICAL_BLOCKERS.md の 3）を入れるか、無音で出すか決める
- App Store Connect で macOS アプリ登録（Bundle ID world.terraapp.TERRA。自分の命名に揃えるなら com.fumiakiMogi777.TERRA に変更）
- プライバシーURL：GiveTeX の /apps/terra/ が既にあるので、そのページの /privacy/ を使う
- 価格 9.99 の設定、Mac用スクリーンショット
- アイコンは仮
