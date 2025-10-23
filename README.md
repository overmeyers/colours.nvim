# colours.nvim

[![Test](https://github.com/overmeyers/colours.nvim/actions/workflows/test.yml/badge.svg)](https://github.com/overmeyers/colours.nvim/actions/workflows/test.yml)

A dark, subdued colourscheme for Neovim. Combines muted tones with high contrast where necessary, offering a comfortable and distraction-free coding environment perfect for long coding sessions.

## Features

- **Subdued Palette**: Avoids overly bright colours for a more natural feel
- **LSP Support**: Full support for references, code lens, inlay hints, and signature help
- **Diagnostic Highlighting**: Complete support for errors, warnings, hints, info, and ok diagnostics
- **Treesitter Support**: Comprehensive semantic highlighting for all Treesitter groups
- **WCAG AA Compliant**: All colours meet accessibility standards
- **Customisable**: Override any palette colour to match your preferences

## Palette

colours.nvim uses the [colours](https://github.com/overmeyers/colours) theme palette with semantic naming for easy customisation.

| **Purpose**     | **Colour Name** | **Hex**     |
|-----------------|-----------------|-------------|
| Background      | Onyx            | `#1B1616`   |
| Foreground      | Ghost           | `#DBDBDD`   |
| Functions       | Lilac           | `#C0ABFF`   |
| Keywords        | Ruddy           | `#69CAFF`   |
| Strings         | Mango           | `#FFC66D`   |
| Comments        | Slate           | `#6A6B72`   |
| Errors          | Watermelon      | `#FA6976`   |
| Warnings        | Tangerine       | `#FF937A`   |
| Success         | Olive           | `#94BF55`   |

For the complete colour palette with all 20 colours, see the [colours theme repository](https://github.com/overmeyers/colours).

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
    "overmeyers/colours.nvim",
    config = function()
        require("colours").setup()
        vim.cmd("colorscheme colours")
    end,
}
```

### Neovim 0.12+ (vim.pack)

```lua
vim.pack.add({
    name = "colours.nvim",
    url = "https://github.com/overmeyers/colours.nvim",
})

require("colours").setup()
vim.cmd("colorscheme colours")
```

## Configuration

### Default Configuration

```lua
require("colours").setup({
    transparent = false,  -- Set to true for transparent background
    palette = {},         -- Override palette colours
})
```

### Overriding Colours

You can override any colour from the palette:

```lua
require("colours").setup({
    palette = {
        bg = "#121212",
        fg = "#E0E0E0",
        func = "#B088FF",
        keyword = "#5599DD",
        error = "#FF0000",
    }
})
```

### Semantic Colour Names

All palette colours use semantic names:

- **Base**: `bg`, `bg_accent`, `bg_float`, `fg`, `fg_dark`, `fg_bright`
- **Diagnostics**: `error`, `warning`, `success`, `info`, `hint`
- **Syntax**: `func`, `keyword`, `string`, `string_alt`, `constant`, `constant_alt`, `type`, `operator`, `special`
- **UI**: `visual`, `comment`
- **Terminal**: `terminal.black`, `terminal.red`, etc.

See [palette.lua](./lua/colours/palette.lua) for the complete palette.

