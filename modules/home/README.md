# Home profiles

## leonardobevilacqua (MacOS)

Account used for work. it includes:
- Developer packages like neovim, languages and tools;
- `zsh` and `bash` configuration;

**Warning:** Changing the default shell in MacOS requires to add the shell path in `/etc/shells`, otherwise the `chsh` won't have effect:
```bash
echo "$HOME/.nix-profile/bin/bash" | sudo tee -a /etc/shells
chsh -s "$HOME/.nix-profile/bin/bash"
# Or zsh
echo "$HOME/.nix-profile/bin/zsh" | sudo tee -a /etc/shells
chsh -s "$HOME/.nix-profile/bin/zsh"
```
