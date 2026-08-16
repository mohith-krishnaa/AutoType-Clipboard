# AutoType Clipboard

A small Windows automation utility that types clipboard contents character-by-character instead of using a normal paste operation.

Useful when an application or environment needs simulated keyboard input while preserving newlines and indentation.

## Features

- Types clipboard text character-by-character
- Preserves line breaks
- Preserves tab indentation
- Configurable typing delay
- Emergency exit hotkey
- Uses `SendRaw` for literal character input

## Script

The repository currently contains AutoHotkey scripts for different typing use cases:

- `java.ahk`
- `python.ahk`

The scripts use the same `Ctrl + Shift + V` trigger pattern. Choose the script you need and run it with AutoHotkey.

## Hotkeys

| Hotkey | Action |
|---|---|
| `Ctrl + Shift + V` | Type clipboard contents |
| `Ctrl + Esc` | Exit the script |

## Installation

1. Install [AutoHotkey](https://www.autohotkey.com/).
2. Clone or download this repository.
3. Choose `java.ahk` or `python.ahk`.
4. Run the selected `.ahk` script.
5. Copy the text you want to type.
6. Press `Ctrl + Shift + V` in the target application.

## Configure typing speed

The typing delay is defined in each script. For example, `java.ahk` currently uses:

```ahk
Sleep, 400
```

This is approximately 400 ms between characters. Lower values type faster; higher values type more slowly.

## How it works

```text
Clipboard
   ↓
ClipWait
   ↓
Read clipboard text
   ↓
Process characters
   ├── Newline → Enter
   ├── Tab     → Tab
   └── Other   → SendRaw
   ↓
Delay
   ↓
Next character
```

## Compatibility

Designed for Windows with AutoHotkey. Actual behavior depends on how the target application handles simulated keyboard input.

## Limitations

- Requires AutoHotkey.
- Large clipboard contents can take a long time because text is typed character-by-character.
- Some applications may block or interpret simulated keyboard input differently.
- The script operates on the current clipboard contents, so review what is copied before triggering it.
- The configured delay can make long text intentionally slow to enter.

## License

MIT License.

## Author

**Mohith Krishnaa** — [@mohith-krishnaa](https://github.com/mohith-krishnaa)
