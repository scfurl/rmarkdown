; Inject R within YAML scalars when value is backticked `r ...`

((flow_scalar_double_quoted) @injection.content
 (#match? @injection.content "^\"`[Rr]\\s+.+`\"$")
 (#set! injection.language "r"))

((flow_scalar_single_quoted) @injection.content
 (#match? @injection.content "^'`[Rr]\\s+.+`'")
 (#set! injection.language "r"))

((flow_scalar_plain) @injection.content
 (#match? @injection.content "^`[Rr]\\s+.+`$")
 (#set! injection.language "r"))

((block_scalar) @injection.content
 (#match? @injection.content "`[Rr]\\s+.+`")
 (#set! injection.language "r"))

; Alternate node names used by other YAML grammars
((double_quote_scalar) @injection.content
 (#match? @injection.content "^\"`[Rr]\\s+.+`\"$")
 (#set! injection.language "r"))

((single_quote_scalar) @injection.content
 (#match? @injection.content "^'`[Rr]\\s+.+`'")
 (#set! injection.language "r"))

((plain_scalar) @injection.content
 (#match? @injection.content "^`[Rr]\\s+.+`$")
 (#set! injection.language "r"))

