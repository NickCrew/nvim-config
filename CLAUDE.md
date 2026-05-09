# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A personal Neovim configuration built on top of [LazyVim](https://www.lazyvim.org/). LazyVim provides the bulk of the plugin set and defaults; files in this repo only **extend or override** it. Before assuming a behavior is defined here, check whether LazyVim or an enabled extra already provides it.

## Entry point and load order

- `init.lua` → `require("config.lazy")` bootstraps `lazy.nvim` and calls `require("lazy").setup(...)`.
- `lua/config/lazy.lua` declares two spec sources: `LazyVim/LazyVim` (imports `lazyvim.plugins`) and `{ import = "plugins" }` (imports every file under `lua/plugins/`). Custom plugins load at startup (`lazy = false` at the spec root); LazyVim's own plugins stay lazy.
- LazyVim auto-loads the three well-known files in this order:
  - `lua/config/options.lua` — before lazy.nvim startup
  - `lua/config/keymaps.lua` and `lua/config/autocmds.lua` — on the `VeryLazy` event
  - Put new options/keymaps/autocmds in these files; don't re-invent the loader.
- `ginit.lua` is Neovide-only (GUI font + window chrome). Regular `nvim` never sources it.

## Enabled LazyVim extras

Extras are declared in `lazyvim.json` (`extras` array) — this is how LazyVim opt-in modules (language packs, UI tweaks, DAP, etc.) are toggled. When the user asks for a language/tool that feels missing, check this list first; flipping an extra is usually preferable to hand-rolling a plugin spec.

`.neoconf.json` enables `neodev` so `lua_ls` has full Neovim + plugin API types while editing configs.

## Plugin spec layout (`lua/plugins/`)

Every `*.lua` file returning a table is auto-imported as a lazy.nvim spec. Two flavors live here:

1. **Override files** — tables targeting plugin names LazyVim already provides (see `example.lua` for the canonical patterns: adding deps, overriding `opts`, disabling, adding keymaps).
2. **Local plugin loader** — `lua/plugins/devel.lua` mounts three in-tree plugins via `dir = plugin_dir .. "/<name>"`. Each is lazy-loaded on a specific trigger (`cmd`, `ft`):
   - `lstoggle/` — `:ToggleLocList`, `:ToggleQFList` (open/close loclist or quickfix, warn if empty).
   - `makebro/` — `:Makebro` opens a Telescope picker over `Makefile` targets and runs `:make <target>`. Depends on `plenary.nvim` and `telescope.nvim` (pulled in transitively via LazyVim).
   - `techwriting/` — loaded on `ft = "asciidoc"`. Provides `:OneSentencePerLine` (ranged) plus an `ftplugin/asciidoc.lua` that sets soft-wrap + breakindent for prose.

When changing these, edit the files under `lua/plugins/<name>/lua/<name>.lua` directly — they're real files on disk, not packaged plugins.

## Formatting / style

- Lua is formatted with `stylua`: 2-space indent, 120-column width (`stylua.toml`). Run `stylua .` before committing Lua changes.
- Inside local plugin directories (`lstoggle`, `techwriting`) some files currently use tabs/older style — don't reformat drive-by; match the surrounding file unless the change is substantive.

## Plugin version management

`lazy-lock.json` pins every plugin's git SHA. It's committed, so any change produced by `:Lazy update` is a real diff the user will want to review. Don't hand-edit it; let `:Lazy sync` / `:Lazy update` manage it.

## Common in-editor commands

- `:Lazy` — plugin manager UI (install/update/clean/profile).
- `:Mason` — external tool installer (LSPs, formatters, DAPs) surfaced via LazyVim.
- `:LazyExtras` — toggle entries in `lazyvim.json` interactively.
- `:checkhealth` — baseline health check; first stop when something looks broken.
- Custom: `:Makebro`, `:ToggleLocList`, `:ToggleQFList`, `:OneSentencePerLine` (asciidoc only).

## Notable personal settings

- `g.python3_host_prog` points at `~/.virtualenvs/neovim/bin/python3` — if Python providers fail, that venv is the first thing to check.
- Swapfiles are disabled; backups and undo history persist under `stdpath("cache")/{backup,undo}`.
- `hidden = true` + `infercase = true` are intentional — don't "fix" them.

## Conventions worth preserving

- Keymaps use `vim.api.nvim_set_keymap` with a shared `opts = { noremap = true, silent = true }` table (see `keymaps.lua`). Follow that pattern for new global maps.
- Buffer-local maps inside autocmds use `vim.api.nvim_buf_set_keymap(0, ...)` (see the `TermOpen` autocmd).
- Augroups are created via a local `augroup()` helper that prefixes `custom_` and clears on redefinition — reuse it for new autocmds so reloads stay clean.
