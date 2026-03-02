-- 👻 SHARPER DEV v4.6 - PREMIUM (v15)
if game.CoreGui:FindFirstChild("MidnightV14") then game.CoreGui.MidnightV14:Destroy() end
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

-- --- [ ULTRA GUI - BEYAZ TEMA ] ---
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "MidnightV14"
ScreenGui.ResetOnSpawn = false

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 500, 0, 600)
Main.Position = UDim2.new(0.5, -250, 0.5, -300)
Main.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Main.BorderSizePixel = 0
Main.Draggable = true
Main.Active = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

-- Shadow
local Shadow = Instance.new("ImageLabel", Main)
Shadow.Size = UDim2.new(1, 40, 1, 40)
Shadow.Position = UDim2.new(0, -20, 0, -20)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://5028857084"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.75

-- Gri border
local Border = Instance.new("UIStroke", Main)
Border.Color = Color3.fromRGB(220, 220, 220)
Border.Thickness = 2
Border.Transparency = 0.4

-- Title Bar
local TitleBar = Instance.new("Frame", Main)
TitleBar.Size = UDim2.new(1, 0, 0, 70)
TitleBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TitleBar.BorderSizePixel = 0
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 16)

local TitleFix = Instance.new("Frame", TitleBar)
TitleFix.Size = UDim2.new(1, 0, 0, 20)
TitleFix.Position = UDim2.new(0, 0, 1, -20)
TitleFix.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TitleFix.BorderSizePixel = 0

-- Ghost Icon
local GhostIcon = Instance.new("TextLabel", TitleBar)
GhostIcon.Size = UDim2.new(0, 50, 0, 50)
GhostIcon.Position = UDim2.new(0, 20, 0, 10)
GhostIcon.Text = "👻"
GhostIcon.TextSize = 32
GhostIcon.BackgroundTransparency = 1
GhostIcon.Font = Enum.Font.GothamBold

-- Title
local Title = Instance.new("TextLabel", TitleBar)
Title.Size = UDim2.new(0, 200, 0, 28)
Title.Position = UDim2.new(0, 75, 0, 12)
Title.Text = "Sharper Dev"
Title.TextColor3 = Color3.fromRGB(50, 50, 50)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22

local SubTitle = Instance.new("TextLabel", TitleBar)
SubTitle.Size = UDim2.new(0, 120, 0, 18)
SubTitle.Position = UDim2.new(0, 75, 0, 38)
SubTitle.Text = "v4.6 Premium"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 150)
SubTitle.BackgroundTransparency = 1
SubTitle.Font = Enum.Font.GothamBold
SubTitle.TextSize = 11

-- Yuvarlak Minimize Butonu
local MinBtn = Instance.new("TextButton", TitleBar)
MinBtn.Size = UDim2.new(0, 32, 0, 32)
MinBtn.Position = UDim2.new(1, -80, 0, 19)
MinBtn.Text = "−"
MinBtn.TextColor3 = Color3.fromRGB(100, 100, 100)
MinBtn.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
MinBtn.Font = Enum.Font.GothamBlack
MinBtn.TextSize = 18
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1, 0)

-- Yuvarlak Close Butonu
local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Size = UDim2.new(0, 32, 0, 32)
CloseBtn.Position = UDim2.new(1, -42, 0, 19)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 80, 80)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextSize = 14
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

-- Content Frame
local isMinimized = false
local ContentFrame = Instance.new("Frame", Main)
ContentFrame.Size = UDim2.new(1, -40, 1, -90)
ContentFrame.Position = UDim2.new(0, 20, 0, 80)
ContentFrame.BackgroundTransparency = 1

-- Minimize/Close
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    ContentFrame.Visible = not isMinimized
    Main.Size = isMinimized and UDim2.new(0, 500, 0, 70) or UDim2.new(0, 500, 0, 600)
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
    Aimlock = false, Aimbot = false, SilentAim = false, Wallbang = false,
    ESP = false, ESPBox = true, ESPName = true, ESPHealth = true,
    ESPDistance = true, ESPTracer = true, ESPHeadDot = true,
    ESPChams = false, ESPRainbow = false, ESPColor = Color3.fromRGB(255, 0, 0),
    ESPFilter = "None", ESPMaxDistance = 1000,
    Speed = false, SpeedValue = 100, Fly = false, FlySpeed = 50,
    Noclip = false, BunnyHop = false, InfiniteJump = false,
    GodMode = false, InfiniteArmor = false, InfiniteAmmo = false,
    RapidFire = false, NoRecoil = false, TriggerBot = false,
    TeamCheck = true, FOV = 100, AimSmoothness = 0.15
}

local ESPObjects = {}
local ChamsObjects = {}
local FlyBodyVelocity, FlyBodyGyro, FlyConnection

-- Rainbow Color
local function GetRainbowColor()
    local hue = (tick() % 5) / 5
    return Color3.fromHSV(hue, 1, 1)
end

-- --- [ BEYAZ TEMA TOGGLE ] ---
local function AddToggle(text, x, y, key)
    local btn = Instance.new("TextButton", ContentFrame)
    btn.Size = UDim2.new(0, 210, 0, 36)
    btn.Position = UDim2.new(0, x, 0, y)
    btn.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
    btn.Text = ""
    btn.AutoButtonColor = false
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 18)
    
    local label = Instance.new("TextLabel", btn)
    label.Size = UDim2.new(0, 130, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(70, 70, 70)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Toggle Switch (Yuvarlak) - Sağda
    local switch = Instance.new("Frame", btn)
    switch.Size = UDim2.new(0, 44, 0, 24)
    switch.Position = UDim2.new(1, -52, 0.5, -12)
    switch.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    Instance.new("UICorner", switch).CornerRadius = UDim.new(0, 12)
    
    local dot = Instance.new("Frame", switch)
    dot.Size = UDim2.new(0, 20, 0, 20)
    dot.Position = UDim2.new(0, 2, 0.5, -10)
    dot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", dot).CornerRadius = UDim.new(0, 10)
    
    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        if Config[key] then
            switch.BackgroundColor3 = Color3.fromRGB(80, 200, 120) -- Yeşil
            dot:TweenPosition(UDim2.new(0, 22, 0.5, -10), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        else
            switch.BackgroundColor3 = Color3.fromRGB(200, 200, 200) -- Gri
            dot:TweenPosition(UDim2.new(0, 2, 0.5, -10), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
        end
    end)
    
    return btn
end

-- --- [ BEYAZ TEMA SLIDER ] ---
local function AddSlider(text, x, y, configKey, min, max, step)
    local frame = Instance.new("Frame", ContentFrame)
    frame.Size = UDim2.new(0, 210, 0, 55)
    frame.Position = UDim2.new(0, x, 0, y)
    frame.BackgroundColor3 = Color3.fromRGB(235, 235, 235)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0.5, 0, 0, 20)
    label.Position = UDim2.new(0, 12, 0, 6)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(70, 70, 70)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 11
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Değer göstergesi (ortada)
    local valueLabel = Instance.new("TextLabel", frame)
    valueLabel.Size = UDim2.new(0, 40, 0, 20)
    valueLabel.Position = UDim2.new(0.5, -20, 0, 6)
    valueLabel.Text = tostring(Config[configKey])
    valueLabel.TextColor3 = Color3.fromRGB(100, 100, 100)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 11
    valueLabel.TextXAlignment = Enum.TextXAlignment.Center
    
    -- Minus Button (Sol)
    local minus = Instance.new("TextButton", frame)
    minus.Size = UDim2.new(0, 30, 0, 30)
    minus.Position = UDim2.new(0, 12, 0, 22)
    minus.Text = "−"
    minus.TextColor3 = Color3.fromRGB(255, 255, 255)
    minus.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    minus.Font = Enum.Font.GothamBlack
    minus.TextSize = 16
    Instance.new("UICorner", minus).CornerRadius = UDim.new(0, 6)
    
    -- Plus Button (Sağ)
    local plus = Instance.new("TextButton", frame)
    plus.Size = UDim2.new(0, 30, 0, 30)
    plus.Position = UDim2.new(1, -42, 0, 22)
    plus.Text = "+"
    plus.TextColor3 = Color3.fromRGB(255, 255, 255)
    plus.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    plus.Font = Enum.Font.GothamBlack
    plus.TextSize = 16
    Instance.new("UICorner", plus).CornerRadius = UDim.new(0, 6)
    
    minus.MouseButton1Click:Connect(function() 
        Config[configKey] = math.max(min, Config[configKey] - step)
        valueLabel.Text = tostring(Config[configKey])
    end)
    
    plus.MouseButton1Click:Connect(function() 
        Config[configKey] = math.min(max, Config[configKey] + step)
        valueLabel.Text = tostring(Config[configKey])
    end)
end

-- --- [ BÖLÜM BAŞLIKLARI ] ---
local function AddSectionTitle(text, icon, x, y)
    local frame = Instance.new("Frame", ContentFrame)
    frame.Size = UDim2.new(0, 210, 0, 25)
    frame.Position = UDim2.new(0, x, 0, y)
    frame.BackgroundTransparency = 1
    
    local iconLabel = Instance.new("TextLabel", frame)
    iconLabel.Size = UDim2.new(0, 20, 0, 20)
    iconLabel.Position = UDim2.new(0, 0, 0, 2)
    iconLabel.Text = icon
    iconLabel.TextSize = 14
    iconLabel.BackgroundTransparency = 1
    iconLabel.Font = Enum.Font.GothamBold
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, -25, 1, 0)
    label.Position = UDim2.new(0, 22, 0, 0)
    label.Text = text
    label.TextColor3 = Color3.fromRGB(120, 120, 120)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBlack
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
end

-- --- [ LAYOUT - SOL SÜTUN ] ---
AddSectionTitle("COMBAT", "🔫", 0, 0)
AddToggle("ESP", 0, 25, "ESP")
AddToggle("Aimbot", 0, 66, "Aimbot")
AddToggle("Aimlock", 0, 107, "Aimlock")
AddToggle("Silent Aim", 0, 148, "SilentAim")
AddToggle("Wallbang", 0, 189, "Wallbang")
AddToggle("TriggerBot", 0, 230, "TriggerBot")

AddSectionTitle("SETTINGS", "⚙️", 0, 275)
AddSlider("FOV", 0, 300, "FOV", 20, 300, 20)
AddSlider("Smooth", 0, 365, "AimSmoothness", 5, 50, 5)

AddSectionTitle("DEFENSE", "🛡️", 0, 430)
AddToggle("God Mode", 0, 455, "GodMode")
AddToggle("Infinite Armor", 0, 496, "InfiniteArmor")

-- --- [ LAYOUT - SAĞ SÜTUN ] ---
AddSectionTitle("MOVEMENT", "🏃", 240, 0)
AddToggle("Speed", 240, 25, "Speed")
AddToggle("Fly", 240, 66, "Fly")
AddToggle("Noclip", 240, 107, "Noclip")
AddToggle("Bunny Hop", 240, 148, "BunnyHop")
AddToggle("Infinite Jump", 240, 189, "InfiniteJump")

AddSectionTitle("STATS", "⚡", 240, 234)
AddSlider("Speed Value", 240, 259, "SpeedValue", 20, 200, 10)
AddSlider("Fly Speed", 240, 324, "FlySpeed", 10, 100, 10)

AddSectionTitle("COMBAT+", "🔥", 240, 389)
AddToggle("Infinite Ammo", 240, 414, "InfiniteAmmo")
AddToggle("Rapid Fire", 240, 455, "RapidFire")
AddToggle("No Recoil", 240, 496, "NoRecoil")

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
    esp.Box.Color = Config.ESPColor
    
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
    esp.Tracer.Color = Config.ESPColor
    
    esp.HeadCircle.Visible = false
    esp.HeadCircle.Thickness = 2
    esp.HeadCircle.NumSides = 32
    esp.HeadCircle.Color = Config.ESPColor
    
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
    
    if not Config.ESP then return end
    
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
                        
                        if onScreen then
                            local height = math.abs(headPos.Y - legPos.Y)
                            local width = height * 0.6
                            local distance = (root.Position - localPos).Magnitude
                            
                            esp.Box.Visible = true
                            esp.BoxOutline.Visible = true
                            esp.Box.Size = Vector2.new(width, height)
                            esp.Box.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                            esp.BoxOutline.Size = Vector2.new(width, height)
                            esp.BoxOutline.Position = Vector2.new(pos.X - width/2, pos.Y - height/2)
                            esp.Box.Color = Config.ESPColor
                            
                            esp.Name.Visible = true
                            esp.Name.Position = Vector2.new(pos.X, pos.Y - height/2 - 20)
                            esp.Name.Text = player.Name
                            esp.Name.Color = Config.ESPColor
                            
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
                            esp.Tracer.Color = Config.ESPColor
                            
                            local headScreen = Camera:WorldToViewportPoint(head.Position)
                            esp.HeadCircle.Visible = true
                            esp.HeadCircle.Position = Vector2.new(headScreen.X, headScreen.Y)
                            esp.HeadCircle.Radius = width * 0.3
                            esp.HeadCircle.Color = Config.ESPColor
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
                    if onScreen or Config.Wallbang then
                        local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                        if mag < dist then
                            if not Config.Wallbang then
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
    
    if Config.Speed then
        humanoid.WalkSpeed = Config.SpeedValue
    else
        humanoid.WalkSpeed = 16
    end
    
    if Config.Fly and not FlyBodyVelocity then
        StartFly()
    elseif not Config.Fly and FlyBodyVelocity then
        StopFly()
    end
    
    if Config.Noclip then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
    
    if Config.GodMode then
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end

-- --- [ COMBAT FONKSİYONLARI ] ---
local lastTrigger = 0
local function UpdateTriggerBot()
    if not Config.TriggerBot then return end
    local target = GetClosest()
    if target and target.Character and target.Character:FindFirstChild("Head") then
        local now = tick()
        if now - lastTrigger > 0.12 then
            lastTrigger = now
            local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool then tool:Activate() end
        end
    end
end

local lastBhop = 0
local function UpdateBunnyHop()
    if not Config.BunnyHop then return end
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end
    
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) and humanoid.FloorMaterial ~= Enum.Material.Air then
        local now = tick()
        if now - lastBhop > 0.04 then
            lastBhop = now
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if Config.InfiniteJump and input.KeyCode == Enum.KeyCode.Space then
        local char = LocalPlayer.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
        end
    end
end)

local function UpdateInfiniteAmmo()
    if not Config.InfiniteAmmo then return end
    local char = LocalPlayer.Character
    if not char then return end
    
    for _, obj in pairs(char:GetDescendants()) do
        if obj:IsA("Tool") then
            local ammo = obj:FindFirstChild("Ammo")
            if ammo and ammo:IsA("IntValue") then ammo.Value = 999 end
            local storedAmmo = obj:FindFirstChild("StoredAmmo")
            if storedAmmo and storedAmmo:IsA("IntValue") then storedAmmo.Value = 999 end
        end
    end
end

local function UpdateInfiniteArmor()
    if not Config.InfiniteArmor then return end
    local char = LocalPlayer.Character
    if not char then return end
    
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.Health < humanoid.MaxHealth then
        humanoid.Health = humanoid.MaxHealth
    end
end

local function UpdateNoRecoil()
    if not Config.NoRecoil then return end
    local char = LocalPlayer.Character
    if not char then return end
    
    for _, obj in pairs(char:GetDescendants()) do
        if obj:IsA("Tool") then
            local toolConfig = obj:FindFirstChild("Configuration")
            if toolConfig then
                local recoil = toolConfig:FindFirstChild("Recoil")
                if recoil then recoil.Value = 0 end
            end
        end
    end
end

local lastRapidFire = 0
local function UpdateRapidFire()
    if not Config.RapidFire then return end
    local char = LocalPlayer.Character
    if not char then return end
    
    local tool = char:FindFirstChildOfClass("Tool")
    if tool and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
        local now = tick()
        if now - lastRapidFire > 0.03 then
            lastRapidFire = now
            tool:Activate()
        end
    end
end

-- --- [ CHAMS FONKSİYONLARI ] ---
local function CreateChams(player)
    if player == LocalPlayer then return nil end
    
    local chams = {}
    local function setupHighlight(character)
        if not character then return end
        
        local highlight = Instance.new("Highlight")
        highlight.Name = "MidnightChams"
        highlight.Adornee = character
        highlight.FillColor = Config.ESPColor
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Parent = character
        
        table.insert(chams, highlight)
    end
    
    if player.Character then
        setupHighlight(player.Character)
    end
    
    player.CharacterAdded:Connect(function(char)
        setupHighlight(char)
    end)
    
    return chams
end

local function UpdateChams()
    if not Config.ESPChams then
        for player, chams in pairs(ChamsObjects) do
            for _, highlight in pairs(chams) do
                if highlight and highlight.Parent then
                    highlight:Destroy()
                end
            end
        end
        ChamsObjects = {}
        return
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local skip = Config.TeamCheck and player.Team == LocalPlayer.Team
            
            if not skip and player.Character then
                if not ChamsObjects[player] then
                    ChamsObjects[player] = CreateChams(player)
                end
                
                for _, highlight in pairs(ChamsObjects[player] or {}) do
                    if highlight and highlight.Parent then
                        highlight.FillColor = Config.ESPColor
                    end
                end
            end
        end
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

-- Rainbow Color Update
local lastColorUpdate = 0
RunService.RenderStepped:Connect(function()
    if Config.ESPRainbow then
        local now = tick()
        if now - lastColorUpdate > 0.05 then
            lastColorUpdate = now
            Config.ESPColor = GetRainbowColor()
            FOVCircle.Color = Config.ESPColor
        end
    else
        FOVCircle.Color = Color3.fromRGB(255, 0, 0)
    end
    
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    FOVCircle.Radius = Config.FOV
    FOVCircle.Visible = Config.Aimlock or Config.Aimbot or Config.ESP
    
    UpdateESP()
    UpdateChams()
    UpdateMovement()
    UpdateTriggerBot()
    UpdateBunnyHop()
    UpdateNoRecoil()
    UpdateInfiniteAmmo()
    UpdateInfiniteArmor()
    UpdateRapidFire()
    
    local target = GetClosest()
    if target and target.Character and target.Character:FindFirstChild("Head") then
        local targetHead = target.Character.Head.Position
        
        if Config.Aimlock and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetHead)
        end
        
        if Config.Aimbot then
            local smoothValue = Config.AimSmoothness / 100
            local targetCFrame = CFrame.new(Camera.CFrame.Position, targetHead)
            Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, smoothValue)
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
    
    if ChamsObjects[player] then
        for _, highlight in pairs(ChamsObjects[player]) do
            if highlight and highlight.Parent then
                highlight:Destroy()
            end
        end
        ChamsObjects[player] = nil
    end
end)

-- Hide/Show with Minus key
UserInputService.InputBegan:Connect(function(i) 
    if i.KeyCode == Enum.KeyCode.Minus then 
        Main.Visible = not Main.Visible 
    end 
end)
