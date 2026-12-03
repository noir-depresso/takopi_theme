# Takopi Noir

A monochromatic development environment inspired by *Takopi's Original Sin*, combining deep blacks, soft ivory text, muted pink accents, and subtle transparency.

Built around Neovim, Fish, Ghostty, and Kitty.

## Preview
![Neovim](screenshots/neovim.png)
![Terminal](screenshots/terminal.png)
![Code Sample](screenshots/code_sample.png)
<!-- Add screenshots here -->

## Color Palette

| Color | Hex |
|---|---|
| Ink Black | `#101011` |
| Ivory | `#FAF7F4` |
| Soft Rose | `#F1BED0` |
| Rose Charcoal | `#503A48` |

## Components

- **Neovim** — Custom Lua colorscheme and LazyVim appearance configurations.
- **Ghostty** — Coordinated terminal palette and transparency.
- **Kitty** — Alternative terminal configuration.
- **Fish** — Custom shell prompt and configuration.

## Installation

Clone the repository:

```sh
git clone https://github.com/noir-depresso/takopi_theme.git
cd takopi_theme
```

### Neovim

Copy the colorscheme:

```sh
mkdir -p ~/.config/nvim/colors
cp nvim/colors/takopi-noir.lua ~/.config/nvim/colors/
```

Activate it:

```lua
vim.cmd.colorscheme("takopi-noir")
```

Additional LazyVim configurations are available under `nvim/lua/`.

### Terminal and Shell

The `ghostty/`, `kitty/`, and `fish/` directories contain the corresponding configurations. Review and merge them with your existing configuration as needed.

Back up your existing configurations before replacing any files.

## Notes

This is my personal development environment and an ongoing customization project. Feel free to adapt individual components to your own setup.
