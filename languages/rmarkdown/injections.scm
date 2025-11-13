; Injections for Markdown grammar when editing RMarkdown files

; Fenced code blocks with plain r/R as info string
((fenced_code_block
   (info_string) @injection.language
   (code_fence_content) @injection.content)
 (#match? @injection.language "^[Rr]$")
 (#set! injection.language "r"))

; Fenced code blocks with knitr-style curly-brace headers: {r}, {r, ...}
((fenced_code_block
   (info_string) @info
   (code_fence_content) @injection.content)
 (#match? @info "^\{[Rr]([^}]*)\}$")
 (#set! injection.language "r"))

; Inline R: backtick code starting with "r "
((inline_code) @span
 (#match? @span "^`[Rr]\\s+.+`$")
 (#set! injection.language "r")
 (#set! injection.include-children true))

; YAML front matter: treat as YAML to allow further injections
((yaml_front_matter
   (content) @injection.content)
 (#set! injection.language "yaml"))

((front_matter) @injection.content
 (#set! injection.language "yaml"))

