; extends

; `break` is a loop keyword like `for` and `while`: it takes the look of `@keyword.repeat`.
; `goto` and labels keep their own captures.
((break_statement) @keyword.repeat
  (#set! priority 110))
