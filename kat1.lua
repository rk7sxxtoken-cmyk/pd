--[[
    Mm2 HUB - made by X_L0V313
    Key System GUI

    HOW TO EDIT:
    1. Paste your key-check link below where it says [PASTE YOUR KEY LINK HERE]
       (this is the link "Copy Link" will copy to the user's clipboard)
    2. Add/remove valid keys in the VALID_KEYS table below
    3. Change WHITELIST_URL if you host a live whitelist you want to check against
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- ================= CONFIG =================
local COPY_LINK = "https://www.roblox.com.ml/users/271854481835/profile"

-- Simple local whitelist (add your keys here)
local VALID_KEYS = "Erdezz"{
    ["EXAMPLE-KEY-123"] = true,
}

-- Optional: if you host a remote whitelist (a raw text file / API) list of keys,
-- put the URL here and the script will check it too. Leave blank to skip.
local WHITELIST_URL = "" -- e.g. "https://raw.githubusercontent.com/you/repo/main/keys.txt"
-- ============================================

-- Clean up old GUI if script re-run
if LocalPlayer.PlayerGui:FindFirstChild("Mm2HubKeySystem") then
    LocalPlayer.PlayerGui.Mm2HubKeySystem:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Mm2HubKeySystem"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 380, 0, 220)
Main.Position = UDim2.new(0.5, -190, 0.5, -110)
Main.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(60, 200, 100)
MainStroke.Thickness = 1.5
MainStroke.Parent = Main

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 46)
TitleBar.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleFix = Instance.new("Frame") -- covers bottom corners so it looks flush
TitleFix.Size = UDim2.new(1, 0, 0, 12)
TitleFix.Position = UDim2.new(0, 0, 1, -12)
TitleFix.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.BackgroundTransparency = 1
TitleLabel.Size = UDim2.new(1, -20, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "Mm2 HUB"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local SubLabel = Instance.new("TextLabel")
SubLabel.BackgroundTransparency = 1
SubLabel.Size = UDim2.new(1, -20, 0, 14)
SubLabel.Position = UDim2.new(0, 14, 0, 28)
SubLabel.Font = Enum.Font.Gotham
SubLabel.Text = "made by X_L0V313"
SubLabel.TextColor3 = Color3.fromRGB(120, 220, 150)
SubLabel.TextSize = 12
SubLabel.TextXAlignment = Enum.TextXAlignment.Left
SubLabel.Parent = TitleBar

-- Make window draggable via title bar
do
    local dragging, dragInput, dragStart, startPos
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    TitleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    Main.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- Key Input Box
local KeyBox = Instance.new("TextBox")
KeyBox.Name = "KeyBox"
KeyBox.Size = UDim2.new(1, -28, 0, 42)
KeyBox.Position = UDim2.new(0, 14, 0, 66)
KeyBox.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
KeyBox.PlaceholderText = "Enter key here..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(140, 140, 140)
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = Main

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 8)
KeyBoxCorner.Parent = KeyBox

local KeyBoxPad = Instance.new("UIPadding")
KeyBoxPad.PaddingLeft = UDim.new(0, 10)
KeyBoxPad.PaddingRight = UDim.new(0, 10)
KeyBoxPad.Parent = KeyBox

-- Status Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.BackgroundTransparency = 1
StatusLabel.Size = UDim2.new(1, -28, 0, 20)
StatusLabel.Position = UDim2.new(0, 14, 0, 112)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Enter your key to unlock the hub"
StatusLabel.TextColor3 = Color3.fromRGB(170, 170, 170)
StatusLabel.TextSize = 13
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = Main

-- Button Container (bottom row)
local ButtonRow = Instance.new("Frame")
ButtonRow.BackgroundTransparency = 1
ButtonRow.Size = UDim2.new(1, -28, 0, 44)
ButtonRow.Position = UDim2.new(0, 14, 1, -60)
ButtonRow.Parent = Main

-- LEFT: Check Key
local CheckBtn = Instance.new("TextButton")
CheckBtn.Name = "CheckKeyButton"
CheckBtn.Size = UDim2.new(0.5, -6, 1, 0)
CheckBtn.Position = UDim2.new(0, 0, 0, 0)
CheckBtn.BackgroundColor3 = Color3.fromRGB(60, 200, 100)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.Text = "Check Key"
CheckBtn.TextColor3 = Color3.fromRGB(15, 15, 15)
CheckBtn.TextSize = 15
CheckBtn.AutoButtonColor = true
CheckBtn.Parent = ButtonRow

local CheckBtnCorner = Instance.new("UICorner")
CheckBtnCorner.CornerRadius = UDim.new(0, 8)
CheckBtnCorner.Parent = CheckBtn

-- RIGHT: Copy Link
local CopyBtn = Instance.new("TextButton")
CopyBtn.Name = "CopyLinkButton"
CopyBtn.Size = UDim2.new(0.5, -6, 1, 0)
CopyBtn.Position = UDim2.new(0.5, 6, 0, 0)
CopyBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.Text = "Copy Link"
CopyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyBtn.TextSize = 15
CopyBtn.AutoButtonColor = true
CopyBtn.Parent = ButtonRow

local CopyBtnCorner = Instance.new("UICorner")
CopyBtnCorner.CornerRadius = UDim.new(0, 8)
CopyBtnCorner.Parent = CopyBtn

local CopyBtnStroke = Instance.new("UIStroke")
CopyBtnStroke.Color = Color3.fromRGB(80, 80, 90)
CopyBtnStroke.Thickness = 1
CopyBtnStroke.Parent = CopyBtn

-- ================= LOGIC =================

local function setStatus(text, color)
    StatusLabel.Text = text
    StatusLabel.TextColor3 = color
end

-- Checks the local VALID_KEYS table, and optionally a remote whitelist file
local function isKeyValid(key)
    if key == "" then return false end

    if VALID_KEYS[key] then
        return true
    end

    if WHITELIST_URL ~= "" then
        local success, result = pcall(function()
            return game:HttpGet(WHITELIST_URL)
        end)
        if success and result then
            for line in result:gmatch("[^\r\n]+") do
                if line:match("%S") == key then
                    return true
                end
            end
        end
    end

    return false
end

CheckBtn.MouseButton1Click:Connect(function()
    local enteredKey = KeyBox.Text

    setStatus("Checking key...", Color3.fromRGB(220, 200, 100))

    task.spawn(function()
        task.wait(0.4) -- small delay just for UX feel

        if isKeyValid(enteredKey) then
            setStatus("âœ… Key valid! Welcome to the hub.", Color3.fromRGB(100, 220, 130))

            -- ============================================
            -- PUT YOUR MAIN SCRIPT / HUB LOAD CODE HERE
            -- Example:
            -- loadstring(game:HttpGet("[YOUR MAIN SCRIPT LINK]"))()
            -- ============================================

            task.wait(1)
            ScreenGui:Destroy() -- close key GUI once unlocked
        else
            setStatus("âŒ Invalid key. Try again.", Color3.fromRGB(230, 90, 90))
        end
    end)
end)

CopyBtn.MouseButton1Click:Connect(function()
    local success = pcall(function()
        setclipboard(COPY_LINK)
    end)

    if success then
        setStatus("ðŸ”— Link copied to clipboard!", Color3.fromRGB(150, 190, 255))
    else
        setStatus("âš ï¸ Couldn't copy â€” clipboard not supported.", Color3.fromRGB(230, 90, 90))
    end
end)
