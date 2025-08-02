Write-Host "Cleaning output files..."
Remove-Item -Path "out_stage1.json", "out_stage2.json", "out_stage3.json", "out_stage4.html", "out_stage5.txt", "out_stage6.json", "result_stage6.txt" -ErrorAction SilentlyContinue

Write-Host "Step 1: Python Validation"
py 1_validate_python\validate.py
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "Step 2: Java Transformation"
Push-Location 2_transform_java
$classpath = "lib/*"
javac -cp $classpath Transform.java
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }

java -cp ".;lib/*" Transform
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
Pop-Location

Write-Host "Step 3: Haskell Analysis"
runhaskell 3_analyze_haskell\Analyze.hs
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "Step 4: Ruby Formatter"
ruby 4_format_ruby\format.rb
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "Step 5: Go Server (running in background)"
Start-Process -NoNewWindow -FilePath "go" -ArgumentList "run 5_serve_go\server.go"

Write-Host "Step 6: Elixir Processing"
elixir 6_process_elixir/process.exs
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host "Step 7: PHP Analysis"
Push-Location 7_analyze_php
php Analyze.php
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
Pop-Location

Write-Host "Step 8: C++ Processing"
Push-Location 8_process_c++
g++ step8_process_json.cpp -o step8_process_json.exe
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }

.\step8_process_json.exe
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
Pop-Location

Write-Host "Step 9: Racket Finalization"
Push-Location 9_finalize_racket
racket finalize.rkt
$code = $LASTEXITCODE
Pop-Location
if ($code -ne 0) { exit 1 }



