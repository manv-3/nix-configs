#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 0.8cm, top: 0.7cm, bottom: 0.6cm),
  header: align(center)[
    #text(size: 12pt, weight: "bold", fill: rgb("0f172a"))[NEOBEAN (NEOVIM) SHORTCUTS CHEAT SHEET]
    #h(0.8cm)
    #text(size: 8pt, fill: rgb("475569"))[Leader Key: ]
    #box(fill: rgb("2563eb"), inset: (x: 5pt, y: 1.5pt), radius: 3pt)[#text(fill: white, weight: "bold", size: 7.5pt)[Space]]
    #h(0.5cm)
    #text(size: 7.5pt, fill: rgb("64748b"))[Press Space + wait 0.5s for Which-Key interactive menu]
  ],
  footer: align(center)[
    #text(size: 6.5pt, fill: rgb("94a3b8"))[Neobean Configuration by linkarzu | Neovim v0.12+ | Generated Cheat Sheet]
  ]
)

#set text(font: "Liberation Sans", size: 7pt, fill: rgb("0f172a"))

#let kbd(txt) = box(
  fill: rgb("f1f5f9"),
  inset: (x: 3pt, y: 1pt),
  radius: 2pt,
  stroke: 0.5pt + rgb("cbd5e1"),
)[#text(font: "JetBrainsMono NF", size: 6.2pt, weight: "bold", fill: rgb("0f172a"))[#txt]]

#let card(title, color, body) = block(
  stroke: 0.6pt + rgb("e2e8f0"),
  inset: (x: 5pt, top: 3.5pt, bottom: 4pt),
  radius: 3.5pt,
  fill: rgb("ffffff"),
  width: 100%,
  breakable: false,
  below: 4.5pt,
  [
    #block(
      fill: color.lighten(90%),
      inset: (x: 4.5pt, y: 2pt),
      radius: 2pt,
      width: 100%,
      [#text(fill: color.darken(35%), weight: "bold", size: 7.2pt)[#title]]
    )
    #v(2pt)
    #body
  ]
)

#let row(key, desc) = [
  #grid(
    columns: (auto, 1fr),
    gutter: 4pt,
    align: (left, horizon),
    [#kbd(key)],
    [#text(size: 6.6pt, fill: rgb("334155"))[#desc]]
  )
  #v(1.2pt)
]

#columns(4, gutter: 7pt)[

  #card("1. Core Navigation & Modes", rgb("2563eb"))[
    #row("Esc", "Return to Normal mode")
    #row("i / a", "Insert before / after cursor")
    #row("I / A", "Insert at line start / end")
    #row("o / O", "New line below / above")
    #row("v / V", "Visual char / line select")
    #row("Ctrl + v", "Visual block (column)")
    #row("s", "Flash: 2-char instant jump")
    #row("S", "Flash Treesitter jump")
    #row("Ctrl + d / u", "Scroll half-page down / up")
    #row("u / Ctrl + r", "Undo / Redo")
    #row("H / L", "Jump buffer list / line ends")
  ]

  #card("2. Files & Directories", rgb("0284c7"))[
    #row("Space e", "Mini.files in current folder")
    #row("Space E", "Mini.files at project root")
    #row("Space r", "Toggle NeoTree sidebar")
    #row("Space f f", "Find Files (fuzzy project)")
    #row("Space f F", "Find Files (current folder)")
    #row("Space f r", "Recent Files history")
    #row("Space f p", "Switch Projects")
    #row("Space f c", "Find Config files")
    #row("Space f n", "Create new empty file")
    #row("Alt + f", "Open in OS file manager")
  ]

  #card("Mini.files Keys (in tree)", rgb("0284c7"))[
    #row("o / i", "Add file (or folder/)")
    #row("dd", "Delete file (moves to trash)")
    #row("s or =", "Sync & apply changes")
    #row("Enter / l", "Open file / enter folder")
    #row("h / BS", "Go to parent directory")
  ]

  #card("3. Buffers & Tabs", rgb("0d9488"))[
    #row("Space ,", "Switch open buffers")
    #row("Space b d", "Close current buffer")
    #row("Space b o", "Close all other buffers")
    #row("[ b  /  ] b", "Previous / next buffer")
    #row("Alt + BS", "Alternate (last) buffer")
    #row("Space .", "Quick Scratchpad buffer")
  ]

  #card("4. Window Splits", rgb("0d9488"))[
    #row("Space w v", "Split window vertically")
    #row("Space w s", "Split window horizontally")
    #row("Space w d", "Close current split")
    #row("Space w =", "Equalize all split sizes")
    #row("Ctrl + h/j", "Focus left / lower split")
    #row("Ctrl + k/l", "Focus upper / right split")
  ]

  #card("5. Search & Replace", rgb("7c3aed"))[
    #row("Space /", "Live Grep across project")
    #row("Space s g", "Live Grep search")
    #row("Space s w", "Search word under cursor")
    #row("Space s b", "Search lines in buffer")
    #row("Space s r", "Multi-file Search & Replace")
    #row("Space s t", "Find TODO / FIXME / NOTE")
    #row("Space s u", "UndoTree history tree")
    #row("Space s h", "Neovim Help docs")
    #row("Alt + k", "Keymaps fuzzy search")
  ]

  #card("6. Editing & Surrounds", rgb("c026d3"))[
    #row("g c c", "Toggle comment on line")
    #row("g c (vis)", "Toggle comment selection")
    #row("g s a", "Add surround (e.g. gsa\")")
    #row("g s d", "Delete surround (gsd\")")
    #row("g s r", "Replace surround (gsr\"')")
    #row("J / K (vis)", "Move selected lines down/up")
    #row("Ctrl + Space", "Expand syntax selection")
    #row("[ / ] Space", "Add blank line above/below")
    #row("[ i / ] i", "Jump top / bottom of indent")
    #row("Alt + c", "Copy path to clipboard")
  ]

  #card("7. Harpoon (Fast Pin)", rgb("ea580c"))[
    #row("Space H", "Mark/pin file to Harpoon")
    #row("Space h", "Open Harpoon quick menu")
    #row("Space 1 .. 9", "Jump to pinned file 1-9")
  ]

  #card("8. Git & Versions", rgb("dc2626"))[
    #row("Alt + g", "Open Lazygit terminal UI")
    #row("Space g g", "Open Neogit dashboard")
    #row("Space g s", "Git status")
    #row("Space g d", "Git diff (hunks)")
    #row("Space g l", "Git commit log")
    #row("Space g b", "Git blame line")
    #row("Space g o", "Toggle inline diff overlay")
    #row("Alt + b", "Switch Git branches")
    #row("] h  /  [ h", "Next / previous git hunk")
  ]

  #card("9. LSP & Code Intel", rgb("4f46e5"))[
    #row("g d", "Go to definition")
    #row("g r r", "Find all references")
    #row("g r i", "Go to implementation")
    #row("g r n", "Rename symbol project-wide")
    #row("g r a", "Code actions / quick fix")
    #row("Ctrl + s", "Show signature help")
    #row("[ d  /  ] d", "Previous / next diagnostic")
    #row("Space c m", "Mason package manager")
    #row("Space x x", "Trouble diagnostics list")
    #row("Space c F", "Format buffer / code")
  ]

  #card("10. Markdown & Notes", rgb("16a34a"))[
    #row(":MarkdownPreview", "Live preview in browser")
    #row(":MarkdownPreviewStop", "Stop browser preview")
    #row("Space c p", "Toggle markdown preview")
    #row("Alt + 1", "Paste image from clipboard")
    #row("Space u t", "Toggle sticky code context")
    #row("Space U S", "Toggle stay-centered scroll")
  ]

  #card("11. Terminal & System", rgb("475569"))[
    #row("Ctrl + /", "Toggle floating terminal")
    #row("Space f t", "Open terminal at root")
    #row("Space q q", "Quit Neovim cleanly")
    #row("Alt + q", "Force quit immediately (:q!)")
    #row("Space q s/ql", "Restore saved / last session")
    #row("Space d", "Toggle Dadbod database UI")
    #row("Space u k", "Toggle Kubectl TUI dashboard")
  ]
]
