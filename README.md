# AutoType Clipboard

A small Windows automation utility that types clipboard contents character-by-character instead of using a normal paste operation.

Useful when an application or environment needs simulated keyboard input while preserving newlines and indentation.

## Features

- Types clipboard text character-by-character
- Preserves line breaks
- Preserves indentation
- Configurable typing delay
- Emergency exit hotkey
- Works with editors and terminal applications that accept keyboard input

## Hotkeys

| Hotkey | Action |
|---|---|
| `Ctrl + Shift + V` | Type clipboard contents |
| `Ctrl + Esc` | Exit the script |

## Installation

1. Install [AutoHotkey](https://www.autohotkey.com/).
2. Download or clone this repository.
3. Run `AutoType.ahk`.
4. Copy the text you want to type.
5. Press `Ctrl + Shift + V` in the target application.

## Configure typing speed

The delay between typed characters can be changed in the script.

```ahk
Sleep, 40
```

Approximate examples:

| Delay | Behavior |
|---:|---|
| `10` ms | Fast |
| `40` ms | Normal |
| `100` ms | Slow |
| `300` ms | Very slow |

## Compatibility

The utility is intended for Windows with AutoHotkey and can be useful with applications such as VS Code, Notepad++, PowerShell, Command Prompt, and browser-based editors. Actual behavior depends on how the target application handles simulated keyboard input.

## Limitations

- It requires AutoHotkey.
- Typing large clipboard contents can take significant time.
- Some applications may block or interpret simulated keyboard input differently.
- The script operates on the current clipboard contents, so review what is copied before triggering it.

## License

MIT License.

## Author

**Mohith Krishnaa** — [@mohith-krishnaa](https://github.com/mohith-krishnaa)
