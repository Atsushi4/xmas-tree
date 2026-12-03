# Hot Reload Xmas Tree

Qt 6.12 の QML ホットリロードを試すためのサンプルです。ツリーをクリックすると飾りが付きます。飾りを付けたまま QML を書き換えて保存すると、飾りを残したまま見た目が変わります。

## 必要なもの

- Qt 6.12 以降（Qt Quick）
- CMake 3.22 以降、Ninja、C++ コンパイラ

## ビルドと起動

```sh
cmake -S . -B build -G Ninja -DCMAKE_PREFIX_PATH=$HOME/Qt/6.12.1/gcc_64
cmake --build build --target xmastree_qmlpreview
```

`xmastree_qmlpreview` は Qt が自動で作るターゲットで、ビルドしてから `qmlpreview` 経由でアプリを起動します。起動したら、エディタで QML を書き換えて保存してください。

終了するときは、ターミナルの `>` に `quit` と入力します。

## 書き換えてみる場所

| ファイル | 書き換える場所 | 例 |
|---|---|---|
| `Ornament.qml` | `property real size: 22` | `36` にすると飾りが大きくなる |
| `Main.qml` | `Snow` の `count: 60` | `300` にすると吹雪になる |
| `Tree.qml` | `property int tiers: 3` | `5` にすると 5 段のツリーになる |
| `Star.qml` | `property int points: 5` | `8` にすると星の頂点が増える |
| `Ornaments.qml` | `hue: Math.random()` | `0.12` にすると、次から付ける飾りが金色になる |

## ファイル

| ファイル | 役割 |
|---|---|
| `Main.qml` | ウィンドウ。背景、ツリー、星、雪、飾りの個数表示を並べる |
| `Tree.qml` | ツリー。葉の上のクリックを `decorated` シグナルで知らせる |
| `Star.qml` | てっぺんの星 |
| `Ornament.qml` | 飾り 1 個 |
| `Ornaments.qml` | 飾りの一覧（シングルトン） |
| `Snow.qml` | 降る雪 |
