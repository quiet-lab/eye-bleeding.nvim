# eye-bleeding

Тёмная цветовая схема Neovim на чёрном фоне. Устроена как
[Tokyo Night](https://github.com/folke/tokyonight.nvim) (палитра, вычисление
групп, группы интерфейса, синтаксиса, Tree-sitter, LSP, интеграции с плагинами,
кеш, темы для lualine, lightline, barbecue и других программ), но с цветами
проекта и одним вариантом вместо четырёх. Цвета отдельных групп, выбранные
пользователем, лежат в `lua/eye-bleeding/overrides.lua` и не зависят от
вычисленных.

## Установка

lazy.nvim:

```lua
{
  "quiet-lab/eye-bleeding.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("eye-bleeding").setup(opts)
    vim.cmd.colorscheme("eye-bleeding")
  end,
}
```

`vim.pack`:

```lua
vim.pack.add({ "https://github.com/quiet-lab/eye-bleeding.nvim" })
require("eye-bleeding").setup({})
vim.cmd.colorscheme("eye-bleeding")
```

Без `setup()` схема загружается с параметрами по умолчанию:
`vim.cmd.colorscheme("eye-bleeding")`.

## Настройка

`setup()` вызывается до `colorscheme`. Значения по умолчанию:

```lua
require("eye-bleeding").setup({
  transparent = false, -- не задавать фон
  terminal_colors = true, -- цвета `:terminal`
  styles = {
    comments = { italic = true }, -- любое значение attr-list из `:help nvim_set_hl`
    keywords = { italic = true },
    functions = {},
    variables = {},
    sidebars = "dark", -- "dark", "transparent" или "normal"
    floats = "dark", -- "dark", "transparent" или "normal"
  },
  dim_inactive = false, -- затемнять неактивные окна
  lualine_bold = false, -- жирные заголовки секций в теме lualine
  cache = true, -- хранить вычисленные группы в `stdpath("cache")`
  plugins = {
    all = package.loaded.lazy == nil, -- включить все интеграции, если нет lazy.nvim
    auto = true, -- с lazy.nvim включать интеграции установленных плагинов
    -- telescope = true, -- включить или выключить интеграцию вручную
  },
  on_colors = function(colors) end, -- правка палитры
  on_highlights = function(highlights, colors) end, -- правка групп
})
```

Имена интеграций — файлы каталога `lua/eye-bleeding/groups/`.

Темы для lualine (`require("lualine").setup({ options = { theme = "eye-bleeding" } })`),
lightline (`let g:lightline = { 'colorscheme': 'eye_bleeding' }`) и barbecue
(`theme = "eye-bleeding"`) входят в плагин.

## Как устроено

1. Палитра: `lua/eye-bleeding/colors/palette.lua`. Роли те же, что у Tokyo Night
   (`bg`, `fg`, `blue`, `comment`, `terminal_black` и другие). Базовые цвета —
   цвета проекта, остальные выведены из них смешением с фоном
   (`util.blend`) или нейтральными серыми поверх чёрного.
2. Производные цвета (`diff`, `bg_visual`, `terminal`, `rainbow` и другие) —
   `lua/eye-bleeding/colors/init.lua`; `on_colors` правит результат.
3. Группы: `lua/eye-bleeding/groups/` — интерфейс (`base`), `kinds`,
   `semantic_tokens`, `treesitter` и интеграции с плагинами.
4. Решения пользователя: `lua/eye-bleeding/overrides.lua` — таблица
   `{ ["<группа>"] = { … } }` в формате `nvim_set_hl`. Накладывается на
   вычисленные группы последним, до `on_highlights`, и полностью заменяет
   определение группы (цвета, которых в записи нет, не берутся из вычисленной).
5. Кеш: `stdpath("cache")/eye-bleeding.json`. Ключ кеша включает палитру, список
   интеграций, параметры и содержимое `overrides.lua`, поэтому правка любого из
   них пересчитывает группы.

Темы для других программ лежат в `extras/` (генератор — `scripts/build`,
например `scripts/build kitty tmux`).

## Как менять цвета через highlight-editor.html

1. Откройте `highlight-editor.html` в браузере. Чтобы увидеть текущую схему,
   нажмите «Загрузить» и выберите `editor-state.json` (создаётся командой
   `nvim --headless -u NONE -l scripts/editor-state.lua`).
2. Задайте цвета и начертания групп.
3. «Выгрузить» → «Модуль плагина»: текст `overrides.lua`. Скопируйте его или
   скачайте и положите в `lua/eye-bleeding/overrides.lua`. Кеш пересчитается
   при следующей загрузке схемы.

Выгрузки «Выгрузить Lua» (самостоятельный `colors/*.lua`) и «Выгрузить JSON»
(состояние редактора) работают как прежде.

## Происхождение

Код основан на [tokyonight.nvim](https://github.com/folke/tokyonight.nvim)
(Folke Lemaitre, Apache-2.0). Список изменений — в файле `NOTICE`, текст
лицензии — в `LICENSE`.
