# Neobean (Neovim) Keyboard Shortcuts Cheat Sheet

> **Leader Key:** `<Space>`  
> In **Normal Mode** (press <kbd>Esc</kbd> first), tap <kbd>Space</kbd> and pause for 0.5s to open the interactive **Which-Key** menu.

---

## 1. Essential Navigation & Modes

| Shortcut | Mode | Description |
| :--- | :--- | :--- |
| <kbd>Esc</kbd> | Insert / Visual | Return to Normal mode |
| `i` / `a` | Normal | Enter Insert mode (before / after cursor) |
| `I` / `A` | Normal | Insert at beginning / end of line |
| `o` / `O` | Normal | Open newline below / above and enter Insert mode |
| `v` | Normal | Visual character mode |
| `V` | Normal | Visual line mode |
| <kbd>Ctrl</kbd> + <kbd>v</kbd> | Normal | Visual block (column) mode |
| `s` | Normal / Visual | **Flash**: Jump anywhere instantly by typing 2 characters |
| `S` | Normal / Visual | **Flash Treesitter**: Select syntactic code nodes |
| `H` / `L` | Normal | Jump to buffer list / beginning or end of line |
| <kbd>Ctrl</kbd> + <kbd>d</kbd> / <kbd>u</kbd> | Normal | Scroll half-page down / up (auto-centered) |
| `u` / <kbd>Ctrl</kbd> + <kbd>r</kbd> | Normal | Undo / Redo |

---

## 2. File & Directory Management

| Shortcut | Description |
| :--- | :--- |
| `<leader> e` | Open **Mini.files** in the directory of the current file |
| `<leader> E` | Open **Mini.files** at project root (cwd) |
| `<leader> r` | Toggle **NeoTree** (sidebar file tree) |
| `<leader> f f` | **Find Files**: Fast fuzzy search across the project root |
| `<leader> f F` | Find files in current working directory (cwd) |
| `<leader> f r` | Open **Recent Files** (history) |
| `<leader> f p` | Search and switch between recent **Projects** |
| `<leader> f c` | Find and edit Neovim configuration files |
| `<leader> f g` | Find tracked Git files |
| `<leader> f n` | Create new empty file |
| `<M-f>` | Open current file's directory in external system file manager |

### Mini.files In-Explorer Keymaps (`<leader> e`)
* **`o`** / **`i`**: Add new file or folder (add trailing `/` for folders).
* **`dd`**: Delete highlighted item (moves to safe trash).
* **`s`** or **`=`**: Synchronize & apply filesystem modifications.
* **`Enter`** / **`l`**: Open file or descend into folder.
* **`h`** / **<kbd>Backspace</kbd>**: Go up a directory level.

---

## 3. Buffers, Tabs & Window Splits

### Buffers (Open Files)
| Shortcut | Description |
| :--- | :--- |
| `<leader> ,` or `<leader> f b` | Open interactive buffer switcher |
| `<leader> b d` | Close (delete) the current buffer |
| `<leader> b o` | Close all other buffers except current |
| `[ b` / `] b` | Navigate to previous / next buffer |
| `<M-BS>` or `<leader><BS>` | Switch to the alternate (last used) buffer |

### Window Splits
| Shortcut | Description |
| :--- | :--- |
| `<leader> w v` | Split window vertically |
| `<leader> w s` | Split window horizontally |
| `<leader> w d` | Close current split window |
| `<leader> w =` | Balance / equalize split window sizes |
| <kbd>Ctrl</kbd> + <kbd>h</kbd> | Focus left window (integrated with Kitty/tmux) |
| <kbd>Ctrl</kbd> + <kbd>j</kbd> | Focus lower window |
| <kbd>Ctrl</kbd> + <kbd>k</kbd> | Focus upper window |
| <kbd>Ctrl</kbd> + <kbd>l</kbd> | Focus right window |

---

## 4. Search & Replace

| Shortcut | Description |
| :--- | :--- |
| `<leader> /` or `<leader> s g` | **Live Grep**: Search for text across all project files |
| `<leader> s G` | Live Grep in current working directory |
| `<leader> s w` | Search current word (or visual selection) across project |
| `<leader> s b` | Search lines within the current buffer |
| `<leader> s r` | **Search & Replace**: Multi-file find and replace (Grug-far) |
| `<leader> s h` | Search Neovim help documentation |
| `<leader> s k` or `<M-k>` | Search all active keymaps |
| `<leader> s t` / `<leader> s T` | Find `TODO`, `FIXME`, and `NOTE` comments |
| `<leader> s u` | Toggle **UndoTree** history graph |
| `<leader> s m` | Search marks |
| `<leader> s "` | Search register contents |

---

## 5. Editing, Selection & Surrounds

| Shortcut | Mode | Description |
| :--- | :--- | :--- |
| `g c c` | Normal | Toggle comment for current line |
| `g c` | Visual | Toggle comment for selection |
| `g s a` | Visual / Normal | **Add surrounding**: e.g., `gsa"` surrounds with quotes |
| `g s d` | Normal | **Delete surrounding**: e.g., `gsd"` deletes enclosing quotes |
| `g s r` | Normal | **Replace surrounding**: e.g., `gsr"'` changes `"` to `'` |
| `J` / `K` | Visual | Shift selected lines down / up |
| <kbd>Ctrl</kbd> + <kbd>Space</kbd> | Normal / Visual | Treesitter incremental node expansion (grow selection) |
| `[ <Space>` / `] <Space>` | Normal | Insert blank line above / below without entering Insert mode |
| `[ i` / `] i` | Normal | Jump to top / bottom of current indentation scope |
| `<M-c>` | Any | Copy relative file path to system clipboard |

---

## 6. Harpoon (Fast Bookmarking)

| Shortcut | Description |
| :--- | :--- |
| `<leader> H` | Add current file to Harpoon bookmark list |
| `<leader> h` | Open Harpoon quick menu |
| `<leader> 1` … `<leader> 9` | Jump directly to Harpoon bookmarked file 1–9 |

---

## 7. Git & Version Control

| Shortcut | Description |
| :--- | :--- |
| `<M-g>` | Open **Lazygit** (full terminal Git UI) |
| `<leader> g g` | Open **Neogit** status UI |
| `<leader> g s` | Git status |
| `<leader> g d` | View git diff (hunks) |
| `<leader> g l` | View git commit log |
| `<leader> g b` | Git blame current line |
| `<leader> g S` | Git stash list |
| `<leader> g o` | Toggle inline diff overlay (mini.diff) |
| `<M-b>` | Search and checkout git branches |
| `] h` / `[ h` | Jump to next / previous git change (hunk) |

---

## 8. LSP, Diagnostics & Code Intelligence

| Shortcut | Description |
| :--- | :--- |
| `g d` | Go to symbol definition |
| `g r r` | View symbol references |
| `g r i` | Go to implementation |
| `g r n` | Rename symbol across project |
| `g r a` | Code actions |
| <kbd>Ctrl</kbd> + <kbd>s</kbd> | Show function signature help (Insert / Normal) |
| `[ d` / `] d` | Jump to previous / next diagnostic warning/error |
| `<leader> c m` | Open **Mason** (LSP & linter package manager) |
| `<leader> x x` | Toggle **Trouble** diagnostics list |
| `<leader> x X` | Toggle buffer diagnostics in Trouble |
| `<leader> c F` | Format current buffer / injected languages |

---

## 9. Markdown & Note-Taking (Linkarzu Setup)

| Shortcut / Command | Description |
| :--- | :--- |
| `:MarkdownPreview` | Launch live markdown rendering in default browser |
| `:MarkdownPreviewStop` | Stop markdown browser server |
| `<leader> c p` | Markdown preview toggle |
| `<M-1>` | Paste image directly into markdown from clipboard (`assets/` dir) |
| `<leader> u t` | Toggle sticky Treesitter context headers |
| `<leader> U S` | Toggle auto-centered scrolling (`stay-centered.nvim`) |

---

## 10. Floating Terminal & System

| Shortcut | Description |
| :--- | :--- |
| <kbd>Ctrl</kbd> + <kbd>/</kbd> | Toggle built-in **floating terminal** |
| `<leader> f t` | Open terminal at project root |
| `<leader> .` | Open quick scratchpad buffer |
| `<M-q>` | Force quit Neovim immediately (`:q!`) |
| `<leader> q q` | Quit Neovim cleanly |
| `<leader> q s` / `<leader> q l` | Restore saved session / Restore last session |
| `<leader> d` | Toggle **Dadbod UI** (database manager) |
| `<leader> u k` | Toggle **Kubectl** TUI dashboard |
