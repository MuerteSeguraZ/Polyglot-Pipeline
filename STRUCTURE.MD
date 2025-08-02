polyglot-pipeline/
│
├── 0_input/                # Raw input
│   └── data.json
│
├── 1_validate_python/      # Python: Validates JSON
│   └── validate.py
│
├── 2_transform_java/       # Java: Transforms data
│   └── Transform.java
│
├── 3_analyze_haskell/      # Haskell: Does math/stats
│   └── Analyze.hs
│
├── 4_format_ruby/          # Ruby: Formats to HTML
│   └── format.rb
│
├── 5_serve_go/             # Go: Serves final HTML
│   └── server.go
│
├── run_pipeline.sh         # Orchestrator script (or .ps1 for Windows)
