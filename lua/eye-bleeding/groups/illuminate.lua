local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    IlluminatedWordRead  = { bg = "#030405" },
    IlluminatedWordText  = { bg = "#030405" },
    IlluminatedWordWrite = { bg = "#030405" },
    illuminatedCurWord   = { bg = "#030405" },
    illuminatedWord      = { bg = "#030405" },
  }
end

return M
