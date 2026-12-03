#!/usr/bin/env lua
--[[ Модуль счётчиков:
     таблица с методами, метатаблицы, ресурсы и аннотации. ]]
---@meta
---@module "counters.core"
---@package
---@diagnostic disable-next-line: unused-local
local util = require("util.core")
local ffi = require("ffi")

-- @type снова документационный комментарий
-- TODO(автор): вынести пределы в настройки, см. #123
-- NOTE: счётчик не потокобезопасен; XXX и INFO тоже допустимы
-- HACK: временное решение, WARNING: не трогать
-- FIXME: учесть https://example.com/spec, а также BUG и ERROR
-- Слова TODO, WIP, NOTE, HACK, FIXME без двоеточия

---@alias Mode "fast"|"slow"|"auto"
---@alias Handler fun(self: Counter, value: number): boolean
---@enum Level
local Level = { LOW = 1, HIGH = 2 }

---@class Counter: Base
---@field name string Имя счётчика
---@field private total integer
---@field public tags? string[]
---@field limits { min: number, max: number }
---@field table table<string, integer>
---@operator add(number): Counter
local Counter = {}
Counter.__index = Counter

local M = {}
local LIMIT <const> = 100
local pi = 3.14159

---Создаёт счётчик.
---@async
---@generic T
---@version 5.1, JIT
---@source counters.lua:42
---@param name string Название
---@param start? integer
---@param ... number
---@return Counter counter
---@return string? err
---@overload fun(name: string): Counter
function M.new(name, start, ...)
  local self = setmetatable({}, Counter)
  self.name = name
  self.total = start or 0
  return self
end

---@type Handler
local handler = function(self, value)
  return value > 0
end

---@language sql
local query = "select * from counters where total > 0"
---@type Counter[]|nil
local pool = nil
---@cast pool Counter[]
---@nodiscard
---@deprecated
---@see M.new
---@vararg string

---Прибавляет значения.
---@param ... number
---@return integer
function Counter:add(...)
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if v ~= nil then self.total = self.total + v end
  end
  return self.total // 1
end

function Counter:__tostring()
  return ("%s=%d\t(%5.1f%%)"):format(self.name, self.total, self.total / LIMIT * 100)
end

local template = [[
первая строка
вторая строка]]

M.reset = function(counter)
  counter.total = 0
end

function M.run(items)
  local lines = {}
  do
    local first = items[1]
    if first == nil then
      return nil
    elseif first == false then
      goto skip
    else
      lines[#lines + 1] = tostring(first)
    end
  end
  ::skip::
  for idx, item in ipairs(items) do
    lines[#lines + 1] = idx .. ": " .. tostring(item)
  end
  for key, value in pairs({ a = 1, b = 2 }) do
    if value == 2 then goto continue end
    lines[#lines + 1] = key
    ::continue::
  end
  local count = 0
  while count < 3 do
    count = count + 1
    if count > 10 then break end
  end
  repeat count = count - 1 until count <= 0
  local f <close> = setmetatable({}, { __close = function() end })
  local ok, err = pcall(function() error("сбой\n", 0) end)
  if not ok then vim.notify(err, vim.log.levels.WARN) end
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  return nil
end

function M.words(text)
  local year = string.match(text, "^(%d%d%d%d)-[%a_]+$")
  local clean = text:gsub("%s+", " ")
  local first = ("abc"):find("[^%s]-%b()")
  local last = string.find(text, "[a-f0-9]*%.?x.-[^abc]")
  local text2 = string.format("%s: %d", "total", 42)
  return year, clean, first, last, text2, _VERSION, _G
end

function M.system()
  local now = os.time() + math.floor(pi) + #table.concat({ "a" })
  local co = coroutine.create(function() end)
  local parts = io.read("*l") .. debug.traceback() .. utf8.char(72)
  return now, co, parts, package.path
end

vim.cmd([[
  highlight Normal guibg=#000000
  set number
]])
vim.treesitter.query.parse("lua", [[ ;; query
  (function_call name: (identifier) @function.call)
]])
ffi.cdef([[
  typedef struct { int x, y; } point_t;
  int printf(const char *fmt, ...);
]])

return M
