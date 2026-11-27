--==================================================
-- 👑 LULAM HUB V1.7 | SMART AUTO-ATTACK + AUTO SKILL
-- FARM | COMBAT | HAKI | SHOP | SETTINGS
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local SelectedWeapon = nil

--==================================================
-- 1. SETTINGS
--==================================================

local Settings = {
    AutoFarm = false,
    AutoAttack = false,
    AutoSkill = true,     -- Tự dùng chiêu Z, X, C khi đánh quái
    BringMob = true,

    AutoSea2 = false,
    AutoBuyHaki = false,
    AutoBuyMelee = false,

    AutoBuso = false,
    AutoKen = false,

    AutoStats = false,
    StatTarget = "Melee", -- "Melee", "Defense", "Sword"
    StatAmount = 1,

    AttackRange = 35,     -- Bán kính quét quái để Smart Auto-Attack
    AntiAFK = true,
    TweenSpeed = 280,
    Sea2ReqLevel = 700
}

--==================================================
-- 2. DỮ LIỆU QUEST SEA 1, HAKI & VÕ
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

local HakiShopList = {
    { Name = "Geppo (Nhảy Không)", Arg1 = "BuyHaki", Arg2 = "Geppo" },
    { Name = "Buso (Haki Vũ Trang)", Arg1 = "BuyHaki", Arg2 = "Buso" },
    { Name = "Soru (Lướt Nhanh)", Arg1 = "BuyHaki", Arg2 = "Soru" },
    { Name = "Ken (Haki Quan Sát)", Arg1 = "KenTalk", Arg2 = "Buy" }
}

local MeleeShopList = {
    { Name = "Dark Step", Arg1 = "BuyBlackLeg" },
    { Name = "Electric", Arg1 = "BuyElectro" },
    { Name = "Water Kung Fu", Arg1 = "BuyWaterKungFu" },
    { Name = "Dragon Breath", Arg1 = "BuyDragonClaw" },
    { Name = "Superhuman", Arg1 = "BuySuperhuman" }
}

--==================================================
-- 3. HÀM HỖ TRỢ LEVEL, QUEST, TWEEN & SMART ATTACK
--==================================================

local SmartFarm = {
    CurrentQuest = nil
}

local activeTween = nil
local currentGoalPos = nil

local function stopTween()
    if activeTween then
        activeTween:Cancel()
        activeTween = nil
    end
    currentGoalPos = nil
end

local function getCommF()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    return remotes and remotes:FindFirstChild("CommF_")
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

local function smoothMoveTo(targetCFrame)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    pcall(function()
        root.Velocity = Vector3.zero
        root.AssemblyLinearVelocity = Vector3.zero
    end)

    local dist = (root.Position - targetCFrame.Position).Magnitude
    if dist <= 12 then
        stopTween()
        root.CFrame = targetCFrame
        return
    end

    local goalChanged = (not currentGoalPos) or ((currentGoalPos - targetCFrame.Position).Magnitude > 14)
    if (not activeTween) or (activeTween.PlaybackState ~= Enum.PlaybackState.Playing) or goalChanged then
        if activeTween then
            activeTween:Cancel()
            activeTween = nil
        end
        currentGoalPos = targetCFrame.Position
        local duration = math.clamp(dist / Settings.TweenSpeed, 0.15, 20)
        local info = TweenInfo.new(duration, Enum.EasingStyle.Linear)
        activeTween = TweenService:Create(root, info, { CFrame = targetCFrame })
        activeTween:Play()
    end
end

local function autoEquipWeapon()
    local char = player.Character
    local backpack = player:FindFirstChildOfClass("Backpack")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not backpack or not hum then return nil end

    if SelectedWeapon then
        local equipped = char:FindFirstChild(SelectedWeapon)
        if equipped and equipped:IsA("Tool") then
            return equipped
        end
        local inBag = backpack:FindFirstChild(SelectedWeapon)
        if inBag and inBag:IsA("Tool") then
            hum:EquipTool(inBag)
            return inBag
        end
    end

    local current = char:FindFirstChildOfClass("Tool")
    if current and current:IsA("Tool") then
        return current
    end

    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") then
            hum:EquipTool(tool)
            return tool
        end
    end

    return nil
end

-- Tìm quái sống gần nhất trong phạm vi tấn công (ưu tiên đúng tên mob của Quest nếu có)
local function findTargetInAttackRange()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end

    local questMobName = (Settings.AutoFarm and SmartFarm.CurrentQuest) and SmartFarm.CurrentQuest.Mob or nil
    local bestMob = nil
    local bestDist = Settings.AttackRange

    for _, mob in ipairs(enemies:GetChildren()) do
        local mHum = mob:FindFirstChildOfClass("Humanoid")
        local mRoot = mob:FindFirstChild("HumanoidRootPart")
        if mHum and mRoot and mHum.Health > 0 then
            if (not questMobName) or (mob.Name == questMobName) then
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

-- Xoay nhân vật hướng về quái và thực hiện đòn đánh thông minh
local function smartHitMob(targetMob)
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local mRoot = targetMob and targetMob:FindFirstChild("HumanoidRootPart")
    if not root or not mRoot then return end

    -- Nhìn thẳng vào mục tiêu để đòn đánh/chiêu thức trúng chính xác
    local lookPos = Vector3.new(mRoot.Position.X, root.Position.Y, mRoot.Position.Z)
    root.CFrame = CFrame.lookAt(root.Position, lookPos)

    local tool = autoEquipWeapon()
    if tool then
        pcall(function()
            tool:Activate()
        end)
    end

    -- Gửi xung chạm đánh vào tâm màn hình
    pcall(function()
        local cam = workspace.CurrentCamera
        local cx = cam and (cam.ViewportSize.X / 2) or 400
        local cy = cam and (cam.ViewportSize.Y / 2) or 300
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 1)
        task.wait(0.015)
        VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 1)
    end)
end

local function tapSkillKey(keyCode)
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.03)
        VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
    end)
end

local function buyAllHaki()
    local commF = getCommF()
    if not commF then return end
    for _, item in ipairs(HakiShopList) do
        pcall(function()
            if item.Arg2 then
                commF:InvokeServer(item.Arg1, item.Arg2)
            else
                commF:InvokeServer(item.Arg1)
            end
        end)
        task.wait(0.15)
    end
end

local function buyMeleeByArg(arg1)
    local commF = getCommF()
    if not commF then return end
    pcall(function()
        commF:InvokeServer(arg1)
    end)
end

local function buyAllAvailableMelee()
    for _, melee in ipairs(MeleeShopList) do
        buyMeleeByArg(melee.Arg1)
        task.wait(0.15)
    end
end

local function attemptTravelSea2()
    local commF = getCommF()
    if not commF then return end
    pcall(function()
        commF:InvokeServer("DressrosaQuestNpc", "Check")
        commF:InvokeServer("TravelDressrosa")
    end)
end

local function addStatPoint(statName, amount)
    local commF = getCommF()
    if not commF then return end
    pcall(function()
        commF:InvokeServer("AddPoint", statName, amount or 1)
    end)
end

--==================================================
-- 4. REMOVE OLD GUI & TẠO UI LULAM HUB V1.7
--==================================================

local old = playerGui:FindFirstChild("LulamHub")
if old then
    old:Destroy()
end

local Gui = Instance.new("ScreenGui")
Gui.Name = "LulamHub"
Gui.ResetOnSpawn = false
Gui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 480, 0, 350)
Main.Position = UDim2.new(0.5, -240, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(18,20,28)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0,12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(0,170,255)
Stroke.Thickness = 2

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-55,0,42)
Title.Position = UDim2.new(0,12,0,3)
Title.BackgroundTransparency = 1
Title.Text = "👑 LULAM HUB V1.7 | SMART ATTACK"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 17
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

-- Nút Đóng / Mở Menu
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,35,0,30)
Close.Position = UDim2.new(1,-43,0,8)
Close.BackgroundColor3 = Color3.fromRGB(200,45,55)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.Parent = Main
Instance.new("UICorner",Close).CornerRadius = UDim.new(0,7)

local Open = Instance.new("TextButton")
Open.Size = UDim2.new(0,110,0,40)
Open.Position = UDim2.new(0,20,0.5,0)
Open.BackgroundColor3 = Color3.fromRGB(0,145,255)
Open.Text = "👑 LULAM"
Open.TextColor3 = Color3.new(1,1,1)
Open.Font = Enum.Font.GothamBold
Open.TextSize = 14
Open.Visible = false
Open.Active = true
Open.Draggable = true
Open.Parent = Gui
Instance.new("UICorner",Open).CornerRadius = UDim.new(0,10)

local function setMenuOpen(state)
    Main.Visible = state
    Open.Visible = not state
end

Close.MouseButton1Click:Connect(function() setMenuOpen(false) end)
Open.MouseButton1Click:Connect(function() setMenuOpen(true) end)

UserInputService.InputBegan:Connect(function(input,processed)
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
Sidebar.Size = UDim2.new(0,125,1,-60)
Sidebar.Position = UDim2.new(0,10,0,48)
Sidebar.BackgroundColor3 = Color3.fromRGB(25,28,38)
Sidebar.Parent = Main
Instance.new("UICorner",Sidebar).CornerRadius = UDim.new(0,8)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-155,1,-60)
Content.Position = UDim2.new(0,145,0,50)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}
local TabButtons = {}

for i,name in ipairs(TabList) do
    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1,-10,0,42)
    tab.Position = UDim2.new(0,5,0,(i-1)*48+5)
    tab.BackgroundColor3 = Color3.fromRGB(35,39,52)
    tab.Text = name
    tab.TextColor3 = Color3.new(1,1,1)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 12
    tab.Parent = Sidebar
    Instance.new("UICorner",tab).CornerRadius = UDim.new(0,7)
    TabButtons[i] = tab

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1,0,1,0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.Visible = false
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,8)
    layout.Parent = page

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+10)
    end)

    Pages[i] = page
end

local function selectTab(index)
    for i,page in ipairs(Pages) do
        page.Visible = i == index
        TabButtons[i].BackgroundColor3 =
            i == index and Color3.fromRGB(0,145,255) or Color3.fromRGB(35,39,52)
    end
end

for i,tab in ipairs(TabButtons) do
    tab.MouseButton1Click:Connect(function() selectTab(i) end)
end

local function createButton(page,name,callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-10,0,40)
    btn.BackgroundColor3 = Color3.fromRGB(35,39,52)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.Parent = Pages[page]
    Instance.new("UICorner",btn).CornerRadius = UDim.new(0,8)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function createToggle(page,name,key)
    local btn
    local function update()
        btn.Text = name .. (Settings[key] and " : ON" or " : OFF")
        btn.BackgroundColor3 = Settings[key] and Color3.fromRGB(0,145,255) or Color3.fromRGB(35,39,52)
    end

    btn = createButton(page,name,function()
        Settings[key] = not Settings[key]
        if key == "AutoFarm" and not Settings.AutoFarm then
            stopTween()
        elseif (key == "AutoFarm" or key == "AutoAttack") and Settings[key] then
            autoEquipWeapon()
        end
        update()
    end)

    update()
end

--==================================================
-- 6. NỘI DUNG CÁC TAB
--==================================================

-- TAB 1: FARM + AUTO SEA 2
createToggle(1,"Smart Farm Level (Auto Quest)","AutoFarm")
createToggle(1,"Smart Auto-Attack","AutoAttack")
createToggle(1,"Bring Mob (Gom Quái)","BringMob")
createToggle(1,"Auto Sang Sea 2 (Lv.700+)","AutoSea2")

createButton(1,"Sang Sea 2 Ngay (Travel Dressrosa)",function()
    attemptTravelSea2()
end)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1,-10,0,45)
StatusLabel.BackgroundColor3 = Color3.fromRGB(25,28,38)
StatusLabel.Text = "Level: -- | Quest: Waiting..."
StatusLabel.TextColor3 = Color3.fromRGB(0, 200, 255)
StatusLabel.Font = Enum.Font.GothamSemibold
StatusLabel.TextSize = 12
StatusLabel.TextWrapped = true
StatusLabel.Parent = Pages[1]
Instance.new("UICorner", StatusLabel).CornerRadius = UDim.new(0,8)

-- TAB 2: COMBAT & TỰ ĐỘNG MUA VÕ
createToggle(2,"Auto Skill (Z / X / C)","AutoSkill")
createToggle(2,"Auto Buy Melee (Tự Mua Võ)","AutoBuyMelee")

createButton(2,"Mua Tất Cả Võ Có Thể Mua",function()
    buyAllAvailableMelee()
end)

for _,melee in ipairs(MeleeShopList) do
    createButton(2,"Mua Võ: "..melee.Name,function()
        buyMeleeByArg(melee.Arg1)
        SelectedWeapon = melee.Name
        autoEquipWeapon()
    end)
end

local FightingStyles = {
    "Combat","Dark Step","Electric","Water Kung Fu",
    "Dragon Breath","Superhuman","Death Step",
    "Sharkman Karate","Electric Claw",
    "Dragon Talon","Godhuman"
}

for _,style in ipairs(FightingStyles) do
    createButton(2,"Cầm Võ: "..style,function()
        SelectedWeapon = style
        autoEquipWeapon()
    end)
end

-- TAB 3: HAKI & TỰ ĐỘNG MUA HAKI
createToggle(3,"Auto Buy Haki (Tự Mua Haki)","AutoBuyHaki")

createButton(3,"Mua Tất Cả Haki (Geppo/Buso/Soru/Ken)",function()
    buyAllHaki()
end)

for _,haki in ipairs(HakiShopList) do
    createButton(3,"Mua "..haki.Name,function()
        local commF = getCommF()
        if commF then
            pcall(function()
                if haki.Arg2 then
                    commF:InvokeServer(haki.Arg1, haki.Arg2)
                else
                    commF:InvokeServer(haki.Arg1)
                end
            end)
        end
    end)
end

createToggle(3,"Auto Buso Haki (Bật Haki Vũ Trang)","AutoBuso")
createToggle(3,"Auto Ken Haki (Bật Haki Quan Sát)","AutoKen")

-- TAB 4: SHOP / SWORD
local Swords = {
    "Katana","Cutlass","Dual Katana","Triple Katana",
    "Saber","Rengoku","Shisui","Saddi","Wando",
    "Yama","Tushita","True Triple Katana",
    "Cursed Dual Katana"
}

for _,sword in ipairs(Swords) do
    createButton(4,"Cầm Kiếm: "..sword,function()
        SelectedWeapon = sword
        autoEquipWeapon()
    end)
end

-- TAB 5: SETTINGS & AUTO STATS
createToggle(5,"Auto Stats ("..Settings.StatTarget..")","AutoStats")

createButton(5,"Đổi Mục Cộng Điểm: Melee",function()
    Settings.StatTarget = "Melee"
    print("StatTarget:", Settings.StatTarget)
end)

createButton(5,"Đổi Mục Cộng Điểm: Defense",function()
    Settings.StatTarget = "Defense"
    print("StatTarget:", Settings.StatTarget)
end)

createButton(5,"Đổi Mục Cộng Điểm: Sword",function()
    Settings.StatTarget = "Sword"
    print("StatTarget:", Settings.StatTarget)
end)

createToggle(5,"Anti AFK","AntiAFK")

createButton(5,"Cancel Tween (Dừng Bay)",function()
    stopTween()
end)

--==================================================
-- 7. VÒNG LẶP THỰC THI CHÍNH
--==================================================

-- Anti-AFK
player.Idled:Connect(function()
    if Settings.AntiAFK then
        pcall(function()
            VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

-- Auto Stats Loop
task.spawn(function()
    while true do
        if Settings.AutoStats then
            addStatPoint(Settings.StatTarget, Settings.StatAmount)
            task.wait(0.35)
        else
            task.wait(0.5)
        end
    end
end)

-- Auto Buy Haki & Auto Buy Melee Loop
task.spawn(function()
    while true do
        if Settings.AutoBuyHaki then
            buyAllHaki()
        end
        if Settings.AutoBuyMelee then
            buyAllAvailableMelee()
        end
        task.wait(3)
    end
end)

-- Smart Auto-Attack & Skill Loop (Chỉ đánh khi có mục tiêu trong tầm)
task.spawn(function()
    local skillIndex = 1
    local skillKeys = { Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }

    while true do
        if Settings.AutoAttack or Settings.AutoFarm then
            local targetMob = findTargetInAttackRange()
            if targetMob then
                smartHitMob(targetMob)

                if Settings.AutoSkill then
                    tapSkillKey(skillKeys[skillIndex])
                    skillIndex = (skillIndex % #skillKeys) + 1
                end
                task.wait(0.11)
            else
                task.wait(0.2)
            end
        else
            task.wait(0.25)
        end
    end
end)

-- Auto Sea 2 & Auto Quest Farm Loop
task.spawn(function()
    while true do
        if Settings.AutoFarm or Settings.AutoSea2 then
            pcall(function()
                local char = player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                if not root then return end

                local lv = getRealLevel()

                if Settings.AutoSea2 and lv >= Settings.Sea2ReqLevel then
                    StatusLabel.Text = "Lv." .. lv .. " | Đang thử chuyển sang Sea 2..."
                    attemptTravelSea2()
                    task.wait(1)
                    return
                end

                if not Settings.AutoFarm then return end

                autoEquipWeapon()

                local qData = getQuestForLevel(lv)
                SmartFarm.CurrentQuest = qData
                StatusLabel.Text = "Lv." .. lv .. " | Target: " .. qData.Mob

                if not isQuestActive(qData.Mob) then
                    StatusLabel.Text = "Lv." .. lv .. " | Đang tới nhận Quest: " .. qData.Mob
                    local distToNpc = (root.Position - qData.CFrameQuest.Position).Magnitude
                    if distToNpc > 12 then
                        smoothMoveTo(qData.CFrameQuest)
                    else
                        stopTween()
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
                            if mob.Name == qData.Mob then
                                local mHum = mob:FindFirstChildOfClass("Humanoid")
                                local mRoot = mob:FindFirstChild("HumanoidRootPart")
                                if mHum and mRoot and mHum.Health > 0 then
                                    targetMob = mob
                                    break
                                end
                            end
                        end
                    end

                    if targetMob then
                        StatusLabel.Text = "Lv." .. lv .. " | Đang đánh: " .. qData.Mob
                        local mRoot = targetMob:FindFirstChild("HumanoidRootPart")
                        if mRoot then
                            local farmPos = mRoot.CFrame * CFrame.new(0, 7.5, 0)
                            if (root.Position - farmPos.Position).Magnitude > 18 then
                                smoothMoveTo(farmPos)
                            else
                                stopTween()
                                root.CFrame = farmPos
                            end
                        end
                    else
                        StatusLabel.Text = "Lv." .. lv .. " | Đợi quái spawn: " .. qData.Mob
                        smoothMoveTo(qData.CFrameMob * CFrame.new(0, 15, 0))
                    end
                end
            end)
            task.wait(0.25)
        else
            stopTween()
            task.wait(0.3)
        end
    end
end)

-- Haki Toggle & Bring Mob Loop
RunService.Heartbeat:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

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
                for _, mob in ipairs(enemies:GetChildren()) do
                    if mob.Name == targetName then
                        local mobHum = mob:FindFirstChildOfClass("Humanoid")
                        local mobRoot = mob:FindFirstChild("HumanoidRootPart")
                        if mobHum and mobRoot and mobHum.Health > 0 then
                            local dist = (mobRoot.Position - root.Position).Magnitude
                            if dist <= 250 then
                                mobRoot.CFrame = root.CFrame * CFrame.new(0, -6, 0)
                                mobRoot.CanCollide = false
                                mobHum.WalkSpeed = 0
                            end
                        end
                    end
                end
            end
        end)
    end
end)

--==================================================
-- 8. START
--==================================================

selectTab(1)
print("👑 LULAM HUB V1.7 (SMART ATTACK + SKILL) LOADED!")
