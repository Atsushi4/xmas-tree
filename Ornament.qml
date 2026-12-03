import QtQuick

Item {
    id: root

    // 飾りの中心を置く位置。親の座標
    required property real centerX
    required property real centerY
    // 色相。0〜1
    required property real hue
    property real size: 22

    x: centerX - width / 2
    y: centerY - height / 2
    width: size
    height: size

    Rectangle {
        anchors.centerIn: parent
        width: parent.width * 1.8
        height: width
        radius: width / 2
        color: Qt.hsla(root.hue, 0.9, 0.6, 1)

        SequentialAnimation on opacity {
            loops: Animation.Infinite

            NumberAnimation { from: 0.1; to: 0.45; duration: 700; easing.type: Easing.InOutSine }
            NumberAnimation { from: 0.45; to: 0.1; duration: 700; easing.type: Easing.InOutSine }
        }
    }

    Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: Qt.hsla(root.hue, 0.85, 0.55, 1)
        border.color: Qt.hsla(root.hue, 0.85, 0.35, 1)
        border.width: 1

        Rectangle {
            x: parent.width * 0.2
            y: parent.height * 0.18
            width: parent.width * 0.3
            height: width
            radius: width / 2
            color: "white"
            opacity: 0.7
        }
    }

    NumberAnimation on scale {
        from: 0
        to: 1
        duration: 400
        easing.type: Easing.OutBack
    }
}
