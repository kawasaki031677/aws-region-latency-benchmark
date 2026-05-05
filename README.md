# AWS Region Latency Benchmark

AWSの各リージョンにおけるHTTPレイテンシーを比較検証するためのTerraformプロジェクトです。  
各リージョンにALB (Application Load Balancer) とCloudFrontディストリビューションをデプロイし、  
レイテンシーを測定するスクリプトを提供します。

## 機能

- 複数のAWSリージョン（東京、大阪、シンガポール、バージニア、サンパウロ）へのインフラデプロイ
- ALBとCloudFrontを使用したシンプルなHTTPエンドポイント
- レイテンシー測定スクリプト（20回の測定で平均/最小/最大時間を算出）

## 前提条件

- AWS CLIがインストールされ、適切なクレデンシャルが設定されていること
- Terraform v1.15.1以上がインストールされていること
- Bash環境（スクリプト実行用）

## インストールとセットアップ

1. リポジトリをクローンします：
   ```bash
   git clone https://github.com/your-username/aws-region-latency-benchmark.git
   cd aws-region-latency-benchmark
   ```

2. S3バケットとDynamoDBテーブルを手動で作成します（Terraformバックエンド用）：
   - S3バケット：terraform状態ファイルを保存
   - DynamoDBテーブル：ロック用（プライマリキー: LockID）

3. `backend.tf` を編集して、作成したS3バケット名とDynamoDBテーブル名を記載します。

4. Terraformを初期化します：
   ```bash
   terraform init
   ```

5. プランを確認します：
   ```bash
   terraform plan
   ```

6. インフラをデプロイします：
   ```bash
   terraform apply
   ```

## 使用方法

### インフラのデプロイ

上記のインストール手順に従ってデプロイしてください。  
デプロイ完了後、`terraform output` でALBとCloudFrontのURLを確認できます。

### レイテンシー測定

デプロイされたURLに対してレイテンシーを測定します：

```bash
./script/measure_latency.sh <対象のURL>
```

例：
```bash
./script/measure_latency.sh http://your-alb-url
```

スクリプトは20回のHTTPリクエストを実行し、平均/最小/最大のレスポンスタイム（ミリ秒）を表示します。

## ディレクトリ構成

```
/
├── backend.tf              # Terraformバックエンド設定
├── main.tf                 # メインのTerraform設定
├── output.tf               # 出力定義
├── providers.tf            # AWSプロバイダー設定
├── variables.tf            # 変数定義
├── README.md               # このファイル
├── LICENSE                 # ライセンスファイル
├── modules/
│   └── alb_fixed_response/ # ALBとCloudFrontモジュール
│       ├── main.tf
│       ├── output.tf
│       ├── variables.tf
│       └── versions.tf
└── script/
    └── measure_latency.sh  # レイテンシー測定スクリプト
```

## 注意事項

- このプロジェクトは検証目的のみで使用してください。本番環境での使用は推奨しません。
- AWSリソースのデプロイには料金が発生します。不要になったら `terraform destroy` で削除してください。
- backend.tf のS3バケット名とDynamoDBテーブル名はデプロイ前に適切な名前に変更してください。

