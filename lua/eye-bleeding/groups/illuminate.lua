local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    IlluminatedWordRead  = { bg = "#010203" },
    IlluminatedWordText  = { bg = "#010203" },
    IlluminatedWordWrite = { bg = "#010203" },
    illuminatedCurWord   = { bg = "#010203" },
    illuminatedWord      = { bg = "#010203" },
  }
end

return M
