# CoEvoLang

Ten tiny, independent language engines sharing one boring boundary.

Each engine is one file. There is no registry, plugin system, framework, or
private dependency. A host sends one JSON object on stdin and receives one JSON
object on stdout.

## Protocol

Request:

```json
{"op":"echo","value":"hello"}
```

Responses use `ok`, `engine`, and either `value` or `error`:

```json
{"ok":true,"engine":"python","value":"hello"}
```

Supported operations are `echo`, `reverse`, and `error`. Unknown operations
return a structured error instead of crashing the host.

## Engines

| Language | File | Shape |
|---|---|---|
| Python | `engines/python.py` | script |
| Ruby | `engines/ruby.rb` | script |
| JavaScript | `engines/javascript.js` | Node script |
| C | `engines/c.c` | native source |
| Go | `engines/go.go` | native source |
| Rust | `engines/rust.rs` | native source |
| Haskell | `engines/haskell.hs` | native source |
| Erlang | `engines/erlang.erl` | module |
| Prolog | `engines/prolog.pl` | script |
| Verilog | `engines/verilog.v` | simulation module |

The protocol is the product. The host does not need to know the guest
language, runtime, memory model, or implementation style.

## Verification

```text
python tests/verify.py
```

This project is an independent educational implementation. It does not import
or depend on another repository.
