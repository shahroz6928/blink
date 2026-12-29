# blink

A Claude Code skill for macOS that answers a question by blinking your caps lock light. Answer 3 blinks three times.

- **In Claude Code:** type `/blink` with a question or a picture of one.
- **Anywhere:** press **Control + Option + A**. A small menu bar app screenshots your main display, asks Claude, and blinks the answer.

## Requirements

- A Mac with a caps lock light (tested on macOS 15.6)
- Apple's command line tools: `xcode-select --install`
- [Claude Code](https://claude.com/claude-code), signed in with `claude auth login`. If the menu says "Claude command not found", run `claude install`, which puts Claude Code where the app looks for it (`~/.local/bin`)

## Install

```bash
git clone https://github.com/shahrozplays/blink.git ~/.claude/skills/blink
sh ~/.claude/skills/blink/build.sh
open ~/.claude/skills/blink/BlinkAnswer.app
```

Then turn on **BlinkAnswer** in System Settings > Privacy & Security > Screen & System Audio Recording, and reopen the app. It doesn't start at login.

## How answers blink

Choices count from the top (A = 1, B = 2). With no choices, a number from 1 to 20 blinks as itself.

| Menu bar | Meaning |
|---|---|
| ⇪ | Ready. Click to see the last answer in words |
| ⇪… | Working |
| ⇪? | Found nothing it could blink |
| ⇪! | Error. Click to see why |

## Privacy and limits

- Each press of the shortcut sends everything visible on your main display to Claude and counts toward your Claude usage. The app deletes its own copy of the screenshot afterward.
- Answers can be wrong.
- Don't use it on tests or anywhere outside help isn't allowed.

## Uninstall

Quit the app from the ⇪ menu, then delete `~/.claude/skills/blink`.

This is an unofficial project, not made by Anthropic.
