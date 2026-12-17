-- fx-event-guard: tiny per-player rate limiter for server events.
-- Fixed-window counter: at most `limit` calls per `windowMs` for each (player, key).

local buckets = {}

---@param src number player server id
---@param key string any label, usually the event name
---@param limit number max allowed calls inside the window
---@param windowMs number window length in milliseconds
---@param now? number current time in ms (defaults to GetGameTimer(); mainly for tests)
---@return boolean allowed
local function check(src, key, limit, windowMs, now)
    now = now or GetGameTimer()
    local id = ('%s:%s'):format(src, key)
    local bucket = buckets[id]

    if not bucket or now - bucket.start >= windowMs then
        buckets[id] = { start = now, count = 1 }
        return true
    end

    bucket.count = bucket.count + 1
    return bucket.count <= limit
end

exports('check', check)

-- Drop a player's buckets when they leave so the table does not grow forever.
AddEventHandler('playerDropped', function()
    local prefix = ('%s:'):format(source)
    for id in pairs(buckets) do
        if id:sub(1, #prefix) == prefix then
            buckets[id] = nil
        end
    end
end)
