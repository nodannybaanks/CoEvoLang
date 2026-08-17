# CoEvoLang Protocol v1

Messages are UTF-8 JSON values terminated by a newline.

## Request

```json
{"op":"echo","value":"any JSON value"}
```

`op` must be one of `echo`, `reverse`, or `error`.

## Success

```json
{"ok":true,"engine":"<language>","value":<JSON value>}
```

`echo` returns the value unchanged. `reverse` reverses a string and rejects
other values. `error` deliberately returns a guest error.

## Failure

```json
{"ok":false,"engine":"<language>","error":"<stable code>"}
```

The host may treat a malformed response or process failure as a transport
error. The guest must never print logs on stdout.
