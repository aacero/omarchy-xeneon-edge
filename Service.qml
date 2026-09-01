import QtQuick
import Quickshell
import Quickshell.Io

Item {
  id: root

  property var shell: null
  property var manifest: null
  readonly property string controller: Quickshell.env("HOME") + "/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge"
  property string lastResult: "not run"

  function run(args) {
    if (controlProcess.running) return "busy"
    controlProcess.command = [controller].concat(args)
    controlProcess.running = true
    return "started"
  }

  Process {
    id: controlProcess
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root.lastResult = text.trim()
    }
    stderr: StdioCollector {
      waitForEnd: true
      onStreamFinished: if (text.trim()) root.lastResult = text.trim()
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
