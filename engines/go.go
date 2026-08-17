package main

import (
    "bufio"
    "encoding/json"
    "fmt"
    "os"
    "strings"
)

func main() {
    var request struct { Op string `json:"op"`; Value any `json:"value"` }
    var response map[string]any = map[string]any{"engine": "go"}
    err := json.NewDecoder(bufio.NewReader(os.Stdin)).Decode(&request)
    if err != nil { response["ok"] = false; response["error"] = err.Error() } else if request.Op == "echo" { response["ok"] = true; response["value"] = request.Value
    } else if request.Op == "reverse" { text, ok := request.Value.(string); if !ok { response["ok"] = false; response["error"] = "string_required" } else { response["ok"] = true; response["value"] = reverse(text) }
    } else if request.Op == "error" { response["ok"] = false; response["error"] = "requested_error"
    } else { response["ok"] = false; response["error"] = "unsupported_operation" }
    encoded, _ := json.Marshal(response); fmt.Println(string(encoded))
}

func reverse(value string) string { runes := []rune(value); for left, right := 0, len(runes)-1; left < right; left, right = left+1, right-1 { runes[left], runes[right] = runes[right], runes[left] }; return strings.TrimSpace(string(runes)) }
