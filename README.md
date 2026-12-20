# Dotfiles

Shell and application settings managed by chezmoi. The [Brewfile](dot_config/brewfile/Brewfile) is the package list for the command-line tools.

## Set up a new Linux Mint machine

1. Install Git and Zsh with the system package manager. Follow the [Homebrew on Linux setup](https://docs.brew.sh/Homebrew-on-Linux), including the installer’s shell setup instructions, so `brew` works in the current terminal.
2. Install chezmoi and initialize it with this repository’s clone URL. Use the URL you normally authenticate with, such as the SSH URL if you already have SSH access.

   ```sh
   brew install chezmoi
   chezmoi init 'YOUR_DOTFILES_REPO_URL'
   chezmoi diff
   ```

3. Review the diff, then run [setup.sh](setup.sh) and open a fresh interactive Zsh.

   ```sh
   sh "$(chezmoi source-path)/setup.sh"
   zsh
   ```

   The script applies the dotfiles and uses the installed Brewfile to install missing packages. It skips upgrading packages you already have. To rerun setup on an existing machine, review `chezmoi diff` and run the same command.

   Chezmoi clones Zinit during apply. The first interactive Zsh session uses Zinit to fetch the four plugins, so keep the network available. To make Zsh the login shell on Mint, run `chsh -s /usr/bin/zsh` and sign in again.

## Add the desktop tools you use

- **Ghostty and xclip.** Install Ghostty using the [package instructions for your system](https://ghostty.org/docs/install/binary). The current Zellij config uses `xclip` for the clipboard on X11. On Wayland, macOS, or SSH, choose the [clipboard method for that environment](https://zellij.dev/documentation/faq.html?highlight=copy).
- **Zed.** Install it from [Zed’s installer](https://zed.dev/download) and add the [Catppuccin Icons extension](https://zed.dev/extensions/catppuccin-icons) if you want the configured icon theme.
- **Font.** Install Iosevka Nerd Font for the Ghostty and Zed configs and for the prompt and terminal UI glyphs. [Nerd Fonts downloads](https://www.nerdfonts.com/font-downloads)

## Verify the setup

Run `brew bundle check --file="$HOME/.config/brewfile/Brewfile"`. Then check that Starship displays the prompt, `Ctrl+R` opens fuzzy history, and typing `cd ~/` followed by Tab opens fzf-tab when multiple completions are available. Verify that shell history suggestions and syntax highlighting appear as you type.

Use `chezmoi diff` before reapplying changes to see what the repo will update on this machine.
