-- Mobile Steal Brain Rot Script (No Visual GUI)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Ждём персонажа
repeat wait() until LocalPlayer.Character
local Character = LocalPlayer.Character
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

-- Функции
local Noclip = false
local HighJump = false
local SpeedHack = false
local FlyMode = false
local GodMode = false
local InfJump = false

-- Noclip (проход сквозь стены)
game:GetService("RunService").Stepped:Connect(function()
    if Noclip and Character then
        for _, v in pairs(Character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide == true then
                v.CanCollide = false
            end
        end
    end
end)

-- High Jump (высокий прыжок)
Humanoid.JumpPower = 50
Humanoid.JumpPower = HighJump and 150 or 50

-- Speed Hack (скорость)
Humanoid.WalkSpeed = SpeedHack and 50 or 16

-- Fly Mode
local flyConnection
flyConnection = RunService.RenderStepped:Connect(function()
    if FlyMode and Character and HumanoidRootPart then
        Humanoid.PlatformStand = true
        local velo = Vector3.new(0, 0, 0)
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            velo = velo + Camera.CFrame.LookVector * 50
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            velo = velo - Camera.CFrame.LookVector * 50
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            velo = velo - Camera.CFrame.RightVector * 50
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            velo = velo + Camera.CFrame.RightVector * 50
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            velo = velo + Vector3.new(0, 50, 0)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            velo = velo - Vector3.new(0, 50, 0)
        end
        
        HumanoidRootPart.Velocity = velo
    else
        Humanoid.PlatformStand = false
    end
end)

-- God Mode
Humanoid.MaxHealth = GodMode and math.huge or 100
Humanoid.Health = GodMode and math.huge or 100

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if InfJump and Character and Humanoid then
        Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Мобильные кнопки (активация через чат или кнопки на экране)
local MobileButtons = Instance.new("ScreenGui")
MobileButtons.Parent = game.CoreGui
MobileButtons.Name = "MobileHack"

-- Кнопка Noclip
local NoclipBtn = Instance.new("TextButton")
NoclipBtn.Parent = MobileButtons
NoclipBtn.Position = UDim2.new(0.02, 0, 0.8, 0)
NoclipBtn.Size = UDim2.new(0, 60, 0, 40)
NoclipBtn.Text = "WALL"
NoclipBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
NoclipBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
NoclipBtn.BorderSizePixel = 0
NoclipBtn.TextSize = 10
NoclipBtn.BackgroundTransparency = 0.7
NoclipBtn.MouseButton1Click:Connect(function()
    Noclip = not Noclip
    NoclipBtn.TextColor3 = Noclip and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Кнопка High Jump
local JumpBtn = Instance.new("TextButton")
JumpBtn.Parent = MobileButtons
JumpBtn.Position = UDim2.new(0.02, 0, 0.73, 0)
JumpBtn.Size = UDim2.new(0, 60, 0, 40)
JumpBtn.Text = "JUMP+"
JumpBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
JumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpBtn.BorderSizePixel = 0
JumpBtn.TextSize = 10
JumpBtn.BackgroundTransparency = 0.7
JumpBtn.MouseButton1Click:Connect(function()
    HighJump = not HighJump
    Humanoid.JumpPower = HighJump and 150 or 50
    JumpBtn.TextColor3 = HighJump and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Кнопка Speed
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Parent = MobileButtons
SpeedBtn.Position = UDim2.new(0.02, 0, 0.66, 0)
SpeedBtn.Size = UDim2.new(0, 60, 0, 40)
SpeedBtn.Text = "SPEED"
SpeedBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.BorderSizePixel = 0
SpeedBtn.TextSize = 10
SpeedBtn.BackgroundTransparency = 0.7
SpeedBtn.MouseButton1Click:Connect(function()
    SpeedHack = not SpeedHack
    Humanoid.WalkSpeed = SpeedHack and 50 or 16
    SpeedBtn.TextColor3 = SpeedHack and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Кнопка Fly
local FlyBtn = Instance.new("TextButton")
FlyBtn.Parent = MobileButtons
FlyBtn.Position = UDim2.new(0.02, 0, 0.59, 0)
FlyBtn.Size = UDim2.new(0, 60, 0, 40)
FlyBtn.Text = "FLY"
FlyBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
FlyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyBtn.BorderSizePixel = 0
FlyBtn.TextSize = 10
FlyBtn.BackgroundTransparency = 0.7
FlyBtn.MouseButton1Click:Connect(function()
    FlyMode = not FlyMode
    FlyBtn.TextColor3 = FlyMode and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Кнопка God Mode
local GodBtn = Instance.new("TextButton")
GodBtn.Parent = MobileButtons
GodBtn.Position = UDim2.new(0.02, 0, 0.52, 0)
GodBtn.Size = UDim2.new(0, 60, 0, 40)
GodBtn.Text = "GOD"
GodBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
GodBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GodBtn.BorderSizePixel = 0
GodBtn.TextSize = 10
GodBtn.BackgroundTransparency = 0.7
GodBtn.MouseButton1Click:Connect(function()
    GodMode = not GodMode
    Humanoid.MaxHealth = GodMode and math.huge or 100
    Humanoid.Health = GodMode and math.huge or Humanoid.Health
    GodBtn.TextColor3 = GodMode and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Кнопка Infinite Jump
local InfJumpBtn = Instance.new("TextButton")
InfJumpBtn.Parent = MobileButtons
InfJumpBtn.Position = UDim2.new(0.02, 0, 0.45, 0)
InfJumpBtn.Size = UDim2.new(0, 60, 0, 40)
InfJumpBtn.Text = "INF-J"
InfJumpBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
InfJumpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InfJumpBtn.BorderSizePixel = 0
InfJumpBtn.TextSize = 10
InfJumpBtn.BackgroundTransparency = 0.7
InfJumpBtn.MouseButton1Click:Connect(function()
    InfJump = not InfJump
    InfJumpBtn.TextColor3 = InfJump and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Чат-команды для мобильных
LocalPlayer.Chatted:Connect(function(msg)
    local cmd = msg:lower()
    if cmd == "/noclip" then Noclip = not Noclip end
    if cmd == "/jump" then HighJump = not HighJump; Humanoid.JumpPower = HighJump and 150 or 50 end
    if cmd == "/speed" then SpeedHack = not SpeedHack; Humanoid.WalkSpeed = SpeedHack and 50 or 16 end
    if cmd == "/fly" then FlyMode = not FlyMode end
    if cmd == "/god" then 
        GodMode = not GodMode
        Humanoid.MaxHealth = GodMode and math.huge or 100
        Humanoid.Health = GodMode and math.huge or Humanoid.Health
    end
    if cmd == "/infjump" then InfJump = not InfJump end
    if cmd == "/all" then
        Noclip = true; HighJump = true; SpeedHack = true
        FlyMode = true; GodMode = true; InfJump = true
        Humanoid.JumpPower = 150
        Humanoid.WalkSpeed = 50
        Humanoid.MaxHealth = math.huge
    end
    if cmd == "/off" then
        Noclip = false; HighJump = false; SpeedHack = false
        FlyMode = false; GodMode = false; InfJump = false
        Humanoid.JumpPower = 50
        Humanoid.WalkSpeed = 16
        Humanoid.MaxHealth = 100
    end
end)

-- Анти-АФК
local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)
