pragma ComponentBehavior: Bound
import QtQuick

Item {
    id: root

    property int count: 60
    // 平均的な雪の粒が、上端から下端まで落ちるのにかかる秒数
    property real fallSeconds: 9

    FrameAnimation {
        id: clock
        running: true
    }

    Repeater {
        model: root.count

        Rectangle {
            required property int index

            // 粒ごとに決まった 0〜1 の値。保存のたびに位置が変わらないよう、乱数ではなく index から作る
            readonly property real lane: (index * 0.6180339887) % 1
            readonly property real variation: (index * 0.7548776662) % 1

            x: lane * root.width + Math.sin(clock.elapsedTime * 1.3 + index) * 12
            y: ((clock.elapsedTime / root.fallSeconds * (0.6 + variation * 0.8) + lane * 7) % 1)
               * (root.height + 20) - 10
            width: 2 + variation * 4
            height: width
            radius: width / 2
            color: "white"
            opacity: 0.5 + variation * 0.5
        }
    }
}
