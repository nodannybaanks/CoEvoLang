# CoEvoLang

Diez engines diminutos e independientes que comparten una frontera aburrida.

Cada engine vive en un solo archivo. No hay registro, sistema de plugins,
framework ni dependencia privada. El host envía un objeto JSON por stdin y
recibe otro objeto JSON por stdout.

## Protocolo

Petición:

```json
{"op":"echo","value":"hello"}
```

Las respuestas usan `ok`, `engine` y uno de estos campos: `value` o `error`:

```json
{"ok":true,"engine":"python","value":"hello"}
```

Las operaciones son `echo`, `reverse` y `error`. Las operaciones desconocidas
devuelven un error estructurado en vez de romper el host.

## Engines incluidos

| Lenguaje | Archivo | Forma |
|---|---|---|
| Python | `engines/python.py` | script |
| Ruby | `engines/ruby.rb` | script |
| JavaScript | `engines/javascript.js` | script Node |
| C | `engines/c.c` | código nativo |
| Go | `engines/go.go` | código nativo |
| Rust | `engines/rust.rs` | código nativo |
| Haskell | `engines/haskell.hs` | código nativo |
| Erlang | `engines/erlang.erl` | módulo |
| Prolog | `engines/prolog.pl` | script |
| Verilog | `engines/verilog.v` | módulo de simulación |

El protocolo es el producto. El host no necesita conocer el lenguaje invitado,
su runtime, su modelo de memoria ni su estilo de implementación.

## Verificación

```text
python tests/verify.py
```

Este proyecto es una implementación educativa e independiente. No importa ni
depende de ningún otro repositorio.
