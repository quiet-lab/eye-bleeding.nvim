local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    IlluminatedWordRead  = { bg = "#040608" },
    IlluminatedWordText  = { bg = "#040608" },
    IlluminatedWordWrite = { bg = "#040608" },
    illuminatedCurWord   = { bg = "#040608" },
    illuminatedWord      = { bg = "#040608" },
  }
end

return M
