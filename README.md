# futa-ri.nvim (二人)

> **futari** /ɸɯ̥taɾi/ — *Japanese for "two people / pair"*

Zero-dependency auto-pairs + surround + tabout for Neovim. **~450 LOC**, no treesitter, no config needed.

> [!TIP]
> This plugin is the exact same autopair feature used in [Stellar:Vim](https://github.com/Imngzx/stellar-vim/tree/nvim-native/lua/custom/autopairs)

<https://github.com/user-attachments/assets/4ff5402c-357a-4755-872b-15e74f31ce63>

## Features

| Feature | Keys | Description |
|---------|------|-------------|
| **Auto-pairs** | `(`, `[`, `{`, `"`, `'`, `` ` `` | Insert matching pairs, smart skip/overtype |
| **Backspace** | `<BS>` | Deletes both sides of empty pairs |
| **Enter** | `<CR>` | Expands empty brackets with indent |
| **Surround** | `sa`/`sd`/`sr` | Add/delete/replace surrounds |
| **Visual wrap** | `v` + your direction + `pairs` | Quick-wrap selection with `([{"'` |
| **Tabout** | `<Tab>`/`<S-Tab>` | Jump out of `)]}>"'` / back to `([{<` |
| **Multicursor** | `Q` / `zq` (Neovim 0.13+) | Cascades auto-pairs, surround, and tabout across cursors |

## 📥Installation

### 💤[lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  'Imngzx/futa-ri.nvim',
  event = 'VeryLazy',
}
```

Surround initializes immediately; pairs & tabout initialize on first `InsertEnter`. No `setup()` call required.

### 🔊[resonance.nvim](https://github.com/Imgnzx/resonance.nvim)

```lua
-- Load on VeryLazy via resonance
require('resonance').load({
  'https://github.com/Imngzx/futa-ri.nvim',
  event = 'VeryLazy',
})
```

### Using vimpack

```lua
vim.pack.add({"https://github.com/Imngzx/futa-ri.nvim"})
```

## Quick Demo

```lua
-- Type ( → cursor inside ()
function foo()
  |  -- cursor here
end

-- Type " → smart quotes, triple-quote detection
"""|"""  -- docstring ready

-- Surround
sa"w      -- surround word with "
sd"       -- delete surrounding "
sr"'      -- change " to '

-- Tabout
foo(|)    -- <Tab>   → foo()| ->
foo(|)    -- <S-Tab> → foo(|) <-
```

## Configuration (Optional)

```lua
require('futari').setup({
  pairs = {
    enable_cmdline = true,  -- default: true
  },
  surround = {},
  tabout = {},
})
```

## Design Philosophy

- **KISS**: ~450 lines, three features, zero bloat
- **Zero deps**: Only Lua stdlib + Neovim API
- **Fast**: Byte-level scans, no allocations in hot path

## Limitations (by Design)

- Surround `sd`/`sr` operate on current line only
- No treesitter context (pairs in strings/comments)
- No dot-repeat for `sd`/`sr`
- Insert-mode multicursor `<Tab>`/`<S-Tab>` replays the primary cursor's step count (single-step tabout works across any line length)
- Keymaps not configurable

## License

MIT — see [LICENSE](LICENSE)

Copyright (c) 2026 Imngzx
