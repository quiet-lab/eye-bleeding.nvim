; extends

; `break` and `continue` are loop keywords like `for` and `while`: they take the look of
; `@keyword.repeat`. A label after them keeps its own capture.
(break_statement
  "break" @keyword.repeat
  (#set! priority 110))

(continue_statement
  "continue" @keyword.repeat
  (#set! priority 110))

; The definition `constructor` of a class is marked `@constructor` by nvim-treesitter, as is a
; `new Foo()` call (the look of a call). The definition keeps the look of a method definition.
(method_definition
  name: (property_identifier) @function.method
  (#eq? @function.method "constructor")
  (#set! priority 110))
