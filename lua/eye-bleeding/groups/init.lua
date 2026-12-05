local Config = require("eye-bleeding.config")

--- `eye-bleeding.util` is dropped from `package.loaded` by `M.refresh()`, and this module
--- stays in memory, so the module is fetched on use instead of being captured once.
---@return table
local function util()
  return require("eye-bleeding.util")
end

local M = {}

-- stylua: ignore
M.plugins = {
  ["aerial.nvim"]                   = "aerial",
  ["ale"]                           = "ale",
  ["alpha-nvim"]                    = "alpha",
  ["barbar.nvim"]                   = "barbar",
  ["blink.cmp"]                     = "blink",
  ["bufferline.nvim"]               = "bufferline",
  ["codeium.nvim"]                  = "codeium",
  ["copilot.lua"]                   = "copilot",
  ["crates.nvim"]                   = "crates",
  ["dashboard-nvim"]                = "dashboard",
  ["flash.nvim"]                    = "flash",
  ["fzf-lua"]                       = "fzf",
  ["gitsigns.nvim"]                 = "gitsigns",
  ["grug-far.nvim"]                 = "grug-far",
  ["headlines.nvim"]                = "headlines",
  ["hop.nvim"]                      = "hop",
  ["indent-blankline.nvim"]         = "indent-blankline",
  ["indentmini.nvim"]               = "indentmini",
  ["lazy.nvim"]                     = "lazy",
  ["leap.nvim"]                     = "leap",
  ["lspsaga.nvim"]                  = "lspsaga",
  ["mini.animate"]                  = "mini_animate",
  ["mini.clue"]                     = "mini_clue",
  ["mini.completion"]               = "mini_completion",
  ["mini.cursorword"]               = "mini_cursorword",
  ["mini.deps"]                     = "mini_deps",
  ["mini.diff"]                     = "mini_diff",
  ["mini.files"]                    = "mini_files",
  ["mini.hipatterns"]               = "mini_hipatterns",
  ["mini.icons"]                    = "mini_icons",
  ["mini.indentscope"]              = "mini_indentscope",
  ["mini.jump"]                     = "mini_jump",
  ["mini.map"]                      = "mini_map",
  ["mini.notify"]                   = "mini_notify",
  ["mini.operators"]                = "mini_operators",
  ["mini.pick"]                     = "mini_pick",
  ["mini.starter"]                  = "mini_starter",
  ["mini.statusline"]               = "mini_statusline",
  ["mini.surround"]                 = "mini_surround",
  ["mini.tabline"]                  = "mini_tabline",
  ["mini.test"]                     = "mini_test",
  ["mini.trailspace"]               = "mini_trailspace",
  ["neo-tree.nvim"]                 = "neo-tree",
  ["neogit"]                        = "neogit",
  ["neotest"]                       = "neotest",
  ["noice.nvim"]                    = "noice",
  ["nvim-cmp"]                      = "cmp",
  ["nvim-dap"]                      = "dap",
  ["nvim-navic"]                    = "navic",
  ["nvim-notify"]                   = "notify",
  ["nvim-scrollbar"]                = "scrollbar",
  ["nvim-tree.lua"]                 = "nvim-tree",
  ["nvim-treesitter-context"]       = "treesitter-context",
  ["octo.nvim"]                     = "octo",
  ["rainbow-delimiters.nvim"]       = "rainbow",
  ["render-markdown.nvim"]          = "render-markdown",
  ["sidekick.nvim"]                 = "sidekick",
  ["snacks.nvim"]                   = "snacks",
  ["supermaven-nvim"]               = "supermaven", 
  ["telescope.nvim"]                = "telescope",
  ["todo-comments.nvim"]            = "todo_comments",
  ["trouble.nvim"]                  = "trouble",
  ["vim-gitgutter"]                 = "gitgutter",
  ["vim-glyph-palette"]             = "glyph-palette",
  ["vim-illuminate"]                = "illuminate",
  ["vim-sneak"]                     = "sneak",
  ["vimwiki"]                       = "vimwiki",
  ["which-key.nvim"]                = "which-key",
  ["yanky.nvim"]                    = "yanky"
}

local me = debug.getinfo(1, "S").source:sub(2)
me = vim.fn.fnamemodify(me, ":h")

--- Modification times of the files that define groups and colors (`groups/`, `colors/` and
--- the top-level modules): an edit of any of them invalidates the cache.
---@return string
function M.sources()
  local root = vim.fn.fnamemodify(me, ":h")
  local ret = {} ---@type string[]
  for _, dir in ipairs({ "groups", "colors", "." }) do
    for _, file in ipairs(vim.fn.glob(root .. "/" .. dir .. "/*.lua", false, true)) do
      local stat = vim.uv.fs_stat(file)
      ret[#ret + 1] = stat and (stat.mtime.sec .. "." .. stat.mtime.nsec) or "-"
    end
  end
  return table.concat(ret, ",")
end

local seen_sources ---@type string?

--- Drops the cached group, palette and library modules when their files changed on disk since
--- the previous load in this session, so `:colorscheme` re-reads them. Checked only on load.
--- Kept: `config` (user options from `setup()`), `theme`, the root module and this module.
function M.refresh()
  local sources = M.sources()
  if seen_sources and seen_sources ~= sources then
    for name in pairs(package.loaded) do
      if
        name:find("^eye%-bleeding%.groups%.")
        or name:find("^eye%-bleeding%.colors")
        or name == "eye-bleeding.util"
        or name == "eye-bleeding.hsluv"
      then
        package.loaded[name] = nil
      end
    end
  end
  seen_sources = sources
end

--- User decisions from `overrides.lua`. Loaded from disk on every call,
--- so that an edited file is picked up without restarting Neovim.
---@return table<string, vim.api.keyset.highlight>
function M.overrides()
  return loadfile(vim.fn.fnamemodify(me, ":h") .. "/overrides.lua")()
end

function M.get_group(name)
  ---@type {get: eye_bleeding.HighlightsFn, url: string}
  return util().mod("eye-bleeding.groups." .. name)
end

---@param colors ColorScheme
---@param opts eye_bleeding.Config
function M.get(name, colors, opts)
  local mod = M.get_group(name)
  return mod.get(colors, opts)
end

---@param colors ColorScheme
---@param opts eye_bleeding.Config
function M.setup(colors, opts)
  local groups = {
    base = true,
    kinds = true,
    semantic_tokens = true,
    treesitter = true,
  }

  if opts.plugins.all then
    for _, group in pairs(M.plugins) do
      groups[group] = true
    end
  elseif opts.plugins.auto and package.loaded.lazy then
    local plugins = require("lazy.core.config").plugins
    for plugin, group in pairs(M.plugins) do
      if plugins[plugin] then
        groups[group] = true
      end
    end

    -- special case for mini.nvim
    if plugins["mini.nvim"] then
      for _, group in pairs(M.plugins) do
        if group:find("^mini_") then
          groups[group] = true
        end
      end
    end
  end

  -- manually enable/disable plugins
  for plugin, group in pairs(M.plugins) do
    local use = opts.plugins[group]
    use = use == nil and opts.plugins[plugin] or use
    if use ~= nil then
      if type(use) == "table" then
        use = use.enabled
      end
      groups[group] = use or nil
    end
  end

  local names = vim.tbl_keys(groups)
  table.sort(names)

  local overrides = M.overrides()
  local cache = opts.cache and util().cache.read()

  local inputs = {
    colors = colors,
    plugins = names,
    version = Config.version,
    overrides = overrides,
    sources = M.sources(),
    opts = { transparent = opts.transparent, styles = opts.styles, dim_inactive = opts.dim_inactive },
  }

  local ret = cache and vim.deep_equal(inputs, cache.inputs) and cache.groups

  if not ret then
    ret = {}
    -- merge highlights
    for group in pairs(groups) do
      for k, v in pairs(M.get(group, colors, opts)) do
        ret[k] = v
      end
    end
    util().resolve(ret)
    -- overrides replace the whole definition of a group
    for group, hl in pairs(overrides) do
      ret[group] = hl
    end
    if opts.cache then
      util().cache.write({ groups = ret, inputs = inputs })
    end
  end
  opts.on_highlights(ret, colors)

  return ret, groups
end

return M
