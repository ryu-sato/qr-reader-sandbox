# このリポジトリについて

- QR code の読み込みテスト用
- HTTPS アクセスができるようにNGINXを用意している
    - localtunnel, ngrok を使ってもよい

# 起動方法

## 前提事項

- (Windowsの場合) WSL2 がインストールされていること
- Docker Desktop がインストールされていること
- VSCode がインストールされていること
    - VSCode(local) に "Dev Containers" Extensions がインストールされていること

## 初回共通手順

1. git clone する
    ```bash
    git clone https://github.com/ryu-sato/qr-reader-sandbox.git
    ```
1. .devcontainer/sudoers.d/custom の permission を root:root にする
    ```bash
    $ cd qr-reader-sandbox
    $ sudo root:root .devcontainer/sudoers.d/custom
    ```
1. 「毎回手順」を実施

## 毎回手順

1. VSCode から "DevContainer: Open Folder in Containers" を選択する
1. "qr-reader-sandbox" を clone したディレクトリを選択する
