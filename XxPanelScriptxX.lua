-- =============================================
-- PANEL DELTA EXECUTOR - VERSIÓN MÓVIL 2026
-- Optimizado para Android & iOS (toques grandes)
-- Speed + Noclip + Inf Jump + ESP + God Mode + Fly V1 (tu loadstring)
-- Creado para Dereck - Tegucigalpa 🔥
-- =============================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ================== FRAME PRINCIPAL (MÓVIL) ==================
local mainFrame = Instance.new("Frame")
mainFrame.Name = "DeltaMobilePanel"
mainFrame.Size = UDim2.new(0, 380, 0, 620)  -- Más grande para dedos
mainFrame.Position = UDim2.new(0.03, 0, 0.1, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 28)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true   -- Se puede arrastrar con el dedo
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 22)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 60)
title.BackgroundTransparency = 1
title.Text = "🔥 DELTA MÓVIL FULL PANEL"
title.TextColor3 = Color3.fromRGB(0, 255, 170)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = mainFrame

-- Botón Ocultar (grande para móvil)
local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0, 55, 0, 55)
hideBtn.Position = UDim2.new(1, -65, 0, 8)
hideBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
hideBtn.Text = "❌"
hideBtn.TextColor3 = Color3.new(1,1,1)
hideBtn.TextScaled = true
hideBtn.Font = Enum.Font.GothamBold
hideBtn.Parent = mainFrame

local hideCorner = Instance.new("UICorner")
hideCorner.CornerRadius = UDim.new(0, 14)
hideCorner.Parent = hideBtn

-- ================== FUNCIÓN BOTONES MÓVILES ==================
local function createMobileButton(text, yPos, color, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.88, 0, 0, 65)  -- Botones más altos para tocar fácil
    btn.Position = UDim2.new(0.06, 0, yPos, 0)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Font = Enum.Font.GothamBold
    btn.Parent = mainFrame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 18)
    btnCorner.Parent = btn

    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- Variables
local speedEnabled = false
local speedValue = 60
local noclipEnabled = false
local infJumpEnabled = false
local espEnabled = false
local godEnabled = false
local flyEnabled = false

-- ================== BOTONES ==================

-- FLY V1 con tu loadstring exacto
local flyBtn = createMobileButton("🚀 FLY V1: OFF", 0.12, Color3.fromRGB(0, 210, 90), function()
    flyEnabled = not flyEnabled
    if flyEnabled then
        flyBtn.Text = "⛔ FLY V1: ON"
        flyBtn.BackgroundColor3 = Color3.fromRGB(210, 40, 40)
        loadstring(game:HttpGet("https://raw.githubusercontent.com/deltaexecutor1222/FlyV1.main.lua/main/FlyV1.main.lua"))()
    else
        flyBtn.Text = "🚀 FLY V1: OFF"
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 210, 90)
    end
end)

-- Speed Hack
local speedBtn = createMobileButton("💨 SPEED: OFF (" .. speedValue .. ")", 0.25, Color3.fromRGB(0, 160, 255), function()
    speedEnabled = not speedEnabled
    speedBtn.Text = "💨 SPEED: " .. (speedEnabled and "ON" or "OFF") .. " (" .. speedValue .. ")"
    
    if speedEnabled and player.Character and player.Character:FindFirstChild("Humanoid") then
        spawn(function()
            while speedEnabled and player.Character and player.Character:FindFirstChild("Humanoid") do
                player.Character.Humanoid.WalkSpeed = speedValue
                task.wait(0.1)
            end
        end)
    else
        if player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = 16
        end
    end
end)

-- Noclip
local noclipBtn = createMobileButton("🚪 NOCLIP: OFF", 0.38, Color3.fromRGB(255, 130, 30), function()
    noclipEnabled = not noclipEnabled
    noclipBtn.Text = "🚪 NOCLIP: " .. (noclipEnabled and "ON" or "OFF")
end)

RunService.Stepped:Connect(function()
    if noclipEnabled and player.Character then
        for _, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Infinite Jump
local infJumpBtn = createMobileButton("⬆ INFINITE JUMP: OFF", 0.51, Color3.fromRGB(80, 255, 120), function()
    infJumpEnabled = not infJumpEnabled
    infJumpBtn.Text = "⬆ INFINITE JUMP: " .. (infJumpEnabled and "ON" or "OFF")
end)

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- ESP
local espBtn = createMobileButton("👁 ESP: OFF", 0.64, Color3.fromRGB(200, 60, 255), function()
    espEnabled = not espEnabled
    espBtn.Text = "👁 ESP: " .. (espEnabled and "ON" or "OFF")
    
    if espEnabled then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr \~= player and plr.Character then
                local hl = Instance.new("Highlight")
                hl.Name = "MobileESP"
                hl.FillColor = Color3.fromRGB(255, 80, 180)
                hl.OutlineColor = Color3.new(1,1,1)
                hl.FillTransparency = 0.6
                hl.Parent = plr.Character
            end
        end
    else
        for _, plr in pairs(Players:GetPlayers()) do
            if plr.Character then
                local hl = plr.Character:FindFirstChild("MobileESP")
                if hl then hl:Destroy() end
            end
        end
    end
end)

-- God Mode
local godBtn = createMobileButton("🛡️ GOD MODE: OFF", 0.77, Color3.fromRGB(255, 220, 50), function()
    godEnabled = not godEnabled
    godBtn.Text = "🛡️ GOD MODE: " .. (godEnabled and "ON" or "OFF")
    
    if godEnabled and player.Character and player.Character:FindFirstChild("Humanoid") then
        local hum = player.Character.Humanoid
        hum.MaxHealth = 1e9
        hum.Health = 1e9
    end
end)

-- ================== SLIDER DE VELOCIDAD (TOUCH OPTIMIZADO) ==================
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.88, 0, 0, 35)
speedLabel.Position = UDim2.new(0.06, 0, 0.91, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Velocidad: 60"
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.TextScaled = true
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = mainFrame

local sliderFrame = Instance.new("Frame")
sliderFrame.Size = UDim2.new(0.88, 0, 0, 30)
sliderFrame.Position = UDim2.new(0.06, 0, 0.96, 0)
sliderFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
sliderFrame.Parent = mainFrame

local sliderBar = Instance.new("Frame")
sliderBar.Size = UDim2.new(0.3, 0, 1, 0)
sliderBar.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
sliderBar.Parent = sliderFrame

local sCorner = Instance.new("UICorner")
sCorner.Parent = sliderFrame
local bCorner = Instance.new("UICorner")
bCorner.Parent = sliderBar

-- Control táctil del slider
local dragging = false
sliderFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
    end
end)

sliderFrame.InputEnded:Connect(function()
    dragging = false
end)

RunService.RenderStepped:Connect(function()
    if dragging then
        local touchPos = UserInputService:GetMouseLocation().X
        local percent = math.clamp((touchPos - sliderFrame.AbsolutePosition.X) / sliderFrame.AbsoluteSize.X, 0, 1)
        sliderBar.Size = UDim2.new(percent, 0, 1, 0)
        speedValue = math.floor(percent * 240) + 20   -- 20 a 260 (ideal para móvil)
        speedLabel.Text = "Velocidad: " .. speedValue
        
        if speedEnabled and player.Character and player.Character:FindFirstChild("Humanoid") then
            player.Character.Humanoid.WalkSpeed = speedValue
        end
    end
end)

-- ================== OCULTAR PANEL ==================
local hidden = false
hideBtn.MouseButton1Click:Connect(function()
    hidden = not hidden
    if hidden then
        mainFrame:TweenPosition(UDim2.new(-1, 0, 0.1, 0), "Out", "Quad", 0.6, true)
        hideBtn.Text = "▶"
    else
        mainFrame:TweenPosition(UDim2.new(0.03, 0, 0.1, 0), "Out", "Quad", 0.6, true)
        hideBtn.Text = "❌"
    end
end)

print("✅ PANEL MÓVIL FULL CARGADO EN DELTA EXECUTOR")
print("¡Todo optimizado para tocar con el dedo! Usa los botones grandes.")

-- Mensaje final
task.wait(1.5)
print("Panel listo para ti Dereck - ¡Diviértete en móvil!")
