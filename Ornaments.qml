pragma Singleton
import QtQml.Models

// ツリーに付けた飾りの一覧。
// 画面の QML の中に置くと、その QML の構造を変えて保存したときに作り直されて空になるので、
// どの画面にも属さないシングルトンにしている。
ListModel {
    function add(centerX, centerY) {
        append({ centerX: centerX, centerY: centerY, hue: Math.random() })
    }
}
