# Polyglot Pipeline

A multi-stage data processing pipeline demonstrating various programming languages working together. Each stage reads input from the previous stage, processes the data, and outputs it for the next stage, culminating in a final report displayed as a styled HTML page.

---

## Overview

This project consists of 9 stages, each implemented in a different programming language:

| Stage | Language | Description                                                  |
|-------|----------|--------------------------------------------------------------|
| 1     | Python   | Reads `data.json`, validates entries, writes to `out_stage1.json`. |
| 2     | Java     | Increments `age` by 1, outputs to `out_stage2.json`.         |
| 3     | Haskell  | Calculates average age from `out_stage2.json`, saves to `out_stage3.json`. |
| 4     | Ruby     | Creates an HTML file `out_stage4.html` displaying average age. |
| 5     | Go       | Serves the `out_stage4.html` on a local web server (`localhost:8080`). |
| 6     | Elixir   | Counts lowercase/uppercase 'a' in `out_stage4.html`, writes counts to `out_stage5.txt`. |
| 7     | PHP      | Strips HTML tags, computes word frequencies, saves to `out_stage6.json`. |
| 8     | C++      | Sums all word frequencies from `out_stage6.json`, outputs result to `result_stage6.txt`. |
| 9     | Racket   | Wraps the final output with a tag, saves to `final_stage9.txt`. |

---

## Project Structure

```

polyglot-pipeline/
├── data.json                 # Initial input data
├── out\_stage1.json           # Output after Stage 1 (Python)
├── out\_stage2.json           # Output after Stage 2 (Java)
├── out\_stage3.json           # Output after Stage 3 (Haskell)
├── out\_stage4.html           # Output after Stage 4 (Ruby)
├── out\_stage5.txt            # Output after Stage 6 (Elixir)
├── out\_stage6.json           # Output after Stage 7 (PHP)
├── result\_stage6.txt         # Output after Stage 8 (C++)
├── final\_stage9.txt          # Output after Stage 9 (Racket)
├── final\_report.html         # Combined final HTML report with stage descriptions and icons
├── icons/                    # Folder containing language icons used in the report
└── ...                       # Source code files for each stage (by language)

````

---

## How to Run

Each stage is implemented in a different language. To run the full pipeline, execute each stage sequentially, making sure the output of one stage is passed as input to the next.

### General steps:

1. Ensure you have the required runtime or compiler installed for each language:
   - Python
   - Java
   - Haskell
   - Ruby
   - Go
   - Elixir
   - PHP
   - C++
   - Racket

2. Run the .ps1 file to test, like so:

```bash
run_pipeline.ps1
````

3. After Stage 5 (Go), you can view the served HTML at [http://localhost:8080](http://localhost:8080).

4. The pipeline outputs intermediate files as described in the Project Structure section.

5. After completing Stage 9, open `final_report.html` in your browser to see the summary report.

---

## Viewing the Final Report

Open `final_report.html` in your web browser to see a visually styled report summarizing each stage, complete with language icons and a subtle animated background.

---

## Contributing

Contributions, improvements, and bug fixes are welcome! Feel free to submit issues or pull requests.

---

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Thanks to the diverse language communities that make polyglot projects fun and educational!

---

*Created by MuerteSeguraZ*

```


