# Kitty / Zsh / Starship Tokyo Night

Install kitty, zsh, starship and JetBrainsMono Nerd Font in your Linux or macOS environment.
On Windows, use a GUI-capable WSL Linux environment for kitty.
Copy this directory to ${XDG_CONFIG_HOME:-$HOME/.config}/kitty in that environment.

Append this line to ~/.zshrc after any existing prompt initialization.

```zsh
source "${XDG_CONFIG_HOME:-$HOME/.config}/kitty/zshrc"
```

The bundled starship.toml uses Tokyo Night colors and a Powerline layout.
Network access was unavailable during setup, so the published preset could not be verified.
To install the exact preset using your installed Starship version, run this in zsh.

```zsh
starship preset tokyo-night -o "${XDG_CONFIG_HOME:-$HOME/.config}/kitty/starship.toml"
```

Restart kitty to activate zsh and the font. Check font names with `kitty +list-fonts`.
Ctrl+Shift+F5 reloads kitty configuration.
Ctrl+Shift+Enter creates a split. Ctrl+Shift+T creates a tab in the current directory.
Ctrl+Shift+H/J/K/L move between splits. Ctrl+Shift+Space cycles layouts.
Zsh uses vi editing. Esc enters command mode and i returns to insert mode.
Ctrl+R searches history.

TOML and include paths were checked on Windows. Runtime validation requires kitty and zsh.

## Kitty theme

The active kitty theme is Catppuccin Mocha in `mocha.conf`.
`current-theme.conf` selects it with `include mocha.conf`.
To select Tokyo Night, change that line to `include tokyo-night.conf` and reload kitty.
Starship uses the Tokyo Night configuration requested for the prompt.
The Mocha file was assembled locally from the palette. Its upstream file could not be retrieved.
