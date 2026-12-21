# dotfiles

Personal developer configuration files organized for [GNU Stow](https://www.gnu.org/software/stow/).

## Contents

| Package | Target Path | Description |
| :--- | :--- | :--- |
| `nvim` | `~/.config/nvim/` | Fresh LazyVim starter configuration (`LazyVim v16.0.3` + `lazy-lock.json`) |
| `mise` | `~/.config/mise/config.toml` | Global runtimes (`node`, `pnpm`, CLIs) and `minimum_release_age` policy |
| `starship` | `~/.config/starship.toml` | Gruvbox Dark Starship prompt |
| `ghostty` | `~/.config/ghostty/config.ghostty` | Ghostty terminal theme (`Kanagawa Dragon`) |
| `markdownlint` | `~/.markdownlint-cli2.jsonc` | Global Markdown lint rules (shared by Neovim & VS Code) |
| `vim` | `~/.vimrc` | Vim plug configuration |
| `vscode` | `vscode/markdown.css` | Emerald Editorial theme for VS Code Markdown Preview |

## Setup on a New Machine

Clone into `~/dotfiles` and symlink packages with GNU Stow:

```bash
git clone git@github.com:Chudroy/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow -t ~ nvim mise starship ghostty markdownlint vim
```

## VS Code Markdown Preview Theme (Emerald Editorial)

Add the following to your VS Code User `settings.json` (synced automatically via Settings Sync):

```json
{
  "markdown.styles": [
    "https://cdn.jsdelivr.net/gh/Chudroy/dotfiles@main/vscode/markdown.css"
  ]
}
```
