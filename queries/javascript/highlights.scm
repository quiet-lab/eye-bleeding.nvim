; extends

; `break` and `continue` are loop keywords like `for` and `while`: they take the look of
; `@keyword.repeat`. A label after them keeps its own capture.
(break_statement
  "break" @keyword.repeat
  (#set! priority 110))

(continue_statement
  "continue" @keyword.repeat
  (#set! priority 110))
