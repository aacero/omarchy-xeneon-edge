import QtQuick
import Quickshell
import Quickshell.Io

Item {
  id: root

  property var shell: null
  property var manifest: null
  readonly property string controller: Quickshell.env("HOME") + "/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge"

  function open(payloadJson) {
    if (!menuProcess.running) {
      menuProcess.command = [controller, "menu"]
      menuProcess.running = true
    }
  }

  function close() {}
  function ping() { return "ok" }

  Process {
    id: menuProcess
  }
}
