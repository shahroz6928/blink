import Foundation
import IOKit
import IOKit.hid
import IOKit.hidsystem
guard CommandLine.arguments.count == 2, let n = Int(CommandLine.arguments[1]), (1...20).contains(n) else { print("usage: blink <1-20>"); exit(2) }
let s = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching(kIOHIDSystemClass))
var c: io_connect_t = 0
guard IOServiceOpen(s, mach_task_self_, UInt32(kIOHIDParamConnectType), &c) == 0 else { print("open failed"); exit(1) }
let sel = Int32(kIOHIDCapsLockState)
var orig = false, b = false, ok = 0
IOHIDGetModifierLockState(c, sel, &orig)
// Put caps lock back if stopped partway (Ctrl-C or kill)
let lock = NSLock()
func set(_ on: Bool) { lock.lock(); IOHIDSetModifierLockState(c, sel, on); lock.unlock() }
let sources = [SIGINT, SIGTERM].map { sig -> DispatchSourceSignal in
  signal(sig, SIG_IGN)
  let src = DispatchSource.makeSignalSource(signal: sig, queue: .global())
  src.setEventHandler { lock.lock(); IOHIDSetModifierLockState(c, sel, orig); exit(130) }
  src.resume()
  return src
}
// Start dark so the first blink is distinct
set(false)
usleep(600_000)
for _ in 0..<n {
  set(true)
  usleep(350_000)
  IOHIDGetModifierLockState(c, sel, &b)
  if b { ok += 1 }
  set(false)
  usleep(350_000)
}
usleep(300_000)
set(orig)
IOHIDGetModifierLockState(c, sel, &b)
print("blinks confirmed: \(ok)/\(n), final: \(b)")
IOServiceClose(c)
