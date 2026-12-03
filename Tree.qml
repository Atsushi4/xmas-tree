import QtQuick
import QtQuick.Shapes

Item {
    id: root

    property int tiers: 3
    property color leafColor: "#1f8a46"
    property color trunkColor: "#6b4226"

    // 葉の上がクリックされた。x, y はこの Item の座標
    signal decorated(real x, real y)

    readonly property real leavesHeight: height * 0.88

    // 段ごとに左右へ張り出す、ツリーの輪郭
    function outline() {
        const centerX = width / 2
        const right = []
        const left = []
        for (let i = 0; i < tiers; ++i) {
            const bottom = leavesHeight * (i + 1) / tiers
            const halfWidth = width / 2 * (i + 1) / tiers
            right.push(Qt.point(centerX + halfWidth, bottom))
            left.unshift(Qt.point(centerX - halfWidth, bottom))
            if (i < tiers - 1) {
                right.push(Qt.point(centerX + halfWidth * 0.5, bottom))
                left.unshift(Qt.point(centerX - halfWidth * 0.5, bottom))
            }
        }
        const apex = Qt.point(centerX, 0)
        return [apex, ...right, ...left, apex]
    }

    Rectangle {
        width: root.width * 0.12
        height: root.height - root.leavesHeight + 4
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        radius: 4
        color: root.trunkColor
    }

    Shape {
        anchors.fill: parent
        containsMode: Shape.FillContains
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            fillColor: root.leafColor
            strokeColor: Qt.darker(root.leafColor, 1.4)
            strokeWidth: 2
            joinStyle: ShapePath.RoundJoin

            PathPolyline {
                path: root.outline()
            }
        }

        TapHandler {
            onTapped: eventPoint => root.decorated(eventPoint.position.x, eventPoint.position.y)
        }
    }
}
