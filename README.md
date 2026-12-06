# **My personal dotfiles** 

## **Requirements** 

### Prerequisites
- [Nerd Font](https://www.nerdfonts.com/) installed and enabled in your terminal (for example, try the [FiraCode Nerd Font](https://www.nerdfonts.com/font-downloads)).
- Terminal emulator support 24-bit color. How to check: [Terminal Colors](https://github.com/termstandard/colors)

### Dependencies (recommended, but not required)
These dependencies are not strict requirements, but installing them can improve the functionality and usability of your environment. 
- [stow](https://github.com/aspiers/stow)
- [fzf](https://github.com/junegunn/fzf)
- [tmux](https://github.com/tmux/tmux)

## **Installation**

```bash
git clone --recurse-submodules https://github.com/BibikovDanya/dotfiles.git
cd dotfiles 
stow nvim  
```

If you cloned without `--recurse-submodules`, run:

```bash
git submodule update --init --recursive
```

### Tmux
[TPM](https://github.com/tmux-plugins/tpm) is included as a git submodule. After `stow tmux`, open tmux and press `prefix + I` to install plugins.

## **Disclaimer**
Code is constantly changing.
