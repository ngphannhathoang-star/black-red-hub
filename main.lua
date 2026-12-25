
--====================================================
-- BLOX FRUITS HUB | BLACK RED V3.0
-- SEA 1 / SEA 2 / SEA 3 DASHBOARD
-- Roblox Luau - Client UI
--====================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local C = {
    Background = Color3.fromRGB(12,12,15),
    Panel = Color3.fromRGB(23,23,28),
    Red = Color3.fromRGB(255,35,55),
    White = Color3.fromRGB(245,245,245),
    Gray = Color3.fromRGB(165,165,175),
    Green = Color3.fromRGB(60,220,120)
}

-- CLEAN OLD GUI
local old = PlayerGui:FindFirstChild("BRHubV3")
if old then old:Destroy() end

local GUI = Instance.new("ScreenGui")
GUI.Name = "BRHubV3"
GUI.ResetOnSpawn = false
GUI.Parent = PlayerGui

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Round(obj)
    New("UICorner", {
        CornerRadius = UDim.new(0,7)
    },obj)
end

-- MAIN
local Main = New("Frame",{
    Size = UDim2.fromOffset(650,440),
    Position = UDim2.new(0.5,-325,0.5,-220),
    BackgroundColor3 = C.Background,
    BorderSizePixel = 0,
    Active = true,
    Draggable = true
},GUI)

Round(Main)

New("UIStroke",{
    Color = C.Red,
    Thickness = 1.5
},Main)

-- HEADER
local Header = New("Frame",{
    Size = UDim2.new(1,0,0,58),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
},Main)

Round(Header)

New("TextLabel",{
    Size = UDim2.new(1,-110,1,0),
    Position = UDim2.fromOffset(17,0),
    BackgroundTransparency = 1,
    Text = "BLACK RED | BLOX FRUITS HUB",
    TextColor3 = C.Red,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextXAlignment = Enum.TextXAlignment.Left
},Header)

local Close = New("TextButton",{
    Size = UDim2.fromOffset(35,34),
    Position = UDim2.new(1,-44,0,12),
    BackgroundColor3 = C.Red,
    Text = "X",
    TextColor3 = C.White,
    Font = Enum.Font.GothamBold
},Header)
Round(Close)

-- SIDEBAR
local Side = New("Frame",{
    Size = UDim2.new(0,155,1,-75),
    Position = UDim2.fromOffset(10,66),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0
},Main)
Round(Side)

-- CONTENT
local Content = New("ScrollingFrame",{
    Size = UDim2.new(1,-180,1,-75),
    Position = UDim2.fromOffset(168,66),
    BackgroundColor3 = C.Panel,
    BorderSizePixel = 0,
    ScrollBarThickness = 4,
    ScrollBarImageColor3 = C.Red,
    CanvasSize = UDim2.new(0,0,0,700)
},Main)
Round(Content)

local function Clear()
    for _,v in ipairs(Content:GetChildren()) do
        if not v:IsA("UICorner") then
            v:Destroy()
        end
    end
end

local function Label(text,y,color)
    return New("TextLabel",{
        Size = UDim2.new(1,-30,0,32),
        Position = UDim2.fromOffset(15,y),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.White,
        TextSize = 14,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    },Content)
end

local function Button(text,y,callback)
    local b = New("TextButton",{
        Size = UDim2.new(1,-30,0,36),
        Position = UDim2.fromOffset(15,y),
        BackgroundColor3 = C.Red,
        Text = text,
        TextColor3 = C.White,
        TextSize = 13,
        Font = Enum.Font.GothamBold
    },Content)
    Round(b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- PLAYER DATA
local function GetLevel()
    local stats = Player:FindFirstChild("leaderstats")
    local level = stats and stats:FindFirstChild("Level")
    return level and tostring(level.Value) or "N/A"
end

local function GetSea()
    local id = game.PlaceId

    if id == 2753915549 then
        return "FIRST SEA"
    elseif id == 4442272183 then
        return "SECOND SEA"
    elseif id == 7449423635 then
        return "THIRD SEA"
    end

    return "UNKNOWN"
end

local function GetHealth()
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum then
        return string.format("%.0f / %.0f",
            hum.Health,hum.MaxHealth)
    end

    return "N/A"
end

-- MODULES
local Pages = {
    "Home",
    "Sea Progress",
    "Quest Tracker",
    "Boss Tracker",
    "Event Tracker",
    "Fruit Tracker",
    "Item Tracker",
    "Raid Tracker",
    "Performance",
    "Settings"
}

local Buttons = {}
local CurrentPage = "Home"

local function Show(page)
    CurrentPage = page
    Clear()

    for name,b in pairs(Buttons) do
        b.BackgroundColor3 =
            name == page and C.Red or C.Panel
    end

    Content.CanvasPosition = Vector2.zero

    if page == "Home" then
        Label("WELCOME TO BLACK RED HUB",15,C.Red)
        Label("Player: "..Player.Name,60)
        Label("Level: "..GetLevel(),95)
        Label("Current Sea: "..GetSea(),130)
        Label("Health: "..GetHealth(),165)
        Label("Version: 3.0",200,C.Red)

    elseif page == "Sea Progress" then
        Label("SEA PROGRESSION",15,C.Red)
        Label("FIRST SEA",65,C.Red)
        Label("Second Sea unlock level: 700",100)
        Label("SECOND SEA",150,C.Red)
        Label("Third Sea unlock level: 1500",185)
        Label("THIRD SEA",235,C.Red)
        Label("Maximum progression overview",270)
        Label("Current Sea: "..GetSea(),320)

    elseif page == "Quest Tracker" then
        Label("QUEST TRACKER",15,C.Red)
        Label("Current level: "..GetLevel(),60)
        Label("Quest information is not available",100)
        Label("without authorized game data.",135)

    elseif page == "Boss Tracker" then
        Label("BOSS TRACKER",15,C.Red)
        Label("Track boss information here.",60)
        Label("Boss detection requires authorized data.",100)

    elseif page == "Event Tracker" then
        Label("EVENT TRACKER",15,C.Red)
        Label("Sea events dashboard",60)
        Label("Event status: Not available",100)
        Label("No event automation enabled.",135)

    elseif page == "Fruit Tracker" then
        Label("FRUIT TRACKER",15,C.Red)
        Label("Fruit inventory overview",60)
        Label("Inventory data requires game support.",100)

    elseif page == "Item Tracker" then
        Label("ITEM TRACKER",15,C.Red)

        local backpack = Player:FindFirstChild("Backpack")
        local count = backpack and #backpack:GetChildren() or 0

        Label("Backpack items: "..count,60)

        local character = Player.Character
        local tool = character and character:FindFirstChildOfClass("Tool")

        Label("Equipped: "..(tool and tool.Name or "None"),100)

    elseif page == "Raid Tracker" then
        Label("RAID TRACKER",15,C.Red)
        Label("Raid status: Not available",60)
        Label("Requires authorized game data.",100)

    elseif page == "Performance" then
        Label("PERFORMANCE MONITOR",15,C.Red)

        local fps = Label("FPS: Calculating...",60)
        local enabled = true
        local frames = 0
        local elapsed = 0

        local connection

        connection = RunService.RenderStepped:Connect(function(dt)
            if not fps.Parent then
                connection:Disconnect()
                return
            end

            if enabled then
                frames += 1
                elapsed += dt

                if elapsed >= 1 then
                    fps.Text = "FPS: "..frames
                    frames = 0
                    elapsed = 0
                end
            end
        end)

        Button("Toggle FPS",110,function()
            enabled = not enabled
            fps.Text = enabled and "FPS: Calculating..." or "FPS: OFF"
        end)

    elseif page == "Settings" then
        Label("SETTINGS",15,C.Red)

        Button("Hide Hub",65,function()
            Main.Visible = false
        end)

        Label("Press RightControl to toggle",120)
        Label("Theme: Black / Red",155)
        Label("Version: 3.0",190)
    end
end

-- CREATE MENU
for i,name in ipairs(Pages) do
    local b = New("TextButton",{
        Size = UDim2.new(1,-12,0,35),
        Position = UDim2.fromOffset(6,7+(i-1)*39),
        BackgroundColor3 = C.Panel,
        Text = name,
        TextColor3 = C.White,
        TextSize = 12,
        Font = Enum.Font.GothamBold
    },Side)

    Round(b)
    Buttons[name] = b

    b.MouseButton1Click:Connect(function()
        Show(name)
    end)
end

-- CLOSE
Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- KEYBIND
UIS.InputBegan:Connect(function(input,processed)
    if not processed and
        input.KeyCode == Enum.KeyCode.RightControl then

        Main.Visible = not Main.Visible
    end
end)

Show("Home")

print("[BLACK RED HUB V3.0] Loaded!")
