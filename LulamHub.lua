
--==================================================
-- 👑 LULAM HUB  | 5 TAB EDITION
--==================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Xóa UI cũ
local old = playerGui:FindFirstChild("LulamHub")
if old then old:Destroy() end

--==================================================
-- 1. SETTINGS
--==================================================

local Settings = {
    AutoFarm = false,
    AutoAttack = false,
    AutoSelectMob = true,
    BringMob = false,
    AutoBuso = false,
    Speed = false,
    Jump = false,
    AntiAFK = true
}

--==================================================
-- 2. MAIN GUI
--==================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "LulamHub"
Gui.ResetOnSpawn = false
Gui.Parent = playerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 480, 0, 330)
Main.Position = UDim2.new(0.5, -240, 0.5, -165)
Main.BackgroundColor3 = Color3.fromRGB(18,20,28)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 12)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Color3.fromRGB(0,170,255)
Stroke.Thickness = 2

--==================================================
-- 3. TITLE
--==================================================

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-55,0,42)
Title.Position = UDim2.new(0,12,0,3)
Title.BackgroundTransparency = 1
Title.Text = "👑 LULAM HUB V2"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

--==================================================
-- 4. CLOSE BUTTON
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

Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0,7)

--==================================================
-- 5. OPEN BUTTON
--==================================================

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

Instance.new("UICorner", Open).CornerRadius =
    UDim.new(0,10)

local function toggleMenu()
    Main.Visible = not Main.Visible
    Open.Visible = not Main.Visible
end

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        toggleMenu()
    end
end)

--==================================================
-- 6. TAB BUTTONS
--==================================================

local TabList = {
    "⚔️ FARM",
    "🧲 MOB",
    "💪 PLAYER",
    "⚙️ SETTINGS",
    "🖥️ UI"
}

local TabButtons = {}
local Pages = {}

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,125,1,-55)
Sidebar.Position = UDim2.new(0,10,0,48)
Sidebar.BackgroundColor3 = Color3.fromRGB(25,28,38)
Sidebar.Parent = Main

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0,8)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-155,1,-60)
Content.Position = UDim2.new(0,145,0,50)
Content.BackgroundTransparency = 1
Content.Parent = Main

--==================================================
-- 7. CREATE PAGES
--==================================================

for i, tabName in ipairs(TabList) do

    local tab = Instance.new("TextButton")
    tab.Size = UDim2.new(1,-10,0,42)
    tab.Position = UDim2.new(0,5,0,(i-1)*48+5)
    tab.BackgroundColor3 = Color3.fromRGB(35,39,52)
    tab.Text = tabName
    tab.TextColor3 = Color3.new(1,1,1)
    tab.Font = Enum.Font.GothamBold
    tab.TextSize = 12
    tab.Parent = Sidebar

    Instance.new("UICorner", tab).CornerRadius =
        UDim.new(0,7)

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
        page.CanvasSize = UDim2.new(
            0,0,0,layout.AbsoluteContentSize.Y+10
        )
    end)

    Pages[i] = page
end

--==================================================
-- 8. TAB SWITCH
--==================================================

local function selectTab(index)

    for i, page in ipairs(Pages) do
        page.Visible = (i == index)

        TabButtons[i].BackgroundColor3 =
            i == index
            and Color3.fromRGB(0,145,255)
            or Color3.fromRGB(35,39,52)
    end
end

for i, tab in ipairs(TabButtons) do
    tab.MouseButton1Click:Connect(function()
        selectTab(i)
    end)
end

--==================================================
-- 9. CREATE TOGGLE
--==================================================

local function createToggle(pageIndex, name, settingKey)

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-10,0,42)
    button.BackgroundColor3 = Color3.fromRGB(35,39,52)
    button.TextColor3 = Color3.new(1,1,1)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 14
    button.Parent = Pages[pageIndex]

    local function update()
        button.Text = name .. (
            Settings[settingKey] and " : ON" or " : OFF"
        )

        button.BackgroundColor3 =
            Settings[settingKey]
            and Color3.fromRGB(0,145,255)
            or Color3.fromRGB(35,39,52)
    end

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0,8)

    button.MouseButton1Click:Connect(function()
        Settings[settingKey] = not Settings[settingKey]
        update()
    end)

    update()
end

--==================================================
-- 10. FARM TAB
--==================================================

createToggle(1,"Auto Farm Level","AutoFarm")
createToggle(1,"Auto Attack","AutoAttack")
createToggle(1,"Auto Select Mob","AutoSelectMob")

--==================================================
-- 11. MOB TAB
--==================================================

createToggle(2,"Bring Mob","BringMob")

--==================================================
-- 12. PLAYER TAB
--==================================================

createToggle(3,"Auto Buso Haki","AutoBuso")
createToggle(3,"Speed Boost","Speed")
createToggle(3,"Jump Boost","Jump")

--==================================================
-- 13. SETTINGS TAB
--==================================================

createToggle(4,"Anti AFK","AntiAFK")

--==================================================
-- 14. UI TAB
--==================================================

local Info = Instance.new("TextLabel")
Info.Size = UDim2.new(1,-10,0,80)
Info.BackgroundTransparency = 1
Info.Text = "LULAM HUB V2\nRightShift : Hide / Show\nX : Close Menu"
Info.TextColor3 = Color3.new(1,1,1)
Info.Font = Enum.Font.GothamBold
Info.TextSize = 15
Info.Parent = Pages[5]

--==================================================
-- 15. START
--==================================================

selectTab(1)

print("LULAM HUB V2 LOADED!")
