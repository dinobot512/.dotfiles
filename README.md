# DF configurations

To link configs for terminal environments:

    $ stow tty

And for desktop environments:

    $ stow de

To preview without linking:

    $ stow -nv tty de

To unlink:

    $ stow -D tty de

To ignore a package locally, edit `*/.stow-local-ignore`:

```
# tty/.stow-local-ignore
^/\.config/nano
```

> Note regex here: `^` means start of line and `\.` is a literal `.` character. Otherwise, a `.` in regex matches any character.

# Dependencies

For terminal only:

    $ sudo pacman -S --needed - < pkgs/tty.txt && stow tty

For terminal + desktop:

    $ sudo pacman -S --needed - < <(cat pkgs/tty.txt pkgs/de.txt) && stow tty de
