# Kitty / Zsh / Starship Tokyo Night

Install kitty, zsh, starship and JetBrainsMono Nerd Font in your Linux or macOS environment.
On Windows, use a GUI-capable WSL Linux environment for kitty.
Copy this directory to ${XDG_CONFIG_HOME:-$HOME/.config}/kitty in that environment.

Kitty automatically loads the bundled Zsh configuration after your existing Zsh configuration. Starship and the bundled suggestions plugin start when kitty opens.

The bundled starship.toml uses the official Tokyo Night preset with an ASCII `>` prompt. Install a Nerd Font to display its symbols.

Restart kitty to activate zsh and the font. Check font names with `kitty +list-fonts`.
Ctrl+Shift+F5 reloads kitty configuration.
Ctrl+Shift+Enter creates a split. Ctrl+Shift+T creates a tab in the current directory.
Ctrl+Shift+H/J/K/L move between splits. Ctrl+Shift+Space cycles layouts.
Zsh uses vi editing. Esc enters command mode and i returns to insert mode.
Ctrl+R searches history.

TOML and include paths were checked on Windows. Runtime validation requires kitty and zsh.

## Kitty theme

The active kitty theme is Tokyo Night, selected by `current-theme.conf`. Window decorations are hidden.

The bundled zsh-autosuggestions plugin suggests commands from history as you type. Press the right arrow at the end of the line to accept a suggestion. Tab completion remains available.
