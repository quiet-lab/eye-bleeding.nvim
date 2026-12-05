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
    keywords = {},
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
   интеграций, параметры, содержимое `overrides.lua` и время изменения файлов
   `groups/`, `colors/` и модулей верхнего уровня, поэтому правка любого из них пересчитывает группы.
   `:colorscheme eye-bleeding` перечитывает с диска изменённые файлы `groups/`, `colors/`
   и вспомогательные модули (`util.lua`, `hsluv.lua`) без перезапуска Neovim.
6. Дополнения запросов Tree-sitter: `queries/<язык>/highlights.scm` с
   `; extends` накладываются поверх запросов `nvim-treesitter`.
   - `queries/python/highlights.scm` выделяет специальные методы и атрибуты
     Python только по точным перечням `#any-of?` (источник и версия Python — в
     комментарии файла; регулярных выражений нет): метод в объявлении —
     `@function.builtin.dunder`, в вызове — `@function.builtin.dunder.call`,
     прочее использование и специальные атрибуты (`__name__`, `__dict__`,
     `__slots__`) — `@variable.builtin.dunder`. Единственный образец с
     регулярным выражением (`^__[a-zA-Z0-9_]+__$`) ничего не определяет, а
     помечает ошибкой всё остальное вида `__имя__` — группа
     `@variable.builtin.dunder.invalid` (красный, зачёркнутый): `__bar__ = 1`,
     `def __foo__`, `obj.__foo__()`. Его приоритет (104) выше
     `@constant.builtin` запроса `nvim-treesitter` (он считает встроенной
     константой любое `__x__`) и слоёв метода и вызова, но ниже слоёв
     настоящих имён (105 и 110), поэтому настоящее имя перекрывает ошибку.
     Встроенные `__import__`, `__debug__` и `__build_class__` исключены из
     ошибки по имени и сохраняют вид из `nvim-treesitter`.
     Имена с подчёркиванием только в начале и с одним подчёркиванием не
     затрагиваются.
   - `queries/rust/highlights.scm` накладывает на текст документирующих
     комментариев группу `@comment.documentation`, чтобы встроенный в них
     Markdown не перекрашивал комментарий (фон заголовков и кода остаётся).
     Тот же файл выделяет встроенные макросы `@function.macro.builtin`
     (имя, `!` и `macro_rules!`; жирные) только по точному перечню `#any-of?`
     стабильных макросов стандартной библиотеки (источник и версия Rust — в
     комментарии файла; регулярных выражений нет); путь принимается, если он
     начинается с `std`, `core` или `alloc`. `panic!`, `assert*!`,
     `debug_assert*!` и `dbg!` остаются у групп `@keyword.exception` и
     `@keyword.debug`. Макросы, определённые программистом, и макросы
     сторонних крейтов — `@function.macro` (не жирные).
     Семантические токены rust-analyzer не перекрашивают макросы:
     `@lsp.type.macro` и `@lsp.typemod.macro.*` пустые, виден вид Tree-sitter.
     Так же пусты `@lsp.type.keyword` и `@lsp.typemod.keyword.injected`:
     у `@keyword` (и `@keyword.modifier`) свой цвет `#8d8d8d`, семантические
     токены не должны перекрашивать им все ключевые слова.
7. Начертания: жирными отображаются только конструкции, встроенные в язык
   (ключевые слова, группы `*.builtin`, настоящие специальные имена Python,
   знаки препинания, логические литералы, встроенные макросы Rust) и имена
   констант `@constant` (`#b98a5b`, жирные, без курсива, `nocombine`); всё
   остальное, что определяет программист, — не жирное. Исключение —
   операторы-слова `@keyword.operator` (`in`, `and`, `not`, `or`, `is`, `del`, `as`,
   `typeof` и т. п.): цвет циклов и условий `#a361ff`, без жирного и без курсива
   (`nocombine`, чтобы не наследовать начертание `@keyword`). Группа `@variable` в
   `overrides.lua` пустая: обычные переменные цвета `Normal`.
8. Группа `@none` (подстановки f-строк, `${}`, текст между тегами) обрывает
   наследование: подстановка выглядит как обычный код, а не как строка.
9. Захваты языков внутри комментариев (`comment`, `luadoc`, `jsdoc`) имеют вид
   `@comment`; цветными остаются метки `@comment.todo`, `@comment.note`,
   `@comment.warning`, `@comment.error`.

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
