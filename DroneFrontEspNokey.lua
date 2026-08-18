-- Create GUI
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Maxihub"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Create main frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 450)
MainFrame.Position = UDim2.new(0.5, -160, 0.15, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainGradient = Instance.new("UIGradient")
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 10))
})
MainGradient.Rotation = 45
MainGradient.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(150, 0, 255)
MainStroke.Thickness = 2
MainStroke.Transparency = 0.2
MainStroke.Parent = MainFrame

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 20)
MainCorner.Parent = MainFrame

-- Header
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Size = UDim2.new(1, 0, 0, 80)
HeaderFrame.Position = UDim2.new(0, 0, 0, 0)
HeaderFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
HeaderFrame.BackgroundTransparency = 0.05
HeaderFrame.BorderSizePixel = 0
HeaderFrame.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 20)
HeaderCorner.Parent = HeaderFrame

-- Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 35)
TitleLabel.Position = UDim2.new(0, 0, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = Color3.fromRGB(200, 150, 255)
TitleLabel.Text = "MAXIHUB"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 30
TitleLabel.TextStrokeTransparency = 0
TitleLabel.TextStrokeColor3 = Color3.fromRGB(150, 0, 255)
TitleLabel.Parent = HeaderFrame

-- Subtitle
local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(1, 0, 0, 20)
SubtitleLabel.Position = UDim2.new(0, 0, 0, 45)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.TextColor3 = Color3.fromRGB(150, 100, 200)
SubtitleLabel.Text = "DroneFront Esp v3.2"
SubtitleLabel.Font = Enum.Font.GothamMedium
SubtitleLabel.TextSize = 16
SubtitleLabel.Parent = HeaderFrame

-- Close button (X)
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -40, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
CloseButton.BackgroundTransparency = 0.1
CloseButton.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseButton.Text = "✕"
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 16
CloseButton.Parent = HeaderFrame

-- Minimize button
local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -75, 0, 5)
MinimizeButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
MinimizeButton.BackgroundTransparency = 0.1
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.Text = "—"
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.TextSize = 18
MinimizeButton.Parent = HeaderFrame

-- Tab bar
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, 0, 0, 35)
TabBar.Position = UDim2.new(0, 0, 0, 85)
TabBar.BackgroundTransparency = 1
TabBar.Parent = MainFrame

local ESPTab = Instance.new("TextButton")
ESPTab.Size = UDim2.new(0.25, 0, 1, 0)
ESPTab.Position = UDim2.new(0, 0, 0, 0)
ESPTab.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
ESPTab.BackgroundTransparency = 0.1
ESPTab.Text = "ESP"
ESPTab.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPTab.Font = Enum.Font.GothamBold
ESPTab.TextSize = 14
ESPTab.Parent = TabBar

local VisualTab = Instance.new("TextButton")
VisualTab.Size = UDim2.new(0.25, 0, 1, 0)
VisualTab.Position = UDim2.new(0.25, 0, 0, 0)
VisualTab.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
VisualTab.BackgroundTransparency = 0.2
VisualTab.Text = "Visual"
VisualTab.TextColor3 = Color3.fromRGB(200, 200, 220)
VisualTab.Font = Enum.Font.GothamBold
VisualTab.TextSize = 14
VisualTab.Parent = TabBar

local SpectateTab = Instance.new("TextButton")
SpectateTab.Size = UDim2.new(0.25, 0, 1, 0)
SpectateTab.Position = UDim2.new(0.5, 0, 0, 0)
SpectateTab.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
SpectateTab.BackgroundTransparency = 0.2
SpectateTab.Text = "Spectate"
SpectateTab.TextColor3 = Color3.fromRGB(200, 200, 220)
SpectateTab.Font = Enum.Font.GothamBold
SpectateTab.TextSize = 14
SpectateTab.Parent = TabBar

local HackTab = Instance.new("TextButton")
HackTab.Size = UDim2.new(0.25, 0, 1, 0)
HackTab.Position = UDim2.new(0.75, 0, 0, 0)
HackTab.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
HackTab.BackgroundTransparency = 0.2
HackTab.Text = "Hack"
HackTab.TextColor3 = Color3.fromRGB(200, 200, 220)
HackTab.Font = Enum.Font.GothamBold
HackTab.TextSize = 14
HackTab.Parent = TabBar

-- Content
local ESPContent = Instance.new("Frame")
ESPContent.Size = UDim2.new(1, 0, 1, -125)
ESPContent.Position = UDim2.new(0, 0, 0, 125)
ESPContent.BackgroundTransparency = 1
ESPContent.Parent = MainFrame

local VisualContent = Instance.new("Frame")
VisualContent.Size = UDim2.new(1, 0, 1, -125)
VisualContent.Position = UDim2.new(0, 0, 0, 125)
VisualContent.BackgroundTransparency = 1
VisualContent.Visible = false
VisualContent.Parent = MainFrame

local SpectateContent = Instance.new("Frame")
SpectateContent.Size = UDim2.new(1, 0, 1, -125)
SpectateContent.Position = UDim2.new(0, 0, 0, 125)
SpectateContent.BackgroundTransparency = 1
SpectateContent.Visible = false
SpectateContent.Parent = MainFrame

local HackContent = Instance.new("Frame")
HackContent.Size = UDim2.new(1, 0, 1, -125)
HackContent.Position = UDim2.new(0, 0, 0, 125)
HackContent.BackgroundTransparency = 1
HackContent.Visible = false
HackContent.Parent = MainFrame

-- Create buttons
local function createButton(name, yOffset, parent, neonColor)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.85, 0, 0, 40)
    Button.Position = UDim2.new(0.075, 0, 0, yOffset)
    Button.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    Button.BackgroundTransparency = 0.1
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Text = name
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 13
    Button.Parent = parent
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 10)
    ButtonCorner.Parent = Button
    local ButtonStroke = Instance.new("UIStroke")
    ButtonStroke.Color = neonColor or Color3.fromRGB(0, 255, 255)
    ButtonStroke.Thickness = 2
    ButtonStroke.Transparency = 0.3
    ButtonStroke.Parent = Button
    return Button
end

local ESPButton = createButton("ESP Drones: OFF", 5, ESPContent, Color3.fromRGB(255, 0, 0))
local ModeButton = createButton("Mode: Enemy Only", 52, ESPContent, Color3.fromRGB(0, 255, 255))
local PlayerESPButton = createButton("ESP Players: OFF", 99, ESPContent, Color3.fromRGB(0, 255, 0))
local NightVisionButton = createButton("Night Vision: OFF", 5, VisualContent, Color3.fromRGB(255, 255, 0))
local FogButton = createButton("Fog: ON", 52, VisualContent, Color3.fromRGB(255, 128, 0))

-- Hack Tab
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0.4, 0, 0, 30)
SpeedLabel.Position = UDim2.new(0.075, 0, 0, 10)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Walk Speed:"
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
SpeedLabel.Font = Enum.Font.GothamMedium
SpeedLabel.TextSize = 13
SpeedLabel.Parent = HackContent

local SpeedValue = Instance.new("TextBox")
SpeedValue.Size = UDim2.new(0.3, 0, 0, 30)
SpeedValue.Position = UDim2.new(0.5, 0, 0, 10)
SpeedValue.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
SpeedValue.Text = "16"
SpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedValue.Font = Enum.Font.GothamBold
SpeedValue.TextSize = 14
SpeedValue.Parent = HackContent

local SpeedButton = Instance.new("TextButton")
SpeedButton.Size = UDim2.new(0.2, 0, 0, 30)
SpeedButton.Position = UDim2.new(0.82, 0, 0, 10)
SpeedButton.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
SpeedButton.Text = "Set"
SpeedButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedButton.Font = Enum.Font.GothamBold
SpeedButton.TextSize = 12
SpeedButton.Parent = HackContent

local JumpLabel = Instance.new("TextLabel")
JumpLabel.Size = UDim2.new(0.4, 0, 0, 30)
JumpLabel.Position = UDim2.new(0.075, 0, 0, 55)
JumpLabel.BackgroundTransparency = 1
JumpLabel.Text = "Jump Power:"
JumpLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
JumpLabel.Font = Enum.Font.GothamMedium
JumpLabel.TextSize = 13
JumpLabel.Parent = HackContent

local JumpValue = Instance.new("TextBox")
JumpValue.Size = UDim2.new(0.3, 0, 0, 30)
JumpValue.Position = UDim2.new(0.5, 0, 0, 55)
JumpValue.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
JumpValue.Text = "50"
JumpValue.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpValue.Font = Enum.Font.GothamBold
JumpValue.TextSize = 14
JumpValue.Parent = HackContent

local JumpButton = Instance.new("TextButton")
JumpButton.Size = UDim2.new(0.2, 0, 0, 30)
JumpButton.Position = UDim2.new(0.82, 0, 0, 55)
JumpButton.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
JumpButton.Text = "Set"
JumpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpButton.Font = Enum.Font.GothamBold
JumpButton.TextSize = 12
JumpButton.Parent = HackContent

-- Spectate Tab
local SpectateLabel = Instance.new("TextLabel")
SpectateLabel.Size = UDim2.new(1, 0, 0, 25)
SpectateLabel.Position = UDim2.new(0, 0, 0, 5)
SpectateLabel.BackgroundTransparency = 1
SpectateLabel.Text = "Select Drone to follow"
SpectateLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
SpectateLabel.Font = Enum.Font.GothamMedium
SpectateLabel.TextSize = 12
SpectateLabel.Parent = SpectateContent

local RefreshButton = Instance.new("TextButton")
RefreshButton.Size = UDim2.new(0.4, 0, 0, 25)
RefreshButton.Position = UDim2.new(0.55, 0, 0, 5)
RefreshButton.BackgroundColor3 = Color3.fromRGB(30, 60, 80)
RefreshButton.Text = "⟳ Refresh"
RefreshButton.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshButton.Font = Enum.Font.GothamBold
RefreshButton.TextSize = 11
RefreshButton.Parent = SpectateContent

local DroneList = Instance.new("ScrollingFrame")
DroneList.Size = UDim2.new(0.85, 0, 0, 230)
DroneList.Position = UDim2.new(0.075, 0, 0, 35)
DroneList.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
DroneList.BackgroundTransparency = 0.3
DroneList.BorderSizePixel = 0
DroneList.ScrollBarThickness = 3
DroneList.CanvasSize = UDim2.new(0, 0, 0, 300)
DroneList.Parent = SpectateContent

local StopSpectateButton = Instance.new("TextButton")
StopSpectateButton.Size = UDim2.new(0.85, 0, 0, 35)
StopSpectateButton.Position = UDim2.new(0.075, 0, 0, 275)
StopSpectateButton.BackgroundColor3 = Color3.fromRGB(80, 30, 30)
StopSpectateButton.Text = "Stop Following"
StopSpectateButton.TextColor3 = Color3.fromRGB(255, 255, 255)
StopSpectateButton.Font = Enum.Font.GothamBold
StopSpectateButton.TextSize = 13
StopSpectateButton.Parent = SpectateContent

-- State
local ESP_ENABLED = false
local SHOW_ALL_DRONES = false
local PLAYER_ESP_ENABLED = false
local NIGHT_VISION_ENABLED = false
local FOG_DISABLED = false
local droneESPObjects = {}
local playerESPObjects = {}
local isMinimized = false
local spectatingDrone = nil
local customWalkSpeed = nil
local customJumpPower = nil
local lastUpdate = 0

-- Save original lighting
local originalBrightness = Lighting.Brightness
local originalClockTime = Lighting.ClockTime
local originalFogEnd = Lighting.FogEnd
local originalFogStart = Lighting.FogStart
local originalFogColor = Lighting.FogColor
local originalAmbient = Lighting.Ambient
local originalOutdoorAmbient = Lighting.OutdoorAmbient

-- Close button
CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Tab switching
local function switchTab(tab)
    ESPContent.Visible = false
    VisualContent.Visible = false
    SpectateContent.Visible = false
    HackContent.Visible = false
    if tab == "ESP" then ESPContent.Visible = true
    elseif tab == "Visual" then VisualContent.Visible = true
    elseif tab == "Spectate" then SpectateContent.Visible = true refreshDroneList()
    elseif tab == "Hack" then HackContent.Visible = true end
end

ESPTab.MouseButton1Click:Connect(function() switchTab("ESP") end)
VisualTab.MouseButton1Click:Connect(function() switchTab("Visual") end)
SpectateTab.MouseButton1Click:Connect(function() switchTab("Spectate") end)
HackTab.MouseButton1Click:Connect(function() switchTab("Hack") end)

-- Refresh drone list
function refreshDroneList()
    for _, child in pairs(DroneList:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local spawnedDrones = Workspace:FindFirstChild("SpawnedDrones")
    if not spawnedDrones then return end
    local yPos = 0
    for _, drone in pairs(spawnedDrones:GetChildren()) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -10, 0, 30)
        btn.Position = UDim2.new(0, 5, 0, yPos)
        btn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        btn.Text = "🚁 " .. drone.Name
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 12
        btn.Parent = DroneList
        btn.MouseButton1Click:Connect(function() startSpectate(drone) end)
        yPos += 35
    end
    DroneList.CanvasSize = UDim2.new(0, 0, 0, yPos + 10)
end

RefreshButton.MouseButton1Click:Connect(refreshDroneList)

-- Spectate
function startSpectate(drone)
    spectatingDrone = drone
    Camera.CameraType = Enum.CameraType.Custom
    Camera.CameraSubject = drone
end

function stopSpectate()
    spectatingDrone = nil
    local character = LocalPlayer.Character
    if character then
        Camera.CameraSubject = character.Humanoid
        Camera.CameraType = Enum.CameraType.Custom
    end
end

StopSpectateButton.MouseButton1Click:Connect(stopSpectate)

-- Minimize
MinimizeButton.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        MainFrame.Size = UDim2.new(0, 320, 0, 80)
        TabBar.Visible = false
        ESPContent.Visible = false
        VisualContent.Visible = false
        SpectateContent.Visible = false
        HackContent.Visible = false
        MinimizeButton.Text = "+"
    else
        MainFrame.Size = UDim2.new(0, 320, 0, 450)
        TabBar.Visible = true
        MinimizeButton.Text = "—"
    end
end)

-- Get team
local function getPlayerTeam(player)
    return player.Team
end

-- Is drone
local function isDrone(obj)
    local name = obj.Name:lower()
    return name:find("drone") or name:find("uav") or name:find("quad") or name:find("copter")
end

-- Get drone position
local function getDronePosition(drone)
    if drone:IsA("BasePart") then return drone.Position
    elseif drone:IsA("Model") then
        local pp = drone.PrimaryPart
        if pp then return pp.Position end
        for _, child in pairs(drone:GetDescendants()) do
            if child:IsA("BasePart") then return child.Position end
        end
    end
    return nil
end

-- Get distance
local function getDistanceTo(object)
    local character = LocalPlayer.Character
    if not character then return 0 end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return 0 end
    local pos = getDronePosition(object)
    if pos then return (root.Position - pos).Magnitude end
    return 0
end

-- Night vision
local function toggleNightVision()
    NIGHT_VISION_ENABLED = not NIGHT_VISION_ENABLED
    if NIGHT_VISION_ENABLED then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        NightVisionButton.Text = "Night Vision: ON"
    else
        Lighting.Brightness = originalBrightness
        Lighting.ClockTime = originalClockTime
        Lighting.Ambient = originalAmbient
        Lighting.OutdoorAmbient = originalOutdoorAmbient
        NightVisionButton.Text = "Night Vision: OFF"
    end
end

-- Fog
local function toggleFog()
    FOG_DISABLED = not FOG_DISABLED
    if FOG_DISABLED then
        Lighting.FogEnd = 999999
        Lighting.FogStart = 999998
        FogButton.Text = "Fog: OFF"
    else
        Lighting.FogEnd = originalFogEnd
        Lighting.FogStart = originalFogStart
        FogButton.Text = "Fog: ON"
    end
end

-- Hack
local function setSpeed()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    customWalkSpeed = tonumber(SpeedValue.Text) or 16
    humanoid.WalkSpeed = customWalkSpeed
end

local function setJump()
    local char = LocalPlayer.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    customJumpPower = tonumber(JumpValue.Text) or 50
    humanoid.UseJumpPower = true
    humanoid.JumpPower = customJumpPower
end

SpeedButton.MouseButton1Click:Connect(setSpeed)
JumpButton.MouseButton1Click:Connect(setJump)

LocalPlayer.CharacterAdded:Connect(function(char)
    wait(0.5)
    local humanoid = char:FindFirstChild("Humanoid")
    if humanoid then
        if customWalkSpeed then humanoid.WalkSpeed = customWalkSpeed end
        if customJumpPower then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = customJumpPower
        end
    end
end)

-- Clear ESP
local function clearDroneESP()
    for _, obj in pairs(droneESPObjects) do
        if obj then pcall(function() obj:Destroy() end) end
    end
    droneESPObjects = {}
end

local function clearPlayerESP()
    for _, obj in pairs(playerESPObjects) do
        if obj then pcall(function() obj:Destroy() end) end
    end
    playerESPObjects = {}
end

-- Create drone ESP (без постоянного обновления)
local function createDroneESP(drone)
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.3
    highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    highlight.Adornee = drone
    highlight.Parent = drone
    table.insert(droneESPObjects, highlight)
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 250, 0, 60)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = drone
    billboard.Parent = drone
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 80, 80)
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 14
    label.Text = "🚁 " .. drone.Name
    label.Parent = billboard
    table.insert(droneESPObjects, billboard)
end

-- Create player ESP
local function createPlayerESP(player)
    local character = player.Character
    if not character then return end
    local head = character:FindFirstChild("Head")
    if not head then return end
    
    local color = Color3.fromRGB(255, 255, 255)
    local team = getPlayerTeam(player)
    if team then
        local teamName = team.Name:lower()
        if teamName == "defenders" then color = Color3.fromRGB(0, 100, 255)
        elseif teamName == "civilians" then color = Color3.fromRGB(0, 255, 0) end
    end
    
    local highlight = Instance.new("Highlight")
    highlight.FillColor = color
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = color
    highlight.Adornee = character
    highlight.Parent = character
    table.insert(playerESPObjects, highlight)
    
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 150, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = head
    billboard.Parent = head
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = color
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 16
    label.Text = player.Name
    label.Parent = billboard
    table.insert(playerESPObjects, billboard)
end

-- Update ESP (вызывается редко)
local function updateDroneESP()
    clearDroneESP()
    if not ESP_ENABLED then return end
    local spawnedDrones = Workspace:FindFirstChild("SpawnedDrones")
    if not spawnedDrones then return end
    for _, drone in pairs(spawnedDrones:GetChildren()) do
        if isDrone(drone) then createDroneESP(drone) end
    end
end

local function updatePlayerESP()
    clearPlayerESP()
    if not PLAYER_ESP_ENABLED then return end
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then createPlayerESP(player) end
    end
end

-- Button handlers
ESPButton.MouseButton1Click:Connect(function()
    ESP_ENABLED = not ESP_ENABLED
    ESPButton.Text = ESP_ENABLED and "ESP Drones: ON" or "ESP Drones: OFF"
    updateDroneESP()
end)

ModeButton.MouseButton1Click:Connect(function()
    SHOW_ALL_DRONES = not SHOW_ALL_DRONES
    ModeButton.Text = SHOW_ALL_DRONES and "Mode: All Drones" or "Mode: Enemy Only"
end)

PlayerESPButton.MouseButton1Click:Connect(function()
    PLAYER_ESP_ENABLED = not PLAYER_ESP_ENABLED
    PlayerESPButton.Text = PLAYER_ESP_ENABLED and "ESP Players: ON" or "ESP Players: OFF"
    updatePlayerESP()
end)

NightVisionButton.MouseButton1Click:Connect(toggleNightVision)
FogButton.MouseButton1Click:Connect(toggleFog)

-- Watch drones
local function watchSpawnedDrones()
    local spawnedDrones = Workspace:FindFirstChild("SpawnedDrones")
    if spawnedDrones then
        spawnedDrones.ChildAdded:Connect(function(child)
            wait(0.5)
            if ESP_ENABLED then updateDroneESP() end
            if SpectateContent.Visible then refreshDroneList() end
        end)
        spawnedDrones.ChildRemoved:Connect(function()
            if ESP_ENABLED then updateDroneESP() end
            if SpectateContent.Visible then refreshDroneList() end
            if spectatingDrone and not spectatingDrone.Parent then stopSpectate() end
        end)
    end
end

watchSpawnedDrones()

Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        wait(0.5)
        if PLAYER_ESP_ENABLED then updatePlayerESP() end
    end)
end)

-- Main loop (ОПТИМИЗИРОВАН)
RunService.Heartbeat:Connect(function()
    -- Обновление ESP раз в 2 секунды
    if tick() - lastUpdate > 2 then
        lastUpdate = tick()
        if ESP_ENABLED then updateDroneESP() end
        if PLAYER_ESP_ENABLED then updatePlayerESP() end
        if FOG_DISABLED then
            if Lighting.FogEnd < 999999 then Lighting.FogEnd = 999999 end
        end
    end
    
    -- Камера справа от дрона (единственное что обновляется каждый кадр)
    if spectatingDrone and spectatingDrone.Parent then
        local dronePos = getDronePosition(spectatingDrone)
        if dronePos then
            local cameraPos = dronePos + Vector3.new(10, 3, 0)
            Camera.CFrame = CFrame.new(cameraPos, dronePos)
        end
    end
end)
