# TERRA — App Store Metadata

対象: Mac App Store（macOS 14.0+）  
Bundle ID: `world.terraapp.TERRA`  
Version: 1.0.0 / Build: 1  
SKU案: `terra-mac-1`  
著作権: © 2026 Fumiaki Mogi

このアプリは **macOS 専用** です。iOS / iPadOS ターゲットはありません。

---

## 日本語メタデータ

### 名前（30文字以内）
`TERRA — 地球の物語`

### サブタイトル（30文字以内）
`7人の物語。ひとつの世界。`

### プロモーションテキスト（170文字以内）
セネガルからスウェーデンまで、7人の人生に入り込む物語ゲーム。気候変動、海、森、教育、食、孤独、未来への不安。簡単な正解はない選択を、自分のペースでたどります。広告なし。オフライン。

### キーワード（100文字以内、カンマ区切り）
`物語,選択,地球,気候,教育,共感,インディー,社会,平和,学習,ストーリー,世界`

### 説明
```
世界は、見出しではない。

セネガルで、太陽光エンジニアのアマラは、40の村に電気を届ける計画と、役人の賄賂のあいだで立ち止まる。
上海で、19歳のメイ・リンは、企業が伏せたいマイクロプラスチックのデータを抱えている。
アマゾンで、カルロスの共同体は、先祖代々守ってきた森の境界に立つ。

TERRAは、こうした選択の内側へあなたを連れていくMac向けの物語ゲームです。戦闘もタイマーもライフもありません。読むこと、選ぶこと、その結果を受け止めること。それだけです。

【収録されている物語】
・Amara Diallo（セネガル）— 気候危機と太陽光
・Mei Lin（中国）— 海洋プラスチック
・Carlos Vega（ペルー）— 森林破壊
・Fatima Al-Hassan（ヨルダン）— 教育と格差
・James Okafor（ナイジェリア）— 都市の食と貧困
・Hana Nakamura（日本）— 孤独とつながり
・Astrid Lindqvist（スウェーデン）— 未来への不安

【特長】
・7つのオリジナル物語。各章のあとに、現実の背景データが表示されます
・選択には重みがあります。正解ボタンはありません
・世界地図から物語を選び、1つ終えると次の人物が解放されます
・文字サイズ、ハイコントラスト、動きを減らす設定
・進行状況、スコア、振り返りはMac内にだけ保存されます
・アカウント登録なし、広告なし、アプリ内課金なし、トラッキングなし
・インターネット接続なしで遊べます

物語本文は英語です。メニュー、設定、案内文は日本語と英語を切り替えられます。

TERRAは「理解することが、変化の最初の一歩になる」という考えから作られました。世界を救え、とは言いません。まず、誰かの位置から世界を見てほしい。

サポート: https://www.givetex.org/apps/terra/support/
プライバシーポリシー: https://www.givetex.org/apps/terra/privacy/
```

### サポートURL
https://www.givetex.org/apps/terra/support/

### マーケティングURL
https://www.givetex.org/apps/terra/

### プライバシーポリシーURL
https://www.givetex.org/apps/terra/privacy/

### カテゴリ
- プライマリ: Games
- セカンダリ: Education  
  （Games内サブカテゴリ候補: Adventure / Role Playing / Family）

### 年齢制限の目安
12+ 推奨。暴力の描写は文章中心ですが、賄賂、難民キャンプ、森林破壊、気候不安など社会課題を扱います。App Store Connect の質問票で最終確認してください。

### 価格
GiveTex の掲載は「無料予定」です。App Store Connect で最終価格を設定してください。アプリ内課金はありません。

---

## English Metadata（任意・併記）

### Name
`TERRA — Stories of Our World`

### Subtitle
`Seven lives. One shared world.`

### Promotional Text
Step into seven lives across the planet. Climate, oceans, forests, education, food, loneliness, and eco-anxiety — told as choices with weight. No ads. Offline. No account.

### Keywords
`narrative,story,climate,education,empathy,indie,world,choice,social,learn`

### Description
```
The world is not a headline.

In Senegal, a solar engineer faces a bribe that could power forty villages. In Shanghai, a 19-year-old researcher holds data a consortium wants softened. In the Amazon, a land defender has 72 hours before the next cutting crew arrives.

TERRA is a Mac narrative game about those choices. No combat, no timers, no lives. You read, you decide, and you live with the outcome.

Seven original stories. Real-world context after every chapter. Progress stays on your Mac. No ads, no tracking, no in-app purchases, no account.

Story text is in English. Menus and guidance can be switched between English and Japanese.

Support: https://www.givetex.org/apps/terra/support/
Privacy: https://www.givetex.org/apps/terra/privacy/
```

---

## App Privacy チェックリスト（App Store Connect）

| 項目 | 回答 |
|------|------|
| データを収集するか | **いいえ**（Data Not Collected） |
| トラッキング | なし |
| 第三者広告 | なし |
| アカウント | なし |
| 位置情報 | なし（最初の問いは自由文であり、GPSではない） |
| 連絡先 / 写真 / カメラ / マイク | なし |
| 解析 / クラッシュ送信 | なし |
| ユーザーの自由入力 | 端末内 UserDefaults のみ。送信しない |
| Privacy Manifest | `PrivacyInfo.xcprivacy` で UserDefaults を `CA92.1` として申告 |
| 暗号化 | `ITSAppUsesNonExemptEncryption = NO`（独自暗号なし） |

収集データの種類はすべて「なし」で提出できます。

---

## App Review メモ（審査担当向け）

```
TERRA is a Mac-only narrative game (macOS 14+). It is fully offline.

No login is required. There is no demo account.

How to play:
1. Launch the app. Optional onboarding, then an optional local question: “Where did you come from?” This text stays on device and can be skipped.
2. From the main menu, choose Begin Journey.
3. On the world map, select an unlocked character pin (Amara and Mei Lin start unlocked).
4. Read each scene, choose an option, read the outcome, then continue. Keyboard 1/2/3 also selects choices.
5. After all seven stories, a local reflection screen appears.

Notes:
- Story prose is English. UI chrome can switch between English and Japanese from the main menu.
- BGM/SFX audio files are not bundled in this build. The game runs silently; missing audio does not crash.
- Support: https://www.givetex.org/apps/terra/support/
- Privacy: https://www.givetex.org/apps/terra/privacy/
- No ads, no ATT prompt, no SKAdNetwork, no third-party SDKs.
- Sandbox is enabled. The app does not request network client entitlement; Support/Privacy links open in the user’s browser.
```

---

## 広告 / ATT / SKAdNetwork

- AdMob: **未使用**
- ATT (`NSUserTrackingUsageDescription`): **不要**
- SKAdNetworkItems: **不要**
- テスト広告ID: **なし**（Macで差し替えるIDはありません）

---

## スクリーンショット
Mac App Store 用。推奨 2880×1800、アルファなし。撮影指示は `MARKETING/screenshot_brief_for_local_agent.md` を参照。
