# Zed themes for T3 Code

Zed's One, Ayu and Gruvbox themes, converted for [T3 Code](https://github.com/pingdotgg/t3code). The colors come straight from Zed's theme files. T3 Code's layout is unchanged.

![One Dark](screenshots/one-dark.png)

| File | Modes |
|---|---|
| `zed-one.json` | dark, light |
| `zed-ayu.json` | dark, light |
| `zed-ayu-mirage.json` | dark |
| `zed-gruvbox.json` | dark, light |
| `zed-gruvbox-hard.json` | dark, light |
| `zed-gruvbox-soft.json` | dark, light |

Ayu Mirage has no light version in Zed.

## Screenshots

| Dark | Light |
|---|---|
| **One Dark** ![One Dark](screenshots/one-dark.png) | **One Light** ![One Light](screenshots/one-light.png) |
| **Ayu Dark** ![Ayu Dark](screenshots/ayu-dark.png) | **Ayu Light** ![Ayu Light](screenshots/ayu-light.png) |
| **Gruvbox Dark** ![Gruvbox Dark](screenshots/gruvbox-dark.png) | **Gruvbox Light** ![Gruvbox Light](screenshots/gruvbox-light.png) |
| **Ayu Mirage** ![Ayu Mirage](screenshots/ayu-mirage.png) | |

## Set it up with an agent

Paste this into Claude Code, Codex or any agent that can run commands on your computer:

```text
Set up the Zed themes for T3 Code from https://github.com/Muhammad-Owais-Warsi/t3code-zed-themes

1. Ask me which theme I want: One, Ayu, Ayu Mirage (dark only), Gruvbox, Gruvbox Hard or Gruvbox Soft. Also ask if I want the fonts (IBM Plex Sans and Lilex).
2. Clone the repo into a folder I can open from the computer where T3 Code's window runs. If you are in WSL or on a remote machine, use a folder on that computer, or tell me how to copy the files there.
3. If I want the fonts, install them for my user only:
   - Windows: read fonts/fonts.ps1, then run: powershell -ExecutionPolicy Bypass -File fonts/fonts.ps1
   - macOS: copy fonts/*.ttf to ~/Library/Fonts
   - Linux: copy fonts/*.ttf to ~/.local/share/fonts, then run: fc-cache -f
4. Do not use `t3 theme set`. It drops the code colors. Do not edit T3 Code's own settings files either.
5. Give me the full path of the theme's JSON file and tell me to import it in T3 Code: Settings > Appearance > Create theme.
6. If I installed the fonts, tell me to restart T3 Code, then set these in the same Appearance settings: Interface font IBM Plex Sans, size 18. Monospace font Lilex, size 16. The sizes are a suggestion.
7. Finish with a short list of what you installed and how to undo it. On Windows, fonts/fonts.ps1 -Remove takes the fonts out.
```

## Install it yourself

1. Download the JSON file.
2. In T3 Code, open **Settings → Appearance → Create theme** and import it.

## Fonts and sizes

A theme file only carries colors, so set these yourself in T3 Code's settings. I use the fonts Zed ships with, at these sizes:

- Interface: IBM Plex Sans, 18
- Monospace: Lilex, 16

On Windows, run `fonts/fonts.ps1` to install them for your user account. Run it with `-Remove` to take them out again.

## Credits

The palettes belong to their authors, and I took them from [Zed](https://github.com/zed-industries/zed). The theme licences (MIT) are in `licenses/`, and the font licences are in `fonts/`.

This is not an official Zed or T3 Code project.
