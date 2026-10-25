# Neovim config

Personal [LazyVim](https://lazyvim.github.io) setup (LazyVim v14, Neovim 0.11.6).
Almost everything is inherited from LazyVim — this repo only holds the deltas.

## Layout

| File                      | Purpose                                                                 |
| ------------------------- | ----------------------------------------------------------------------- |
| `init.lua`                | Entry point. Just `require("config.lazy")`.                             |
| `lua/config/lazy.lua`     | Bootstraps lazy.nvim, imports LazyVim + `lua/plugins`.                  |
| `lua/config/options.lua`  | `vim.opt` / `vim.g` settings. Loaded before plugins.                    |
| `lua/config/keymaps.lua`  | Keymaps LazyVim does not provide. Loaded after LazyVim's defaults.       |
| `lua/config/autocmds.lua` | Autocmd overrides: spell off for text filetypes.                         |
| `lua/plugins/`            | Plugin specs. Every `*.lua` file is auto-imported by lazy.nvim.          |
| `lua/plugins/ui.lua`      | UI tweaks: animated scrolling off.                                      |
| `lazyvim.json`            | Enabled LazyVim extras (managed by `:LazyExtras`).                       |
| `lazy-lock.json`          | Plugin lockfile. Commit it.                                             |
| `stylua.toml`             | Lua formatting: 2 spaces, 120 columns.                                   |

## Daily driver commands

| Command           | What it does                                    |
| ----------------- | ----------------------------------------------- |
| `:Lazy`           | Plugin manager (update, sync, profile, logs)    |
| `:LazyExtras`     | Toggle language/tooling bundles                 |
| `:LazyHealth`     | Diagnose startup problems                       |
| `:Mason`          | LSP servers, formatters, linters                |
| `:LazyFormat`     | Format current buffer with stylua etc.          |

Load order is `options.lua` → LazyVim defaults → `keymaps.lua` → `autocmds.lua`,
so anything set here wins over LazyVim.

## Turned off on purpose

LazyVim ships all four of these enabled; this config reverses them.

| Feature              | Off in                              | Re-enable at runtime                     |
| -------------------- | ----------------------------------- | ---------------------------------------- |
| Animations           | `options.lua` (`vim.g.snacks_animate = false`) | `<leader>ua`                  |
| Diagnostics          | `options.lua` (`vim.diagnostic.enable(false)`) | `<leader>ud`, or `:lua vim.diagnostic.enable(true)` |
| Smooth scrolling     | `options.lua` (`smoothscroll`) + `plugins/ui.lua` (`snacks.scroll`) | `<leader>uS` |
| Spell checking       | `autocmds.lua` (replaces LazyVim's `wrap_spell` augroup) | `<leader>us` for the current buffer |

Diagnostics are off for *display* only — LSP still collects them, so `:Trouble diagnostics`,
`<leader>xx`, the diagnostics picker and `]d` all still work. Text filetypes keep
their wrapping: only `spell` was dropped from LazyVim's `wrap_spell` augroup.

## Leader keys

`<leader>` is space, `<localleader>` is also space (that is the only real
override — LazyVim's default localleader is `\`). `<Space>` on its own is a no-op.

## Enabled extras (`lazyvim.json`)

`coding.yanky`, `dap.core`, `lang.java`, `lang.json`, `lang.markdown`,
`lang.typescript` (+ `tsc`, `vtsls`), `lang.yaml`, `util.dot`, `util.mini-hipatterns`.

Enable more with `:LazyExtras` — it edits `lazyvim.json` for you, do not hand-edit
that file unless you have to.

## Java

Full day-to-day usage (completion + imports, diagnostics, hover/navigation, tests,
debugging, jdtls progress noise, troubleshooting) is in **[docs/java.md](docs/java.md)**.

Driven by `lazyvim.plugins.extras.lang.java`; nothing extra is configured by hand.
On first launch it auto-installs (Mason, needs network, ~250 MB):

| Component            | What it does                                                   |
| -------------------- | -------------------------------------------------------------- |
| `nvim-jdtls`         | Eclipse JDT Language Server client (better Java support than plain LSP) |
| `jdtls`              | The language server itself (Mason package)                      |
| `java-debug-adapter` | Debugger backend used by nvim-dap                               |
| `java-test`          | Run/debug JUnit tests from inside nvim                          |
| java treesitter      | Highlighting, indentation, text objects                         |

**Requirement:** a JDK 21+ on `PATH` — this machine has Temurin JDK 25 via SDKMAN
(`JAVA_HOME=~/.sdkman/candidates/java/current`). `jdtls` runs on that JDK; a
project's own toolchain is respected per-project via Gradle/Maven settings. No
`mvn`/`gradle` binary is needed to open a project — jdtls imports it itself
(embedded m2e / Gradle support). Lombok is pre-wired as a `-javaagent`, so Lombok
APIs resolve without extra setup.

Project root is detected from `pom.xml`, `build.gradle(.kts)`, `settings.gradle(.kts)`
or `build.xml`.

### Java keymaps (only inside a Java buffer)

| Key          | Action                                                  |
| ------------ | ------------------------------------------------------- |
| `<leader>co` | Organize imports                                        |
| `<leader>cgs`/`<leader>cgS` | Go to super implementation / to test subjects |
| `<leader>cxv` / `<leader>cxc` | Extract variable / constant             |
| `<leader>cxm` (visual) | Extract method                                 |
| `<leader>tt` | Run all tests in class                                  |
| `<leader>tr` | Run nearest test method                                 |
| `<leader>tT` | Pick a test and run it                                  |

Debugging (`dap.core`, any language): `<leader>db` toggle breakpoint, `<leader>dB`
conditional breakpoint, `<leader>dc` run/continue, `<leader>da` run with args,
`<leader>di` step into, `<leader>do` step out, `<leader>dO` step over,
`<leader>dC` run to cursor, `<leader>dr` REPL, `<leader>du` debugger UI,
`<leader>de` eval expression, `<leader>dt` terminate, `<leader>dw` hover values.

Attaching to a JVM already running with `-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005`
works out of the box (config `Debug (Attach) - Remote`, port 5005).

Useful commands: `:Mason` (add servers/tools), `:JdtRestart`, `:JdtShowLogs`,
`:JdtWipeDataAndRestart` (when a project's index goes stale).

**Formatting:** Java gets jdtls' own formatter through conform's `lsp_format =
"fallback"` — nothing to install. If you prefer Google style instead, add to
`lua/plugins/`:

```lua
return {
  {
    "stevearc/conform.nvim",
    opts = { formatters_by_ft = { java = { "google-java-format" } } },
  },
  { "mason-org/mason.nvim", opts = { ensure_installed = { "google-java-format" } } },
}
```

## Custom keymaps (`lua/config/keymaps.lua`)

These are the only mappings that are *not* LazyVim defaults:

| Key                 | Action                                |
| ------------------- | ------------------------------------- |
| `<Space>` (n, v)    | nothing (leader only)                 |
| `x`                 | delete char without yanking           |
| `p` (visual)        | paste without losing the yanked text  |
| `<C-d>` / `<C-u>`   | half-page scroll, cursor centered     |
| `<Up>` / `<Down>`   | grow / shrink window height           |
| `<Left>` / `<Right>`| shrink / grow window width            |
| `<D-s>`             | save                                  |
| `<C-q>`             | quit window                           |
| `<leader>j`         | replace word under cursor             |
| `jk` / `kj` (insert)| leave insert mode                     |

## Where did my old keymaps go?

The previous config re-implemented LazyVim features. Those were deleted; the
built-in key does the same thing (and handles counts, snips and severity filters):

| Old key                     | Use instead                                   |
| --------------------------- | --------------------------------------------- |
| `j` / `k` (wrapped lines)   | same keys — LazyVim already maps them          |
| `<Esc>` clear highlights    | `<Esc>` — LazyVim clears search + stops snippet|
| `n` / `N` center            | `n` / `N` — LazyVim already centers (`zv`)     |
| `<leader>lw` toggle wrap    | `<leader>uw`                                  |
| `<leader>do` diagnostics    | `<leader>ud`                                  |
| `<leader>d` float           | `<leader>cd` (line diagnostics)               |
| `[d` / `]d`                 | same keys — LazyVim's version honours counts   |
| `<leader>q` loclist         | `<leader>xl` (list) / `<leader>xL` (Trouble)  |
| `<leader>ss` / `<leader>sl` | `<leader>qs` restore session, `<leader>qS` pick|
| `<leader>sn` save no-format | `<leader>uf` (toggles format-on-save)         |
| `<leader>y` / `<leader>Y`   | `y` / `Y` — clipboard is always `unnamedplus` |
| `<leader>+` / `<leader>-`   | `<C-a>` / `<C-x>` (`<leader>-` is split below)|
| `<leader>b` new buffer      | `<leader>fn` (new file)                       |
| `<leader>v` / `<leader>h`   | `<leader>\|` split right, `<leader>-` split down|
| `<leader>se`                | `<leader>w=` (equalise splits)                |
| `<leader>xs` close split    | `<leader>wd`                                  |
| `<leader>to/tx/tn/tp` tabs  | `<leader><tab><tab>` new, `…d` close, `…]`/`…[` nav |
| `<Tab>` / `<S-Tab>` buffers | `<S-h>` / `<S-l>` or `[b` / `]b`              |
| `<C-i>` self-map hack       | removed — `<Tab>` is no longer stolen, jump works |
| `<C-h/j/k/l>` windows       | same keys — LazyVim already maps them          |
| `<Up>/<Down>` resize        | same keys — arrows resize, `<C-Up>`/`<C-Down>` also work |
| `<` / `>` visual indent     | same keys — LazyVim already maps them          |
| `<A-j>` / `<A-k>` move lines| same keys — LazyVim does visual, insert and normal |

Also removed as dead config: `lua/plugins/example.lua` (the stock example file,
disabled with `if true then return {} end`) and `.neoconf.json` (neoconf.nvim is
not installed, and its `neodev` block belongs to a plugin LazyVim replaced with
`lazydev.nvim`). To bring neoconf back: `:LazyExtras` → `lsp.neoconf`, then add
`.neoconf.json` again.

## Adding things

- **Plugin** — new file in `lua/plugins/`, e.g.
  ```lua
  return {
    { "folke/trouble.nvim", opts = { focus = true } }, -- override LazyVim's opts
    { "some/plugin.nvim", event = "VeryLazy" },        -- new plugin
  }
  ```
  Returning `{ "user/repo", enabled = false }` disables a LazyVim plugin.
- **Option** — one `vim.opt.x = y` line in `lua/config/options.lua`.
- **Keymap** — `vim.keymap.set` in `lua/config/keymaps.lua`, with a `desc` so
  which-key can label it.
- **Autocmd** — in `lua/config/autocmds.lua`. Remove a LazyVim augroup with
  `vim.api.nvim_del_augroup_by_name("lazyvim_<name>")`.

Check what LazyVim already provides before adding anything:
`~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/config/`
