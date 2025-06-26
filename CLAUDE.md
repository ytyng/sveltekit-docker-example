# Claude Code 用プロジェクト設定

このファイルは Claude Code が理解するためのプロジェクト設定とコンテキスト情報を記録しています。

## プロジェクト概要

SvelteKit と Docker を使用したモダンな Web アプリケーションの開発環境です。おしゃれな Hello, World ページを表示し、本番環境でのデプロイメントまで対応しています。

## 技術スタック

- **Frontend Framework**: SvelteKit v2
- **CSS Framework**: Tailwind CSS v4
- **Runtime**: Node.js 20
- **Package Manager**: npm
- **Containerization**: Docker
- **SSR Adapter**: @sveltejs/adapter-node

## ディレクトリ構造

```
src/
├── routes/
│   ├── +layout.svelte    # レイアウトコンポーネント
│   └── +page.svelte      # メインページ
├── app.html              # HTML テンプレート
├── app.css               # グローバル CSS
└── app.d.ts              # TypeScript 型定義

docker/
├── Dockerfile            # マルチステージビルド定義
├── build.sh              # イメージビルドスクリプト
├── run.sh                # コンテナ起動スクリプト
└── config.sh             # Docker 設定
```

## 開発コマンド

### 開発環境
```bash
npm run dev                 # 開発サーバー起動 (http://localhost:5173)
npm run dev -- --open      # 開発サーバー起動 + ブラウザ自動オープン
```

### ビルド
```bash
npm run build              # 本番用ビルド
npm run preview            # ビルド結果のプレビュー
```

### Docker
```bash
./docker/build.sh          # Docker イメージをビルド
./docker/run.sh            # Docker コンテナを起動 (http://localhost:3000)
```

### TypeScript チェック
```bash
npm run check              # TypeScript 型チェック
npm run check:watch        # TypeScript 型チェック (watch モード)
```

## スタイリング指針

- Tailwind CSS のユーティリティクラスを優先的に使用
- 独自の CSS は最小限に抑制
- レスポンシブデザインを考慮
- アクセシビリティ対応 (data-annotate 属性の活用)

## Docker 環境詳細

### マルチステージビルド
1. **Builder Stage**: 依存関係インストール + アプリケーションビルド
2. **Production Stage**: 本番用の軽量イメージ作成

### セキュリティ対策
- 非 root ユーザー (sveltekit:nodejs) での実行
- 必要最小限の依存関係のみインストール
- ポート 3000 での公開

### イメージ情報
- **Base Image**: node:20-alpine
- **Final Size**: 約 236MB
- **Port**: 3000
- **User**: sveltekit (uid:1001)

## 開発時の注意点

1. **E2E テスト対応**: UI 要素には `data-annotate` 属性を付与
2. **CSS 設計**: Tailwind CSS クラスを使用し、独自 CSS は避ける
3. **TypeScript**: 型安全性を保つため、適切な型定義を行う
4. **コンテナ環境**: Docker での動作確認を定期的に実施

## ファイル変更時の影響範囲

### `src/routes/+page.svelte`
- メインページの表示内容
- UI コンポーネントとスタイリング

### `src/routes/+layout.svelte`
- 全ページ共通のレイアウト
- グローバルなメタデータ設定

### `docker/` 配下のファイル
- Docker イメージビルド設定
- コンテナ起動設定

### `svelte.config.js`
- SvelteKit の全体設定
- アダプター設定 (現在: @sveltejs/adapter-node)

## トラブルシューティング

### よくある問題

1. **Docker ビルドエラー**: 
   - Node.js のバージョン確認
   - package.json の依存関係チェック

2. **Tailwind CSS が効かない**:
   - vite.config.ts の設定確認
   - ビルドプロセスの再実行

3. **SSR エラー**:
   - adapter-node の設定確認
   - ブラウザ専用 API の使用有無チェック

## 今後の拡張予定

- [ ] E2E テストの追加 (Playwright)
- [ ] CI/CD パイプラインの構築
- [ ] パフォーマンス最適化
- [ ] PWA 対応検討