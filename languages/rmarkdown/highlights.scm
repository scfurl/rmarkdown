; Syntax highlighting for RMarkdown files

; Headings
(atx_heading (inline) @markup.heading)
(setext_heading (paragraph) @markup.heading)

[
  (atx_h1_marker)
  (atx_h2_marker)
  (atx_h3_marker)
  (atx_h4_marker)
  (atx_h5_marker)
  (atx_h6_marker)
  (setext_h1_underline)
  (setext_h2_underline)
] @markup.heading.marker

; Code blocks - this is what creates the background highlight
(fenced_code_block) @embedded

; Code block delimiters
[
  (fenced_code_block_delimiter)
] @punctuation.delimiter

; Info string (language name like 'r' or '{r}')
(info_string) @attribute

; Links
[
  (link_destination)
] @link

[
  (link_label)
] @link

; Lists
[
  (list_marker_plus)
  (list_marker_minus)
  (list_marker_star)
  (list_marker_dot)
  (list_marker_parenthesis)
  (thematic_break)
] @punctuation.special

; Block quotes
[
  (block_continuation)
  (block_quote_marker)
] @punctuation.special

; Escape sequences
[
  (backslash_escape)
] @string.escape
