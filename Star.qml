import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property int points: 5
    property color color: "#ffd84a"
    // 外側の頂点までの半径に対する、内側の頂点までの半径の比
    property real innerRadiusRatio: 0.45

    width: 60
    height: 60

    function outline() {
        const radius = width / 2
        const path = []
        for (let i = 0; i <= points * 2; ++i) {
            const r = i % 2 === 0 ? radius : radius * innerRadiusRatio
            const angle = Math.PI * i / points - Math.PI / 2
            path.push(Qt.point(radius + r * Math.cos(angle), radius + r * Math.sin(angle)))
        }
        return path
    }

    Rectangle {
        anchors.centerIn: parent
        width: parent.width * 1.7
        height: width
        radius: width / 2
        color: root.color
        opacity: 0.18
    }

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            fillColor: root.color
            strokeColor: "transparent"

            PathPolyline {
                path: root.outline()
            }
        }
    }

    SequentialAnimation on scale {
        loops: Animation.Infinite

        NumberAnimation { to: 1.15; duration: 900; easing.type: Easing.InOutSine }
        NumberAnimation { to: 1.0; duration: 900; easing.type: Easing.InOutSine }
    }
}
