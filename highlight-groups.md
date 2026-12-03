# Группы подсветки: Rust, Python, Lua, TypeScript, JavaScript

Таблица ниже — группы Tree-sitter и LSP, которыми Neovim красит эти пять языков; последний столбец пустой под ваши цвета. Составлена по памяти: точное распределение по группам зависит от версии запросов nvim-treesitter, поэтому спорные места стоит сверять через `:Inspect` на своём коде.

## Основа

| Группа | Что красит | Цвет |
|---|---|---|
| `Normal` | обычный текст и фон | bg `#000000`, fg — |
| `@variable` | любые идентификаторы без более точной группы | |
| `@punctuation.delimiter` | `,` `;` `.` `:` `::` | |
| `@punctuation.bracket` | `()` `[]` `{}`, в Rust и TS ещё `<>` у обобщённых типов | |
| `@operator` | `+` `==` `=>` `->`, Rust `?` `&`, Lua `..` `#` | |

## Переменные и константы

| Группа | Rust | Python | Lua | TS / JS | Цвет |
|---|---|---|---|---|---|
| `@variable.builtin` | `self` | `self`, `cls` | `self` | `this`, `arguments` | |
| `@variable.parameter` | параметры `fn` и замыканий | параметры `def`, `lambda` | параметры `function` | параметры функций | |
| `@variable.member` | поля структур | атрибуты `obj.x` | поля `t.x` | свойства `obj.x` | |
| `@property` | — | — | ключи в `{ key = … }` | ключи объектов, поля интерфейсов | |
| `@constant` | `const`, `static`, `MAX_LEN` | `MAX_LEN` | `MAX_LEN` | `MAX_LEN` | |
| `@constant.builtin` | `Some`, `None`, `Ok`, `Err` | `None`, `NotImplemented`, `...` | `nil`, `_G`, `_VERSION` | `null`, `undefined` | |
| `@module` | `std::fs`, `crate`, `super` | имена в `import a.b` | — | пространства имён | |
| `@label` | времена жизни `'a`, метки циклов | — | `::label::`, `goto` | метки циклов | |

## Литералы

| Группа | Rust | Python | Lua | TS / JS | Цвет |
|---|---|---|---|---|---|
| `@string` | `"…"`, `r#"…"#` | `'…'`, `"…"`, f-строки | `"…"`, `[[…]]` | `'…'`, `"…"`, шаблонные строки | |
| `@string.escape` | `\n`, `\u{…}` | `\n`, `\x00` | `\n`, `\z` | `\n`, `\u00e9` | |
| `@string.regexp` | — | — | — | `/ab+c/g` | |
| `@string.documentation` | — | строки документации `"""…"""` | — | — | |
| `@character` | `'a'` | — | — | — | |
| `@number` | `42`, `0xff`, `1_000u32` | `42`, `0b101` | `42`, `0xff` | `42`, `10n` | |
| `@number.float` | `3.14f64` | `3.14`, `1e-9` | `3.14` | `3.14` | |
| `@boolean` | `true`, `false` | `True`, `False` | `true`, `false` | `true`, `false` | |

## Типы

| Группа | Rust | Python | Lua | TS / JS | Цвет |
|---|---|---|---|---|---|
| `@type` | `String`, `Vec<T>`, типажи | классы, имена в аннотациях | — | классы, интерфейсы, типы | |
| `@type.builtin` | `i32`, `str`, `bool`, `Self` | `int`, `str`, `list` | — | `string`, `number`, `any` | |
| `@type.definition` | имя в `type X = …` | имя в `type X = …` | — | имя в `type X = …` | |
| `@attribute` | `#[derive(…)]` | декораторы `@name` | `<const>`, `<close>` | декораторы `@name` | |
| `@attribute.builtin` | — | `@property`, `@staticmethod` | — | — | |

## Функции

| Группа | Rust | Python | Lua | TS / JS | Цвет |
|---|---|---|---|---|---|
| `@function` | имя в `fn name` | имя в `def name` | имя в `function name` | имя в объявлении | |
| `@function.call` | `name(…)` | `name(…)` | `name(…)` | `name(…)` | |
| `@function.builtin` | — | `print`, `len`, `isinstance` | `print`, `require`, `pairs` | `require`, `parseInt` | |
| `@function.macro` | свои макросы: `total!`, `#[derive]` | — | — | — | |
| `@function.macro.builtin` | `println!`, `vec!`, `macro_rules!` | — | — | — | |
| `@function.method` | методы в `impl` | методы класса | `function M:name` | методы класса | |
| `@function.method.call` | `x.name(…)` | `x.name(…)` | `x:name(…)` | `x.name(…)` | |
| `@constructor` | варианты перечислений, `Point { … }` | вызов класса, `__init__` | фигурные скобки таблицы `{ }` | `new Foo`, `constructor` | |

В Lua `@constructor` красит скобки каждой таблицы, поэтому яркий цвет этой группы заливает весь файл конфигурации; обычно для Lua её отдельно приглушают до цвета скобок.

## Ключевые слова

| Группа | Rust | Python | Lua | TS / JS | Цвет |
|---|---|---|---|---|---|
| `@keyword` | `let`, `impl`, `where`, `unsafe` | `with`, `pass`, `global`, `del` | `local`, `do`, `end` | `let`, `const`, `var`, `extends` | |
| `@keyword.function` | `fn` | `def`, `lambda` | `function` | `function` | |
| `@keyword.type` | `struct`, `enum`, `trait`, `type` | `class`, `type` | — | `class`, `interface`, `enum`, `type` | |
| `@keyword.modifier` | `pub`, `mut`, `ref`, `static` | — | — | `public`, `readonly`, `static`, `abstract` | |
| `@keyword.import` | `use`, `mod`, `extern crate` | `import`, `from` | — | `import`, `export`, `from` | |
| `@keyword.operator` | `as` | `and`, `or`, `not`, `in`, `is` | `and`, `or`, `not` | `typeof`, `instanceof`, `new`, `delete` | |
| `@keyword.conditional` | `if`, `else`, `match` | `if`, `elif`, `else`, `match` | `if`, `then`, `elseif`, `else` | `if`, `else`, `switch`, `case` | |
| `@keyword.conditional.ternary` | — | `x if c else y` | — | `? :` | |
| `@keyword.repeat` | `for`, `while`, `loop`, `break` | `for`, `while`, `break` | `for`, `while`, `repeat`, `until` | `for`, `while`, `do`, `of` | |
| `@keyword.return` | `return` | `return`, `yield` | `return` | `return`, `yield` | |
| `@keyword.exception` | — | `try`, `except`, `raise`, `finally` | — | `try`, `catch`, `throw`, `finally` | |
| `@keyword.coroutine` | `async`, `await` | `async`, `await` | — | `async`, `await` | |
| `@keyword.directive` | — | строка `#!` | строка `#!` | `"use strict"` | |

## Вставки в строках и комментарии

| Группа | Что красит | Цвет |
|---|---|---|
| `@punctuation.special` | скобки подстановки: `${…}` в шаблонных строках TS/JS, `{…}` в f-строках Python, `{}` в форматных строках Rust | |
| `@comment` | `//`, `#`, `--`, `/* … */` | |
| `@comment.documentation` | Rust `///` и `//!`, Lua `---`, TS/JS `/** … */` | |
| `@comment.todo` | `TODO` | |
| `@comment.note` | `NOTE`, `INFO` | |
| `@comment.warning` | `WARNING`, `HACK` | |
| `@comment.error` | `FIXME`, `BUG` | |

## JSX и TSX

| Группа | Что красит | Цвет |
|---|---|---|
| `@tag` | имена компонентов: `<Button>` | |
| `@tag.builtin` | теги HTML: `<div>` | |
| `@tag.attribute` | атрибуты: `className`, `onClick` | |
| `@tag.delimiter` | `<`, `>`, `/>` | |

## Семантические токены LSP

Они накладываются поверх Tree-sitter и по умолчанию ссылаются на группы выше. Красить отдельно стоит только то, чего Tree-sitter не различает.

| Группа | Что добавляет | Языки | Цвет |
|---|---|---|---|
| `@lsp.type.enumMember` | варианты перечислений | Rust, TS, Python | |
| `@lsp.type.typeParameter` | параметры обобщённых типов `T` | Rust, TS, Python | |
| `@lsp.type.interface` | типажи и интерфейсы отдельно от классов | Rust, TS | |
| `@lsp.type.namespace` | модули и пространства имён | все пять | |
| `@lsp.type.lifetime` | времена жизни | Rust | |
| `@lsp.type.selfKeyword` | `self` | Rust | |
| `@lsp.type.formatSpecifier` | `{:?}` в форматных строках | Rust | |
| `@lsp.type.unresolvedReference` | имя, которое сервер не нашёл | Rust | |
| `@lsp.mod.mutable` | изменяемые переменные (часто подчёркиванием) | Rust | |
| `@lsp.mod.unsafe` | небезопасные вызовы | Rust | |
| `@lsp.mod.readonly` | `const` и поля только для чтения | TS, JS, Python | |
| `@lsp.mod.defaultLibrary` | имена из стандартной библиотеки | все пять | |
| `@lsp.mod.deprecated` | устаревшее (обычно зачёркиванием) | все пять | |
| `@lsp.mod.global` | глобальные переменные | Lua | |

## Как заполнять

Групп около восьмидесяти, но разных цветов нужно гораздо меньше: обычно 8–12 на весь синтаксис. Удобнее сначала выбрать цвета для десятка ролей (комментарий, строка, число, тип, функция, ключевое слово, константа, параметр, поле, знаки), а остальные группы привязать к ним ссылками и отличать начертанием — курсивом, жирным, подчёркиванием.
