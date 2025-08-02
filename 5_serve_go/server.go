package main

import (
    "io/ioutil"
    "net/http"
)

func main() {
    http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
        content, _ := ioutil.ReadFile("out_stage4.html")
        w.Write(content)
    })

    http.ListenAndServe(":8080", nil)
}
