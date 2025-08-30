; Leaf nodes - preserve formatting
[
  (comment)
  (string_literal)
  (raw_string_literal)
  (char_literal)
  (system_lib_string)
  (number_literal)
  (true)
  (false)
  ; (nullptr)
] @leaf

; Multi-line indent for block comments
(comment) @multi_line_indent_all

; Allow blank line before major declarations
[
  (function_definition)
  (class_specifier)
  (struct_specifier)
  (interface_specifier)
  (extension_specifier)
  (enum_specifier)
  (namespace_definition)
  (template_declaration)
  (import_statement)
  (import_declaration)
  (module_declaration)
  (type_definition)
  (using_declaration)
  (alias_declaration)
  (comment)
  (preproc_include)
  (preproc_def)
  (preproc_if)
  (preproc_ifdef)
] @allow_blank_line_before

; Comments formatting
(comment) @append_hardline

; Ensure spacing between identifiers and types
(
  [
    (identifier)
    (primitive_type)
    (type_identifier)
    (sized_type_specifier)
    (storage_class_specifier)
  ] @append_space
  .
  [
    (identifier)
    (primitive_type)
    (type_identifier)
    (sized_type_specifier)
    (storage_class_specifier)
  ]
)

; Function definitions need space between return type and name
(function_definition
  type: (_) @append_space
  .
  declarator: (_)
)

; Parameter declarations need spaces
(parameter_declaration
  type: (_) @append_space
  .
  declarator: (_)
)

; Field declarations need spaces
(field_declaration
  type: (_) @append_space
  .
  declarator: (_)
)

; Declaration needs spaces
(declaration
  type: (_) @append_space
  .
  declarator: (_)
)

; Template types - no space before angle brackets
; (template_type
;   name: (_)
;   .
;   "<" @prepend_antispace
; )

; Statements and declarations that need line breaks after
(
  [
    (function_definition)
    (declaration)
    (expression_statement)
    (return_statement)
    (import_statement)
    (import_declaration)
    (using_declaration)
    (alias_declaration)
    (type_definition)
    (class_specifier)
    (struct_specifier)
    (interface_specifier)
    (extension_specifier)
    (enum_specifier)
    (namespace_definition)
    (template_declaration)
    (module_declaration)
    (if_statement)
    (while_statement)
    (for_statement)
    (for_range_loop)
    (do_statement)
    (switch_statement)
    (try_statement)
    (throw_statement)
    (break_statement)
    (continue_statement)
    (discard_statement)
  ] @append_hardline
  .
  (comment)* @do_nothing
)

; Keywords that need spaces after them
[
  "as"
  "is"
  "const"
  "let"
  "var"
  "This"
  "if"
  "else"
  "for"
  "while"
  "do"
  "return"
  "break"
  "continue"
  "switch"
  "case"
  "default"
  "struct"
  "class"
  "interface"
  "extension"
  "enum"
  "union"
  "namespace"
  "using"
  "typedef"
  "template"
  "typename"
  "public"
  "private"
  "protected"
  "static"
  "extern"
  "inline"
  "virtual"
  "override"
  "final"
  "explicit"
  "friend"
  "operator"
  "new"
  "delete"
  "throw"
  "try"
  "catch"
  "where"
  "import"
  "__exported"
  "dyn"
  "some"
  "property"
  "get"
  "set"
  "__init"
  "__subscript"
  "associatedtype"
  "in"
  "out"
  "inout"
  ; "void"
  ; "int"
  ; "uint"
  ; "float"
  ; "double"
  ; "bool"
  ; "char"
  ; "short"
  ; "long"
  ; "signed"
  ; "unsigned"
] @append_space

; Binary operators need spaces
[
  "="
  "=="
  "!="
  "<"
  ">"
  "<="
  ">="
  "+"
  "-"
  "*"
  "/"
  "%"
  "&&"
  "||"
  "&"
  "|"
  "^"
  "<<"
  ">>"
  "+="
  "-="
  "*="
  "/="
  "%="
  "&="
  "|="
  "^="
  "<<="
  ">>="
] @prepend_space @append_space

; Colons need special handling
":" @prepend_space @append_space

; Dots and arrows
"." @prepend_antispace @append_antispace
"->" @prepend_space @append_space
"::" @prepend_antispace @append_antispace

; Semicolons and commas
";" @prepend_antispace
"," @prepend_antispace @append_space

; Brackets and parentheses - no extra spaces
"(" @append_antispace
")" @prepend_antispace

"[" @append_antispace
"]" @prepend_antispace

"{" @append_antispace
"}" @prepend_antispace

"<" @append_antispace
">" @prepend_antispace

; Compound statements and blocks
(compound_statement
  "{" @append_hardline @append_indent_start
  "}" @prepend_hardline @prepend_indent_end
)

(field_declaration_list
  "{" @append_hardline @append_indent_start
  "}" @prepend_hardline @prepend_indent_end
)

(declaration_list
  "{" @append_hardline @append_indent_start
  "}" @prepend_hardline @prepend_indent_end
)

(enumerator_list
  "{" @append_hardline @append_indent_start
  "}" @prepend_hardline @prepend_indent_end
)

(initializer_list
  "{" @append_spaced_softline @append_indent_start
  "}" @prepend_spaced_softline @prepend_indent_end
)

; Function calls - no space before parentheses
; (call_expression
;   function: (_)
;   .
;   "(" @prepend_antispace
; )

; Array subscripts - no space before brackets
; (subscript_expression
;   argument: (_)
;   .
;   "[" @prepend_antispace
; )

; Field access - no spaces around dots
(field_expression
  argument: (_)
  .
  "." @prepend_antispace
  .
  field: (_)
)

; HLSL-specific attributes
(hlsl_attribute
  "[" @append_antispace
  "]" @prepend_antispace @append_hardline
)

; Ensure attributes on separate line before functions
; (attribute_specifier) @append_hardline
; .
; (function_definition)

; Function parameters
(parameter_list
  "(" @append_antispace
  ")" @prepend_antispace
)

(parameter_list
  "," @append_space
)

; Argument lists
(argument_list
  "(" @append_antispace
  ")" @prepend_antispace
)

(argument_list
  "," @append_space
)

; Template parameter lists
(template_parameter_list
  "<" @prepend_antispace @append_antispace
  ">" @prepend_antispace
)

(template_argument_list
  "<" @prepend_antispace @append_antispace
  ">" @prepend_antispace
)

; Preprocessor directives
(preproc_include
  "#include" @append_space
) @append_hardline

(preproc_def
  "#define" @append_space
) @append_hardline

(preproc_if
  "#if" @append_space
) @append_hardline

(preproc_ifdef
  "#ifdef" @append_space
) @append_hardline
;
; (preproc_ifndef
;   "#ifndef" @append_space
; ) @append_hardline

(preproc_else
  "#else"
) @append_hardline

(preproc_elif
  "#elif" @append_space
) @append_hardline

; (preproc_endif
;   "#endif"
; ) @append_hardline

