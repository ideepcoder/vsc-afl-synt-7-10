# VSC-AFL-SYNT-7.10

Lightweight, **JSON-only** VS Code syntax-highlighting extension (zero JavaScript, zero executable code) for **AmiBroker Formula Language (AFL) 7.10**.

This work incorporates materials copyrighted and trademarked by AmiBroker Company.
AmiBroker and the AmiBroker logo and AFL are trademarks of AmiBroker Company.


## Features

- Full AFL 7.10 TextMate grammar (`syntaxes/afl.tmLanguage.json`) for `*.afl` and `*.afl.txt` files, generated directly from AmiBroker 7.10 `Broker.chm`:
  - **446** built-in AFL functions (case-insensitive)
  - **3** preprocessor directives (`#include`, `#include_once`, `#pragma`)
  - **20** keywords & logical operators (`if`, `else`, `for`, `while`, `do`, `switch`, `case`, `default`, `break`, `continue`, `return`, `function`, `procedure`, `local`, `global`, `static`, `typeof`, `AND`, `OR`, `NOT`)
  - **38** reserved variables & built-in price/system arrays (`BarCount`, `O`/`H`/`L`/`C`/`V`/`OI`, `Open`/`High`/`Low`/`Close`/`Volume`/`OpenInt`, `Avg`/`Average`, `Aux1`/`Aux2`, `Buy`, `Sell`, `Short`, `Cover`, `Title`, `Filter`, `PositionSize`, etc.)
  - **282** built-in constants (`True`, `False`, `Null`, `EMPTY`, `color*`, `style*`, `shape*`, `inDaily`/`inWeekly`/etc., `action*`, `category*`, `backtest*`, `stopType*`, `stopMode*`, `sps*`, etc.)
- Bracket matching (`{}`, `[]`, `()`) and `{ }` / `_SECTION_BEGIN`–`_SECTION_END` code folding (`language-configuration.json`).
- Built-in **AmiBroker Dark (AFL 7.10)** color theme (`themes/amibroker-dark-color-theme.json`).

## Local Installation (Windows / VS Code)

Copy only the extension files into `~/.vscode/extensions/vsc-afl-synt-7.10.0`:

```powershell
$dest = "$env:USERPROFILE\.vscode\extensions\vsc-afl-synt-7.10.0"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item -Path ".\package.json", ".\language-configuration.json", ".\README.md" -Destination $dest -Force
Copy-Item -Path ".\syntaxes", ".\themes" -Destination $dest -Recurse -Force
```

Then reload VS Code (`Ctrl+Shift+P` -> **Developer: Reload Window**).

## Optional: Use AmiBroker Colors in Any Dark Theme

If you prefer keeping your current VS Code dark theme instead of switching to **AmiBroker Dark (AFL 7.10)**, add this snippet to your VS Code `settings.json`:

```json
"editor.tokenColorCustomizations": {
  "textMateRules": [
    {
      "scope": [
        "comment.line.double-slash.afl",
        "comment.block.afl",
        "punctuation.definition.comment.afl"
      ],
      "settings": { "foreground": "#00B000" }
    },
    {
      "scope": "support.function.afl",
      "settings": { "foreground": "#5C9DFF" }
    },
    {
      "scope": [
        "constant.numeric.afl",
        "constant.numeric.hex.afl",
        "constant.numeric.float.afl",
        "constant.numeric.integer.afl",
        "variable.language.afl",
        "constant.language.afl"
      ],
      "settings": { "foreground": "#FF33CC" }
    },
    {
      "scope": [
        "string.quoted.double.afl",
        "string.quoted.other.lt-gt.include.afl"
      ],
      "settings": { "foreground": "#E07820" }
    },
    {
      "scope": [
        "keyword.control.afl",
        "keyword.declaration.afl",
        "keyword.control.directive.afl",
        "keyword.operator.logical.word.afl"
      ],
      "settings": { "foreground": "#E6D800" }
    },
    {
      "scope": [
        "keyword.operator.symbol.afl",
        "punctuation.section.braces.afl",
        "punctuation.section.parens.afl",
        "punctuation.section.brackets.afl",
        "punctuation.separator.afl"
      ],
      "settings": { "foreground": "#EDEDED" }
    }
  ]
}
```
