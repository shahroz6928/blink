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
// Start dark so the first blink is distinct
IOHIDSetModifierLockState(c, sel, false)
usleep(600_000)
for _ in 0..<n {
  IOHIDSetModifierLockState(c, sel, true)
  usleep(350_000)
  IOHIDGetModifierLockState(c, sel, &b)
  if b { ok += 1 }
  IOHIDSetModifierLockState(c, sel, false)
  usleep(350_000)
}
usleep(300_000)
IOHIDSetModifierLockState(c, sel, orig)
IOHIDGetModifierLockState(c, sel, &b)
print("blinks confirmed: \(ok)/\(n), final: \(b)")
IOServiceClose(c)
