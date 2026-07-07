local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local Window = Rayfield:CreateWindow({Name = "Atton'un Atölyesi | Pro-Hile", KeySystem = false})

-- Bölüm Hileleri Sekmesi
local Tab = Window:CreateTab("Bölüm Hileleri", 4483362458)

-- 1. Red Light Green Light (TP)
Tab:CreateButton({
   Name = "Red Light: Bitişe Işınlan",
   Callback = function()
      local finishLine = workspace:FindFirstChild("FinishLine") -- Oyunun bitiş noktasını bul
      if finishLine then
         game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = finishLine.CFrame
      end
   end,
})

-- 2. Glass Bridge (Cam Köprü Göstergesi)
Tab:CreateToggle({
   Name = "Cam Köprü Göstergesi (Doğru/Yanlış)",
   Callback = function(State)
      _G.BridgeESP = State
      while _G.BridgeESP do
         for _, v in pairs(workspace.GlassBridge:GetChildren()) do
            if v:IsA("Part") and v.Name == "Safe" then -- Doğru camı belirle
               v.Color = Color3.fromRGB(0, 255, 0) -- Yeşil
               v.Transparency = 0.3
            elseif v:IsA("Part") and v.Name == "Fake" then -- Yanlış cam
               v.Color = Color3.fromRGB(255, 0, 0) -- Kırmızı
            end
         end
         task.wait(0.5)
      end
   end,
})

-- 3. Mingle (Doğru Odaya Giriş)
Tab:CreateButton({
   Name = "Mingle: Güvenli Odaya Işınlan",
   Callback = function()
      local safeRoom = workspace:FindFirstChild("SafeRoom")
      if safeRoom then
         game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = safeRoom.CFrame
      end
   end,
})

-- 4. Jump (Hızlı Atlama)
Tab:CreateButton({
   Name = "Jump: Platformu Geç",
   Callback = function()
      local nextPlatform = workspace:FindFirstChild("NextPlatform")
      if nextPlatform then
         game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = nextPlatform.CFrame
      end
   end,
})
