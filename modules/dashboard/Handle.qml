import QtQuick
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
    implicitWidth: 64
    implicitHeight: 28
    opacity: 1 - offsetScale

    Behavior on offsetScale {
        Anim {}
    }

    StateLayer {
        radius: Tokens.rounding.extraLarge
        onClicked: root.screenState.dashboard = true
    }

    MaterialIcon {
        anchors.centerIn: parent
        text: "keyboard_arrow_down"
        color: Colours.palette.m3onSurfaceVariant
        fontStyle: Tokens.font.icon.medium
    }
}
