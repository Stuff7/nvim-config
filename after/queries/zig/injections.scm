; extends

(
  [
    (multiline_string) @injection.content
    (string) @injection.content
  ]
  (#match? @injection.content "\\c(select\\s+.\\{0,80\\}\\s+from\\s|insert\\s+into\\s|update\\s+\\w+\\s+set\\s|delete\\s+from\\s|create\\s+table\\s|alter\\s+table\\s|drop\\s+table\\s)")
  (#set! injection.language "sql")
  (#set! injection.combined)
)
