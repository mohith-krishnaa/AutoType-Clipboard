# AutoType Clipboard (AutoHotkey)

Type clipboard contents character-by-character instead of using normal paste.

## Features

- Types any clipboard text slowly
- Preserves new lines
- Preserves indentation
- Works with:
  - Python IDLE
  - RStudio
  - VS Code
  - Notepad++
  - Command Prompt
  - PowerShell
  - Browser editors
- Configurable typing speed
- Emergency stop (Ctrl + Esc)

## Hotkeys

| Hotkey | Action |
|--------|--------|
| Ctrl + Shift + V | Type clipboard |
| Ctrl + Esc | Exit script |

## Installation

1. Install AutoHotkey.
2. Download `AutoType.ahk`.
3. Double-click the script.
4. Copy text.
5. Press Ctrl+Shift+V.

## Customization

Change the delay:

```ahk
Sleep, 40
```

Examples:

- 10 = Fast
- 40 = Normal
- 100 = Slow
- 300 = Very Slow

## License

MIT
