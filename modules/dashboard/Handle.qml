import QtQuick
import QtQuick.Shapes
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property ScreenState screenState
    property bool shown
    property real offsetScale: shown && Config.dashboard.enabled ? 0 : 1

    visible: offsetScale < 1
    anchors.topMargin: (-implicitHeight - 5) * offsetScale
    implicitWidth: 128
    implicitHeight: 32
    opacity: 1 - offsetScale

    Behavior on offsetScale {
        Anim {}
    }

    // Plain click area: no hover/press highlight
    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.screenState.dashboard = true
    }

    // Thick downward chevron
    Shape {
        anchors.centerIn: parent
        width: 26
        height: 13
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeWidth: 5
            strokeColor: Colours.palette.m3onSurface
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin

            startX: 0
            startY: 0

            PathLine {
                x: 13
                y: 13
            }
            PathLine {
                x: 26
                y: 0
            }
        }
    }
}
