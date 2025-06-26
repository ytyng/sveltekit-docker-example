# SvelteKit Docker Example 🚀

おしゃれな Hello, World を表示する SvelteKit アプリケーションの Docker 化サンプルです。

## 特徴 ✨

- 🌍 美しい Hello, World ページ
- 🐳 Docker での本番環境対応
- 🎨 Tailwind CSS を使用したモダンなデザイン
- 🚀 SvelteKit の SSR (Server-Side Rendering) 対応
- 📱 レスポンシブデザイン

## 技術スタック 🛠️

- **Frontend**: SvelteKit v2 + Tailwind CSS v4
- **Runtime**: Node.js 20
- **Containerization**: Docker (Multi-stage build)
- **Adapter**: @sveltejs/adapter-node

## 開発環境での起動 💻

### 前提条件
- Node.js 20+
- npm

### セットアップ
```bash
# 依存関係のインストール
npm install

# 開発サーバー起動
npm run dev

# ブラウザで自動的に開く場合
npm run dev -- --open
```

開発サーバーは http://localhost:5173 で起動します。

## Docker での実行 🐳

### ビルドと起動
```bash
# Docker イメージをビルド
./docker/build.sh

# コンテナを起動
./docker/run.sh
```

Docker コンテナは http://localhost:3000 で起動します。

### Docker コマンド
```bash
# コンテナの状態確認
docker ps

# ログの確認
docker logs -f sveltekit-app

# コンテナの停止
docker stop sveltekit-app

# コンテナの削除
docker rm sveltekit-app
```

## ビルド 🔨

```bash
# 本番用ビルド
npm run build

# ビルド結果のプレビュー
npm run preview
```

## プロジェクト構成 📁

```
.
├── docker/
│   ├── Dockerfile          # Docker イメージ定義
│   ├── build.sh           # ビルドスクリプト
│   ├── run.sh             # 起動スクリプト
│   └── config.sh          # 設定ファイル
├── src/
│   ├── routes/
│   │   ├── +layout.svelte # レイアウト
│   │   └── +page.svelte   # メインページ
│   ├── app.html           # HTML テンプレート
│   └── app.css            # グローバル CSS
├── static/                # 静的ファイル
├── package.json
├── svelte.config.js       # SvelteKit 設定
└── README.md
```

## 開発 🛠️

### コードの変更
- `src/routes/+page.svelte`: メインページの編集
- `src/app.css`: グローバルスタイルの編集
- `svelte.config.js`: SvelteKit の設定

### スタイリング
このプロジェクトは Tailwind CSS v4 を使用しています。独自の CSS は最小限に抑え、Tailwind のユーティリティクラスを活用してください。

## ライセンス 📄

MIT License
