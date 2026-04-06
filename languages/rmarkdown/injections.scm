; Injections for RMarkdown files

; Knitr-style R code chunks: ```{r}, ```{r, echo=FALSE}, etc.
; These have curly-brace headers that the generic pattern can't parse
((fenced_code_block
   (info_string) @_info
   (code_fence_content) @injection.content)
 (#match? @_info "^\\{[Rr]")
 (#set! injection.language "r"))

; Generic fenced code blocks (r, python, bash, etc.)
(fenced_code_block
  (info_string
    (language) @injection.language)
  (code_fence_content) @injection.content)

; Inline markdown formatting (bold, italic, links, etc.)
((inline) @injection.content
  (#set! injection.language "markdown-inline"))

; HTML blocks
((html_block) @injection.content
  (#set! injection.language "html"))

; YAML frontmatter (--- delimited)
((minus_metadata) @injection.content
  (#set! injection.language "yaml"))

; TOML frontmatter (+++ delimited)
((plus_metadata) @injection.content
  (#set! injection.language "toml"))
