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
