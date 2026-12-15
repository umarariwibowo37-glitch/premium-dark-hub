
--==================================
--       PREMIUM DARK HUB
--       BLACK & GOLD EDITION
--==================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local Gold = Color3.fromRGB(255, 190, 0)
local Black = Color3.fromRGB(12, 12, 15)
local Panel = Color3.fromRGB(25, 25, 30)
local White = Color3.fromRGB(255, 255, 255)

local GUI = Instance.new("ScreenGui")
GUI.Name = "PremiumDarkHub"
GUI.ResetOnSpawn = false
GUI.Parent = Player:WaitForChild("PlayerGui")

-- MAIN FRAME
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 550, 0, 380)
Main.Position = UDim2.new(0.5, -275, 0.5, -190)
Main.BackgroundColor3 = Black
Main.Active = true
Main.Draggable = true
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 14)

local Border = Instance.new("UIStroke", Main)
Border.Color = Gold
Border.Thickness = 2

-- HEADER
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 0, 45)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "👑 DARK PREMIUM"
Title.TextColor3 = Gold
Title.TextSize = 26
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(1, 0, 0, 25)
Sub.Position = UDim2.new(0, 0, 0, 47)
Sub.BackgroundTransparency = 1
Sub.Text = "PREMIUM DARK HUB"
Sub.TextColor3 = White
Sub.TextSize = 15
Sub.Font = Enum.Font.GothamBold
Sub.Parent = Main

-- CLOSE BUTTON
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 40, 0, 35)
Close.Position = UDim2.new(1, -48, 0, 12)
Close.Text = "X"
Close.TextColor3 = Black
Close.BackgroundColor3 = Gold
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.Parent = Main
Instance.new("UICorner", Close).CornerRadius =
    UDim.new(0, 8)

-- OPEN BUTTON
local Open = Instance.new("TextButton")
Open.Size = UDim2.new(0, 125, 0, 40)
Open.Position = UDim2.new(0, 12, 0.5, 0)
Open.Text = "👑 DARK HUB"
Open.TextColor3 = Gold
Open.BackgroundColor3 = Black
Open.Font = Enum.Font.GothamBold
Open.TextSize = 15
Open.Visible = false
Open.Parent = GUI
Instance.new("UICorner", Open).CornerRadius =
    UDim.new(0, 8)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
    Open.Visible = true
end)

Open.MouseButton1Click:Connect(function()
    Main.Visible = true
    Open.Visible = false
end)

-- SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 145, 1, -115)
Sidebar.Position = UDim2.new(0, 10, 0, 85)
Sidebar.BackgroundColor3 = Panel
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 10)

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -175, 1, -115)
Content.Position = UDim2.new(0, 160, 0, 85)
Content.BackgroundColor3 = Panel
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius =
    UDim.new(0, 10)

local Pages = {}

local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Size = UDim2.new(1, -10, 1, -10)
    Page.Position = UDim2.new(0, 5, 0, 5)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Gold
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.Visible = false
    Page.Parent = Content

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0, 8)
    Layout.Parent = Page

    Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Page.CanvasSize = UDim2.new(0, 0, 0, Layout.AbsoluteContentSize.Y + 10)
    end)

    Pages[name] = Page
    return Page
end

local function AddToggle(Page, Name)
    local State = false

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 42)
    Button.BackgroundColor3 = Color3.fromRGB(38, 38, 43)
    Button.Text = Name .. " : OFF"
    Button.TextColor3 = White
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Page

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 8)

    Button.MouseButton1Click:Connect(function()
        State = not State
        Button.Text = Name .. (State and " : ON" or " : OFF")
        Button.TextColor3 = State and Gold or White
    end)
end

-- CREATE MENUS
local MainPage = CreatePage("Main")
AddToggle(MainPage, "Dark Theme")
AddToggle(MainPage, "Notifications")

local FarmPage = CreatePage("Auto Farm")
AddToggle(FarmPage, "Auto Farm Level")
AddToggle(FarmPage, "Auto Quest")
AddToggle(FarmPage, "Auto Raid")

local PlayerPage = CreatePage("Player")
AddToggle(PlayerPage, "Player Information")

local TeleportPage = CreatePage("Teleport")
AddToggle(TeleportPage, "Island Menu")

local ESPPage = CreatePage("ESP")
AddToggle(ESPPage, "Player Display")
AddToggle(ESPPage, "Fruit Display")
AddToggle(ESPPage, "Chest Display")

local SettingsPage = CreatePage("Settings")
AddToggle(SettingsPage, "Sound")
AddToggle(SettingsPage, "Dark Mode")

-- NAVIGATION
local Tabs = {
    "Main",
    "Auto Farm",
    "Player",
    "Teleport",
    "ESP",
    "Settings"
}

local function ShowPage(Name)
    for PageName, Page in pairs(Pages) do
        Page.Visible = PageName == Name
    end
end

for i, Name in ipairs(Tabs) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 42)
    Button.Position = UDim2.new(0, 5, 0, 5 + (i-1)*47)
    Button.BackgroundColor3 = Color3.fromRGB(38, 38, 43)
    Button.Text = Name
    Button.TextColor3 = Gold
    Button.TextSize = 13
    Button.Font = Enum.Font.GothamBold
    Button.Parent = Sidebar

    Instance.new("UICorner", Button).CornerRadius =
        UDim.new(0, 8)

    Button.MouseButton1Click:Connect(function()
        ShowPage(Name)
    end)
end

ShowPage("Main")

-- FOOTER
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 22)
Footer.Position = UDim2.new(0, 0, 1, -25)
Footer.BackgroundTransparency = 1
Footer.Text = "PREMIUM DARK HUB | VERSION 1.0"
Footer.TextColor3 = Gold
Footer.TextSize = 11
Footer.Font = Enum.Font.GothamBold
Footer.Parent = Main

-- RIGHT SHIFT
UIS.InputBegan:Connect(function(Input, Processed)
    if Processed then return end

    if Input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
        Open.Visible = not Main.Visible
    end
end)

print("PREMIUM DARK HUB Loaded!")
