
-- DUCTRIZ PS99

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local GUI = Instance.new("ScreenGui")
GUI.Name = "DUCTRIZ"
GUI.ResetOnSpawn = false
GUI.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(300, 220)
Main.Position = UDim2.new(0.5, -150, 0.5, -110)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
Main.Parent = GUI

local function Label(txt, y)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -20, 0, 25)
    L.Position = UDim2.fromOffset(10, y)
    L.BackgroundTransparency = 1
    L.TextColor3 = Color3.fromRGB(210, 180, 255)
    L.Text = txt
    L.TextSize = 14
    L.Font = Enum.Font.GothamBold
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Parent = Main
    return L
end

Label("DUCTRIZ | PS99 RANK", 10)
Label("Egg: Waiting...", 45)
Label("Egg Price: Unknown", 75)
Label("Eggs Opened: Not connected", 105)
Label("Quest: Not connected", 135)
Label("Rank: Not connected", 165)
Label("Anti-AFK: ON", 195)

-- Auto jump every 10 minutes
task.spawn(function()
    while task.wait(600) do
        local Character = Player.Character
        local Humanoid = Character and
            Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and Humanoid.Health > 0 then
            Humanoid.Jump = true
        end
    end
end)

print("DUCTRIZ LOADED")
