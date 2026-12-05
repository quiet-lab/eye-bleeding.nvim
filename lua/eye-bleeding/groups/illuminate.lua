local M = {}

M.url = "https://github.com/RRethy/vim-illuminate"

---@type eye_bleeding.HighlightsFn
function M.get(c)
  -- stylua: ignore
  return {
    IlluminatedWordRead  = { bg = "#040506" },
    IlluminatedWordText  = { bg = "#040506" },
    IlluminatedWordWrite = { bg = "#040506" },
    illuminatedCurWord   = { bg = "#040506" },
    illuminatedWord      = { bg = "#040506" },
  }
end

return M
