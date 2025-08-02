<?php
$input = '../out_stage4.html';
$output = '../out_stage6.json';

if (!file_exists($input)) {
    fwrite(STDERR, "Input file $input not found.\n");
    exit(1);
}

$text = file_get_contents($input);

// Strip HTML tags
$stripped = strtolower(strip_tags($text));

// Split words by non-word chars, filter empties
$words = preg_split('/\W+/', $stripped, -1, PREG_SPLIT_NO_EMPTY);

$freq = [];

foreach ($words as $word) {
    if (!isset($freq[$word])) {
        $freq[$word] = 0;
    }
    $freq[$word]++;
}

// Encode freq map as pretty JSON
$json = json_encode($freq, JSON_PRETTY_PRINT);

file_put_contents($output, $json);

echo "Word frequency written to $output\n";
