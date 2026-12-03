; extends

; The text of a documentation comment is comment text. The Markdown injected into it is highlighted
; by the same groups as in Markdown files, so it cannot be recolored by the scheme; this layer sits
; above the injected captures and the `@comment.documentation` group (nocombine) hides them.
(line_comment
  (doc_comment) @comment.documentation
  (#set! priority 130))

(block_comment
  (doc_comment) @comment.documentation
  (#set! priority 130))

; Built-in macros of Rust: the stable macros of the standard library (Rust 1.98.1 documentation,
; `std` section Macros, checked against `core` and `alloc`: the same names plus `format` and `vec`
; of `alloc`). Only exact names from the list are built in; there are no patterns. Not included:
; unstable macros (`concat_bytes`, `const_format_args`, `hash_map`, `log_syntax`, `trace_macros`),
; the deprecated `try`, and the macros that nvim-treesitter already highlights as `@keyword.exception`
; and `@keyword.debug` (`panic`, `assert*`, `debug_assert*`, `dbg`): they keep their own look.
; A built-in macro and its `!` are `@function.macro.builtin` (bold); `macro_rules!` is a part of
; the language and is built in too; other macros (their own and of other crates) stay
; `@function.macro`. A path is accepted only when it starts with `std`, `core` or `alloc`.
; Layers are above the `@function.macro` of nvim-treesitter (priority 100).
(macro_invocation
  macro: (identifier) @_name @function.macro.builtin
  "!" @function.macro.builtin
  (#any-of? @_name
    "cfg" "cfg_select" "column" "compile_error" "concat" "env" "eprint" "eprintln" "file" "format"
    "format_args" "include" "include_bytes" "include_str" "is_x86_feature_detected" "line"
    "matches" "module_path" "option_env" "print" "println" "stringify" "thread_local" "todo"
    "unimplemented" "unreachable" "vec" "write" "writeln")
  (#set! priority 101))

(macro_invocation
  macro: (scoped_identifier
    path: (identifier) @_path
    name: (identifier) @_name @function.macro.builtin)
  "!" @function.macro.builtin
  (#any-of? @_path "std" "core" "alloc")
  (#any-of? @_name
    "cfg" "cfg_select" "column" "compile_error" "concat" "env" "eprint" "eprintln" "file" "format"
    "format_args" "include" "include_bytes" "include_str" "is_x86_feature_detected" "line"
    "matches" "module_path" "option_env" "print" "println" "stringify" "thread_local" "todo"
    "unimplemented" "unreachable" "vec" "write" "writeln")
  (#set! priority 101))

(macro_definition
  "macro_rules!" @function.macro.builtin
  (#set! priority 101))
