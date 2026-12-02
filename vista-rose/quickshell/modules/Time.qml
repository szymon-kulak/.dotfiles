pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    SystemClock {
        id: clock
        precision: SystemClock.seconds
    }

    readonly property string time: {
        Qt.formatDateTime(clock.date, "ddd, MMM d • hh:mm")
    }

}
