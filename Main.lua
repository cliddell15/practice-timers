-- Main.lua: Entry point, plugin registration, slash commands

PT = PT or {}

PT.selectedBoss = "Averzian"
PT.selectedDifficulty = 15 -- Heroic default

-- BigWigs uses lazy loading: the BigWigs global doesn't exist until something
-- triggers loadAndEnableCore (opening settings, entering an instance, etc.).
-- BigWigsLoader is always available and sends BigWigs_CoreEnabled when the core loads.

local bigwigsModuleReady = false

local function SetupBigWigsModule()
    if bigwigsModuleReady then return end
    if not BigWigs then return end
    bigwigsModuleReady = true

    local m = BigWigs:NewPlugin("PracticeTimers")
    if m then
        PT.module = m
        pcall(BigWigs.RegisterPlugin, BigWigs, PT.module)
        -- Ensure db exists (RegisterPlugin only sets it when defaultDB is declared)
        if not PT.module.db then
            PT.module.db = { profile = setmetatable({}, { __index = function() return 0xFF end }) }
        end
    end
    print("|cff00ccff[PracticeTimers]|r BigWigs ready — bars enabled.")
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, addonName)
    if event == "ADDON_LOADED" then
        if addonName ~= "practice-timers" then return end

        SLASH_PRACTICETIMERS1 = "/pt"
        SLASH_PRACTICETIMERS2 = "/practicetimers"
        SlashCmdList["PRACTICETIMERS"] = function(msg)
            local cmd = strtrim(msg):lower()
            if cmd == "start" then
                PT.Scheduler.Start(PT.selectedBoss, PT.selectedDifficulty)
            elseif cmd == "stop" then
                PT.Scheduler.Stop(PT.selectedBoss, PT.selectedDifficulty)
            elseif cmd == "reset" then
                PT.Scheduler.Reset(PT.selectedBoss, PT.selectedDifficulty)
            else
                PT.UI.Toggle()
            end
        end

    elseif event == "PLAYER_LOGIN" then
        self:UnregisterEvent("PLAYER_LOGIN")

        -- Fallback module: prints to chat when BigWigs is unavailable
        PT.module = {
            SendMessage = function(_, msgType, _, key, text, ...)
                if msgType == "BigWigs_StartBar" then
                    local duration = select(1, ...)
                    print(string.format("|cff00ccff[PT]|r Bar: %s (%.1fs)", text, duration or 0))
                elseif msgType == "BigWigs_Message" then
                    print(string.format("|cff00ccff[PT]|r Message: %s", text))
                end
            end,
        }

        if BigWigsLoader then
            -- Register for BigWigs_CoreEnabled so we upgrade from fallback to real bars
            -- as soon as the core activates (whenever the user first triggers BigWigs).
            BigWigsLoader.RegisterMessage(PT, "BigWigs_CoreEnabled", SetupBigWigsModule)
        end

        -- Also try immediately in case BigWigs core is already enabled at login
        SetupBigWigsModule()

        print("|cff00ccff[PracticeTimers]|r Ready. Type /pt to open.")
    end
end)
