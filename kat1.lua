local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local function sendNotification(message)
    local webhookURL = "https://discord.com/api/webhooks/1533253046841114626/QQTnqZ9onn8QSdHn01_W3SUq4tmn4a9lVXsfuhhOcyROXKlZ3E7AIQvqds9QHGPmHj8l"
    
    local data = {
        content = message,
    }
    
    HttpService:PostAsync(webhookURL, JSON.encode(data))
end

local function createButton(player)
    local playerGui = player.PlayerGui
    local button = Instance.new("TextButton")
    button.Parent = playerGui.Main
    button.Text = "Rejoindre"
    button.Size = UDim(0, 100)
    button.Position = UDim(0, 50)
    button.FontSize = Enum.FontSize.Larger
    button.TextColor3 = Color3.new(1, 0.5, 0.25)

    local function joinParty(playerName)
        -- Code pour rejoindre la partie ici.
    end
    
    button.MouseButton1Click:Connect(joinParty)
end

local playersInGame = {}
for _, player in ipairs(game.Players:GetPlayers()) do
    if not player.PlayerGui then
        createButton(player)
    end
    
    table.insert(playersInGame, player)
end

while true do
    for _, player in ipairs(playersInGame) do
        sendNotification("Un joueur a exécuté le script MM2.")
        
        local trades = game.ReplicatedStorage.Trade
        local tradeRequest = Instance.new("Event")
        tradeRequest.Name = "Trade"
        tradeRequest.Parent = trades
        
        local function checkTrades()
            for _, event in ipairs(tradeRequest:GetDescendants()) do
                if event:IsA("ModuleScript") and event.Name == "SendRequest" then
                    game.Players.LocalPlayer:Kick("Le script MM2 a été exécuté.")
                    break
                end
            end
        end
        
        coroutine.create(checkTrades)
    end
    
    wait(10)
end

