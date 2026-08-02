-- TEST WEBHOOK AVEC GUI DE CONFIRMATION
local url = "https://discord.com/api/webhooks/1533477208629444708/_IzUCX3lsrxscHEVQhcLAdavTjqKEq3mPJRArsyYPHzOGdLo9yKwCG1qCXBr9DbrpgIc"

-- Créer une GUI simple pour voir ce qui se passe
local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TextLabel = Instance.new("TextLabel")
local StatusLabel = Instance.new("TextLabel")

ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Name = "WebhookTest"

Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 300, 0, 150)
Frame.Position = UDim2.new(0.5, -150, 0.5, -75)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0

TextLabel.Parent = Frame
TextLabel.Size = UDim2.new(1, 0, 0, 40)
TextLabel.Position = UDim2.new(0, 0, 0, 10)
TextLabel.BackgroundTransparency = 1
TextLabel.Text = "TEST WEBHOOK"
TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TextLabel.TextSize = 20
TextLabel.Font = Enum.Font.GothamBold

StatusLabel.Parent = Frame
StatusLabel.Size = UDim2.new(1, 0, 0, 80)
StatusLabel.Position = UDim2.new(0, 0, 0, 60)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "⏳ Envoi en cours..."
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
StatusLabel.TextSize = 16
StatusLabel.Font = Enum.Font.Gotham

-- Envoyer la requête
local success, result = pcall(function()
    return syn.request({
        Url = url,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = game:GetService("HttpService"):JSONEncode({
            content = "@everyone TEST REUSSI! 🎉",
            username = "Test Bot"
        })
    })
end)

if success then
    StatusLabel.Text = "✅ RÉPONSE: " .. tostring(result.StatusCode) .. "\nVérifiez Discord!\nFermeture dans 5 secondes..."
    StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    print("✅ Status:", result.StatusCode)
    print("✅ Réponse:", result.Body)
    
    -- Fermer la GUI après 5 secondes
    task.wait(5)
    ScreenGui:Destroy()
else
    StatusLabel.Text = "❌ ERREUR: " .. tostring(result) .. "\nL'exploit ne supporte pas\nles requêtes webhook!"
    StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    print("❌ Erreur:", result)
    
    -- Alternative: essayer avec request()
    StatusLabel.Text = StatusLabel.Text .. "\n\nTentative avec request()..."
    
    local success2, result2 = pcall(function()
        return request({
            Url = url,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = game:GetService("HttpService"):JSONEncode({
                content = "@everyone TEST REUSSI! 🎉",
                username = "Test Bot"
            })
        })
    end)
    
    if success2 then
        StatusLabel.Text = "✅ REQUEST() OK: " .. tostring(result2.StatusCode)
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        StatusLabel.Text = "❌ RIEN NE MARCHE!\nChangez d'exploit!"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
    
    task.wait(10)
    ScreenGui:Destroy()
end
