# Flutter プロジェクト: 健康度ベースの料理推薦アプリ

## 画像イメージ

| ホーム                 | カメラ                     | グラフ                   |
| ---------------------- | -------------------------- | ------------------------ |
| ![home](docs/home.png) | ![camera](docs/camera.png) | ![graph](docs/graph.png) |

## 機能概要

### おすすめ料理機能

- ユーザーの健康状態を考慮して、3つのおすすめ料理を表示。
- 適切な時間に注意表示と、撮影ページへの遷移オプション。

### 料理撮影と健康度算出

- 料理の撮影と、画像認識技術を利用した健康度算出。
- 非同期処理を使用してユーザーエクスペリエンスを向上。

#### 健康度算出ロジック

画像認識のモデルを用いて料理の画像を特定のラベルに分類します。<br>
この分類に関する詳細や計算方法は以下のとおりです：

<details>
  <summary>詳細を見る</summary>

  1. **度数の算出**: <br>
  画像認識モデルが料理の画像を特定のラベルに分類し、それに基づいて度数を算出します。<br>
  数式として表すと以下のようになります。

     $$D = \frac{\text{分類のindex番号}}{\text{分類数} - 1}
     $$

     $\text {ここで}、D\text{は料理の度数を表します。}
     $

  2. **栄養価の配置**: <br>
  $\text{栄養価が近い料理は、index番号が近くなるように配置されています。}
  $

  3. **健康度の算出**: <br>
  $\text{一週間の度数の記録のばらつきが大きいほど、健康度は高くなります。}
  $
  $\text{健康度} H \text{は度数の標準偏差} \sigma(D) \text{を使用して以下のように計算されます。}
  $
     $$H = CDF(\sigma(D))
     $$

     $\text{ここで、}CDF \text{は累積分布関数を表し、結果は} 0 < H < 1 \text{の範囲でスケールされます。}
     $

</details>

### 健康度グラフ表示

- 過去一週間の健康度をグラフ形式で表示。
- 過去のデータとの比較が可能。
- 各日の食事内容と時刻も併記。

## 開発ルール

- `main` ブランチへの直接のプッシュやマージは禁止。
- マージはプルリクエストを通じてのみ許可。
- プルリクエスト作成時には自動テストと静的解析が行われる。

## アーキテクチャ概要

DDD ✖️ オニオンアーキテクチャ
![image](./source/images/onion_architecture.avif)

### DI (Dependency Injection)
- **di_container.dart**: DIコンテナの定義
### Domain Layer
- **exception**: カスタム例外やリソースに関する定義
- **extensions**: カスタム拡張メソッドの集まり
- **model**: ドメインオブジェクトの定義
- **repository**: リポジトリインターフェイスの定義
- **service**: ドメインサービスの定義
### Infrastructure Layer
- **api**: 外部サービスやデータアクセスのヘルパー
- **repository_sql**: SQLベースのリポジトリの実装
### L10n (Localization)
- **arb files**: 多言語対応のためのARBファイル
### Presentation Layer
- **view**: UIの実装
  - **extensions**: UIの拡張メソッド
  - **page**: 画面のコンポーネント
  - **share**: 共有されるUIリソース
  - **widget**: 再利用可能なUIコンポーネント
- **view_model**: UIのロジックや状態を管理する層
  - **data**: 画面に表示するデータクラスの定義
  - **notifier**: 状態管理のためのNotifierの定義

### Use Case Layer
- **dto**: Data Transfer Objectsの定義。
- **use_cases**: ビジネスロジックの定義。

### 補足

`index.dart`ファイルは各ディレクトリの内容を統合的にインポートするためのファイルです。

## 技術領域

- **`camera`**: アプリ内でのカメラ操作をサポート。
- **`google_mlkit_object_detection`**: 料理の画像認識技術の実装に使用。
- **`fl_chart`**: 健康度のグラフ表示に利用。
- **`tflite_flutter`**: TensorFlow LiteをFlutterで利用するためのサポート。

## 追加情報

- 10カ国語に対応
- 多言語対応ツールとしてPythonを利用。

## 開発用コマンド（Makefile）

開発やビルド、L10n対応、Assets対応などは、すべて Makefile によって一元化されています。

```bash
# アプリを実行
make run

# arbファイルからローカライズコードを生成
make l10n

# assets定義コードを生成（build_runner）
make assets

# arbファイル生成
make localize

# ML ラベル生成
make ml
```

## バージョン管理

### バージョン

- flutter 3.50.4-stable

### 管理方法

**[`asdf`](https://asdf-vm.com/)を使用する**

`asdf`はプログラミング言語やツールのバージョン管理を行うためのツールであり、<br>
複数の言語やツールのバージョンを1つのフレームワークで管理することができます。`asdf`を使用すると、<br>
プロジェクトごとに異なるバージョンの言語やツールを使うことが容易になります。

Flutterのバージョン管理に`asdf`を使用する場合、以下の手順でセットアップすることができます。

#### 1. `asdf`のインストール

まず、`asdf`自体をインストールします。多くの場合、Homebrewを使用してMacにインストールします。
```bash
brew install asdf
```

#### 2. Flutterのセットアップ

asdf の shims に PATH を通し、プロジェクト直下で実行します。
Dart は Flutter 同梱版を使用します。

```bash
asdf plugin add flutter  # 初回のみ
asdf install flutter
flutter --version
dart --version
```

#### 3. IDEの設定

##### VS Code

Code -> Preferences -> Settingsに移動する</br>
Dart: Flutter Sdk Pathsの箇所で「Add Item」ボタンをクリックして、以下を追加する</br>
`/Users/{ユーザー名}/.asdf/installs/flutter/{flutterバージョン}`

##### Android Studio

Settings > Languages & Frameworks > Flutter > Flutter SDK Pathに以下を設定する
Settings > Languages & Frameworks > Dart > Dart SDK Pathに以下を設定する</br>
```
/Users/{ユーザー名}/.asdf/installs/flutter/3.50.4-stable/bin/cache/dart-sdk
```