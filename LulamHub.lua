--==================================================
-- 👑 LULAM HUB V1 | DARK STEP TEACHER & RESUME FARM
-- FARM | COMBAT | HAKI | SHOP | SETTINGS
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local SelectedWeapon = nil

local CONFIG_FILE = "LulamHub_V1_Config.json"

--==================================================
-- 1. SETTINGS
--==================================================

local Settings = {
    AutoSelectMarine = true,

    AutoFarm = false,
    AutoAttack = false,
    StopAfterKill = false,
    AutoSkill = false,
    BringMob = true,

    AutoSea2 = false,
    AutoBuyHaki = false,
    AutoBuyMelee = false,

    AutoBuso = false,
    AutoKen = false,

    AutoStats = false,
    StatTarget = "Melee",
    StatAmount = 1,

    AutoSaveConfig = true,

    AttackRange = 28,
    HoverHeight = 8,
    AntiAFK = true,
    TweenSpeed = 135,
    Sea2ReqLevel = 700
}

--==================================================
-- 2. DỮ LIỆU QUEST SEA 1, SEA 2 UNLOCK, HAKI & VÕ
--==================================================

local Sea1Quests = {
    { Min = 1,   Max = 9,   Mob = "Bandit",              QuestName = "BanditQuest1",   QuestLv = 1, CFrameQuest = CFrame.new(1059, 15, 1550),    CFrameMob = CFrame.new(1145, 17, 1634) },
    { Min = 10,  Max = 14,  Mob = "Monkey",              QuestName = "JungleQuest",    QuestLv = 1, CFrameQuest = CFrame.new(-1598, 35, 153),    CFrameMob = CFrame.new(-1448, 67, 11) },
    { Min = 15,  Max = 29,  Mob = "Gorilla",             QuestName = "JungleQuest",    QuestLv = 2, CFrameQuest = CFrame.new(-1598, 35, 153),    CFrameMob = CFrame.new(-1129, 40, -525) },
    { Min = 30,  Max = 39,  Mob = "Pirate",              QuestName = "BuggyQuest1",    QuestLv = 1, CFrameQuest = CFrame.new(-1141, 4, 3831),     CFrameMob = CFrame.new(-1103, 13, 3896) },
    { Min = 40,  Max = 59,  Mob = "Brute",               QuestName = "BuggyQuest1",    QuestLv = 2, CFrameQuest = CFrame.new(-1141, 4, 3831),     CFrameMob = CFrame.new(-1140, 14, 4322) },
    { Min = 60,  Max = 74,  Mob = "Desert Bandit",       QuestName = "DesertQuest",    QuestLv = 1, CFrameQuest = CFrame.new(894, 5, 4392),       CFrameMob = CFrame.new(924, 6, 4481) },
    { Min = 75,  Max = 89,  Mob = "Desert Officer",      QuestName = "DesertQuest",    QuestLv = 2, CFrameQuest = CFrame.new(894, 5, 4392),       CFrameMob = CFrame.new(1608, 8, 4371) },
    { Min = 90,  Max = 99,  Mob = "Snow Bandit",         QuestName = "SnowQuest",      QuestLv = 1, CFrameQuest = CFrame.new(1389, 88, -1298),    CFrameMob = CFrame.new(1354, 87, -1393) },
    { Min = 100, Max = 119, Mob = "Snowman",             QuestName = "SnowQuest",      QuestLv = 2, CFrameQuest = CFrame.new(1389, 88, -1298),    CFrameMob = CFrame.new(1201, 144, -1550) },
    { Min = 120, Max = 149, Mob = "Chief Petty Officer", QuestName = "MarineQuest2",   QuestLv = 1, CFrameQuest = CFrame.new(-5039, 27, 4324),    CFrameMob = CFrame.new(-4881, 22, 4273) },
    { Min = 150, Max = 174, Mob = "Sky Bandit",          QuestName = "SkyQuest",       QuestLv = 1, CFrameQuest = CFrame.new(-4839, 717, -2619),  CFrameMob = CFrame.new(-4953, 295, -2899) },
    { Min = 175, Max = 189, Mob = "Dark Master",         QuestName = "SkyQuest",       QuestLv = 2, CFrameQuest = CFrame.new(-4839, 717, -2619),  CFrameMob = CFrame.new(-5259, 391, -2229) },
    { Min = 190, Max = 209, Mob = "Prisoner",            QuestName = "PrisonerQuest",  QuestLv = 1, CFrameQuest = CFrame.new(5308, 1, 475),       CFrameMob = CFrame.new(5098, 0, 474) },
    { Min = 210, Max = 249, Mob = "Dangerous Prisoner",  QuestName = "PrisonerQuest",  QuestLv = 2, CFrameQuest = CFrame.new(5308, 1, 475),       CFrameMob = CFrame.new(5654, 15, 866) },
    { Min = 250, Max = 274, Mob = "Toga Warrior",        QuestName = "ColosseumQuest", QuestLv = 1, CFrameQuest = CFrame.new(-1580, 6, -2986),    CFrameMob = CFrame.new(-1820, 51, -2740) },
    { Min = 275, Max = 299, Mob = "Gladiator",           QuestName = "ColosseumQuest", QuestLv = 2, CFrameQuest = CFrame.new(-1580, 6, -2986),    CFrameMob = CFrame.new(-1292, 56, -3339) },
    { Min = 300, Max = 324, Mob = "Military Soldier",    QuestName = "MagmaQuest",     QuestLv = 1, CFrameQuest = CFrame.new(-5313, 10, 8515),    CFrameMob = CFrame.new(-5411, 11, 8454) },
    { Min = 325, Max = 374, Mob = "Military Spy",        QuestName = "MagmaQuest",     QuestLv = 2, CFrameQuest = CFrame.new(-5313, 10, 8515),    CFrameMob = CFrame.new(-5802, 86, 8828) },
    { Min = 375, Max = 399, Mob = "Fishman Warrior",     QuestName = "FishmanQuest",   QuestLv = 1, CFrameQuest = CFrame.new(61122, 18, 1569),    CFrameMob = CFrame.new(60878, 18, 1543) },
    { Min = 400, Max = 449, Mob = "Fishman Commando",    QuestName = "FishmanQuest",   QuestLv = 2, CFrameQuest = CFrame.new(61122, 18, 1569),    CFrameMob = CFrame.new(61922, 18, 1493) },
    { Min = 450, Max = 474, Mob = "God's Guard",         QuestName = "SkyExp1Quest",   QuestLv = 1, CFrameQuest = CFrame.new(-4721, 843, -1949),  CFrameMob = CFrame.new(-4710, 845, -1927) },
    { Min = 475, Max = 524, Mob = "Shanda",              QuestName = "SkyExp1Quest",   QuestLv = 2, CFrameQuest = CFrame.new(-7859, 5544, -381),  CFrameMob = CFrame.new(-7678, 5566, -497) },
    { Min = 525, Max = 549, Mob = "Royal Squad",         QuestName = "SkyExp2Quest",   QuestLv = 1, CFrameQuest = CFrame.new(-7906, 5634, -1411), CFrameMob = CFrame.new(-7624, 5658, -1467) },
    { Min = 550, Max = 624, Mob = "Royal Soldier",       QuestName = "SkyExp2Quest",   QuestLv = 2, CFrameQuest = CFrame.new(-7906, 5634, -1411), CFrameMob = CFrame.new(-7836, 5645, -1790) },
    { Min = 625, Max = 649, Mob = "Galley Pirate",       QuestName = "FountainQuest",  QuestLv = 1, CFrameQuest = CFrame.new(5259, 37, 4050),     CFrameMob = CFrame.new(5551, 78, 3930) },
    { Min = 650, Max = 700, Mob = "Galley Captain",      QuestName = "FountainQuest",  QuestLv = 2, CFrameQuest = CFrame.new(5259, 37, 4050),     CFrameMob = CFrame.new(5441, 42, 4950) }
}

local Sea2UnlockCoords = {
    MilitaryDetective  = CFrame.new(4854, 5, 738),
    FrozenWoodWall     = CFrame.new(1347, 37, -1325),
    MiddleTown         = CFrame.new(-690, 15, 1582),
    ExperiencedCaptain = CFrame.new(-912, 150, 1465),
    DarkStepTeacher    = CFrame.new(60, 17, 1578)
}

local Sea1Spots = {
    { Name = "1. Đảo Tù (Thanh tra Quân sự)", CFrame = Sea2UnlockCoords.MilitaryDetective },
    { Name = "2. Đảo Tuyết (Bức tường gỗ)", CFrame = Sea2UnlockCoords.FrozenWoodWall },
    { Name = "3. Thị Trấn Trung Tâm", CFrame = Sea2UnlockCoords.MiddleTown },
    { Name = "4. Thuyền Trưởng Có Kinh Nghiệm", CFrame = Sea2UnlockCoords.ExperiencedCaptain },
    { Name = "5. Dark Step Teacher", CFrame = Sea2UnlockCoords.DarkStepTeacher }
}

local HakiShopList = {
    { Name = "Geppo (Nhảy Không)", Arg1 = "BuyHaki", Arg2 = "Geppo" },
    { Name = "Buso (Haki Vũ Trang)", Arg1 = "BuyHaki", Arg2 = "Buso" },
    { Name = "Soru (Lướt Nhanh)", Arg1 = "BuyHaki", Arg2 = "Soru" },
    { Name = "Ken (Haki Quan Sát)", Arg1 = "KenTalk", Arg2 = "Buy" }
}

local MeleeShopList = {
    { Name = "Dark Step",     Arg1 = "BuyBlackLeg",    ToolName = "Dark Step" },
    { Name = "Electric",      Arg1 = "BuyElectro",     ToolName = "Electric" },
    { Name = "Water Kung Fu", Arg1 = "BuyWaterKungFu", ToolName = "Water Kung Fu" },
    { Name = "Dragon Breath", Arg1 = "BuyDragonClaw",  ToolName = "Dragon Breath" },
    { Name = "Superhuman",    Arg1 = "BuySuperhuman",  ToolName = "Superhuman" }
}

--==================================================
-- 3. HÀM HỖ TRỢ
--==================================================

local SmartFarm = {
    CurrentQuest = nil,
    CurrentAction = "Idle",
    LastNote = "Lưu ý: Dùng script luôn có rủi ro bị khóa tài khoản",
    Sea2Stage = 1,
    LockedTargetMob = nil,
    BuyingDarkStepOnce = false,
    PausedFarmForDarkStep = false
}

local activeTween = nil
local currentGoalPos = nil
local StatusLabel = nil
local AutoStatsToggleBtn = nil
local ToggleUpdaters = {}

local function canUseFileIO()
    return (typeof(writefile) == "function") and (typeof(readfile) == "function") and (typeof(isfile) == "function")
end

local function saveConfig()
    if not Settings.AutoSaveConfig then return end
    if not canUseFileIO() then
        SmartFarm.LastNote = "Executor không hỗ trợ lưu file (chỉ lưu trong phiên)"
        return
    end
    pcall(function()
        local payload = {
            Settings = Settings,
            SelectedWeapon = SelectedWeapon
        }
        writefile(CONFIG_FILE, HttpService:JSONEncode(payload))
        SmartFarm.LastNote = "Đã lưu Config tự động"
    end)
end

local function loadConfig()
    if not canUseFileIO() then return end
    pcall(function()
        if isfile(CONFIG_FILE) then
            local raw = readfile(CONFIG_FILE)
            local decoded = HttpService:JSONDecode(raw)
            if type(decoded) == "table" then
                if type(decoded.Settings) == "table" then
                    for k, v in pairs(decoded.Settings) do
                        if Settings[k] ~= nil and type(v) == type(Settings[k]) then
                            Settings[k] = v
                        end
                    end
                end
                if type(decoded.SelectedWeapon) == "string" then
                    SelectedWeapon = decoded.SelectedWeapon
                end
                SmartFarm.LastNote = "Đã tải Config đã lưu"
            end
        end
    end)
end

loadConfig()

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_")
end

local function clickGuiButton(btn)
    local clicked = false
    pcall(function()
        for _, conn in ipairs(getconnections and getconnections(btn.MouseButton1Click) or {}) do
            conn:Fire()
            clicked = true
        end
        for _, conn in ipairs(getconnections and getconnections(btn.Activated) or {}) do
            conn:Fire()
            clicked = true
        end
    end)
    if not clicked then
        pcall(function()
            local pos = btn.AbsolutePosition + (btn.AbsoluteSize / 2)
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, game, 1)
            task.wait(0.02)
            VirtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, game, 1)
        end)
    end
end

local function clickSea2ConfirmButtons()
    pcall(function()
        for _, gui in ipairs(playerGui:GetChildren()) do
            if gui:IsA("ScreenGui") and gui.Name ~= "LulamHub" then
                for _, desc in ipairs(gui:GetDescendants()) do
                    if (desc:IsA("TextButton") or desc:IsA("ImageButton")) and desc.Visible then
                        local n = string.lower(desc.Name)
                        local t = desc:IsA("TextButton") and string.lower(desc.Text) or ""
                        if string.find(t, "travel", 1, true)
                            or string.find(t, "confirm", 1, true)
                            or string.find(t, "yes", 1, true)
                            or string.find(t, "dressrosa", 1, true)
                            or string.find(t, "sea 2", 1, true)
                            or string.find(t, "second sea", 1, true)
                            or string.find(n, "travel", 1, true)
                            or string.find(n, "confirm", 1, true)
                            or string.find(n, "yes", 1, true) then
                            clickGuiButton(desc)
                        end
                    end
                end
            end
        end
    end)
end

local function trySelectMarineOnJoin()
    if not Settings.AutoSelectMarine then return end

    pcall(function()
        local commF = getCommF()
        if commF then
            commF:InvokeServer("SetTeam", "Marines")
        end

        for _, gui in ipairs(playerGui:GetChildren()) do
            if gui:IsA("ScreenGui") then
                for _, desc in ipairs(gui:GetDescendants()) do
                    if desc:IsA("TextButton") or desc:IsA("ImageButton") then
                        local n = string.lower(desc.Name)
                        local t = desc:IsA("TextButton") and string.lower(desc.Text) or ""
                        if string.find(n, "marine", 1, true) or string.find(t, "marine", 1, true) or string.find(t, "hải quân", 1, true) then
                            clickGuiButton(desc)
                        end
                    end
                end
            end
        end
    end)

    SmartFarm.LastNote = "Đã thử chọn Hải quân (Marines) khi vào game"
end

local function setCharacterNoClip(char, enabled)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not enabled
        end
    end
end

local function removeHoverForce(root)
    if not root then return end
    local oldForce = root:FindFirstChild("LulamHoverForce")
    if oldForce then
        oldForce:Destroy()
    end
end

local function ensureHoverForce(root)
    if not root then return end
    local bv = root:FindFirstChild("LulamHoverForce")
    if not bv then
        bv = Instance.new("BodyVelocity")
        bv.Name = "LulamHoverForce"
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Vector3.zero
        bv.Parent = root
    else
        bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bv.Velocity = Vector3.zero
    end
end

local function stopTween()
    if activeTween then
        activeTween:Cancel()
        activeTween = nil
    end
    currentGoalPos = nil
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    removeHoverForce(root)
    setCharacterNoClip(char, false)
end

local function getAliveCharacter()
    local char = player.Character
    if not char then return nil, nil, nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then
        return nil, nil, nil
    end
    return char, hum, root
end

local function getRealLevel()
    local lv = 1
    pcall(function()
        local data = player:FindFirstChild("Data")
        local levelObj = data and data:FindFirstChild("Level")
        if levelObj then
            lv = tonumber(levelObj.Value) or 1
        end
    end)
    return lv
end

local function getStatPointsAvailable()
    local pts = 0
    pcall(function()
        local data = player:FindFirstChild("Data")
        local statsObj = data and (data:FindFirstChild("StatsPoints") or data:FindFirstChild("Points"))
        if statsObj then
            pts = tonumber(statsObj.Value) or 0
        end
    end)
    return pts
end

local function hasToolInInventoryOrCharacter(toolName)
    if not toolName then return false end
    local char = player.Character
    local backpack = player:FindFirstChildOfClass("Backpack")
    if char and char:FindFirstChild(toolName) then return true end
    if backpack and backpack:FindFirstChild(toolName) then return true end
    return false
end

local function findAndEquipKeyTool()
    local char, hum, _ = getAliveCharacter()
    local backpack = player:FindFirstChildOfClass("Backpack")
    if not char or not hum or not backpack then return nil end

    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and string.find(string.lower(tool.Name), "key", 1, true) then
            return tool
        end
    end

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and string.find(string.lower(tool.Name), "key", 1, true) then
            pcall(function() hum:EquipTool(tool) end)
            return tool
        end
    end

    return nil
end

local function getQuestForLevel(lv)
    for _, q in ipairs(Sea1Quests) do
        if lv >= q.Min and lv <= q.Max then
            return q
        end
    end
    if lv > 700 then
        return Sea1Quests[#Sea1Quests]
    end
    return Sea1Quests[1]
end

local function isQuestActive(mobName)
    local active = false
    pcall(function()
        local mainGui = playerGui:FindFirstChild("Main")
        local questFrame = mainGui and mainGui:FindFirstChild("Quest")
        if questFrame and questFrame.Visible then
            local titleLabel = questFrame:FindFirstChild("Container")
                and questFrame.Container:FindFirstChild("QuestTitle")
                and questFrame.Container.QuestTitle:FindFirstChild("Title")
            if titleLabel and string.find(titleLabel.Text, mobName) then
                active = true
            end
        end
    end)
    return active
end

local function isMobAlive(mob)
    if not mob or not mob.Parent then return false end
    local mHum = mob:FindFirstChildOfClass("Humanoid")
    local mRoot = mob:FindFirstChild("HumanoidRootPart")
    return (mHum ~= nil and mRoot ~= nil and mHum.Health > 0)
end

local function findIceAdmiralBoss()
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, mob in ipairs(enemies:GetChildren()) do
            if string.find(mob.Name, "Ice Admiral", 1, true) and isMobAlive(mob) then
                return mob
            end
        end
    end
    return nil
end

local function flyTo(targetCFrame, allowSnapClose)
    local char, hum, root = getAliveCharacter()
    if not char or not hum or not root then return end

    ensureHoverForce(root)

    local dist = (root.Position - targetCFrame.Position).Magnitude
    if dist <= 10 then
        if activeTween then
            activeTween:Cancel()
            activeTween = nil
        end
        currentGoalPos = nil
        setCharacterNoClip(char, false)
        if allowSnapClose then
            root.CFrame = targetCFrame
        end
        return
    end

    setCharacterNoClip(char, true)

    local goalChanged = (not currentGoalPos) or ((currentGoalPos - targetCFrame.Position).Magnitude > 18)
    if (not activeTween) or (activeTween.PlaybackState ~= Enum.PlaybackState.Playing) or goalChanged then
        if activeTween then
            activeTween:Cancel()
            activeTween = nil
        end
        currentGoalPos = targetCFrame.Position
        local speed = math.max(Settings.TweenSpeed or 135, 40)
        local duration = math.clamp(dist / speed, 0.25, 45)
        local info = TweenInfo.new(duration, Enum.EasingStyle.Linear)
        activeTween = TweenService:Create(root, info, { CFrame = targetCFrame })
        activeTween:Play()
    end
end

local function autoEquipWeapon()
    local char, hum, _ = getAliveCharacter()
    local backpack = player:FindFirstChildOfClass("Backpack")
    if not char or not hum or not backpack then return nil end

    if SelectedWeapon then
        local equipped = char:FindFirstChild(SelectedWeapon)
        if equipped and equipped:IsA("Tool") then
            return equipped
        end
        local inBag = backpack:FindFirstChild(SelectedWeapon)
        if inBag and inBag:IsA("Tool") then
            pcall(function() hum:EquipTool(inBag) end)
            return inBag
        end
    end

    local current = char:FindFirstChildOfClass("Tool")
    if current and current:IsA("Tool") then
        return current
    end

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") then
            pcall(function() hum:EquipTool(tool) end)
            return tool
        end
    end

    return nil
end

local function findNearestTargetInRange()
    local _, _, root = getAliveCharacter()
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end

    local lv = getRealLevel()
    local inSea2BossFight = Settings.AutoSea2 and lv >= Settings.Sea2ReqLevel and SmartFarm.Sea2Stage == 2
    local questMobName = nil
    if not inSea2BossFight then
        questMobName = (Settings.AutoFarm and SmartFarm.CurrentQuest) and SmartFarm.CurrentQuest.Mob or nil
    end

    local bestMob = nil
    local bestDist = Settings.AttackRange

    for _, mob in ipairs(enemies:GetChildren()) do
        if isMobAlive(mob) then
            local validTarget = false
            if inSea2BossFight then
                validTarget = string.find(mob.Name, "Ice Admiral", 1, true) ~= nil
            else
                validTarget = (not questMobName) or (mob.Name == questMobName)
            end

            if validTarget then
                local mRoot = mob:FindFirstChild("HumanoidRootPart")
                local dist = (mRoot.Position - root.Position).Magnitude
                if dist <= bestDist then
                    bestDist = dist
                    bestMob = mob
                end
            end
        end
    end

    return bestMob
end

local function performAttackCycle(targetMob)
    local _, _, root = getAliveCharacter()
    if not root or not isMobAlive(targetMob) then return end
    local mRoot = targetMob:FindFirstChild("HumanoidRootPart")
    if not mRoot then return end

    local tool = autoEquipWeapon()
    if not tool then return end

    pcall(function()
        tool:Activate()
        local cam = workspace.CurrentCamera
        local cx = cam and (cam.ViewportSize.X / 2) or 400
        local cy = cam and (cam.ViewportSize.Y / 2) or 300
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
        task.wait(0.01)
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
    end)
end

local function tapSkillKey(keyCode)
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.025)
        VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
    end)
end

local function refreshAutoStatsLabel()
    if AutoStatsToggleBtn then
        AutoStatsToggleBtn.Text = "Auto Stats (" .. Settings.StatTarget .. ")" .. (Settings.AutoStats and " : ON" or " : OFF")
        AutoStatsToggleBtn.BackgroundColor3 = Settings.AutoStats and Color3.fromRGB(22,128,212) or Color3.fromRGB(36,41,56)
    end
end

local function updateStatusDisplay()
    if not StatusLabel then return end
    local lv = getRealLevel()
    local targetText = (SmartFarm.CurrentQuest and SmartFarm.CurrentQuest.Mob) or "Auto"
    local wepText = SelectedWeapon or "Auto"
    StatusLabel.Text = string.format(
        "Lv.%d | %s (%s) | Bay: %d | Vũ khí: %s\n%s",
        lv,
        SmartFarm.CurrentAction,
        targetText,
        Settings.TweenSpeed,
        wepText,
        SmartFarm.LastNote
    )
end

local function syncAllToggles()
    for _, fn in ipairs(ToggleUpdaters) do
        fn()
    end
end

local function stopAfterTargetKilled(reasonText)
    Settings.AutoAttack = false
    SmartFarm.LockedTargetMob = nil
    SmartFarm.CurrentAction = "Idle (Waiting)"
    SmartFarm.LastNote = reasonText or "Đã đánh xong mục tiêu -> Dừng & chờ lệnh khác"
    stopTween()
    syncAllToggles()
    saveConfig()
    updateStatusDisplay()
end

local function talkMilitaryDetectiveStep1()
    local commF = getCommF()
    if not commF then return end
    pcall(function()
        commF:InvokeServer("DressrosaQuestNpc", "Check")
        task.wait(0.2)
        commF:InvokeServer("DressrosaQuestNpc", "1")
    end)
    findAndEquipKeyTool()
end

local function talkCaptainAndClickTravelSea2()
    local _, _, root = getAliveCharacter()
    if root then
        stopTween()
        ensureHoverForce(root)
        root.CFrame = Sea2UnlockCoords.ExperiencedCaptain
    end
    local commF = getCommF()
    if commF then
        pcall(function()
            commF:InvokeServer("DressrosaQuestNpc", "Check")
            task.wait(0.25)
            commF:InvokeServer("TravelDressrosa")
        end)
    end
    task.wait(0.25)
    clickSea2ConfirmButtons()
end

local function resumeFarmIfPausedForDarkStep()
    if SmartFarm.PausedFarmForDarkStep then
        SmartFarm.PausedFarmForDarkStep = false
        Settings.AutoFarm = true
        syncAllToggles()
        autoEquipWeapon()
    end
end

local function executeDarkStepTeacherOnce()
    if SmartFarm.BuyingDarkStepOnce then return end
    SmartFarm.BuyingDarkStepOnce = true

    if Settings.AutoFarm then
        SmartFarm.PausedFarmForDarkStep = true
        Settings.AutoFarm = false
        syncAllToggles()
    end

    SmartFarm.CurrentAction = "Dark Step Teacher"
    SmartFarm.LastNote = "Tạm dừng cày level -> Bay tới Dark Step Teacher mua Dark Step (1 lần)"
    updateStatusDisplay()

    task.spawn(function()
        local deadline = tick() + 25
        while tick() < deadline do
            local _, _, root = getAliveCharacter()
            if not root then break end
            local dist = (root.Position - Sea2UnlockCoords.DarkStepTeacher.Position).Magnitude
            if dist <= 11 then
                stopTween()
                ensureHoverForce(root)
                break
            end
            flyTo(Sea2UnlockCoords.DarkStepTeacher, true)
            task.wait(0.15)
        end

        local commF = getCommF()
        local ok = false
        if commF then
            ok = pcall(function()
                commF:InvokeServer("BuyBlackLeg")
            end)
        end

        local owned = hasToolInInventoryOrCharacter("Dark Step")
        if owned then
            SelectedWeapon = "Dark Step"
            autoEquipWeapon()
            saveConfig()
            SmartFarm.LastNote = "Đã mua Dark Step xong -> Nối lại cày level đang làm dở"
        elseif ok then
            SmartFarm.LastNote = "Đã gửi mua Dark Step (xong/không đủ tiền) -> Nối lại cày level"
        else
            SmartFarm.LastNote = "Chưa mua được Dark Step (lỗi/không đủ tiền) -> Nối lại cày level"
        end

        SmartFarm.BuyingDarkStepOnce = false
        resumeFarmIfPausedForDarkStep()
        updateStatusDisplay()
    end)
end

local function tryBuyHakiItem(haki)
    local commF = getCommF()
    if not commF then
        SmartFarm.LastNote = "Haki: Không tìm thấy CommF_"
        updateStatusDisplay()
        return
    end
    local ok = pcall(function()
        if haki.Arg2 then
            commF:InvokeServer(haki.Arg1, haki.Arg2)
        else
            commF:InvokeServer(haki.Arg1)
        end
    end)
    SmartFarm.LastNote = ok
        and ("Đã gửi lệnh mua Haki: " .. haki.Name .. " (tùy tiền/điều kiện)")
        or ("Lỗi gọi mua Haki: " .. haki.Name)
    updateStatusDisplay()
end

local function tryBuyAllHaki()
    for _, item in ipairs(HakiShopList) do
        tryBuyHakiItem(item)
        task.wait(0.15)
    end
end

local function tryBuyMeleeItem(melee)
    if melee.Name == "Dark Step" then
        executeDarkStepTeacherOnce()
        return
    end
    local commF = getCommF()
    if not commF then
        SmartFarm.LastNote = "Mua Võ: Không tìm thấy CommF_"
        updateStatusDisplay()
        return
    end
    local ok = pcall(function()
        commF:InvokeServer(melee.Arg1)
    end)
    local owned = hasToolInInventoryOrCharacter(melee.ToolName)
    SmartFarm.LastNote = ok
        and ("Đã gửi mua Võ " .. melee.Name .. (owned and " [Có trong túi/tay]" or " [Chưa thấy trong túi/tay]"))
        or ("Lỗi gọi mua Võ: " .. melee.Name)
    updateStatusDisplay()
end

local function tryBuyAllMelee()
    for _, melee in ipairs(MeleeShopList) do
        tryBuyMeleeItem(melee)
        task.wait(0.15)
    end
end

local function tryAddStatPoint(statName, amount)
    local pts = getStatPointsAvailable()
    if pts <= 0 then
        return false
    end
    local commF = getCommF()
    if not commF then return false end
    local step = math.min(amount or 1, pts)
    local ok = pcall(function()
        commF:InvokeServer("AddPoint", statName, step)
    end)
    if ok then
        SmartFarm.LastNote = "Cộng điểm " .. statName .. " (còn ~" .. math.max(0, pts - step) .. " điểm)"
    end
    return ok
end

--==================================================
-- 4. REMOVE OLD GUI & TẠO UI LULAM HUB V1
--==================================================

local old = playerGui:FindFirstChild("LulamHub")
if old then
    old:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "LulamHub"
Gui.ResetOnSpawn = false
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Gui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 500, 0, 356)
Main.Position = UDim2.new(0.5, -250, 0.5, -178)
Main.BackgroundColor3 = Color3.fromRGB(15, 18, 25)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(36, 156, 255)
Stroke.Thickness = 1.6

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, -16, 0, 42)
TopBar.Position = UDim2.new(0, 8, 0, 8)
TopBar.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 9)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -90, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "👑 LULAM HUB V1  •  SEA 1"
Title.TextColor3 = Color3.fromRGB(240, 246, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 34, 0, 28)
Close.Position = UDim2.new(1, -42, 0.5, -14)
Close.BackgroundColor3 = Color3.fromRGB(195, 52, 64)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 14
Close.Parent = TopBar
Instance.new("UICorner", Close).CornerRadius = UDim.new(0, 7)

local Open = Instance.new("TextButton")
Open.Size = UDim2.new(0, 114, 0, 38)
Open.Position = UDim2.new(0, 18, 0.5, -19)
Open.BackgroundColor3 = Color3.fromRGB(22, 128, 212)
Open.Text = "👑 LULAM V1"
Open.TextColor3 = Color3.new(1, 1, 1)
Open.Font = Enum.Font.GothamBold
Open.TextSize = 13
Open.Visible = false
Open.Active = true
Open.Draggable = true
Open.Parent = Gui
Instance.new("UICorner", Open).CornerRadius = UDim.new(0, 10)

local OpenStroke = Instance.new("UIStroke", Open)
OpenStroke.Color = Color3.fromRGB(120, 205, 255)
OpenStroke.Thickness = 1.4

local function setMenuOpen(state)
    Main.Visible = state
    Open.Visible = not state
end

Close.MouseButton1Click:Connect(function() setMenuOpen(false) end)
Open.MouseButton1Click:Connect(function() setMenuOpen(true) end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        setMenuOpen(not Main.Visible)
    end
end)

--==================================================
-- 5. TABS & BUTTON CREATOR
--==================================================

local TabList = { "⚔️ FARM", "🥋 COMBAT", "🔥 HAKI", "🛒 SHOP", "⚙️ SETTINGS" }

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 128, 1, -66)
Sidebar.Position = UDim2.new(0, 8, 0, 58)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 9)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -152, 1, -66)
Content.Position = UDim2.new(0, 144, 0, 58)
Content.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
Content.BorderSizePixel = 0
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 9)

local Pages = {}
local TabButtons = {}

for i, name in ipairs(TabList) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1, -10, 0, 40)
    tab.Position = UDim2.new(0, 5, 0, (i - 1) * 46 + 6)
    tab.BackgroundColor3 = Color3.fromRGB(32, 37, 52)
    tab.Text = name
    tab.TextColor3 = Color3.fromRGB(225, 232, 245)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 12
    tab.Parent = Sidebar
    Instance.new("UICorner", tab).CornerRadius = UDim.new(0, 7)
    TabButtons[i] = tab

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, -12, 1, -12)
    page.Position = UDim2.new(0, 6, 0, 6)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = Color3.fromRGB(56, 152, 245)
    page.Visible = false
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 7)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
    end)

    Pages[i] = page
end

local function selectTab(index)
    for i, page in ipairs(Pages) do
        page.Visible = (i == index)
        TabButtons[i].BackgroundColor3 = (i == index)
            and Color3.fromRGB(22, 128, 212)
            or Color3.fromRGB(32, 37, 52)
    end
end

for i, tab in ipairs(TabButtons) do
    tab.MouseButton1Click:Connect(function() selectTab(i) end)
end

local function createSectionHeader(page, text)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -6, 0, 22)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(125, 185, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = Pages[page]
    return lbl
end

local function createButton(page, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -6, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(34, 39, 54)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(238, 243, 252)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Parent = Pages[page]
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function createToggle(page, name, key)
    local btn
    local function update()
        local active = Settings[key]
        btn.Text = name .. (active and " : ON" or " : OFF")
        btn.BackgroundColor3 = active and Color3.fromRGB(22, 128, 212) or Color3.fromRGB(34, 39, 54)
    end

    btn = createButton(page, name, function()
        Settings[key] = not Settings[key]
        if key == "AutoFarm" and not Settings.AutoFarm then
            SmartFarm.PausedFarmForDarkStep = false
            stopTween()
            SmartFarm.CurrentAction = "Idle"
        elseif key == "AutoAttack" then
            if Settings.AutoAttack then
                SmartFarm.LockedTargetMob = nil
                autoEquipWeapon()
            else
                SmartFarm.LockedTargetMob = nil
            end
        elseif key == "AutoSea2" and Settings.AutoSea2 then
            SmartFarm.Sea2Stage = 1
        elseif key == "AutoFarm" and Settings.AutoFarm then
            autoEquipWeapon()
        end
        update()
        saveConfig()
        updateStatusDisplay()
    end)

    table.insert(ToggleUpdaters, update)
    update()
    return btn
end

--==================================================
-- 6. NỘI DUNG CÁC TAB
--==================================================

-- TAB 1: FARM & SEA 2
StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -6, 0, 54)
StatusLabel.BackgroundColor3 = Color3.fromRGB(27, 33, 46)
StatusLabel.Text = "Đang tải trạng thái..."
StatusLabel.TextColor3 = Color3.fromRGB(115, 215, 255)
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.TextSize = 11
StatusLabel.TextWrapped = true
StatusLabel.Parent = Pages[1]
Instance.new("UICorner", StatusLabel).CornerRadius = UDim.new(0, 8)

createSectionHeader(1, "CÀY CẤP & TẤN CÔNG")
createToggle(1, "Smart Farm Level (Auto Quest)", "AutoFarm")
createToggle(1, "Smart Auto-Attack", "AutoAttack")
createToggle(1, "Đánh Xong Dừng Luôn (Chờ Lệnh)", "StopAfterKill")
createButton(1, "Reset Khóa Mục Tiêu", function()
    SmartFarm.LockedTargetMob = nil
    SmartFarm.LastNote = "Đã reset khóa mục tiêu"
    updateStatusDisplay()
end)
createToggle(1, "Bring Mob (Gom Quái)", "BringMob")

createSectionHeader(1, "MỞ KHÓA & CHUYỂN SEA 2 (LV.700+)")
createToggle(1, "Auto Chìa Khóa -> Đảo Tuyết -> Boss -> Sea 2", "AutoSea2")

createButton(1, "Bước 1: Đảo Tù & Cầm Chìa Khóa", function()
    talkMilitaryDetectiveStep1()
    SmartFarm.LastNote = "Đã gọi nhận nhiệm vụ & thử cầm chìa khóa"
    updateStatusDisplay()
end)

createButton(1, "Bước 3: Thị Trấn Trung Tâm -> Thuyền Trưởng & Click Sea 2", function()
    talkCaptainAndClickTravelSea2()
    SmartFarm.LastNote = "Đã tới Thuyền Trưởng, nói chuyện & click sang Sea 2"
    updateStatusDisplay()
end)

for _, spot in ipairs(Sea1Spots) do
    createButton(1, spot.Name, function()
        flyTo(spot.CFrame, true)
    end)
end

-- TAB 2: COMBAT & VÕ
createSectionHeader(2, "KỸ NĂNG & MUA VÕ")
createToggle(2, "Auto Skill (Z / X / C)", "AutoSkill")
createButton(2, "Bay Dark Step Teacher & Mua (1 Lần/Click)", function()
    executeDarkStepTeacherOnce()
end)
createToggle(2, "Auto Thử Mua Võ", "AutoBuyMelee")
createButton(2, "Thử Mua Tất Cả Võ (Danh Sách)", function()
    tryBuyAllMelee()
end)

for _, melee in ipairs(MeleeShopList) do
    createButton(2, "Thử Mua Võ: " .. melee.Name, function()
        tryBuyMeleeItem(melee)
        if melee.Name ~= "Dark Step" then
            SelectedWeapon = melee.Name
            autoEquipWeapon()
            saveConfig()
        end
    end)
end

createSectionHeader(2, "CHỌN VÕ ĐỂ CẦM")
local FightingStyles = {
    "Combat", "Dark Step", "Electric", "Water Kung Fu",
    "Dragon Breath", "Superhuman", "Death Step",
    "Sharkman Karate", "Electric Claw",
    "Dragon Talon", "Godhuman"
}

for _, style in ipairs(FightingStyles) do
    createButton(2, "Cầm Võ: " .. style, function()
        SelectedWeapon = style
        autoEquipWeapon()
        saveConfig()
        SmartFarm.LastNote = "Đã chọn võ: " .. style
        updateStatusDisplay()
    end)
end

-- TAB 3: HAKI
createSectionHeader(3, "MUA & BẬT HAKI")
createToggle(3, "Auto Thử Mua Haki", "AutoBuyHaki")
createButton(3, "Thử Mua Tất Cả Haki", function()
    tryBuyAllHaki()
end)

for _, haki in ipairs(HakiShopList) do
    createButton(3, "Thử Mua " .. haki.Name, function()
        tryBuyHakiItem(haki)
    end)
end

createToggle(3, "Auto Buso Haki", "AutoBuso")
createToggle(3, "Auto Ken Haki", "AutoKen")

-- TAB 4: SHOP / KIẾM
createSectionHeader(4, "CHỌN KIẾM ĐỂ CẦM")
local Swords = {
    "Katana", "Cutlass", "Dual Katana", "Triple Katana",
    "Saber", "Rengoku", "Shisui", "Saddi", "Wando",
    "Yama", "Tushita", "True Triple Katana",
    "Cursed Dual Katana"
}

for _, sword in ipairs(Swords) do
    createButton(4, "Cầm Kiếm: " .. sword, function()
        SelectedWeapon = sword
        autoEquipWeapon()
        saveConfig()
        SmartFarm.LastNote = "Đã chọn kiếm: " .. sword
        updateStatusDisplay()
    end)
end

-- TAB 5: SETTINGS, AUTO STATS & CONFIG
createSectionHeader(5, "AUTO STATS")
AutoStatsToggleBtn = createToggle(5, "Auto Stats (" .. Settings.StatTarget .. ")", "AutoStats")

local StatTargets = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }
for _, statName in ipairs(StatTargets) do
    createButton(5, "Chọn Chỉ Số: " .. statName, function()
        Settings.StatTarget = statName
        refreshAutoStatsLabel()
        saveConfig()
        updateStatusDisplay()
    end)
end

createSectionHeader(5, "KHI VÀO GAME, CONFIG & AN TOÀN")
createToggle(5, "Tự Thử Chọn Hải Quân Khi Vào", "AutoSelectMarine")
createButton(5, "Thử Chọn Hải Quân Ngay", function()
    trySelectMarineOnJoin()
    updateStatusDisplay()
end)
createToggle(5, "Tự Động Lưu Config", "AutoSaveConfig")
createButton(5, "Lưu Config Ngay", function()
    saveConfig()
    updateStatusDisplay()
end)
createToggle(5, "Anti AFK", "AntiAFK")
createButton(5, "Dừng Bay (Cancel Tween)", function()
    stopTween()
    SmartFarm.CurrentAction = "Tween Stopped"
    updateStatusDisplay()
end)

--==================================================
-- 7. RESPAWN & VÒNG LẶP THỰC THI CHÍNH
--==================================================

player.CharacterAdded:Connect(function()
    stopTween()
    SmartFarm.LockedTargetMob = nil
    task.wait(0.8)
    if Settings.AutoFarm or Settings.AutoAttack or Settings.AutoSea2 then
        autoEquipWeapon()
    end
    updateStatusDisplay()
end)

player.Idled:Connect(function()
    if Settings.AntiAFK then
        pcall(function()
            VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

task.spawn(function()
    while true do
        if Settings.AutoStats then
            if getStatPointsAvailable() > 0 then
                tryAddStatPoint(Settings.StatTarget, Settings.StatAmount)
            end
            task.wait(0.35)
        else
            task.wait(0.5)
        end
    end
end)

task.spawn(function()
    while true do
        if Settings.AutoBuyHaki then
            tryBuyAllHaki()
        end
        if Settings.AutoBuyMelee then
            tryBuyAllMelee()
        end
        task.wait(4)
    end
end)

task.spawn(function()
    local skillIndex = 1
    local skillKeys = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }
    local lastSkillTime = 0

    while true do
        local lv = getRealLevel()
        local activeSea2Combat = Settings.AutoSea2 and lv >= Settings.Sea2ReqLevel and SmartFarm.Sea2Stage == 2

        if Settings.AutoAttack or Settings.AutoFarm or activeSea2Combat then
            local targetMob = nil

            if Settings.StopAfterKill and SmartFarm.LockedTargetMob and (not activeSea2Combat) and (not Settings.AutoFarm) then
                if isMobAlive(SmartFarm.LockedTargetMob) then
                    targetMob = SmartFarm.LockedTargetMob
                else
                    stopAfterTargetKilled("Đánh xong mục tiêu -> Dừng & chờ lệnh khác")
                    task.wait(0.25)
                    continue
                end
            else
                targetMob = findNearestTargetInRange()
                if Settings.StopAfterKill and targetMob and (not activeSea2Combat) and (not Settings.AutoFarm) then
                    SmartFarm.LockedTargetMob = targetMob
                end
            end

            if targetMob then
                performAttackCycle(targetMob)

                if Settings.AutoSkill and (tick() - lastSkillTime) >= 1.4 then
                    lastSkillTime = tick()
                    tapSkillKey(skillKeys[skillIndex])
                    skillIndex = (skillIndex % #skillKeys) + 1
                end
                task.wait(0.15)
            else
                if Settings.StopAfterKill and SmartFarm.LockedTargetMob and (not activeSea2Combat) and (not Settings.AutoFarm) then
                    stopAfterTargetKilled("Mục tiêu đã hạ/biến mất -> Chờ lệnh auto khác")
                end
                task.wait(0.2)
            end
        else
            task.wait(0.25)
        end
    end
end)

task.spawn(function()
    while true do
        if (not SmartFarm.BuyingDarkStepOnce) and (Settings.AutoFarm or Settings.AutoSea2) then
            pcall(function()
                local char, hum, root = getAliveCharacter()
                if not char or not hum or not root then
                    stopTween()
                    SmartFarm.CurrentAction = "Respawning"
                    updateStatusDisplay()
                    return
                end

                local lv = getRealLevel()

                if Settings.AutoSea2 and lv >= Settings.Sea2ReqLevel then
                    if SmartFarm.Sea2Stage == 1 then
                        SmartFarm.CurrentAction = "Sea2: Lấy Chìa Khóa"
                        SmartFarm.LastNote = "Bay tới Đảo Tù nhận chìa khóa & cầm chìa"
                        updateStatusDisplay()

                        local distPrison = (root.Position - Sea2UnlockCoords.MilitaryDetective.Position).Magnitude
                        if distPrison > 12 then
                            flyTo(Sea2UnlockCoords.MilitaryDetective, true)
                        else
                            stopTween()
                            ensureHoverForce(root)
                            talkMilitaryDetectiveStep1()
                            task.wait(0.8)
                            SmartFarm.Sea2Stage = 2
                        end
                        return

                    elseif SmartFarm.Sea2Stage == 2 then
                        local boss = findIceAdmiralBoss()
                        if boss then
                            SmartFarm.CurrentAction = "Sea2: Đánh Boss"
                            SmartFarm.LastNote = "Đang đánh Ice Admiral tại Đảo Tuyết"
                            updateStatusDisplay()

                            autoEquipWeapon()
                            local bRoot = boss:FindFirstChild("HumanoidRootPart")
                            if bRoot then
                                local hoverPos = CFrame.new(bRoot.Position + Vector3.new(0, Settings.HoverHeight, 0))
                                if (root.Position - hoverPos.Position).Magnitude > 16 then
                                    flyTo(hoverPos, false)
                                else
                                    ensureHoverForce(root)
                                    setCharacterNoClip(char, false)
                                end
                            end
                        else
                            SmartFarm.CurrentAction = "Sea2: Tường Gỗ Tuyết"
                            SmartFarm.LastNote = "Bay tới bức tường gỗ Đảo Tuyết & cầm chìa khóa mở"
                            updateStatusDisplay()

                            local distWall = (root.Position - Sea2UnlockCoords.FrozenWoodWall.Position).Magnitude
                            if distWall > 12 then
                                flyTo(Sea2UnlockCoords.FrozenWoodWall, true)
                            else
                                stopTween()
                                ensureHoverForce(root)
                                local keyTool = findAndEquipKeyTool()
                                if keyTool then
                                    pcall(function() keyTool:Activate() end)
                                end
                                local commF = getCommF()
                                if commF then
                                    pcall(function() commF:InvokeServer("DressrosaQuestNpc", "2") end)
                                end
                                task.wait(1.2)
                                if not findIceAdmiralBoss() then
                                    SmartFarm.Sea2Stage = 3
                                end
                            end
                        end
                        return

                    elseif SmartFarm.Sea2Stage == 3 then
                        SmartFarm.CurrentAction = "Sea2: Thị Trấn Trung Tâm"
                        SmartFarm.LastNote = "Bay tới Thị Trấn Trung Tâm -> Thuyền Trưởng & click Sea 2"
                        updateStatusDisplay()

                        local distTown = (root.Position - Sea2UnlockCoords.MiddleTown.Position).Magnitude
                        local distCaptain = (root.Position - Sea2UnlockCoords.ExperiencedCaptain.Position).Magnitude
                        if distTown > 18 and distCaptain > 18 then
                            flyTo(Sea2UnlockCoords.MiddleTown, true)
                        else
                            talkCaptainAndClickTravelSea2()
                            task.wait(1.2)
                        end
                        return
                    end
                end

                if not Settings.AutoFarm then return end

                autoEquipWeapon()

                local qData = getQuestForLevel(lv)
                SmartFarm.CurrentQuest = qData

                if not isQuestActive(qData.Mob) then
                    SmartFarm.CurrentAction = "Go Quest"
                    updateStatusDisplay()
                    local distToNpc = (root.Position - qData.CFrameQuest.Position).Magnitude
                    if distToNpc > 12 then
                        flyTo(qData.CFrameQuest, true)
                    else
                        stopTween()
                        ensureHoverForce(root)
                        local commF = getCommF()
                        if commF then
                            commF:InvokeServer("StartQuest", qData.QuestName, qData.QuestLv)
                        end
                        task.wait(0.5)
                    end
                else
                    local targetMob = nil
                    local enemies = workspace:FindFirstChild("Enemies")
                    if enemies then
                        for _, mob in ipairs(enemies:GetChildren()) do
                            if mob.Name == qData.Mob and isMobAlive(mob) then
                                targetMob = mob
                                break
                            end
                        end
                    end

                    if targetMob then
                        SmartFarm.CurrentAction = "Fighting"
                        updateStatusDisplay()
                        local mRoot = targetMob:FindFirstChild("HumanoidRootPart")
                        if mRoot then
                            local hoverPos = CFrame.new(mRoot.Position + Vector3.new(0, Settings.HoverHeight, 0))
                            local distToHover = (root.Position - hoverPos.Position).Magnitude
                            if distToHover > 16 then
                                flyTo(hoverPos, false)
                            else
                                ensureHoverForce(root)
                                setCharacterNoClip(char, false)
                            end
                        end
                    else
                        SmartFarm.CurrentAction = "Wait Mob"
                        updateStatusDisplay()
                        flyTo(CFrame.new(qData.CFrameMob.Position + Vector3.new(0, 14, 0)), false)
                    end
                end
            end)
            task.wait(0.22)
        elseif not SmartFarm.BuyingDarkStepOnce then
            stopTween()
            task.wait(0.3)
        else
            task.wait(0.2)
        end
    end
end)

RunService.Heartbeat:Connect(function()
    local char, hum, root = getAliveCharacter()
    if not char or not hum or not root then return end

    if Settings.AutoBuso and not char:FindFirstChild("HasBuso") then
        local commF = getCommF()
        if commF then
            pcall(function() commF:InvokeServer("Buso") end)
        end
    end

    if Settings.AutoKen then
        local commE = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommE")
        if commE then
            pcall(function() commE:FireServer("Ken", true) end)
        end
    end

    if Settings.BringMob and Settings.AutoFarm and SmartFarm.CurrentQuest then
        pcall(function()
            local enemies = workspace:FindFirstChild("Enemies")
            local targetName = SmartFarm.CurrentQuest.Mob
            if enemies and targetName then
                local gatherPos = CFrame.new(root.Position - Vector3.new(0, Settings.HoverHeight - 1, 0))
                for _, mob in ipairs(enemies:GetChildren()) do
                    if mob.Name == targetName and isMobAlive(mob) then
                        local mHum = mob:FindFirstChildOfClass("Humanoid")
                        local mRoot = mob:FindFirstChild("HumanoidRootPart")
                        if mHum and mRoot then
                            local dist = (mRoot.Position - root.Position).Magnitude
                            if dist <= 230 then
                                mRoot.CFrame = gatherPos
                                mRoot.CanCollide = false
                                mHum.WalkSpeed = 0
                            end
                        end
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        updateStatusDisplay()
        task.wait(1)
    end
end)

--==================================================
-- 8. START
--==================================================

syncAllToggles()
selectTab(1)
refreshAutoStatsLabel()
trySelectMarineOnJoin()
updateStatusDisplay()
print("👑 LULAM HUB V1 LOADED!")
