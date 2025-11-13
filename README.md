RMarkdown for Zed
==================

Basic R Markdown (.Rmd) language support for Zed.

What this provides
- Associates `.Rmd` with Markdown so you get Markdown highlighting, folds and structure.
- Adds injections for R code in fenced blocks (```r and ```{r, ...}) and inline R like `r 1 + 1`.

What this does not provide
- A dedicated R language server inside chunks. You will still need the R language extension for Zed (or Zed's built-in R support) for chunk highlighting/completions to activate. Most setups use the `languageserver` R package: `R -q -e 'languageserver::run()'`.

Install locally
1) In Zed, open the Command Palette and run: Developer: Open Extensions Dir.
2) Create a folder named `rmarkdown` inside the extensions directory and copy this repo there, or symlink your working copy.
3) Restart Zed. Open an `.Rmd` file to verify highlighting.

Notes
- The injection queries are conservative. They target code fences with `r` and knitr-style `{r, ...}` headers, plus inline backticks starting with `r `.
- If you already have Markdown mapping `.Rmd` files in your personal settings, this extension may be redundant.

Troubleshooting
- No R highlighting inside chunks: ensure the R language is available in Zed. If an R extension is not installed, only Markdown will highlight.
- Fences not recognized: try using ```r or ```{r} header formats. If you hit an edge case, open an issue with a snippet.

