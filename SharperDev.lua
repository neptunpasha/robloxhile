-- 👻 SHARPER DEV v4.6 - PREMIUM
if game.CoreGui:FindFirstChild("SharperDev") then game.CoreGui.SharperDev:Destroy() end
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local TweenService = game:GetService("TweenService")

-- --- [ FOV AYARI ] ---
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.Color = Color3.fromRGB(255, 0, 0)
FOVCircle.Visible = true
FOVCircle.Radius = 100

-- --- [ ULTRA GUI - KOYU TEMA ] ---
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "SharperDev"
ScreenGui.ResetOnSpawn = false

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 650, 0, 450)
Main.Position = UDim2.new(0.5, -325, 0.5, -225)
Main.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
Main.BorderSizePixel = 0
Main.Draggable = true
Main.Active = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 20)

-- Title Bar
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 60)
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
TitleBar.BorderSizePixel = 0
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 20)

local TitleFix = Instance.new("Frame", TitleBar)
TitleFix.Size = UDim2.new(1, 0, 0, 20)
TitleFix.Position = UDim2.new(0, 0, 1, -20)
TitleFix.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
TitleFix.BorderSizePixel = 0

-- Ghost Icon
local GhostIcon = Instance.new("TextLabel", TitleBar)
GhostIcon.Size = UDim2.new(0, 40, 0, 40)
GhostIcon.Position = UDim2.new(0, 200, 0, 10)
GhostIcon.Text = "👻"
GhostIcon.TextSize = 28
GhostIcon.BackgroundTransparency = 1
GhostIcon.Font = Enum.Font.GothamBold

-- Title
local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(0, 180, 0, 40)
Title.Position = UDim2.new(0, 20, 0, 10)
Title.Text = "Sharper Dev"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 24

-- Yuvarlak Minimize Butonu
local MinBtn = Instance.new("TextButton", TitleBar)
MinBtn.Size = UDim2.new(0, 32, 0, 32)
MinBtn.Position = UDim2.new(1, -120, 0, 14)
MinBtn.Text = "−"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 18
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1, 0)

-- Yuvarlak Maximize Butonu
local MaxBtn = Instance.new("TextButton", TitleBar)
MaxBtn.Size = UDim2.new(0, 32, 0, 32)
MaxBtn.Position = UDim2.new(1, -82, 0, 14)
MaxBtn.Text = "□"
MaxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MaxBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
MaxBtn.Font = Enum.Font.GothamBlack
MaxBtn.TextSize = 14
Instance.new("UICorner", MaxBtn).CornerRadius = UDim.new(1, 0)

-- Yuvarlak Close Butonu
local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -44, 0, 14)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 80, 80)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextSize = 18
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

-- Content Frame
local isMinimized = false
local ContentFrame = Instance.new("Frame", Main)
ContentFrame.Size = UDim2.new(1, -40, 1, -80)
ContentFrame.Position = UDim2.new(0, 20, 0, 70)
ContentFrame.BackgroundTransparency = 1

-- Minimize/Close
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    ContentFrame.Visible = not isMinimized
    Main.Size = isMinimized and UDim2.new(0, 650, 0, 60) or UDim2.new(0, 650, 0, 450)
    MinBtn.Text = isMinimized and "+" or "−"
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    FOVCircle:Remove()
    for _, esp in pairs(ESPObjects or {}) do
        if esp.Box then esp.Box:Remove() end
        if esp.BoxOutline then esp.BoxOutline:Remove() end
        if esp.Name then esp.Name:Remove() end
        if esp.HealthBar then esp.HealthBar:Remove() end
        if esp.HealthBarBG then esp.HealthBarBG:Remove() end
        if esp.Tracer then esp.Tracer:Remove() end
        if esp.HeadCircle then esp.HeadCircle:Remove() end
        if esp.Distance then esp.Distance:Remove() end
    end
    StopFly()
end)

-- --- [ AYARLAR ] ---
local Config = {
    ESP = false, Wallhack = false, AimLock = false, Fly = false,
    Speed = false, Jump = false, NoCoil = false, WallBang = false,
    SpeedJump = false, Immortality = false, GodMode = false, SpinBot = false,
    FOV = 100, FlySpeed = 100, SpeedValue = 100, JumpValue = 100,
    TeamCheck = true, AimSmoothness = 0.15
}

local ESPObjects = {}
local FlyBodyVelocity, FlyBodyGyro, FlyConnection

-- --- [ TOGGLE SWITCH ] ---
local function AddToggle(text, x, y, key)
    local frame = Instance.new("Frame", ContentFrame)
    frame.Size = UDim2.new(0, 200, 0, 30)
    frame.Position = UDim2.new(0, x, 0, y)
    frame.BackgroundTransparency = 1
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0, 100, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Toggle Switch (Yuvarlak) - Sağda
    local switch = Instance.new("Frame", frame)
    switch.Size = UDim2.new(0, 44, 0, 24)
    switch.Position = UDim2.new(0, 110, 0.5, -12)
    switch.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    Instance.new("UICorner", switch).CornerRadius = UDim.new(0, 12)
    
    local dot = Instance.new("Frame", switch)
    dot.Size = UDim2.new(0, 20, 0, 20)
    dot.Position = UDim2.new(0, 2, 0.5, -10)
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 10)
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0, 44, 0, 24)
    btn.Position = UDim2.new(0, 110, 0.5, -12)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    
    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        if Config[key] then
            switch.BackgroundColor3 = Color3.fromRGB(60, 150, 255) -- Mavi
            dot:TweenPosition(UDim2.new(0, 22, 0.5, -10), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        else
            switch.BackgroundColor3 = Color3.fromRGB(80, 80, 90) -- Gri
            dot:TweenPosition(UDim2.new(0, 2, 0.5, -10), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        end
    end)
    
    return frame
end

-- --- [ SLIDER KUTUSU ] ---
local function AddSliderBox(title, x, y, configKey, min, max, step)
    local frame = Instance.new("Frame", ContentFrame)
    frame.Size = UDim2.new(0, 140, 0, 80)
    frame.Position = UDim2.new(0, x, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 15)
    
    -- Title bar
    local titleBar = Instance.new("Frame", frame)
    titleBar.Size = UDim2.new(1, -20, 0, 22)
    titleBar.Position = UDim2.new(0, 10, 0, 8)
    titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 8)
    
    local titleLabel = Instance.new("TextLabel", titleBar)
    titleLabel.Size = UDim2.new(1, 0, 1, 0)
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 12
    
    -- Value
    local valueLabel = Instance.new("TextLabel", frame)
    valueLabel.Size = UDim2.new(1, 0, 0, 25)
    valueLabel.Position = UDim2.new(0, 0, 0, 32)
    valueLabel.Text = tostring(Config[configKey])
    valueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Font = Enum.Font.GothamBlack
    valueLabel.TextSize = 20
    
    -- Minus Button
    local minus = Instance.new("TextButton", frame)
    minus.Size = UDim2.new(0, 28, 0, 28)
    minus.Position = UDim2.new(0, 15, 0, 50)
    minus.Text = "−"
    minus.TextColor3 = Color3.fromRGB(255, 255, 255)
    minus.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    minus.Font = Enum.Font.GothamBlack
    minus.TextSize = 16
    Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 8)
    
    -- Plus Button
    local plus = Instance.new("TextButton", frame)
    plus.Size = UDim2.new(0, 28, 0, 28)
    plus.Position = UDim2.new(1, -43, 0, 50)
    plus.Text = "+"
    plus.TextColor3 = Color3.fromRGB(255, 255, 255)
    plus.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    plus.Font = Enum.Font.GothamBlack
    plus.TextSize = 16
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 8)
    
    minus.MouseButton1Click:Connect(function() 
        Config[configKey] = math.max(min, Config[configKey] - step)
        valueLabel.Text = tostring(Config[configKey])
    end)
    
    plus.MouseButton1Click:Connect(function() 
        Config[configKey] = math.min(max, Config[configKey] + step)
        valueLabel.Text = tostring(Config[configKey])
    end)
end

-- --- [ CONTACT US BÖLÜMÜ ] ---
local function AddContactUs(x, y)
    local frame = Instance.new("Frame", ContentFrame)
    frame.Size = UDim2.new(0, 200, 0, 100)
    frame.Position = UDim2.new(0, x, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 15)
    
    -- Title
    local titleBar = Instance.new("Frame", frame)
    titleBar.Size = UDim2.new(1, -20, 0, 22)
    titleBar.Position = UDim2.new(0, 10, 0, 8)
    titleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 8)
    
    local titleLabel = Instance.new("TextLabel", titleBar)
    titleLabel.Size = UDim2.new(1, 0, 1, 0)
    titleLabel.Text = "Contact Us"
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.GothamBlack
    titleLabel.TextSize = 12
    
    -- Instagram Button (Gradient)
    local instaBtn = Instance.new("TextButton", frame)
    instaBtn.Size = UDim2.new(0, 50, 0, 50)
    instaBtn.Position = UDim2.new(0, 30, 0, 40)
    instaBtn.Text = "📷"
    instaBtn.TextSize = 28
    instaBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 150)
    Instance.new("UICorner", instaBtn).CornerRadius = UDim.new(0, 12)
    
    -- Discord Button
    local discordBtn = Instance.new("TextButton", frame)
    discordBtn.Size = UDim2.new(0, 50, 0, 50)
    discordBtn.Position = UDim2.new(0, 110, 0, 40)
    discordBtn.Text = "💬"
    discordBtn.TextSize = 28
    discordBtn.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
    Instance.new("UICorner", discordBtn).CornerRadius = UDim.new(0, 12)
end

-- --- [ LAYOUT ] ---
-- Sol Sütun - Toggles
AddToggle("Esp", 0, 0, "ESP")
AddToggle("Wallhack", 0, 35, "Wallhack")
AddToggle("Aim Lock", 0, 70, "AimLock")
AddToggle("Fly", 0, 105, "Fly")
AddToggle("Speed", 0, 140, "Speed")
AddToggle("Jump", 0, 175, "Jump")
AddToggle("NoCoil", 0, 210, "NoCoil")
AddToggle("WallBang", 0, 245, "WallBang")
AddToggle("Speed & Jump", 0, 280, "SpeedJump")
AddToggle("Immortality", 0, 315, "Immortality")
AddToggle("God Mode", 0, 350, "GodMode")

-- Orta Sütun - Sliders
AddSliderBox("FOV", 220, 0, "FOV", 20, 300, 20)
AddSliderBox("FLY", 220, 90, "FlySpeed", 10, 200, 10)
AddSliderBox("SPEED", 220, 180, "SpeedValue", 20, 200, 10)
AddSliderBox("JUMP", 220, 270, "JumpValue", 20, 200, 10)

-- Sağ Sütun - Contact Us
AddContactUs(380, 0)

-- --- [ ESP FONKSİYONLARI ] ---
local function CreateESP(player)
    if player == LocalPlayer then return nil end
    
    local esp = {
        Box = Drawing.new("Square"),
        BoxOutline = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        Distance = Drawing.new("Text"),
        HealthBar = Drawing.new("Square"),
        HealthBarBG = Drawing.new("Square"),
        Tracer = Drawing.new("Line"),
        HeadCircle = Drawing.new("Circle")
    }
    
    esp.Box.Visible = false
    esp.Box.Thickness = 1
    esp.Box.Filled = false
    esp.Box.Color = Color3.fromRGB(255, 0, 0)
    
    esp.BoxOutline.Visible = false
    esp.BoxOutline.Thickness = 3
    esp.BoxOutline.Filled = false
    esp.BoxOutline.Color = Color3.fromRGB(0, 0, 0)
    
    esp.Name.Visible = false
    esp.Name.Size = 13
    esp.Name.Center = true
    esp.Name.Outline = true
    esp.Name.Color = Color3.fromRGB(255, 255, 255)
    
    esp.Distance.Visible = false
    esp.Distance.Size = 11
    esp.Distance.Center = true
    esp.Distance.Outline = true
    esp.Distance.Color = Color3.fromRGB(200, 200, 200)
    
    esp.HealthBar.Visible = false
    esp.HealthBar.Filled = true
    esp.HealthBarBG.Visible = false
    esp.HealthBarBG.Filled = true
    esp.HealthBarBG.Color = Color3.fromRGB(50, 50, 50)
    
    esp.Tracer.Visible = false
    esp.Tracer.Thickness = 1
    esp.Tracer.Color = Color3.fromRGB(255, 0, 0)
    
    esp.HeadCircle.Visible = false
    esp.HeadCircle.Thickness = 2
    esp.HeadCircle.NumSides = 32
    esp.HeadCircle.Color = Color3.fromRGB(255, 0, 0)
    
    return esp
end

local function UpdateESP()
    for player, esp in pairs(ESPObjects) do
        esp.Box.Visible = false
        esp.BoxOutline.Visible = false
        esp.Name.Visible = false
        esp.Distance.Visible = false
        esp.HealthBar.Visible = false
        esp.HealthBarBG.Visible = false
        esp.Tracer.Visible = false
        esp.HeadCircle.Visible = false
    end
    
    if not Config.ESP and not Config.Wallhack then return end
    
    local localChar = LocalPlayer.Character
    if not localChar then return end
    local localRoot = localChar:FindFirstChild("HumanoidRootPart")
    if not localRoot then return end
    local localPos = localRoot.Position
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local skip = Config.TeamCheck and player.Team == LocalPlayer.Team
            
            if not skip then
                local char = player.Character
                if char then
                    local root = char:FindFirstChild("HumanoidRootPart")
                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                    local head = char:FindFirstChild("Head")
                    
                    if root and humanoid and humanoid.Health > 0 and head then
                        if not ESPObjects[player] then
                            ESPObjects[player] = CreateESP(player)
                        end
                        
                        local esp = ESPObjects[player]
                        local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
                        local headPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
                        local legPos = Camera:WorldToViewportPoint(root.Position - Vector3.new(0, 3, 0))
                        
                        if onScreen or Config.Wallhack then
                            local height = math.abs(headPos.Y - legPos.Y)
                            local width = height * 0.6
                            local distance = (root.Position - localPos).Magnitude
                            
                            esp.Box.Visible = true
                            esp.BoxOutline.Visible = true
                            esp.Box.Size = Vector2.new(width, height)
                            esp.Box.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                            esp.BoxOutline.Size = Vector2.new(width, height)
                            esp.BoxOutline.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                            
                            esp.Name.Visible = true
                            esp.Name.Position = Vector2.new(pos.X, pos.Y - height/2 - 20)
                            esp.Name.Text = player.Name
                            
                            esp.Distance.Visible = true
                            esp.Distance.Position = Vector2.new(pos.X, pos.Y + height/2 + 5)
                            esp.Distance.Text = string.format("%.0fm", distance/3)
                            
                            local hp = humanoid.Health / humanoid.MaxHealth
                            local barHeight = height * hp
                            esp.HealthBarBG.Visible = true
                            esp.HealthBar.Visible = true
                            esp.HealthBarBG.Size = Vector2.new(4, height)
                            esp.HealthBarBG.Position = Vector2.new(pos.X - width/2 - 10, pos.Y - height/2)
                            esp.HealthBar.Size = Vector2.new(4, barHeight)
                            esp.HealthBar.Position = Vector2.new(pos.X - width/2 - 10, pos.Y + height/2 - barHeight)
                            esp.HealthBar.Color = Color3.fromRGB(255 * (1-hp), 255 * hp, 0)
                            
                            esp.Tracer.Visible = true
                            esp.Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                            esp.Tracer.To = Vector2.new(pos.X, pos.Y + height/2)
                            
                            local headScreen = Camera:WorldToViewportPoint(head.Position)
                            esp.HeadCircle.Visible = true
                            esp.HeadCircle.Position = Vector2.new(headScreen.X, headScreen.Y)
                            esp.HeadCircle.Radius = width * 0.3
                        end
                    end
                end
            end
        end
    end
end

-- --- [ AIM FONKSİYONLARI ] ---
local function GetClosest()
    local target = nil
    local dist = Config.FOV
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LocalPlayer and v.Character and v.Character:FindFirstChild("Head") then
            local humanoid = v.Character:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health > 0 then
                local skip = Config.TeamCheck and v.Team == LocalPlayer.Team
                
                if not skip then
                    local pos, onScreen = Camera:WorldToViewportPoint(v.Character.Head.Position)
                    if onScreen or Config.WallBang then
                        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                        if mag < dist then
                            if not Config.WallBang then
                                local ray = Ray.new(Camera.CFrame.Position, (v.Character.Head.Position - Camera.CFrame.Position).Unit * 1000)
                                local hit = workspace:FindPartOnRayWithIgnoreList(ray, {LocalPlayer.Character, v.Character})
                                if hit then skip = true end
                            end
                            if not skip then
                                dist = mag
                                target = v
                            end
                        end
                    end
                end
            end
        end
    end
    return target
end

-- --- [ FLY FONKSİYONLARI ] ---
local function StartFly()
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    FlyBodyGyro = Instance.new("BodyGyro", root)
    FlyBodyGyro.P = 9e4
    FlyBodyGyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    FlyBodyGyro.CFrame = root.CFrame
    
    FlyBodyVelocity = Instance.new("BodyVelocity", root)
    FlyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
    FlyBodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    
    FlyConnection = RunService.RenderStepped:Connect(function()
        if not Config.Fly then return end
        local camCF = Camera.CFrame
        local moveDir = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camCF.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camCF.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.new(0, 1, 0) end
        
        if moveDir.Magnitude > 0 then moveDir = moveDir.Unit * Config.FlySpeed end
        
        FlyBodyVelocity.Velocity = moveDir
        FlyBodyGyro.CFrame = camCF
    end)
end

function StopFly()
    if FlyConnection then FlyConnection:Disconnect() FlyConnection = nil end
    if FlyBodyVelocity then FlyBodyVelocity:Destroy() FlyBodyVelocity = nil end
    if FlyBodyGyro then FlyBodyGyro:Destroy() FlyBodyGyro = nil end
end

-- --- [ MOVEMENT FONKSİYONLARI ] ---
local function UpdateMovement()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    if Config.Speed or Config.SpeedJump then
        humanoid.WalkSpeed = Config.SpeedValue
    else
        humanoid.WalkSpeed = 16
    end
    
    if Config.Fly and not FlyBodyVelocity then
        StartFly()
    elseif not Config.Fly and FlyBodyVelocity then
        StopFly()
    end
    
    if Config.NoCoil then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
    
    if Config.GodMode or Config.Immortality then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
    
    -- Jump Power
    if Config.Jump or Config.SpeedJump then
        humanoid.JumpPower = Config.JumpValue
    else
        humanoid.JumpPower = 50
    end
end

-- --- [ MAIN LOOP ] ---
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and not ESPObjects[player] then
        ESPObjects[player] = CreateESP(player)
    end
end

Players.PlayerAdded:Connect(function(player)
    if player ~= LocalPlayer and not ESPObjects[player] then
        ESPObjects[player] = CreateESP(player)
    end
end)

RunService.RenderStepped:Connect(function()
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Radius = Config.FOV
    FOVCircle.Visible = Config.AimLock or Config.ESP or Config.Wallhack
    
    UpdateESP()
    UpdateMovement()
    
    local target = GetClosest()
    if target and target.Character and target.Character:FindFirstChild("Head") then
        local targetHead = target.Character.Head.Position
        
        if Config.AimLock and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetHead)
        end
    end
end)

-- Cleanup
Players.PlayerRemoving:Connect(function(player)
    if ESPObjects[player] then
        local esp = ESPObjects[player]
        if esp.Box then esp.Box:Remove() end
        if esp.BoxOutline then esp.BoxOutline:Remove() end
        if esp.Name then esp.Name:Remove() end
        if esp.Distance then esp.Distance:Remove() end
        if esp.HealthBar then esp.HealthBar:Remove() end
        if esp.HealthBarBG then esp.HealthBarBG:Remove() end
        if esp.Tracer then esp.Tracer:Remove() end
        if esp.HeadCircle then esp.HeadCircle:Remove() end
        ESPObjects[player] = nil
    end
end)

-- Hide/Show with Minus key
UserInputService.InputBegan:Connect(function(i) 
    if i.KeyCode == Enum.KeyCode.Minus then 
        Main.Visible = not Main.Visible 
    end 
end)

-- --- [ CTRL + CLICK TELEPORT ] ---
local CtrlClickEnabled = true
local mouse = LocalPlayer:GetMouse()

mouse.Button1Down:Connect(function()
    if CtrlClickEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        local char = LocalPlayer.Character
        if not char then return end
        
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        
        -- Mouse'un işaret ettiği yeri bul
        local targetPos = mouse.Hit.Position
        
        -- Yerin üzerine ışınlan (yerin içine saplanmamak için)
        root.CFrame = CFrame.new(targetPos + Vector3.new(0, 3, 0))
        
        -- Bildirim
        print("[SharperDev] Teleported to:", targetPos)
    end
end)
