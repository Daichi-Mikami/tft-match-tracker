# TFT戦績管理アプリ

Teamfight Tactics（TFT）の試合結果を記録する、Flutter製のスマホアプリです。
Flutter学習の一環として開発しています。

## できること

- 試合の記録（構成名・順位・LP増減）
- 記録した試合の一覧表示
- 平均順位・Top4率・LP合計の自動集計
- 間違えた試合の削除
- 試合データを端末内に保存（アプリを再起動しても消えません）

## 使っている技術

- Flutter / Dart
- shared_preferences（端末内へのデータ保存）

## 動かし方

```bash
flutter pub get
flutter run
```

## 今後追加したいこと

- 試合日やメモの記録
- 構成ごとの成績集計
- 見た目の改善