# yazi

One `yazi.toml` with yazi's `[opener]` rules. Text files open in Neovim, so `nvim` must be on `PATH`.

Normally deployed as a flake input (`flake = false`) by
[nixos-dotfiles](https://github.com/metalfingerdev/nixos-dotfiles), which links it read-only to
`~/.config/yazi` ([docs/dotfiles.md](https://github.com/metalfingerdev/nixos-dotfiles/blob/main/docs/dotfiles.md)).

## Without NixOS

Clone it into the XDG config dir, or clone it elsewhere and symlink or copy it:

```sh
git clone https://github.com/metalfingerdev/yazi.git "${XDG_CONFIG_HOME:-$HOME/.config}/yazi"
# or: ln -s ~/src/yazi "${XDG_CONFIG_HOME:-$HOME/.config}/yazi"
```
