# DF configurations

To link configs for terminal environments:

```bash
stow tty
```

And for desktop environments:

```bash
stow de
```

To preview without linking:

```bash
stow -nv tty de
```

To unlink:

```bash
stow -D tty de
```

To ignore a package locally, edit `*/.stow-local-ignore`:

```gitignore
# tty/.stow-local-ignore
^/\.config/nano
```

> Note regex here: `^` means start of line and `\.` is a literal `.` character. Otherwise, a `.` in regex matches any character.

# Dependencies

For terminal only:

```bash
sudo pacman -S --needed - < .pkgs/tty.txt && stow tty
```

For terminal + desktop:

```bash
sudo pacman -S --needed - < <(cat .pkgs/tty.txt .pkgs/de.txt) && stow tty de
```

For a full install in one line:

```bash
git clone https://github.com/dinobot512/.dotfiles.git ~/.dotfiles && cd ~/.dotfiles \
  && sudo pacman -S --needed - < <(cat .pkgs/tty.txt .pkgs/de.txt) && stow tty de
```
