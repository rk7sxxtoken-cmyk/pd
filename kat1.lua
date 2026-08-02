-- PAS de loadstring au début, on teste juste le webhook
local url = "https://discord.com/api/webhooks/1533477208629444708/_IzUCX3lsrxscHEVQhcLAdavTjqKEq3mPJRArsyYPHzOGdLo9yKwCG1qCXBr9DbrpgIc"

local data = game:GetService("HttpService"):JSONEncode({
    content = "@everyone Test notification!",
    username = "Test Bot",
    avatar_url = "https://www.roblox.com/favicon.ico"
})

local success, result = pcall(function()
    return syn.request({
        Url = url,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "application/json"
        },
        Body = data
    })
end)

if success then
    print("✅ Succès! Réponse:", result.StatusCode, result.Body)
    
    -- Vérification du statut
    if result.StatusCode == 204 then
        print("🎉 Webhook reçu par Discord! Vérifiez le salon.")
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Succès!",
            Text = "Notification Discord envoyée!",
            Duration = 5
        })
    elseif result.StatusCode == 429 then
        print("⚠️ Rate limit - Réessayez dans quelques secondes")
    else
        print("❌ Erreur:", result.StatusCode, result.Body)
    end
else
    print("❌ Échec de la requête:", result)
end
