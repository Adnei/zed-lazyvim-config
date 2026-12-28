# Zed with LazyVim keybindings

Settings for [Zed](https://zed.dev) that make it work like my Neovim setup,
which is LazyVim with the neo-tree, telescope, dial and test extras plus a set
of language extras. Leader key: `<space>`.

Built and tested against **Zed 1.33**.

## What's inside

| File | Goes to | Purpose |
| --- | --- | --- |
| `config/keymap.json` | `~/.config/zed/keymap.json` | All LazyVim mappings, each line commented with its LazyVim name |
| `config/settings.json` | `~/.config/zed/settings.json` | Vim mode, LazyVim options (relative numbers, scrolloff, clipboard, smartcase, 2-space tabs, inlay hints, which-key popup), theme and fonts |
| `config/tasks.json` | `~/.config/zed/tasks.json` | lazygit tasks used by `<space>gg`, `<space>gl`, `<space>gS` |
| `install.sh` | – | Installer for Linux and macOS |

## Install

Requirements: Zed 1.33 or newer. lazygit is optional and only needed for `<space>g` + `g`/`l`/`S`.

```sh
git clone <this-repo> ~/zed-lazyvim-config   # or copy the folder over
cd ~/zed-lazyvim-config
./install.sh
```

Options:

- `./install.sh --link`: symlink the files instead of copying them. Edits made in
  Zed (for example "zed: open keymap") then land in this folder, ready to commit
  and sync to other machines. **Recommended if you keep this folder in git.**
- `./install.sh --no-settings`: install only the keymap and tasks, and keep the
  machine's own `settings.json`.
- `./install.sh --dry-run`: show what would happen without changing anything.

Any file that gets replaced is backed up first as `<file>.bak-<timestamp>`.
Zed reloads its config automatically, so you don't need to restart it.

**Windows:** copy the three files from `config/` into `%APPDATA%\Zed\` by hand.

### Machine-specific settings

`settings.json` also holds personal preferences: theme (One Dark), font sizes,
telemetry off and `"session.trust_all_worktrees": true`. Edit them if one
machine needs something different, or install with `--no-settings`.

## Key reference

### Files, search and explorer
| Keys | Action |
| --- | --- |
| `<space><space>`, `<space>ff` | Find files |
| `<space>fr` | Recent files (the file finder lists them first) |
| `<space>,`, `<space>fb` | Switch buffer |
| `<space>/`, `<space>sg` | Grep the project |
| `<space>sw` | Grep the word under the cursor |
| `<space>sr` | Search and replace (grug-far) |
| `<space>ss` / `<space>sS` | Symbols in the file / in the workspace |
| `<space>sk` | Keymaps |
| `<space>s"` | Register contents (same as `:reg`) |
| `<space>sm` | Marks; choosing one jumps to it (same as `:marks`) |
| `<space>:` | Command palette |
| `<space>e`, `<space>fe` | Open and focus the file tree; press again inside it (or `q`) to close |
| `<space>fn` | New file |
| `<space>fc` | Open Zed settings |

### Inside the file tree (neo-tree style)
`l`/`Enter` open · `h` collapse · `Backspace` go to parent · `a` new file · `A` new folder ·
`d` delete (to trash, asks first) · `r` rename · `y`/`c` copy · `x`/`m` cut · `p` paste ·
`Y` copy path · `s` / `S` open in vertical / horizontal split · `P` preview ·
`O` open with the system app · `H` toggle hidden files · `q` close

### Code (LSP)
| Keys | Action |
| --- | --- |
| `gd` / `gD` | Definition / declaration |
| `gr` | References |
| `gI` / `gy` | Implementation / type definition |
| `K` / `gK` | Hover / signature help (`Ctrl-k` in insert mode) |
| `<space>ca` | Code action |
| `<space>cr` | Rename |
| `<space>cf` | Format |
| `<space>cd` | Line diagnostics |
| `<space>co` | Organize imports |
| `<space>cs` | Symbols outline panel |
| `<space>ch` | Switch source/header (C/C++) |
| `<space>cv` | Select Python virtualenv / toolchain |
| `<space>cp` | Markdown preview |
| `]d` `[d` / `]e` `[e` / `]w` `[w` | Next/previous diagnostic / error / warning |
| `]]` `[[`, `Alt-n` `Alt-p` | Next/previous use of the word under the cursor |
| `<space>xx`, `<space>sd` | Diagnostics list |

### Git
| Keys | Action |
| --- | --- |
| `<space>gg` | lazygit in a center tab |
| `<space>gl` / `<space>gS` | lazygit log / stash |
| `<space>gs`, `<space>ge` | Git panel |
| `]h` `[h` | Next/previous hunk |
| `<space>ghs` / `<space>ghr` / `<space>ghR` | Stage / reset hunk / reset file |
| `<space>ghp` | Preview hunk inline |
| `<space>gb`, `<space>ghb` / `<space>ghB` | Blame line / blame file |
| `<space>gf` | File history |
| `<space>gB` / `<space>gY` | Open / copy permalink |

### Windows, buffers and terminal
| Keys | Action |
| --- | --- |
| `Ctrl-h/j/k/l` | Move between panes (also from the file tree; `Ctrl-k` from the terminal) |
| `<space>-` / `<space>\|` | Split below / right |
| `<space>w…` | Window commands (`s v h j k l d o m w`) |
| `Ctrl-arrows` | Resize pane |
| `Shift-h` / `Shift-l`, `[b` `]b` | Previous/next buffer |
| `[B` `]B` | Move the buffer left/right |
| `<space>bb`, ``<space>` `` | Alternate buffer |
| `<space>bd` / `<space>bo` / `<space>br` / `<space>bl` | Close buffer / others / to the right / to the left |
| `<space>bp` | Pin buffer |
| `Ctrl-/` | Toggle terminal |
| `Ctrl-\` `Ctrl-n` (in a terminal) | Terminal normal mode, see below |
| `<space>ft` | Focus terminal |
| `<space>wm` | Zoom pane |
| `<space>uz` | Zen (centered) mode |

### Terminal normal mode (`Ctrl-\` `Ctrl-n`)

A focused terminal sends every key to the shell, so `<space>` just types a space.
Press **`Ctrl-\` then `Ctrl-n`**, the same keys as Neovim, to leave "terminal mode".
This switches on Zed's terminal vi mode:

- Keys stop going to the shell.
- `h j k l w b e 0 $ g G Ctrl-u Ctrl-d` move around the scrollback, `v` selects and `y` yanks.
- The `<space>` leader works: for example `<space>bd` closes the terminal tab,
  `<space>e` opens the file tree and `<space>ff` finds files.
- `Ctrl-h/j/k/l` move to another pane.

Press `i`, `a` or `Ctrl-\` `Ctrl-n` again to go back to typing in the shell.
Zed's own default for the same toggle, `Ctrl-Shift-Space`, still works too.

### "Just the text" UI

The default look hides all editor chrome: tab bar, toolbar/breadcrumbs, status
bar, scrollbar, minimap, fold/run/breakpoint gutter columns and inline git blame.
Line numbers (relative) and git change markers stay.

- **`F11`**: real fullscreen. The title bar is set to `hide_in_full_screen`, so
  only the text remains.
- **`<space>up`**: profile picker. Pick **IDE** to bring the full interface back
  temporarily, or **Disabled** to return to the minimal look.
- **`<space>uz`**: centered layout. **`<space>ul`**: hide line numbers too.
- With the bars hidden, use `<space>,` for buffers, `<space>xx` for diagnostics,
  and the cursor shape to tell the mode (block = normal, bar = insert). The
  which-key popup still appears.

To make the full interface your default instead, delete the
`"Just the text" UI` block from `config/settings.json`.

### Registers

Vim registers are built into Zed and work as in Neovim. Press `"` (on a Brazilian
ABNT2 keyboard: `Shift` + the `'` key), then the register name, then the command:

| Keys | Action |
| --- | --- |
| `"ayy` / `"ayiw` | Yank the line / word into register `a` (`"A…` appends) |
| `"ap` / `"aP` | Paste register `a` after / before the cursor |
| `"+p`, `"+y` | Paste from / yank to the system clipboard |
| `"_d` | Delete without overwriting any register |
| `"0p` | Paste the last yank (`"1`–`"9` hold recent deletes) |
| `Ctrl-r` + name (insert mode) | Insert the register's contents |
| `<space>s"`, `:reg` | Show the contents of every register |

Unlike Neovim's which-key, Zed shows no register list after you press `"`, and
its register view only displays contents (choosing an entry doesn't paste). So
open `<space>s"` to see what's stored, press `Esc`, then use `"<name>p`.

### Editing and UI
| Keys | Action |
| --- | --- |
| `Alt-j` / `Alt-k` | Move line or selection down/up (normal, visual and insert) |
| `<` / `>` in visual mode | Indent and keep the selection |
| `s` / `S` | 2-character jump forward/backward (sneak, standing in for flash.nvim) |
| `Ctrl-s` | Save (also leaves insert mode) |
| `<space>uw` / `ul` / `uL` / `uh` / `ud` / `ug` | Toggle wrap / line numbers / relative numbers / inlay hints / diagnostics / indent guides |
| `<space>uC` | Theme picker |
| `<space>up` | UI profile: Disabled = minimal, IDE = full interface |
| `F11` | Fullscreen |
| `<space>tr` / `tt` / `tl` | Run nearest test / pick a task / rerun the last task |
| `<space>qq` | Quit |
| `<space>l`, `<space>cm` | Extensions (in place of Lazy / Mason) |

Zed's vim mode already handles the rest: `gcc`/`gc` comments, surround
(`ys`/`cs`/`ds`), `Ctrl-a`/`Ctrl-x`, text objects, macros, marks, registers and `:` commands.

## Notes and known differences from Neovim

- **The which-key popup stays open until you press a key.** Zed abandons a
  pending key sequence after 1 second, and that timeout can't be configured.
  But it only applies when the keys typed so far are also a complete binding on
  their own. The keymap unbinds `space` alone in normal/visual mode (Zed's
  default made it "move right"), so after `<space>` the popup waits until you
  press the next key or `Esc`. In panels that use `space` themselves, such as the
  Git panel (stage/unstage), leader sequences still time out after 1 second.
- `gr` fires instantly: Zed's built-in nvim-0.11 `grr`/`grn`/`gri`/`grt`/`gra`
  keys are unbound.
- Zed has no flash.nvim, so `s`/`S` use Zed's built-in vim-sneak.
- In terminal normal mode, leader sequences time out after Zed's fixed 1 second,
  because the terminal accepts text input. Type them at a normal pace, or hover
  the pending-keys indicator in the status bar to pause the timeout. In the
  terminal, `Ctrl-\` now waits for a second key; to send SIGQUIT, press
  `Ctrl-\` followed by any key other than `Ctrl-n`.
- `Ctrl-k` in the terminal jumps to the editor, as in LazyVim, so it no longer
  works as the shell's kill-line.
- Not ported, because Zed has nothing equivalent: vim tab pages (`<space><tab>…`),
  the quickfix/location list, dadbod (`<space>D`), the profiler, the scratch
  buffer and session restore.
- LazyVim's default theme is Tokyo Night. You can install it from Zed's
  extensions and set it in `settings.json` if you want the same look.
