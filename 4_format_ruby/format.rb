avg = File.read("out_stage3.json").to_f

html = "<html><body><h1>Average Age: #{avg}</h1></body></html>"

File.write("out_stage4.html", html)
