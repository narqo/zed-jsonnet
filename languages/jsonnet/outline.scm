; Each bind ends before the body of the local expression, keeping
; chained and comma-separated bindings at the same outline level.
; The grammar also puts array destructuring identifiers directly under bind.
((local_expr
  "local" @context
  (bind . (ident) @name) @item)
 (#match? @item "^[A-Za-z_]"))

; `local foo = ...` inside an object literal.
((member_local
  "local" @context
  (bind . (ident) @name) @item)
 (#match? @item "^[A-Za-z_]"))

(field (field_name) @name) @item
