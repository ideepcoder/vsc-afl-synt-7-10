# AFL 7.10 Syntax Highlighting for Notepad++

Lightweight, **XML-only** Notepad++ User Defined Language (**UDL 2.1**) and auto-completion definition for **AmiBroker Formula Language (AFL) 7.10**, matching the VS Code **VSC-AFL-SYNT-7.10** grammar and **AmiBroker Dark** color scheme.

This work incorporates materials copyrighted and trademarked by AmiBroker Company.
AmiBroker and the AmiBroker logo and AFL are trademarks of AmiBroker Company.

## Included Files

- **`AFL-7.10-AmiBroker-Dark.xml`** — UDL 2.1 syntax highlighter with the exact **AmiBroker Dark** pure-black (`#000000`) background and token colors.
- **`AFL-7.10-Transparent-Bg.xml`** — Same AmiBroker Dark foreground colors with transparent backgrounds (`colorStyle="1"`), so it blends seamlessly with any Notepad++ Dark Mode theme (e.g., DarkModeDefault, Obsidian, Bespin).
- **`autoCompletion/AFL 7.10.xml`** — Optional Notepad++ auto-completion file containing all 786 AFL 7.10 keywords, built-in functions, reserved variables, and constants.
- **`install.ps1`** — PowerShell installer script for Windows.

## Features

- Full **AFL 7.10** keyword coverage (case-insensitive) synced directly from `syntaxes/afl.tmLanguage.json`:
  - **446** built-in AFL functions (including `_SECTION_BEGIN` / `_SECTION_END`)
  - **23** keywords, logical operators, and preprocessor directives (`if`, `else`, `for`, `while`, `do`, `switch`, `case`, `default`, `break`, `continue`, `return`, `function`, `procedure`, `local`, `global`, `static`, `typeof`, `AND`, `OR`, `NOT`, `#include`, `#include_once`, `#pragma`)
  - **38** reserved variables & built-in price/system arrays (`BarCount`, `O`/`H`/`L`/`C`/`V`/`OI`, `Open`/`High`/`Low`/`Close`/`Volume`/`OpenInt`, `Avg`/`Average`, `Aux1`/`Aux2`, `Buy`, `Sell`, `Short`, `Cover`, `Title`, `Filter`, `PositionSize`, etc.)
  - **282** built-in constants (`True`, `False`, `Null`, `EMPTY`, `color*`, `style*`, `shape*`, `inDaily`/`inWeekly`/etc., `action*`, `category*`, `backtest*`, `stopType*`, `stopMode*`, `sps*`, etc.)
- Comments: `//` line comments and `/* ... */` foldable block comments.
- Strings: `"..."` double-quoted strings with `\` escape support.
- Numbers: integers, floats (`.`), and hexadecimal (`0x` / `0X`) literals.
- Code folding for `{ ... }` blocks and `_SECTION_BEGIN` – `_SECTION_END` sections.
- Automatic file association for `*.afl` files.

## Color Palette (AmiBroker Dark)

| Token Category | Color | Hex |
| :--- | :--- | :--- |
| Background (`AmiBroker-Dark` variant) | Black | `#000000` |
| Default Text / Operators / Braces | Off-White | `#EDEDED` |
| Comments (`//`, `/* */`) | Green | `#00B000` |
| Built-in AFL Functions | Light Blue | `#5C9DFF` |
| Numbers, Reserved Arrays & Constants | Magenta | `#FF33CC` |
| Strings (`"..."`) | Orange | `#E07820` |
| Keywords, Directives & Logical Operators | Yellow | `#E6D800` |

## Installation

### Option 1: PowerShell Script (Recommended)

Run from inside the `Notepad++` folder:

```powershell
# Exact AmiBroker Dark (#000000 background):
.\install.ps1

# Or transparent background (inherits your Notepad++ Dark Mode background):
.\install.ps1 -Theme Transparent
```

Then restart Notepad++.

> **Note:** Installing the UDL into `%APPDATA%\Notepad++\userDefineLangs\` does not require Administrator rights. To also install `autoCompletion\AFL 7.10.xml` into `C:\Program Files\Notepad++\autoCompletion\`, run PowerShell as Administrator (or copy that file manually).

### Option 2: Manual Import via Notepad++ UI

1. Open Notepad++.
2. Go to **Language** -> **User Defined Language** -> **Define your language...**
3. Click **Import...** and select either:
   - `AFL-7.10-AmiBroker-Dark.xml` (exact `#000000` background), or
   - `AFL-7.10-Transparent-Bg.xml` (inherits your Notepad++ theme's background).
4. Restart Notepad++.
5. Open any `.afl` file (or select **Language** -> **AFL 7.10**).

### Optional: Enable Auto-Completion

1. Copy `autoCompletion\AFL 7.10.xml` into your Notepad++ `autoCompletion` folder (typically `C:\Program Files\Notepad++\autoCompletion\`).
2. In Notepad++, ensure **Settings** -> **Preferences** -> **Auto-Completion** -> **Enable auto-completion on each input** is checked.
3. Restart Notepad++.
