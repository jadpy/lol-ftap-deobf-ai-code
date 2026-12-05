local OrionLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/BlizTBr/scripts/main/Orion%20X"))()
local localPlayer1 = game.Players.LocalPlayer
local character2 = localPlayer1.Character
local character3 = localPlayer1.Character
local characterAdded4 = localPlayer1.CharacterAdded
local cb6 = function() end
local conn5 = characterAdded4:Connect(cb6)
local currentCamera7 = workspace.CurrentCamera
local instScreenGui8 = Instance.new("ScreenGui")
instScreenGui8.ResetOnSpawn = false
instScreenGui8.Name = "FurtherExtendGUI"
local touchEnabled9 = game:GetService("UserInputService").TouchEnabled
local instImageButton10 = Instance.new("ImageButton")
instImageButton10.Size = UDim2.new(0, 45, 0, 45)
instImageButton10.Position = UDim2.new(1, -70, 1, -259)
instImageButton10.Image = "rbxassetid://97166444"
instImageButton10.BackgroundTransparency = 1
instImageButton10.ImageTransparency = 0.2
instImageButton10.Visible = false
instImageButton10.ImageColor3 = Color3.fromRGB(142, 142, 142)
instImageButton10.Parent = instScreenGui8
local instImageLabel11 = Instance.new("ImageLabel")
instImageLabel11.Size = UDim2.new(1, 0, 1, 0)
instImageLabel11.Image = "rbxassetid://9603831913"
instImageLabel11.BackgroundTransparency = 1
instImageLabel11.Parent = instImageButton10
local instImageButton12 = Instance.new("ImageButton")
instImageButton12.Size = UDim2.new(0, 45, 0, 45)
instImageButton12.Position = UDim2.new(1, -70, 1, -211)
instImageButton12.Image = "rbxassetid://97166444"
instImageButton12.BackgroundTransparency = 1
instImageButton12.ImageTransparency = 0.2
instImageButton12.Visible = false
instImageButton12.ImageColor3 = Color3.fromRGB(142, 142, 142)
instImageButton12.Parent = instScreenGui8
local instImageLabel13 = Instance.new("ImageLabel")
instImageLabel13.Size = UDim2.new(1, 0, 1, 0)
instImageLabel13.Image = "rbxassetid://9603826756"
instImageLabel13.BackgroundTransparency = 1
instImageLabel13.Parent = instImageButton12
local cb14 = function(arg1, arg2, arg3) end
buttonClicked = cb14
local cb15 = function(arg1, arg2, arg3) end
buttonClickedDE = cb15
local cb16 = function(arg1, arg2, arg3)
    instImageButton12.Active = false
    instImageButton12.Visible = false
    instImageButton10.Active = false
    instImageButton10.Visible = false 
end
toggleButtonState = cb16
local childAdded17 = workspace.ChildAdded
local cb19 = function() end
local conn18 = childAdded17:Connect(cb19)
local childRemoved20 = workspace.ChildRemoved
local cb22 = function() end
local conn21 = childRemoved20:Connect(cb22)
local inputBegan23 = instImageButton10.InputBegan
local cb25 = function(input, gameProcessedEvent)
    local touchEnabled26 = game:GetService("UserInputService").TouchEnabled 
end
local conn24 = inputBegan23:Connect(cb25)
local inputEnded27 = instImageButton10.InputEnded
local cb29 = function(input, gameProcessedEvent)
    local touchEnabled30 = game:GetService("UserInputService").TouchEnabled 
end
local conn28 = inputEnded27:Connect(cb29)
local inputBegan31 = instImageButton12.InputBegan
local cb33 = function(input, gameProcessedEvent)
    local touchEnabled34 = game:GetService("UserInputService").TouchEnabled 
end
local conn32 = inputBegan31:Connect(cb33)
local inputEnded35 = instImageButton12.InputEnded
local cb37 = function(input, gameProcessedEvent)
    local touchEnabled38 = game:GetService("UserInputService").TouchEnabled 
end
local conn36 = inputEnded35:Connect(cb37)
local inputChanged39 = game:GetService("UserInputService").InputChanged
local cb41 = function(input, gameProcessedEvent) end
local conn40 = inputChanged39:Connect(cb41)
local characterAdded42 = localPlayer1.CharacterAdded
local cb44 = function() end
local conn43 = characterAdded42:Connect(cb44)
task.spawn(function(...) local character45 = localPlayer1.Character end)
local childAdded46 = workspace.ChildAdded
local cb48 = function() end
local conn47 = childAdded46:Connect(cb48)
task.spawn(function(...)
    while true do
        task.wait(0.03) 
    end 
end)
local window1 = OrionLib:MakeWindow({
    Name = "FTAP client",
    ConfigFolder = "FTAP",
    HidePremium = false,
    IntroText = "FTAP client",
    SaveConfig = true
})
local tab2 = window1:MakeTab({
    Name = "LINE",
    Icon = "rbxassetid://7734022107",
    PremiumOnly = false
})
local section3 = tab2:AddSection({ Name = "Silent Aim" })
local cb49 = function(value) end
local slider4 = tab2:AddSlider({
    Name = "Reach Distance",
    Default = 30,
    Max = 50,
    Min = 0,
    Increment = 1,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = "studs",
    Callback = cb49
})
local cb50 = function(state) end
local toggle5 = tab2:AddToggle({ Name = "Silent Aim", Default = false, Callback = cb50 })
local section6 = tab2:AddSection({ Name = "LINE Straight" })
local cb51 = function(state) end
local toggle7 = tab2:AddToggle({
    Name = "Enable Straight",
    Default = false,
    Callback = cb51
})
local cb52 = function(value) end
local slider8 = tab2:AddSlider({
    Name = "Power",
    Default = 200,
    Max = 500,
    Min = 50,
    Increment = 10,
    Callback = cb52
})
local label9 = tab2:AddLabel("Low = Stable | High = Strong")
local section10 = tab2:AddSection({ Name = "Invisible Line" })
local cb53 = function(state)
    local conn55
    if state then
        local heartbeat54 = game:GetService("RunService").Heartbeat
        local cb56 = function() end
        conn55 = heartbeat54:Connect(cb56)
    else
        conn55:Disconnect()
    end 
end
local toggle11 = tab2:AddToggle({
    Name = "Invisible Line",
    Default = false,
    Callback = cb53
})
local section12 = tab2:AddSection({ Name = "Further Extend" })
local cb57 = function(state) end
local toggle13 = tab2:AddToggle({
    Name = "Enable Further Extend",
    Default = false,
    Callback = cb57
})
local cb58 = function(value) end
local slider14 = tab2:AddSlider({
    Name = "Increase Amount",
    Default = 3,
    Max = 25,
    Min = 3,
    Increment = 1,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = "studs",
    Callback = cb58
})
local label15 = tab2:AddLabel("Use Mouse Wheel or Mobile Buttons")
local cb59 = function(state)
    local fartherReach60 = localPlayer1.FartherReach
    localPlayer1.FartherReach.Value = state 
end
local toggle16 = tab2:AddToggle({
    Name = "FartherReach Visual",
    Default = false,
    Callback = cb59
})
local section17 = tab2:AddSection({ Name = "Custom Gradient" })
local cb62 = function(value) end
local slider18 = tab2:AddSlider({
    Name = "Gradient Layers",
    Default = 2,
    Max = 10,
    Min = 2,
    Increment = 1,
    Callback = cb62
})
local cb63 = function(value) end
local colorpicker19 = tab2:AddColorpicker({
    Name = "Color 1",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = cb63
})
local cb64 = function(value) end
local colorpicker20 = tab2:AddColorpicker({
    Name = "Color 2",
    Default = Color3.fromRGB(0, 0, 255),
    Callback = cb64
})
local cb65 = function(value) end
local colorpicker21 = tab2:AddColorpicker({
    Name = "Color 3",
    Default = Color3.fromRGB(0, 255, 0),
    Callback = cb65
})
local cb66 = function(value) end
local colorpicker22 = tab2:AddColorpicker({
    Name = "Color 4",
    Default = Color3.fromRGB(255, 255, 0),
    Callback = cb66
})
local cb67 = function(state)
    if state then
        local dataEvents68 = game.ReplicatedStorage.DataEvents
        local updateLineColorsEvent69 = game.ReplicatedStorage.DataEvents.UpdateLineColorsEvent
    end 
end
local toggle23 = tab2:AddToggle({
    Name = "Enable Custom Gradient",
    Default = false,
    Callback = cb67
})
local section24 = tab2:AddSection({ Name = "Line Color Presets" })
local items2 = {
    "Rainbow",
    "Fire",
    "Ocean",
    "Sunset",
    "Neon",
    "Galaxy",
    "Toxic",
    "Blood",
    "Ice",
    "Gold"
}
for _, item2 in ipairs(items2) do
    local cb = function()
        local dataEvents71 = game.ReplicatedStorage.DataEvents
        local updateLineColorsEvent72 = game.ReplicatedStorage.DataEvents.UpdateLineColorsEvent 
    end
    local button = tab2:AddButton({ Name = item2, Callback = cb }) 
end
local cb100 = function(state)
    if state then
        task.spawn(function(...)
            local dataEvents101 = game.ReplicatedStorage.DataEvents
            local updateLineColorsEvent102 = game.ReplicatedStorage.DataEvents.UpdateLineColorsEvent
            task.wait(0.05)
            local dataEvents103 = game.ReplicatedStorage.DataEvents
            local updateLineColorsEvent104 = game.ReplicatedStorage.DataEvents.UpdateLineColorsEvent
            task.wait(0.05) 
        end)
    else
        task.spawn(function(...) end)
    end 
end
local toggle35 = tab2:AddToggle({ Name = "Rainbow Loop", Default = false, Callback = cb100 })
local tab36 = window1:MakeTab({
    Name = "Visual",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local cb105 = function(state)
    if state then
        game.Lighting.GlobalShadows = false
        game.Lighting.FogEnd = 100000
        game.Lighting.ClockTime = 14
        game.Lighting.Brightness = 2
    else
        game.Lighting.GlobalShadows = true
        game.Lighting.FogEnd = 100000
        game.Lighting.ClockTime = 12
        game.Lighting.Brightness = 1
    end 
end
local toggle37 = tab36:AddToggle({ Name = "Fullbright", Default = false, Callback = cb105 })
local cb106 = function(value) currentCamera7.FieldOfView = value end
local slider38 = tab36:AddSlider({
    Name = "FOV",
    Default = 70,
    Max = 120,
    Min = 70,
    Callback = cb106
})
local cb107 = function(value) setfpscap(120) end
local slider39 = tab36:AddSlider({
    Name = "FPS Cap",
    Default = 120,
    Max = 600,
    Min = 60,
    Increment = 1,
    Callback = cb107
})
local section40 = tab36:AddSection({ Name = "Coin Display Spoofer" })
local cb108 = function(text) end
local textbox41 = tab36:AddTextbox({
    Name = "Set Coins Amount",
    Default = "",
    TextDisappear = true,
    Callback = cb108
})
local section42 = tab36:AddSection({ Name = "Crosshair Customization" })
local cb109 = function(state)
    if state then
        local playerGui110 = localPlayer1.PlayerGui
        CustomCrosshairs.Name = "CustomCrosshairs"
        local playerGui111 = localPlayer1.PlayerGui
        CustomCrosshairs.Parent = playerGui111
        game.Players.LocalPlayer.PlayerGui.Crosshairs.Enabled = false
        CustomCrosshairs.Enabled = true
    else
        local playerGui112 = localPlayer1.PlayerGui
        game.Players.LocalPlayer.PlayerGui.Crosshairs.Enabled = true
        CustomCrosshairs.Enabled = false
    end 
end
local toggle43 = tab36:AddToggle({
    Name = "Show Custom Crosshair",
    Default = false,
    Callback = cb109
})
local cb113 = function(value) end
local slider44 = tab36:AddSlider({
    Name = "Crosshair Opacity",
    Default = 1,
    Max = 1,
    Min = 0,
    Increment = 0.1,
    Callback = cb113
})
local cb114 = function(value) end
local colorpicker45 = tab36:AddColorpicker({
    Name = "Crosshair Color",
    Default = Color3.fromRGB(255, 255, 255),
    Callback = cb114
})
local cb115 = function(state) end
local toggle46 = tab36:AddToggle({
    Name = "Crosshair Rainbow",
    Default = false,
    Callback = cb115
})
local tab47 = window1:MakeTab({
    Name = "Fun",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})
local cb116 = function()
    local players117 = game.Players
    local localPlayer118 = game.Players.LocalPlayer
    local character119 = localPlayer1.Character
    local position120 = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    local menuToys121 = game.ReplicatedStorage.MenuToys
    local spawnToyRemoteFunction122 = game.ReplicatedStorage.MenuToys.SpawnToyRemoteFunction
    task.wait(0.3)
    local grabEvents123 = game.ReplicatedStorage.GrabEvents
    local setNetworkOwner124 = game.ReplicatedStorage.GrabEvents.SetNetworkOwner
    local cFrame125 = game.Players.LocalPlayer.Character.Torso.CFrame
    local playerEvents126 = game.ReplicatedStorage.PlayerEvents
    local stickyPartEvent127 = game.ReplicatedStorage.PlayerEvents.StickyPartEvent
    local makenotification49 = OrionLib:MakeNotification({
        Name = "\xe2\x9c\x85 Success",
        Content = "Pencil attached!",
        Time = 2,
        Image = "rbxassetid://4483345998"
    }) 
end
local button48 = tab47:AddButton({ Name = "Pencil Attach", Callback = cb116 })
task.spawn(function(...)
    task.wait(0.5)
    task.wait(0.03)
    task.wait(0.03)
    task.wait(0.5)
    task.wait(0.03) 
end)
task.spawn(function(...)
    task.wait(0.5)
    task.wait(0.5) 
end)
local players128 = game.Players
local localPlayer129 = players128.LocalPlayer
local displayName130 = localPlayer129.DisplayName
local userId131 = localPlayer129.UserId
local accountAge132 = localPlayer129.AccountAge
local gameId133 = game.GameId
local placeId134 = game.PlaceId
local execname135, execver136 = identifyexecutor()
local mouseEnabled139 = game:GetService("UserInputService").MouseEnabled
local renderStepped140 = game:GetService("RunService").RenderStepped
local cb142 = function() end
local conn141 = renderStepped140:Connect(cb142)
OrionLib:Init()
error("attempt to index function with 'Parent'")
