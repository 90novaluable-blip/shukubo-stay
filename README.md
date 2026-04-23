# Shukubo Stay — プロジェクト一式

Spiritual Away「宿坊ステイ」シリーズの完全な成果物。
`~/Desktop/shukubo-stay/` に配置された本フォルダには、以下がすべて含まれています。

## フォルダ構成

```
shukubo-stay/
├── README.md                        ← このファイル
├── index.html                       ← 30宿坊のトップ／索引ページ（shukubo-alllist の複製）
├── shukubo-alllist.html             ← 同上（明示ファイル名版）
│
├── ekoin.html                       ← 30宿坊の個別詳細ページ（英語）
├── fukuchi-in.html
├── ichijoin.html
├── ... (計30ファイル)
│
├── skill-package/                   ← Claude Codeスキル
│   ├── shukubo-stay-page.skill      ← インストール用（134KB）
│   └── shukubo-stay-page-source/    ← 展開済みソース
│       ├── SKILL.md                 ← スキル仕様書
│       ├── LOCAL_IMAGES_README.md   ← 画像ローカル保存の実行手順
│       ├── scripts/                 ← 全ジェネレータ・ダウンローダ
│       ├── templates/               ← 共通CSS
│       └── data/                    ← 宿坊データ + images.json
│
└── strategy/
    └── shukubo-stay-monetization-strategy.md  ← アフィリエイト収益化戦略
```

## 30宿坊の地域別内訳

| 地域 | 宿坊 |
|------|------|
| 高野山（Koyasan · 20件） | Ekoin, Fukuchi-in, Ichijoin, Soji-in, Saizen-in, Kongo-sanmai-in, Rengejoin, Henjoson-in, Muryokoin, Sekishoin, Shojoshin-in, Fugenin, Eun-in, Hokiin, Daien-in, Joufukuin, Sainan-in, Yochi-in, Jimyo-in, Tentokuin |
| 永平寺（Fukui） | Hakujukan |
| 比叡山（Shiga） | Enryakuji Kaikan |
| 身延山（Yamanashi） | Kakurinbo |
| 成田（Chiba） | Naritasan Shinshoji |
| 善光寺（Nagano） | Kyoubonobou |
| 出羽三山（Yamagata） | Haguro Saikan |
| 宮島（Hiroshima） | Daisho-in |
| 仁和寺（Kyoto） | Omuro Kaikan |
| 三井寺（Shiga） | Mii-dera |
| 高尾山（Tokyo） | Takaosan Yakuoin |

## 画像について

各ページには Wikimedia Commons の画像URLがすでに埋め込まれています。

**画像ファイル本体はまだローカルに保存されていません。**
画像をダウンロードしてサーバー配信に切り替える場合は、以下を実行：

```bash
cd skill-package/shukubo-stay-page-source
python3 scripts/download_images.py --base-dir ~/Desktop/shukubo-stay --web-prefix /shukubo-stay
python3 scripts/regenerate_local.py --out ~/Desktop/shukubo-stay
```

詳細：`skill-package/shukubo-stay-page-source/LOCAL_IMAGES_README.md`

## スキルのインストール

Claude Desktopアプリで `shukubo-stay-page.skill` をダブルクリック、
または [Save skill] ボタンからインストール。

インストール後は「〇〇宿坊のページを作って」「次の宿坊ページを生成」などの
自然言語で呼び出し可能になります。

## 公開前チェックリスト

- [ ] `data/images.json` の各画像のライセンス確認（Commonsページ参照）
- [ ] 各宿坊の住所・電話番号・公式URL確認（`ichinomiya-freshness` スキル活用可）
- [ ] アフィリエイトリンクの実際のリンクID書き換え（Booking.com / Agoda / Expedia）
- [ ] 画像のローカル保存（本フォルダ内で `download_images.py` 実行）
- [ ] モバイル表示確認（max-width 430px で最適化済み）
- [ ] 日本語版ページ（`/ja/`）の作成検討
- [ ] `ichinomiya-gatekeeper` スキルで公開前監査

## ライセンス表示について

画像は Wikimedia Commons の Creative Commons ライセンス下で利用。
HTML内の各画像直下に `Photo: [作者] / Wikimedia Commons / CC BY-SA 4.0` の
形式でクレジットが自動挿入されます。CC BY-SA 4.0 の場合、派生作品にも
同ライセンスが要求される点に留意。

---

© 2026 Spiritual Away · shukubo-stay
