--==================================================
-- 👑 LULAM HUB V1.3 (MOBILE / VMOS / ALL-LEVEL EDITION)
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
-- 2. SMART FARM CONFIG (HỖ TRỢ MỌI LEVEL)
--==================================================

local SmartFarm = {
    Enabled = false,
    State = {
        Level = 1,
        Quest = "Auto Nearest",
        Mob = "Nearest Enemy",
        Weapon = nil,
        Status = "Waiting"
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

function SmartFarm.AutoEquipWeapon()
    local char = player.Character
    local backpack = player:FindFirstChildOfClass("Backpack")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not char or not backpack or not hum then return nil end

    -- Nếu đang cầm sẵn vũ khí thì dùng luôn
    local currentTool = char:FindFirstChildOfClass("Tool")
    if currentTool then
        SmartFarm.State.Weapon = currentTool.Name
        return currentTool
    end

    -- Nếu đã chọn vũ khí ở tab COMBAT / SHOP thì ưu tiên cầm món đó
    if Selected then
        local chosen = backpack:FindFirstChild(Selected)
        if chosen and chosen:IsA("Tool") then
            hum:EquipTool(chosen)
            SmartFarm.State.Weapon = chosen.Name
            return chosen
        end
    end

    -- Tự tìm Võ (Melee) hoặc Kiếm (Sword) trong túi
    for _, tool in ipairs(backpack:GetChildren()) do
        if tool:IsA("Tool") then
            local tip = tostring(tool.ToolTip or ""):lower()
            if tip:find("melee") or tip:find("sword") or tip == "" then
                hum:EquipTool(tool)
                SmartFarm.State.Weapon = tool.Name
                return tool
            end
        end
    end

    return nil
end

function SmartFarm.GetNearestMob()
    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local enemies = workspace:FindFirstChild("Enemies")
    if not root or not enemies then return nil end

    local nearest = nil
    local shortestDist = 1500 -- Quét quái trong bán kính 1500 studs quanh đảo

    for _, mob in ipairs(enemies:GetChildren()) do
        local mobHum = mob:FindFirstChildOfClass("Humanoid")
        local mobRoot = mob:FindFirstChild("HumanoidRootPart")
        if mobHum and mobRoot and mobHum.Health > 0 then
            local dist = (mobRoot.Position - root.Position).Magnitude
            if dist < shortestDist then
                shortestDist = dist
                nearest = mob
            end
        end
    end

    return nearest
end

function SmartFarm.SetEnabled(value)
    SmartFarm.Enabled = value
    Settings.AutoFarm = value
    SmartFarm.State.Level = SmartFarm.GetRealLevel()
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
            Smart
