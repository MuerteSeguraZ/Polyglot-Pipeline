input_file = "out_stage4.html"
output_file = "out_stage5.txt"

content = File.read!(input_file)

count_a = content |> String.graphemes() |> Enum.count(&(&1 == "a"))
count_A = content |> String.graphemes() |> Enum.count(&(&1 == "A"))

File.write!(output_file, "Number of letter 'a' in HTML: #{count_a}\n")
File.write!(output_file, "Number of capital letter 'A' in HTML: #{count_A}\n", [:append])