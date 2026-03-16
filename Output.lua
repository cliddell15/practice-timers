-- Output.lua: BigWigs message emission layer

PT.Output = {}

local Output = PT.Output

-- Emit a BigWigs bar counting down to the next event.
-- duration: seconds until the event fires (gap to next event, capped externally)
function Output.EmitBar(module, event, duration)
    local meta = PracticeTimers_SpellMeta and PracticeTimers_SpellMeta[event.id]
    local icon = event.id
    -- key = nil: tells Colors plugin to use its own defaults (avoids DB lookup for unknown module)
    module:SendMessage("BigWigs_StartBar", module, nil, event.name, duration, icon)
end

-- Emit a BigWigs message (chat-frame announcement) when an event fires.
function Output.EmitMessage(module, event)
    local meta = PracticeTimers_SpellMeta and PracticeTimers_SpellMeta[event.id]
    local color = (meta and meta.color) or "yellow"
    local icon = event.id
    module:SendMessage("BigWigs_Message", module, false, event.name, color, icon, false)
end

-- Emit a BigWigs sound when an event fires.
function Output.EmitSound(module, event)
    local meta = PracticeTimers_SpellMeta and PracticeTimers_SpellMeta[event.id]
    local sound = (meta and meta.sound) or "alert"
    module:SendMessage("BigWigs_Sound", module, false, sound)
end

-- Stop all visible bars for the given boss/difficulty by clearing every unique bar name.
function Output.StopAllBars(module, bossKey, difficultyId)
    local data = PracticeTimers_Data and PracticeTimers_Data[bossKey]
    if not data then return end
    local events = data[difficultyId]
    if not events then return end
    local seen = {}
    for _, event in ipairs(events) do
        if not seen[event.name] then
            seen[event.name] = true
            module:SendMessage("BigWigs_StopBar", module, event.name)
        end
    end
end
