# MacOS

## New user

1. Log in as an adminstrative user.
2. Open the terminal.
3. Run `visudo` to edit the `sudoers` file.
4. Add the `wheel` group to allowed sudoers.
```
%wheel ALL = (ALL) ALL
```
5. Create a new user in the System Settings.
6. Add the new user to the `wheel` group with `dseditgroup`

```sh
dseditgroup -o edit -t user -a <username> wheel
```

7. Log in with the new user.

## Install brew

Remember the raw GitHub file.

```
https://raw.githubusercontent.com/HomeBrew/install/HEAD/install.sh
```

1. Curl the file.

```sh
curl -O https://raw.githubusercontent.com/HomeBrew/install/HEAD/install.sh
```

> [!TIP]
> `-O` means to download the contents to the original file name.
> The GitHub repository is HomeBrew/install, and we want the `install.sh` from the main branch, i.e. HEAD.

2. Execute the file.

```sh
bash install.sh
```

> [!TIP]
> Ensure that the current user has the ability to use `sudo`.
> Go through the steps above.

## Install Applications

- Terminal emulator
  - [kitty](https://github.com/kovidgoyal/kitty)
    - `brew install kitty`
  - [ghostty](https://github.com/ghostty-org/ghostty)
    - `brew install ghostty`

- Browser
  - [arc](https://arc.net)
    - `brew install arc`

- Google Drive Desktop
    - `brew install google-drive`

- KeepassXC
    - `brew install keepassxc`

- Microsoft Teams
    - `brew install microsoft-teams`

- yabai

```sh
brew tap asmvik/formulae
brew install asmvik/formulae/yabai
```

- skhd

```sh
brew tap asmvik/formulae
brew install asmvik/formulae/skhd
```

- Neovim

```sh
brew install neovim
```

- stow

```sh
brew install stow
```

- Linear

```sh
brew install linear-linear
```

- Starship

```sh
brew install starship
```

- Sheldon

```sh
brew install sheldon
```

- LSDeluxe

```sh
brew install lsd
```

- Fastfetch

```sh
brew install fastfetch imagemagick
```

- Notion

```sh
brew install notion
```

- Notion Calendar

```sh
brew install notion-calendar
```

## Mobile Development

https://docs.expo.dev/get-started/set-up-your-environment/?platform=android&device=physical&mode=development-build&buildEnv=local

1. Install watchman.

```sh
brew install watchman
```

2. Install the OpenJDK distribution, zulu.

```sh
brew install zulu
```

3. Install Android Studio.

```sh
```

### KeepassXC

- General > User Interface
[x] Show system tray icon
Tray icon type - colorful

- SSH Agent
[x] Enable SSH Agent integration
