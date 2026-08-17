# Protocolo CoEvoLang v1

Los mensajes son valores JSON UTF-8 terminados por un salto de línea.

## Petición

```json
{"op":"echo","value":"any JSON value"}
```

`op` debe ser `echo`, `reverse` o `error`.

## Éxito

```json
{"ok":true,"engine":"<language>","value":<JSON value>}
```

`echo` devuelve el valor sin cambios. `reverse` invierte una cadena y rechaza
otros valores. `error` devuelve deliberadamente un error del engine.

## Fallo

```json
{"ok":false,"engine":"<language>","error":"<stable code>"}
```

El host puede tratar una respuesta mal formada o un fallo del proceso como un
error de transporte. El engine nunca debe imprimir logs en stdout.
