import QtQuick
import Quickshell
import Quickshell.Io

Item {
  id: root

  property var shell: null
  property var manifest: null
  readonly property string controller: Quickshell.env("HOME") + "/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge"
  property string lastResult: "not run"
  readonly property int maxResultBytes: 4096

  function run(args) {
    if (controlProcess.running) return "busy"
    controlProcess.command = ["timeout", "--signal=TERM", "10s", "bash", "-c", "set -o pipefail; \"$@\" 2>&1 | head -c 4096", "xeneon-edge", controller].concat(args)
    controlProcess.running = true
    deadline.restart()
    return "started"
  }

  Process {
    id: controlProcess
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.lastResult = text.slice(0, root.maxResultBytes).trim()
    }
    onExited: deadline.stop()
  }

  Timer {
    id: deadline
    interval: 12000
    repeat: false
    onTriggered: {
      if (controlProcess.running) controlProcess.running = false
      root.lastResult = "command timed out"
    }
  }

  IpcHandler {
    target: "xeneon-edge"

    function status(): string { return root.run(["status"]) }
    function apply(): string { return root.run(["apply"]) }
    function touchOn(): string { return root.run(["touch", "on"]) }
    function touchOff(): string { return root.run(["touch", "off"]) }
    function touchToggle(): string { return root.run(["touch", "toggle"]) }
    function powerToggle(): string { return root.run(["power", "toggle"]) }
    function brightnessUp(): string { return root.run(["brightness", "up"]) }
    function brightnessDown(): string { return root.run(["brightness", "down"]) }
    function result(): string { return root.lastResult }
  }

  Component.onCompleted: run(["apply"])
}
