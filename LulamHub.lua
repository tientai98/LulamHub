--==================================================
-- 👑 LULAM HUB | BLOX FRUITS EDITION
--==================================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()

-- 1. TẠO GIAO DIỆN LULAM HUB (UI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LulamHub_BloxFruits"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui") -- Hoặc player:WaitForChild("PlayerGui")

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
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "👑 LULAM HUB | BLOX FRUITS"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

-- Hàm tạo nút bấm nhanh gọn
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

-- 2. BIẾN TRẠNG THÁI TÍNH NĂNG
local Settings = {
    BringMob = false,    -- Hút quái (Mag Mob)
    AutoBuso = false,    -- Tự bật Haki vũ trang
    AntiAFK = true       -- Chống văng game khi treo máy
}

-- 3. CÁC NÚT CHỨC NĂNG TRÊN MENU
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

-- 4. XỬ LÝ LOGIC BLOX FRUITS
-- Anti-AFK mặc định
player.Idled:Connect(function()
    if Settings.AntiAFK then
        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end
end)

-- Vòng lặp Bring Mob (Hút quái cùng loại trong tầm gần) & Auto Haki
RunService.Heartbeat:Connect(function()
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- Tự bật Buso Haki nếu chưa bật
    if Settings.AutoBuso and not character:FindFirstChild("HasBuso") then
        pcall(function()
            ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
        end)
    end

    -- Cơ chế Bring Mob (Mag) trong phạm vi 250 studs
    if Settings.BringMob then
        local enemiesFolder = workspace:FindFirstChild("Enemies")
        if enemiesFolder then
            for _, mob in ipairs(enemiesFolder:GetChildren()) do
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
    end
end)
