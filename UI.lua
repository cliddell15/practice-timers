-- UI.lua: Boss/difficulty selector frame

PT.UI = {}

local UI = PT.UI

-- Boss list and difficulty options
local bossList = { "Averzian", "Vorasius", "Vanguard", "VaelgorAndEzzorak", "Salhadaar", "Chimaerus" }
local difficultyList = {
    { label = "Heroic",  id = 15 },
    { label = "Mythic",  id = 16 },
}

local mainFrame = nil

-- Format seconds as M:SS
local function FormatTime(seconds)
    local s = math.floor(seconds)
    return string.format("%d:%02d", math.floor(s / 60), s % 60)
end

local function CreateDropdown(parent, label, items, getValue, setValue, x, y)
    local lbl = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    lbl:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    lbl:SetText(label)

    local dropdown = CreateFrame("Frame", nil, parent, "UIDropDownMenuTemplate")
    dropdown:SetPoint("TOPLEFT", parent, "TOPLEFT", x - 10, y - 18)
    UIDropDownMenu_SetWidth(dropdown, 140)

    UIDropDownMenu_Initialize(dropdown, function(self, level)
        for _, item in ipairs(items) do
            local info = UIDropDownMenu_CreateInfo()
            info.text = item.label or item
            info.value = item.value or item
            info.func = function(btn)
                setValue(btn.value)
                UIDropDownMenu_SetSelectedValue(dropdown, btn.value)
            end
            UIDropDownMenu_AddButton(info)
        end
    end)

    UIDropDownMenu_SetSelectedValue(dropdown, getValue())
    UIDropDownMenu_SetText(dropdown, getValue())

    return dropdown
end

local function BuildUI()
    -- Main frame
    mainFrame = CreateFrame("Frame", "PT_MainFrame", UIParent, "BasicFrameTemplateWithInset")
    mainFrame:SetSize(220, 220)
    mainFrame:SetPoint("CENTER")
    mainFrame:SetMovable(true)
    mainFrame:EnableMouse(true)
    mainFrame:RegisterForDrag("LeftButton")
    mainFrame:SetScript("OnDragStart", mainFrame.StartMoving)
    mainFrame:SetScript("OnDragStop", mainFrame.StopMovingOrSizing)
    mainFrame:Hide()

    -- Title
    mainFrame.TitleText:SetText("Practice Timers")

    -- Boss dropdown
    local bossItems = {}
    for _, name in ipairs(bossList) do
        table.insert(bossItems, { label = name, value = name })
    end
    local bossDropdown = CreateDropdown(
        mainFrame, "Boss", bossItems,
        function() return PT.selectedBoss end,
        function(v) PT.selectedBoss = v end,
        12, -28
    )

    -- Difficulty buttons (Heroic / Mythic)
    local diffLabel = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    diffLabel:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 14, -88)
    diffLabel:SetText("Difficulty")

    local diffBtns = {}
    local function UpdateDiffButtons()
        for _, btn in ipairs(diffBtns) do
            if btn.diffId == PT.selectedDifficulty then
                btn:SetNormalFontObject("GameFontHighlight")
            else
                btn:SetNormalFontObject("GameFontNormal")
            end
        end
    end

    for i, d in ipairs(difficultyList) do
        local btn = CreateFrame("Button", nil, mainFrame, "GameMenuButtonTemplate")
        btn:SetSize(70, 22)
        btn:SetText(d.label)
        btn.diffId = d.id
        if i == 1 then
            btn:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 12, -106)
        else
            btn:SetPoint("LEFT", diffBtns[i - 1], "RIGHT", 4, 0)
        end
        btn:SetScript("OnClick", function(self)
            PT.selectedDifficulty = self.diffId
            UpdateDiffButtons()
        end)
        diffBtns[i] = btn
    end
    UpdateDiffButtons()

    -- Pull clock label
    local clockLabel = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    clockLabel:SetPoint("TOPLEFT", mainFrame, "TOPLEFT", 14, -150)
    clockLabel:SetText("0:00")

    -- Wire Scheduler tick → clock update
    PT.Scheduler.onTick = function(elapsed)
        clockLabel:SetText(FormatTime(elapsed))
    end

    -- Start button
    local startBtn = CreateFrame("Button", nil, mainFrame, "GameMenuButtonTemplate")
    startBtn:SetSize(60, 22)
    startBtn:SetPoint("BOTTOMLEFT", mainFrame, "BOTTOMLEFT", 10, 10)
    startBtn:SetText("Start")
    startBtn:SetScript("OnClick", function()
        PT.Scheduler.Start(PT.selectedBoss, PT.selectedDifficulty)
    end)

    -- Stop button
    local stopBtn = CreateFrame("Button", nil, mainFrame, "GameMenuButtonTemplate")
    stopBtn:SetSize(60, 22)
    stopBtn:SetPoint("LEFT", startBtn, "RIGHT", 6, 0)
    stopBtn:SetText("Stop")
    stopBtn:SetScript("OnClick", function()
        PT.Scheduler.Stop(PT.selectedBoss, PT.selectedDifficulty)
    end)

    -- Reset button
    local resetBtn = CreateFrame("Button", nil, mainFrame, "GameMenuButtonTemplate")
    resetBtn:SetSize(60, 22)
    resetBtn:SetPoint("LEFT", stopBtn, "RIGHT", 6, 0)
    resetBtn:SetText("Reset")
    resetBtn:SetScript("OnClick", function()
        PT.Scheduler.Reset(PT.selectedBoss, PT.selectedDifficulty)
        clockLabel:SetText("0:00")
    end)
end

function UI.Toggle()
    if not mainFrame then
        BuildUI()
    end
    if mainFrame:IsShown() then
        mainFrame:Hide()
    else
        mainFrame:Show()
    end
end
