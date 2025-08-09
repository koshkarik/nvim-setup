; extends
; inherits: ecma,jsx
((comment) @comment .
 ([ (string(string_fragment) @injection.content)
    (template_string(string_fragment) @injection.content)
   ] @injection.content
   )
  (#match? @comment "^//+[ \t]*sql[ \t]*|^/[*]+[ \t]*sql[ \t]*[*]+/$")
  (#set! injection.language "sql")
 )
