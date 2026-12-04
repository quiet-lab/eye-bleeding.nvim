; extends

; `XXX` is a warning keyword (the same kind as `HACK` and `WARNING`), as in the todo-comments plugin;
; the nvim-treesitter query of the `comment` parser puts it among the notes. The exact name is
; listed; the layer is above the one of the nvim-treesitter query (priority 100).
((tag
  (name) @comment.warning @nospell
  ("(" @punctuation.bracket
    (user) @constant
    ")" @punctuation.bracket)?
  ":" @punctuation.delimiter)
  (#any-of? @comment.warning "XXX")
  (#set! priority 110))

("text" @comment.warning @nospell
  (#any-of? @comment.warning "XXX")
  (#set! priority 110))

; `FIX` is an error keyword (the same kind as `FIXME` and `BUG`), as in the todo-comments plugin.
((tag
  (name) @comment.error @nospell
  ("(" @punctuation.bracket
    (user) @constant
    ")" @punctuation.bracket)?
  ":" @punctuation.delimiter)
  (#any-of? @comment.error "FIX")
  (#set! priority 110))

("text" @comment.error @nospell
  (#any-of? @comment.error "FIX")
  (#set! priority 110))
