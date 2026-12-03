-- Записывает состояние схемы в формате загрузки highlight-editor.html:
--   nvim --headless -u NONE -l scripts/editor-state.lua [файл]
-- По умолчанию пишет editor-state.json в корень репозитория. В файл попадают все группы таблицы
-- редактора, определённые схемой (цвета, начертания, ссылки); встроенные определения Neovim
-- не включаются.
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.rtp:prepend(root)

local flags = {
  "bold",
  "italic",
  "underline",
  "undercurl",
  "underdouble",
  "underdotted",
  "underdashed",
  "strikethrough",
  "reverse",
  "nocombine",
}

local html = table.concat(vim.fn.readfile(root .. "/highlight-editor.html"), "\n")
local data = vim.json.decode(html:match("const DATA = (%b{})"))

-- определения самой схемы (вычисленные группы с решениями пользователя), а не всё, что знает Neovim
local _, defined = require("eye-bleeding.theme").setup()

local function entry(name)
  local hl = defined[name]
  if hl == nil then
    return nil
  end
  if type(hl) == "string" then
    return { link = hl }
  end
  if hl.link then
    return { link = hl.link }
  end
  local e = {}
  for _, k in ipairs({ "fg", "bg", "sp" }) do
    if type(hl[k]) == "string" and hl[k]:match("^#%x%x%x%x%x%x$") then
      e[k] = hl[k]:lower()
    end
  end
  for _, k in ipairs(flags) do
    if hl[k] then
      e[k] = true
    end
  end
  return next(e) and e or nil
end

local groups, order = {}, {}
for _, section in ipairs(data.sections) do
  for _, g in ipairs(section.groups) do
    local e = entry(g.n)
    if e then
      groups[g.n] = e
      order[#order + 1] = g.n
    end
  end
end

-- vim.json.encode не сохраняет порядок ключей; читаемость файла задаём сами
local function enc(e)
  local parts = {}
  for _, k in ipairs({ "fg", "bg", "sp", unpack(flags) }) do
    if e[k] ~= nil then
      parts[#parts + 1] = vim.json.encode(k) .. ": " .. vim.json.encode(e[k])
    end
  end
  if e.link then
    parts[#parts + 1] = '"link": ' .. vim.json.encode(e.link)
  end
  return "{ " .. table.concat(parts, ", ") .. " }"
end
local lines = {}
for _, n in ipairs(order) do
  lines[#lines + 1] = "    " .. vim.json.encode(n) .. ": " .. enc(groups[n])
end
local out = '{\n  "format": "eye-bleeding-highlight-editor",\n  "version": 1,\n  "groups": {\n'
  .. table.concat(lines, ",\n")
  .. "\n  }\n}\n"

local file = arg[1] or (root .. "/editor-state.json")
vim.fn.writefile(vim.split(out, "\n", { plain = true }), file)
local total = 0
for _, s in ipairs(data.sections) do
  total = total + #s.groups
end
print(("%d of %d editor groups written to %s"):format(#order, total, file))
