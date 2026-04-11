# Guia de Temas para Neovim

Esta guia documenta los temas instalados en tu config y las variantes que puedes usar.

## Cambio rapido (solo sesion actual)

Usa cualquier variante con:

```vim
:colorscheme <variante>
```

Ejemplo:

```vim
:colorscheme duskfox
```

## Cambio persistente (dejarlo fijo)

1. Edita `lua/config/lazy.lua`.
2. Cambia el valor de `colorscheme = "..."`.

Actualmente esta en `tokyonight-moon`.

## Transparencia global

En `lua/plugins/colorscheme.lua` tienes un switch unico:

```lua
local transparent = true
```

- `true`: fondo transparente
- `false`: fondo solido

## Variantes por tema

### onedarkpro (`olimorris/onedarkpro.nvim`)

Variantes (usables con `:colorscheme`):

- `onedark`
- `onelight`
- `onedark_vivid`
- `onedark_dark`
- `vaporwave`

### tokyonight (`folke/tokyonight.nvim`)

Variantes:

- `tokyonight-night`
- `tokyonight-storm`
- `tokyonight-day`
- `tokyonight-moon`

Tambien puedes usar `tokyonight` (usa el estilo configurado por defecto).

### catppuccin (`catppuccin/nvim`)

Variantes:

- `catppuccin-latte`
- `catppuccin-frappe`
- `catppuccin-macchiato`
- `catppuccin-mocha`

### everforest (`sainnhe/everforest`)

`colorscheme`: `everforest`

No tiene variantes por nombre de colorscheme; se ajusta por contraste con:

- `vim.g.everforest_background = "hard"`
- `vim.g.everforest_background = "medium"`
- `vim.g.everforest_background = "soft"`

### nord (`shaunsingh/nord.nvim`)

`colorscheme`: `nord`

### material (`marko-cerovac/material.nvim`)

`colorscheme`: `material`

Variantes por estilo:

- `vim.g.material_style = "darker"`
- `vim.g.material_style = "lighter"`
- `vim.g.material_style = "oceanic"`
- `vim.g.material_style = "palenight"`
- `vim.g.material_style = "deep ocean"`

### moonfly (`bluz71/vim-moonfly-colors`)

`colorscheme`: `moonfly`

### nightfox (`EdenEast/nightfox.nvim`)

Variantes:

- `nightfox`
- `dayfox`
- `dawnfox`
- `duskfox`
- `nordfox`
- `terafox`
- `carbonfox`

## Donde cambiar opciones especiales

Si quieres ajustar estilos (por ejemplo `everforest_background` o `material_style`), hazlo en `lua/plugins/colorscheme.lua` dentro del bloque de cada plugin, en `init` o `opts` segun corresponda.
