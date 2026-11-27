--==================================================
-- 👑 LULAM HUB | BLOX FRUITS EDITION
--==================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- 1. TẠO GIAO DIỆN LULAM HUB (UI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LulamHub_BloxFruits"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 340, 0, 260)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(0, 170, 255)
Stroke.Thickness = 2
Stroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 0, 40)
Title.Position = UDim2.new(0, 12, 0, 5)
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Text = "👑 LULAM HUB | BF"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = MainFrame

-- Nút đóng X
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 35, 0, 30)
CloseButton.Position = UDim2.new(1, -42, 0, 8)
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 45, 55)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 16
CloseButton.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 7)
CloseCorner.Parent = CloseButton

-- Nút mở lại LULAM
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Size = UDim2.new(0, 110, 0, 40)
OpenButton.Position = UDim2.new(0, 20, 0.5, 0)
OpenButton.BackgroundColor3 = Color3.fromRGB(0, 145, 255)
OpenButton.Text = "👑 LULAM"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.TextSize = 14
OpenButton.Visible = false
OpenButton.Active = true
OpenButton.Draggable = true
OpenButton.Parent = ScreenGui

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 10)
OpenCorner.Parent = OpenButton

local function setMenuOpen(isOpen)
    MainFrame.Visible = isOpen
    OpenButton.Visible = not isOpen
end

CloseButton.MouseButton1Click:Connect(function()
    setMenuOpen(false)
end)

OpenButton.MouseButton1Click:Connect(function()
    setMenuOpen(true)
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        setMenuOpen(not MainFrame.Visible)
    end
end)

-- Hàm tạo nút bật/tắt tính năng
local function createToggle(text, yPos, callback)
    local enabled = false
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.88, 0, 0, 42)
    btn.Position = UDim2.new(0.06, 0, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(35, 39, 52)
    btn.Text = text .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.Parent = MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        btn.Text = text .. (enabled and ": ON" or ": OFF")
        btn.BackgroundColor3 = enabled and Color3.fromRGB(0, 145, 255) or Color3.fromRGB(35, 39, 52)
        btn.TextColor3 = enabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 220)
        callback(enabled)
    end)
end

-- 2. TRẠNG THÁI & NÚT TÍNH NĂNG
local Settings = {
    BringMob = false,
    AutoBuso = false,
    AntiAFK = true
}

createToggle("🧲 Mag / Bring Mob (Hút Quái)", 55, function(state)
    Settings.BringMob = state
end)

createToggle("⚔️ Auto Buso Haki (Tự Bật Haki)", 110, function(state)
    Settings.AutoBuso = state
end)

createToggle("⚡ Speed + Jump Boost", 165, function(state)
    local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = state and 48 or 16
        hum.JumpPower = state and 85 or 50
    end
end)

-- 3. LOGIC X
--==================================================
-- ⚔️ AUTO ATTACK (MELEE / SWORD) - LULAM HUB MODULE
--==================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer

local AutoAttackConfig = {
	Enabled = false,
	WeaponType = "Melee", -- "Melee" (Võ) hoặc "Sword" (Kiếm)
	Delay = 0.08 -- Tốc độ đánh (có thể chỉnh 0.06 - 0.15 cho mượt)
}

-- Tự động trang bị Võ hoặc Kiếm đang có trong Backpack
local function equipWeaponByType(weaponType)
	local char = player.Character
	local backpack = player:FindFirstChildOfClass("Backpack")
	if not char or not backpack then return end

	local equipped = char:FindFirstChildOfClass("Tool")
	if equipped and equipped:GetAttribute("WeaponType") == weaponType then
		return equipped
	end

	-- Tìm theo ToolTip hoặc tên phổ biến trong Blox Fruits
	for _, tool in ipairs(backpack:GetChildren()) do
		if tool:IsA("Tool") then
			local tip = tostring(tool.ToolTip or ""):lower()
			local name = tostring(tool.Name or ""):lower()
			local isMatch = false

			if weaponType == "Melee" then
				isMatch = tip:find("melee") or name:find("combat") or name:find("haki") or name:find("step") or name:find("claw") or name:find("art") or name:find("sanguine") or name:find("godhuman") or name:find("dragon") or name:find("superhuman") or name:find("death") or name:find("electric") or name:find("fishman")
			elseif weaponType == "Sword" then
				isMatch = tip:find("sword") or name:find("katana") or name:find("cutlass") or name:find(" saber") or name:find("bisento") or name:find("ttk") or name:find("cdk") or name:find("ttk") or name:find("anchor") or name:find("buddy") or name:find("spikey") or name:find("cavander") or name:find("yoro")
			end

			if isMatch then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum:EquipTool(tool)
					return tool
				end
			end
		end
	end

	return equipped
end

-- Gửi đòn đánh (kích hoạt Tool + mô phỏng click + bắn remote đánh nếu có)
local function performAttack()
	local char = player.Character
	if not char then return end

	local tool = equipWeaponByType(AutoAttackConfig.WeaponType)
	if not tool then return end

	pcall(function()
		tool:Activate()
	end)

	pcall(function()
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
		task.wait(0.01)
		VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
	end)

	-- Hỗ trợ một số remote tấn công của Blox Fruits (an toàn qua pcall)
	pcall(function()
		local remotes = ReplicatedStorage:FindFirstChild("Remotes")
		if remotes then
			local commF = remotes:FindFirstChild("CommF_")
			if commF then
				-- Không spam InvokeServer nặng ở đây để tránh lag
			end
		end
	end)
end

-- Vòng lặp Auto-Attack
task.spawn(function()
	while true do
		if AutoAttackConfig.Enabled then
			performAttack()
			task.wait(AutoAttackConfig.Delay)
		else
			task.wait(0.2)
		end
	end
end)
