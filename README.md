# fx-event-guard

Tiny server-side rate limiter for FiveM net events. Experimental test resource, no framework required.

Limitador de frecuencia muy pequeño para eventos de red en FiveM. Recurso de pruebas, experimental, sin dependencias de framework.

## Why / Para qué

Any `RegisterNetEvent` handler can be triggered by a modified client as often as it wants. Spamming an event (money, items, inserts into the database) is one of the most common ways servers get abused. This resource gives you one cheap check you can put at the top of a handler.

Cualquier evento de red puede ser disparado por un cliente modificado tantas veces como quiera. Esta utilidad te da una comprobación barata para ponerla al principio de un handler.

## Install / Instalación

1. Put the folder in `resources/` (e.g. `resources/[tools]/fx-event-guard`).
2. Add `ensure fx-event-guard` to your `server.cfg`, before the resources that use it.

## Usage / Uso

```lua
RegisterNetEvent('myresource:buyItem', function(item)
    local src = source

    -- max 3 calls per 5 seconds per player for this event
    if not exports['fx-event-guard']:check(src, 'myresource:buyItem', 3, 5000) then
        return -- ignore (or log / kick, your call)
    end

    -- ...your normal logic
end)
```

`check(src, key, limit, windowMs)` returns `true` if the call is allowed and `false` if the player went over the limit.

## Notes / Notas

- Fixed-window counter, per player and per key. Counters are cleaned when the player leaves.
- This only limits frequency. It does **not** replace validating the arguments of every event on the server side.
- Experimental: the counting logic was checked with a small standalone test, but it has not been battle-tested on a live server yet. Feedback and issues are welcome.

## License

MIT
