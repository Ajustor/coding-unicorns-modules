; Rust in VS Code's Dark+ colours, as rust-analyzer paints them there:
; declaration keywords blue, control flow purple, types / modules teal,
; variables / fields / constants light blue, functions and macros yellow.
; For one node, the last pattern that matches it wins: general rules first.

; ── Names ────────────────────────────────────────────────────────────────────

(identifier) @variable
(metavariable) @variable
(field_identifier) @property
(shorthand_field_identifier) @property

; Uppercase names: enum variants, unit / tuple structs (`Some`, `Point(..)`);
; all-caps names: constants and statics.
((identifier) @constructor
 (#match? @constructor "^[A-Z]"))
((identifier) @constant
 (#match? @constant "^[A-Z][A-Z\\d_]+$"))

(type_identifier) @type
(primitive_type) @type
(enum_variant name: (identifier) @constructor)
(const_item name: (identifier) @constant)
(static_item name: (identifier) @constant)

; Paths: `std::collections::HashMap`, `io::Result`, `Vec::new`.
(scoped_identifier path: (identifier) @namespace)
(scoped_type_identifier path: (identifier) @namespace)
(scoped_identifier
  path: (scoped_identifier name: (identifier) @namespace))
(scoped_type_identifier
  path: (scoped_identifier name: (identifier) @namespace))
((scoped_identifier path: (identifier) @type)
 (#match? @type "^[A-Z]"))
((scoped_type_identifier path: (identifier) @type)
 (#match? @type "^[A-Z]"))
((scoped_identifier
   path: (scoped_identifier name: (identifier) @type))
 (#match? @type "^[A-Z]"))
((scoped_type_identifier
   path: (scoped_identifier name: (identifier) @type))
 (#match? @type "^[A-Z]"))
(mod_item name: (identifier) @namespace)
(extern_crate_declaration name: (identifier) @namespace)

; `use a::b::{c, d as e};`: lowercase names are taken for modules.
(use_declaration argument: (identifier) @namespace)
(use_declaration argument: (scoped_identifier name: (identifier) @namespace))
(scoped_use_list path: (identifier) @namespace)
(scoped_use_list path: (scoped_identifier name: (identifier) @namespace))
(use_list (identifier) @namespace)
(use_list (scoped_identifier name: (identifier) @namespace))
(use_as_clause path: (identifier) @namespace)
(use_as_clause path: (scoped_identifier name: (identifier) @namespace))
(use_as_clause alias: (identifier) @namespace)
((use_declaration argument: (identifier) @type)
 (#match? @type "^[A-Z]"))
((use_declaration argument: (scoped_identifier name: (identifier) @type))
 (#match? @type "^[A-Z]"))
((use_list (identifier) @type)
 (#match? @type "^[A-Z]"))
((use_list (scoped_identifier name: (identifier) @type))
 (#match? @type "^[A-Z]"))
((use_as_clause path: (scoped_identifier name: (identifier) @type))
 (#match? @type "^[A-Z]"))
((use_as_clause alias: (identifier) @type)
 (#match? @type "^[A-Z]"))

; ── Functions and macros ─────────────────────────────────────────────────────

(function_item name: (identifier) @function)
(function_signature_item name: (identifier) @function)
(call_expression function: (identifier) @function)
(call_expression function: (scoped_identifier name: (identifier) @function))
(call_expression function: (field_expression field: (field_identifier) @function))
(generic_function function: (identifier) @function)
(generic_function function: (scoped_identifier name: (identifier) @function))
(generic_function function: (field_expression field: (field_identifier) @function))
; `Some(x)`, `Point::new` stays a function, `Ok(())` a variant.
((call_expression function: (identifier) @constructor)
 (#match? @constructor "^[A-Z]"))
((call_expression function: (scoped_identifier name: (identifier) @constructor))
 (#match? @constructor "^[A-Z]"))

(macro_invocation macro: (identifier) @macro "!" @macro)
(macro_invocation macro: (scoped_identifier name: (identifier) @macro) "!" @macro)
(macro_definition name: (identifier) @macro)
(fragment_specifier) @type

(attribute (identifier) @attribute)
(attribute (scoped_identifier name: (identifier) @attribute))

; ── Keywords ─────────────────────────────────────────────────────────────────

[
  "as" "async" "const" "default" "dyn" "enum" "extern" "fn" "gen" "impl"
  "let" "macro_rules!" "mod" "move" "pub" "raw" "ref" "static" "struct"
  "trait" "type" "union" "unsafe" "use" "where"
  (crate) (super) (mutable_specifier)
] @keyword.storage

[
  "await" "break" "continue" "else" "for" "if" "in" "loop" "match"
  "return" "while" "yield"
] @keyword
(try_expression "?" @keyword)

(self) @variable.builtin
(boolean_literal) @variable.builtin
(lifetime) @variable.builtin
(lifetime (identifier) @variable.builtin)
(label) @variable.builtin
(label (identifier) @variable.builtin)

; ── Literals and comments ────────────────────────────────────────────────────

[(string_literal) (raw_string_literal) (char_literal)] @string
(escape_sequence) @string
[(integer_literal) (float_literal)] @number

[(line_comment) (block_comment)] @comment
