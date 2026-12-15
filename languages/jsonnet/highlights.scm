(ident) @variable

[
  (line_comment)
  (block_comment)
] @comment

; Literals
"null" @constant.builtin
["true" "false"] @boolean
(number) @number

[
  (string)
  (verbatim_string)
  (string_block)
] @string

[
  "self"
  "super"
  (dollar)
] @variable.special

((ident_ref (ident) @variable.special)
 (#eq? @variable.special "std"))

; Keywords
[
  "local"
  "assert"
  "function"
  "error"
  "tailstrict"
  "if"
  "then"
  "else"
  "for"
  "import"
  "importstr"
  "importbin"
] @keyword

; Operators
[
  "+" "-" "*" "/" "%"
  "<<" ">>"
  "<" "<=" ">" ">=" "in"
  "==" "!="
  "&" "^" "|"
  "&&" "||" "??"
  "!" "~" "="
] @operator

; Punctuation
["[" "]" "{" "}" "(" ")"] @punctuation.bracket
["." "," ";" ":"] @punctuation.delimiter
["::" ":::" "..." "?"] @punctuation.special
(field "+" @punctuation.special)
(suffix_object_apply (object "{" @punctuation.special))

; Fields, parameters and function definitions
(field_name
  [
    (ident)
    (string)
    (verbatim_string)
    (string_block)
  ] @property)

(suffix_index (ident) @property)
(param (ident) @variable.parameter)
(destruct_field (ident) @variable.parameter)
(destruct_rest (ident) @variable.parameter)

(bind . (ident) @function (params))
(field
  (field_name
    [
      (ident)
      (string)
      (verbatim_string)
      (string_block)
    ] @function)
  (params))

; Calls are sibling suffixes of identifiers and field accesses.
([
   (ident_ref (ident) @function)
   (suffix_index (ident) @function)
 ]
 .
 [(line_comment) (block_comment)]*
 .
 (suffix_apply))

(arg . (ident) @variable.parameter "=")

(ERROR) @error
