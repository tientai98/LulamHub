--==================================================
-- 👑 LULAM HUB V1.3 (ACTIVE LOGIC EDITION)
-- ALL IN ONE
-- FARM | COMBAT | HAKI | SHOP | SETTINGS
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local Selected = nil

--==================================================
-- 1. SETTINGS
--==================================================

local Settings = {
    AutoFarm = false,
    AutoAttack = false,
    AutoSelectMob = true,
    BringMob = false,

    AutoBuso = false,
    AutoKen = false,

    AntiAFK = true,

    Progression = false,
    SmartMode = true,
    AutoResume = false
}

--==================================================
-- 2. SMART FARM CONFIG
--==================================================

local SmartFarm = {
    Enabled = false,

    Config = {
        AutoQuest = true,
        AutoSelectMob = true,
        WeaponMode = "Smart",
        MobMode = "Same",
        RecheckLevel = true
    },

    State = {
        Level = 1,
        Quest = nil,
        Mob = nil,
        Weapon = nil,
        Status = "Waiting"
    },

    QuestList = {
        { MinLevel = 1, MaxLevel = 9, Quest = "Bandit Quest", Mob = "Bandit" },
        { MinLevel = 10, MaxLevel = 14, Quest = "Monkey Quest", Mob = "Monkey" },
        { MinLevel = 15, MaxLevel = 29, Quest = "Gorilla Quest", Mob = "Gorilla" }
    }
}

function SmartFarm.GetRealLevel()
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

function SmartFarm.FindQuest(level)
    for _, data in ipairs(SmartFarm.QuestList) do
        if level >= data.MinLevel and level <= data.MaxLevel then
            return data
        end
    end
    return nil
end

function SmartFarm.UpdateLevel(level)
    local currentLv = level or SmartFarm.GetRealLevel()
    SmartFarm.State.Level = currentLv

    local quest = SmartFarm.FindQuest(currentLv)
    if not quest then
        SmartFarm.State.Quest = nil
        SmartFarm.State.Mob = nil
        SmartFarm.State.Status = "No Quest Found"
        return false
    end

    SmartFarm.State.Quest = quest.Quest
    SmartFarm.State.Mob = quest.Mob
    SmartFarm.State.Status = SmartFarm.Enabled and "Running" or "Quest Selected"
    return true
end

function SmartFarm.SelectWeapon(fightingStyle, sword)
    if fightingStyle and fightingStyle ~= "" then
        SmartFarm.State.Weapon = fightingStyle
    elseif sword and sword ~= "" then
        SmartFarm.State.Weapon = sword
    else
        SmartFarm.State.Weapon = nil
    end

    if SmartFarm.State.Weapon then
        pcall(function()
            local backpack = player:FindFirstChildOfClass("Backpack")
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local tool = backpack and backpack:FindFirstChild(SmartFarm.State.Weapon)
            if tool and hum then
                hum:EquipTool(tool)
            end
        end)
    end

    return SmartFarm.State.Weapon
end

function SmartFarm.SetEnabled(value)
    SmartFarm.Enabled = value
    Settings.AutoFarm = value
    SmartFarm.UpdateLevel()
    SmartFarm.State.Status = value and "Running" or "Stopped"
end

--==================================================
-- 3. REMOVE OLD GUI
--==================================================

local old = playerGui:FindFirstChild("LulamHub")
if old then
    old:Destroy()
end

--==================================================
-- 4. SCREEN GUI
--==================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "LulamHub"
Gui.ResetOnSpawn = false
Gui.Parent = playerGui

--==================================================
-- 5. MAIN FRAME
--==================================================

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

--==================================================
-- 6. TITLE
--==================================================

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-55,0,42)
Title.Position = UDim2.new(0,12,0,3)
Title.BackgroundTransparency = 1
Title.Text = "👑 LULAM HUB V1.3"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

--==================================================
-- 7. CLOSE / OPEN
--==================================================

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

Close.MouseButton1Click:Connect(function()
    setMenuOpen(false)
end)

Open.MouseButton1Click:Connect(function()
    setMenuOpen(true)
end)

UserInputService.InputBegan:Connect(function(input,processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        setMenuOpen(not Main.Visible)
    end
end)

--==================================================
-- 8. TABS
--==================================================

local TabList = {
    "⚔️ FARM",
    "🥋 COMBAT",
    "🔥 HAKI",
    "🛒 SHOP",
    "⚙️ SETTINGS"
}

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
    tab.MouseButton1Click:Connect(function()
        selectTab(i)
    end)
end

--==================================================
-- 9. BUTTON CREATOR
--==================================================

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
        if key == "AutoFarm" then
            SmartFarm.SetEnabled(Settings.AutoFarm)
        end
        update()
    end)

    update()
end

--==================================================
-- 10. FARM TAB
--==================================================

createToggle(1,"Smart Farm Level","AutoFarm")
createToggle(1,"Auto Attack","AutoAttack")
createToggle(1,"Auto Select Mob","AutoSelectMob")
createToggle(1,"Bring Mob","BringMob")

createButton(1,"Check Quest Status",function()
    SmartFarm.UpdateLevel()
    print("Level:",SmartFarm.State.Level)
    print("Quest:",SmartFarm.State.Quest)
    print("Mob:",SmartFarm.State.Mob)
    print("Weapon:",SmartFarm.State.Weapon)
    print("Status:",SmartFarm.State.Status)
end)

--==================================================
-- 11. COMBAT TAB
--==================================================

local FightingStyles = {
    "Dark Step","Electric","Water Kung Fu",
    "Dragon Breath","Superhuman","Death Step",
    "Sharkman Karate","Electric Claw",
    "Dragon Talon","Godhuman"
}

for _,style in ipairs(FightingStyles) do
    createButton(2,"Equip "..style,function()
        Selected = style
        SmartFarm.SelectWeapon(style, nil)
        print("Selected style:",style)
    end)
end

--==================================================
-- 12. HAKI TAB
--==================================================

createToggle(3,"Auto Buso Haki","AutoBuso")
createToggle(3,"Auto Ken Haki","AutoKen")

createButton(3,"Check Haki Status",function()
    local char = player.Character
    local hasBuso = char and char:FindFirstChild("HasBuso") ~= nil
    print("HasBuso:", hasBuso, "| AutoBuso:", Settings.AutoBuso, "| AutoKen:", Settings.AutoKen)
end)

--==================================================
-- 13. SHOP TAB
--==================================================

local Swords = {
    "Saber","Rengoku","Shisui","Saddi","Wando",
    "Yama","Tushita","True Triple Katana",
    "Cursed Dual Katana"
}

for _,sword in ipairs(Swords) do
    createButton(4,"Equip "..sword,function()
        Selected = sword
        SmartFarm.SelectWeapon(nil, sword)
        print("Selected sword:",sword)
    end)
end

createButton(4,"Check Selected Item",function()
    print("Selected:",Selected)
end)

--==================================================
-- 14. SETTINGS TAB
--==================================================

createToggle(5,"Anti AFK Setting","AntiAFK")
createToggle(5,"Auto Progression","Progression")
createToggle(5,"Smart Mode","SmartMode")

createButton(5,"Show Settings",function()
    for key,value in pairs(Settings) do
        print(key,value)
    end
end)

Settings.AutoResume = false

--==================================================
-- 15. ACTIVE GAME LOOPS
--==================================================

player.Idled:Connect(function()
    if Settings.AntiAFK then
        pcall(function()
            VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        end)
    end
end)

-- Auto Attack loop
task.spawn(function()
    while true do
        if Settings.AutoAttack then
            pcall(function()
                local char = player.Character
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool then
                    tool:Activate()
                end
                VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                task.wait(0.01)
                VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
            end)
            task.wait(0.12)
        else
            task.wait(0.25)
        end
    end
end)

-- Bring Mob, Haki & Smart Farm loop
RunService.Heartbeat:Connect(function()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    if Settings.AutoBuso and not char:FindFirstChild("HasBuso") then
        pcall(function()
            local commF = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommF_")
            if commF then
                commF:InvokeServer("Buso")
            end
        end)
    end

    if Settings.AutoKen then
        pcall(function()
            local commE = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("CommE")
            if commE then
                commE:FireServer("Ken", true)
            end
        end)
    end

    if Settings.BringMob then
        pcall(function()
            local enemies = workspace:FindFirstChild("Enemies")
            if enemies then
                for _, mob in ipairs(enemies:GetChildren()) do
                    local mobHum = mob:FindFirstChildOfClass("Humanoid")
                    local mobRoot = mob:FindFirstChild("HumanoidRootPart")
                    if mobHum and mobRoot and mobHum.Health > 0 then
                        local dist = (mobRoot.Position - root.Position).Magnitude
                        if dist <= 250 then
                            mobRoot.CFrame = root.CFrame * CFrame.new(0, 0, -6)
                            mobRoot.CanCollide = false
                            mobHum.WalkSpeed = 0
                        end
                    end
                end
            end
        end)
    end

    if Settings.AutoFarm then
        SmartFarm.UpdateLevel()
        if SmartFarm.State.Mob then
            pcall(function()
                local enemies = workspace:FindFirstChild("Enemies")
                if enemies then
                    for _, mob in ipairs(enemies:GetChildren()) do
                        if mob.Name == SmartFarm.State.Mob then
                            local mobHum = mob:FindFirstChildOfClass("Humanoid")
                            local mobRoot = mob:FindFirstChild("HumanoidRootPart")
                            if mobHum and mobRoot and mobHum.Health > 0 then
                                root.CFrame = mobRoot.CFrame * CFrame.new(0, 6, 0)
                                break
                            end
                        end
                    end
                end
            end)
        end
    end
end)

--==================================================
-- 16. START
--==================================================

selectTab(1)

print("👑 LULAM HUB V1.3 LOADED!")
