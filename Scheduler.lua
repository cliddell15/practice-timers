-- Scheduler.lua: Pull clock and C_Timer orchestration

PT.Scheduler = {}

local Scheduler = PT.Scheduler

Scheduler.isRunning = false
Scheduler.pullStart = 0
Scheduler.activeTimers = {}
Scheduler.ticker = nil
Scheduler.onTick = nil  -- set by UI.lua: function(elapsed) ... end

local MAX_BAR_DURATION = 30

function Scheduler.Start(bossKey, difficultyId)
    if Scheduler.isRunning then
        Scheduler.Stop(bossKey, difficultyId)
    end

    local data = PracticeTimers_Data and PracticeTimers_Data[bossKey]
    if not data then
        print("|cff00ccff[PT]|r No data for boss: " .. tostring(bossKey))
        return
    end
    local events = data[difficultyId]
    if not events or #events == 0 then
        print("|cff00ccff[PT]|r No events for difficulty: " .. tostring(difficultyId))
        return
    end

    -- Ensure BigWigs core and all plugins (Bars, Colors, etc.) are active.
    -- BigWigs uses lazy initialization; Enable() is idempotent and safe to call here.
    if BigWigs then BigWigs:Enable() end

    Scheduler.isRunning = true
    Scheduler.pullStart = GetTime()
    Scheduler.activeTimers = {}

    for i = 1, #events do
        local event = events[i]

        -- Start each bar 10-15s before it fires so multiple bars are visible simultaneously
        local queueTime = math.random(10, 15)
        local barStartTime = math.max(0, event.t - queueTime)
        local barDuration = event.t - barStartTime

        -- Capture loop variables for closures
        local capturedEvent = event
        local capturedDuration = barDuration

        -- Schedule bar emission at barStartTime
        local barTimer = C_Timer.NewTimer(barStartTime, function()
            if Scheduler.isRunning then
                PT.Output.EmitBar(PT.module, capturedEvent, capturedDuration)
            end
        end)
        table.insert(Scheduler.activeTimers, barTimer)

        -- Schedule message + sound at event.t
        local msgTimer = C_Timer.NewTimer(event.t, function()
            if Scheduler.isRunning then
                PT.Output.EmitMessage(PT.module, capturedEvent)
                PT.Output.EmitSound(PT.module, capturedEvent)
            end
        end)
        table.insert(Scheduler.activeTimers, msgTimer)
    end

    -- Pull clock ticker (updates UI label every 0.1s)
    Scheduler.ticker = C_Timer.NewTicker(0.1, function()
        if Scheduler.onTick then
            Scheduler.onTick(GetTime() - Scheduler.pullStart)
        end
    end)
end

function Scheduler.Stop(bossKey, difficultyId)
    Scheduler.isRunning = false

    for _, timer in ipairs(Scheduler.activeTimers) do
        timer:Cancel()
    end
    Scheduler.activeTimers = {}

    if Scheduler.ticker then
        Scheduler.ticker:Cancel()
        Scheduler.ticker = nil
    end

    if bossKey and difficultyId then
        PT.Output.StopAllBars(PT.module, bossKey, difficultyId)
    end

    if Scheduler.onTick then
        Scheduler.onTick(0)
    end
end

function Scheduler.Reset(bossKey, difficultyId)
    Scheduler.Stop(bossKey, difficultyId)
end
