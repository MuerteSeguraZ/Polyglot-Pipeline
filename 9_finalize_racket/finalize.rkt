#lang racket

(define input-path "../result_stage6.txt")
(define output-path "../final_stage9.txt")

(define (process)
  (if (file-exists? input-path)
      (let* ([content (string-trim (file->string input-path))]
             [output (string-append "[Stage 9 - Racket] " content)])
        (call-with-output-file output-path
          (lambda (out)
            (displayln output out))
          #:exists 'replace))
      (begin
        (displayln "Input file missing.")
        (exit 1))))

(process)
