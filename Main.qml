import QtQuick

Window {
    width: 480
    height: 640
    visible: true
    title: "Hot Reload Xmas Tree"
    color: "#0b1026"

    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0; color: "#0b1026" }
            GradientStop { position: 1; color: "#2a4370" }
        }
    }

    Rectangle {
        width: parent.width * 1.5
        height: 180
        radius: height / 2
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height - 80
        color: "#eef3fa"
    }

    Tree {
        id: tree
        width: 320
        height: 430
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 50

        onDecorated: (x, y) => Ornaments.add(x, y)

        Repeater {
            model: Ornaments

            Ornament {}
        }
    }

    Star {
        anchors.horizontalCenter: tree.horizontalCenter
        anchors.verticalCenter: tree.top
    }

    Snow {
        anchors.fill: parent
        count: 60
    }

    Text {
        x: 16
        y: 12
        color: "white"
        font.pixelSize: 20
        text: "飾り " + Ornaments.count + " 個"
    }

    Text {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 14
        color: "#5b6b86"
        font.pixelSize: 14
        text: "ツリーをクリックして飾りを付けよう"
    }
}
