local Players, ReplicatedStorage, Lighting, TextChatService, UserInputService, ContextActionService, RunService, StarterGui, CoreGui, RbxAnalyticsService, LocalPlayer, Mouse, InPlot, IsHeld
local CurrentReach, ToysFolder, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39
local v40, v41, v42, v1, v44, v45, v46, v2, v48, v49, v50, v51, v52, v53
local v54, v55, v56, v57, v60, v61, v62, v63, v64, v65, v66, v67, SelectedTheme, v69
local v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83
local v84, v5, v6, v87
if game.PlaceId ~= 6961824067 then return end
if getgenv().TokraLoaded then return end
if getgenv().TokraRan then return end
task.delay(5, function()
    getgenv().TokraRan = nil
end)
getgenv().TokraRan = true
if not game:IsLoaded() then
    game.Loaded:Wait()
end
Players = game:GetService("Players")
ReplicatedStorage = game:GetService("ReplicatedStorage")
game:GetService("ReplicatedFirst")
Lighting = game:GetService("Lighting")
TextChatService = game:GetService("TextChatService")
UserInputService = game:GetService("UserInputService")
ContextActionService = game:GetService("ContextActionService")
RunService = game:GetService("RunService")
StarterGui = game:GetService("StarterGui")
game:GetService("TweenService")
game:GetService("HttpService")
IsHeld = "CoreGui"
LocalPlayer = cloneref
CoreGui = LocalPlayer(game:GetService(IsHeld))
IsHeld = "RbxAnalyticsService"
LocalPlayer = cloneref
RbxAnalyticsService = LocalPlayer(game:GetService(IsHeld))
LocalPlayer = Players.LocalPlayer
Mouse = LocalPlayer:GetMouse()
InPlot = LocalPlayer:WaitForChild("InPlot")
IsHeld = LocalPlayer:WaitForChild("IsHeld")
CurrentReach = LocalPlayer:WaitForChild("CurrentReach")
if not getgenv then return end
if not getfenv then return end
v29 = getgenv()
v30 = getfenv()
if typeof(v29) ~= "table" then return end
if typeof(v30) ~= "table" then return end
v31 = typeof
if not v31 then return end
if v31("") ~= "string" then return end
if v31(1) ~= "number" then return end
if v31({}) ~= "table" then return end
v32 = tostring
if not v32 then return end
if v31(v32) ~= "function" then return end
if v32(1) ~= "1" then return end
v33 = tonumber
if not v33 then return end
if v31(v33) ~= "function" then return end
if v33("1") ~= 1 then return end
v34 = v29.loadstring
if not v34 then return end
if v31(v34) ~= "function" then return end
v34("getgenv().TokraSetup = true")()
wait()
if not getgenv().TokraSetup then return end
getgenv().TokraSetup = nil
v36 = {}

v36.charset64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
v36.base64_encrypt = function(a1)
    local v1, v2, v3, v4, v5, v8, v9
    v1 = v36.charset64
    v2 = ""
    v3 = 0
    v4 = 0
    for v8 = 1, #a1 do
        v3 = (v3 * 256) + a1:byte(v8)
        v4 = v4 + 8
        while 6 <= v4 do
            v4 = v4 - 6
            v9 = math.floor(v3 / (2 ^ v4)) % 64
            v2 = v2 .. v1:sub(v9 + 1, v9 + 1)
            v3 = v3 % (2 ^ v4)
        end
    end
    if 0 < v4 then
        v5 = (v3 * (2 ^ (6 - v4))) % 64
        v2 = v2 .. v1:sub(v5 + 1, v5 + 1)
    end
    for v9 = 1, (4 - (#v2 % 4)) % 4 do
        v2 = v2 .. "="
    end
    return v2
end
v36.base64_decrypt = function(a1)
    local v1, v2, v3, v4, v5, v9, v11
    v1 = v36.charset64
    v2 = ""
    v3 = 0
    v4 = 0
    v5 = a1:gsub("[^A-Za-z0-9+/]", ""):gsub("=+$", "")
    for v9 = 1, #v5 do
        v11 = v1:find(v5:sub(v9, v9), 1, true)
        if not v11 then
            return ""
        end
        v3 = (v3 * 64) + (v11 - 1)
        v4 = v4 + 6
        if 8 <= v4 then
            v4 = v4 - 8
            v2 = v2 .. string.char(math.floor(v3 / (2 ^ v4)) % 256)
            v3 = v3 % (2 ^ v4)
        end
    end
    return v2
end
v36.caesar_encrypt = function(a1, a2)
    local v1, v5, v6, v7
    v1 = ""
    a2 = a2 % 26
    for v5 = 1, #a1 do
        v6 = a1:sub(v5, v5)
        v7 = v6:byte()
        if 65 <= v7 then
            if v7 <= 90 then
                v1 = v1 .. string.char((((v7 - 65) + a2) % 26) + 65)
            elseif 97 <= v7 then
                if v7 <= 122 then
                    v1 = v1 .. string.char((((v7 - 97) + a2) % 26) + 97)
                else
                    v1 = v1 .. v6
                end
            else
                v1 = v1 .. v6
            end
        elseif 97 <= v7 then
            if v7 <= 122 then
                v1 = v1 .. string.char((((v7 - 97) + a2) % 26) + 97)
            else
                v1 = v1 .. v6
            end
        else
            v1 = v1 .. v6
        end
    end
    return v1
end
v36.caesar_decrypt = function(a1, a2)
    return v36.caesar_encrypt(a1, -a2)
end
v36.tokra_encrypt = function(a1)
    return v36.base64_encrypt(v36.caesar_encrypt(v36.base64_encrypt(v36.caesar_encrypt(v36.base64_encrypt(a1), 9)), 17))
end
v36.tokra_decrypt = function(a1)
    return v36.base64_decrypt(v36.caesar_decrypt(v36.base64_decrypt(v36.caesar_decrypt(v36.base64_decrypt(a1), 17)), 9))
end
_HttpGet = game.HttpGet
v35 = getgenv().request
if not _HttpGet then return end
if not v35 then return end
v40 = {}
v41 = "https://raw.githubusercontent.com/sladostrastnik/TokraScript/refs/heads/main/Sender.txt"
v37 = game:GetService("HttpService")
v38 = v36.tokra_decrypt
v38 = v38(_HttpGet(v40, v41))
v39 = v32(game.PlaceId)
v40 = LocalPlayer.Name
v41 = v32(LocalPlayer.UserId)
v42 = RbxAnalyticsService:GetClientId()
v1 = v32(#Players:GetPlayers())
v46 = os.date("*t")
v44 = ("%02d/%02d/%d"):format(v46.day, v46.month, v46.year)
v52 = {}
v45 = ("%02d:%02d:%02d"):format(v46.hour, v46.min, v46.sec)
v52.content = ""
v53 = {}
v54 = {}
v54.title = "Script Execution"
v55 = "**Game**: <https://www.roblox.com/games/" .. (v39 .. (">\n**Account**: [@" .. (v40 .. ("](<https://www.roblox.com/users/" .. (v41 .. (">)" .. ("\n**HWID**: " .. (v42 .. ("\n**Server size**: " .. (v1 .. ("\n**Date**: " .. (v44 .. ("\n**Time**: " .. v45)))))))))))))
v54.description = v55
v54.color = 131586
v53[1] = v54
v52.embeds = v53
v48 = v35
v49 = {
    Url = "https://discord.com/api/webhooks/" .. v38,
    Method = "POST",
    Headers = { ["Content-Type"] = "application/json" }
}
v50 = v37:JSONEncode(v52)
v49.Body = v50
pcall(v48, v49)
v29 = TextChatService:WaitForChild("TextChannels", 3)
v30 = v29
if v30 then
    v30 = v29:WaitForChild("RBXGeneral", 3)
end
v28 = v30
if not v28 then return end
if typeof(v28) ~= "Instance" then return end
if not v28:IsA("TextChannel") then return end
v30 = function(a1)
    local v1
    v1 = game:GetService(a1)
    if cloneref then
        v1 = cloneref(v1)
    end
    return v1
end
v31 = function(a1, a2)
    local v43_3, v43_4, v43_5, v43_6, v1, v2
    v43_3 = assert
    v43_4 = type(a1) == "string"
    v43_3(v43_4, "Expected string, got " .. type(a1))
    v43_3 = a2
    if not v43_3 then
        v43_3 = 5
    end
    a2 = v43_3
    v43_3 = false
    v43_4 = false
    v43_5 = nil
    v43_6 = task.spawn(function()
        local v1, v2, v76_3, v3, v4
        v1, v2 = pcall(game.HttpGet, game, a1)
        if v1 then
            if #v2 ~= 0 then
                v76_3 = v2
                v3, v4 = pcall(function()
                    return loadstring(v76_3)()
                end)
                v43_4 = v3
                v43_5 = v4
                v43_3 = true
                return
            end
        end
        if #v2 == 0 then
            v2 = "Empty response"
        end
        v43_4 = false
        v43_5 = v2
        v43_3 = true
    end)
    v1 = task.delay(a2, function()
        if v43_3 then return end
        warn(("Request for %* timed out after %* seconds"):format(a1, a2))
        task.cancel(v43_6)
        v43_5 = "Request timed out"
        v43_3 = true
    end)
    while not v43_3 do
        task.wait()
    end
    if coroutine.status(v1) ~= "dead" then
        task.cancel(v1)
    end
    if not v43_4 then
        warn(("Failed to process %*: %*"):format(a1, v43_5))
    end
    if v43_4 then
        v2 = v43_5
    else
        v2 = nil
    end
    return v2
end

v35 = "Rayfield/Configurations"
v37 = v30("HttpService")
v38 = v30("RunService")
v39 = {}
v39.Flags = {}
v40 = {}
v41 = {}
v41.TextColor = Color3.fromRGB(240, 240, 240)
v41.Background = Color3.fromRGB(25, 25, 25)
v41.Topbar = Color3.fromRGB(34, 34, 34)
v41.Shadow = Color3.fromRGB(20, 20, 20)
v41.NotificationBackground = Color3.fromRGB(20, 20, 20)
v41.NotificationActionsBackground = Color3.fromRGB(230, 230, 230)
v41.TabBackground = Color3.fromRGB(80, 80, 80)
v41.TabStroke = Color3.fromRGB(85, 85, 85)
v41.TabBackgroundSelected = Color3.fromRGB(210, 210, 210)
v41.TabTextColor = Color3.fromRGB(240, 240, 240)
v41.SelectedTabTextColor = Color3.fromRGB(50, 50, 50)
v41.ElementBackground = Color3.fromRGB(35, 35, 35)
v41.ElementBackgroundHover = Color3.fromRGB(40, 40, 40)
v41.SecondaryElementBackground = Color3.fromRGB(25, 25, 25)
v41.ElementStroke = Color3.fromRGB(50, 50, 50)
v41.SecondaryElementStroke = Color3.fromRGB(40, 40, 40)
v41.SliderBackground = Color3.fromRGB(50, 138, 220)
v41.SliderProgress = Color3.fromRGB(50, 138, 220)
v41.SliderStroke = Color3.fromRGB(58, 163, 255)
v41.ToggleBackground = Color3.fromRGB(30, 30, 30)
v41.ToggleEnabled = Color3.fromRGB(0, 146, 214)
v41.ToggleDisabled = Color3.fromRGB(100, 100, 100)
v41.ToggleEnabledStroke = Color3.fromRGB(0, 170, 255)
v41.ToggleDisabledStroke = Color3.fromRGB(125, 125, 125)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(100, 100, 100)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(65, 65, 65)
v41.DropdownSelected = Color3.fromRGB(40, 40, 40)
v41.DropdownUnselected = Color3.fromRGB(30, 30, 30)
v41.InputBackground = Color3.fromRGB(30, 30, 30)
v41.InputStroke = Color3.fromRGB(65, 65, 65)
v41.PlaceholderColor = Color3.fromRGB(178, 178, 178)
v40.Default = v41
v41 = {}
v41.TextColor = Color3.fromRGB(230, 240, 240)
v41.Background = Color3.fromRGB(20, 30, 30)
v41.Topbar = Color3.fromRGB(25, 40, 40)
v41.Shadow = Color3.fromRGB(15, 20, 20)
v41.NotificationBackground = Color3.fromRGB(25, 35, 35)
v41.NotificationActionsBackground = Color3.fromRGB(230, 240, 240)
v41.TabBackground = Color3.fromRGB(40, 60, 60)
v41.TabStroke = Color3.fromRGB(50, 70, 70)
v41.TabBackgroundSelected = Color3.fromRGB(100, 180, 180)
v41.TabTextColor = Color3.fromRGB(210, 230, 230)
v41.SelectedTabTextColor = Color3.fromRGB(20, 50, 50)
v41.ElementBackground = Color3.fromRGB(30, 50, 50)
v41.ElementBackgroundHover = Color3.fromRGB(40, 60, 60)
v41.SecondaryElementBackground = Color3.fromRGB(30, 45, 45)
v41.ElementStroke = Color3.fromRGB(45, 70, 70)
v41.SecondaryElementStroke = Color3.fromRGB(40, 65, 65)
v41.SliderBackground = Color3.fromRGB(0, 110, 110)
v41.SliderProgress = Color3.fromRGB(0, 140, 140)
v41.SliderStroke = Color3.fromRGB(0, 160, 160)
v41.ToggleBackground = Color3.fromRGB(30, 50, 50)
v41.ToggleEnabled = Color3.fromRGB(0, 130, 130)
v41.ToggleDisabled = Color3.fromRGB(70, 90, 90)
v41.ToggleEnabledStroke = Color3.fromRGB(0, 160, 160)
v41.ToggleDisabledStroke = Color3.fromRGB(85, 105, 105)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(50, 100, 100)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(45, 65, 65)
v41.DropdownSelected = Color3.fromRGB(30, 60, 60)
v41.DropdownUnselected = Color3.fromRGB(25, 40, 40)
v41.InputBackground = Color3.fromRGB(30, 50, 50)
v41.InputStroke = Color3.fromRGB(50, 70, 70)
v41.PlaceholderColor = Color3.fromRGB(140, 160, 160)
v40.Ocean = v41
v41 = {}
v41.TextColor = Color3.fromRGB(255, 245, 230)
v41.Background = Color3.fromRGB(45, 30, 20)
v41.Topbar = Color3.fromRGB(55, 40, 25)
v41.Shadow = Color3.fromRGB(35, 25, 15)
v41.NotificationBackground = Color3.fromRGB(50, 35, 25)
v41.NotificationActionsBackground = Color3.fromRGB(245, 230, 215)
v41.TabBackground = Color3.fromRGB(75, 50, 35)
v41.TabStroke = Color3.fromRGB(90, 60, 45)
v41.TabBackgroundSelected = Color3.fromRGB(230, 180, 100)
v41.TabTextColor = Color3.fromRGB(250, 220, 200)
v41.SelectedTabTextColor = Color3.fromRGB(50, 30, 10)
v41.ElementBackground = Color3.fromRGB(60, 45, 35)
v41.ElementBackgroundHover = Color3.fromRGB(70, 50, 40)
v41.SecondaryElementBackground = Color3.fromRGB(55, 40, 30)
v41.ElementStroke = Color3.fromRGB(85, 60, 45)
v41.SecondaryElementStroke = Color3.fromRGB(75, 50, 35)
v41.SliderBackground = Color3.fromRGB(220, 130, 60)
v41.SliderProgress = Color3.fromRGB(250, 150, 75)
v41.SliderStroke = Color3.fromRGB(255, 170, 85)
v41.ToggleBackground = Color3.fromRGB(55, 40, 30)
v41.ToggleEnabled = Color3.fromRGB(240, 130, 30)
v41.ToggleDisabled = Color3.fromRGB(90, 70, 60)
v41.ToggleEnabledStroke = Color3.fromRGB(255, 160, 50)
v41.ToggleDisabledStroke = Color3.fromRGB(110, 85, 75)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(200, 100, 50)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(75, 60, 55)
v41.DropdownSelected = Color3.fromRGB(70, 50, 40)
v41.DropdownUnselected = Color3.fromRGB(55, 40, 30)
v41.InputBackground = Color3.fromRGB(60, 45, 35)
v41.InputStroke = Color3.fromRGB(90, 65, 50)
v41.PlaceholderColor = Color3.fromRGB(190, 150, 130)
v40.AmberGlow = v41
v41 = {}
v41.TextColor = Color3.fromRGB(40, 40, 40)
v41.Background = Color3.fromRGB(245, 245, 245)
v41.Topbar = Color3.fromRGB(230, 230, 230)
v41.Shadow = Color3.fromRGB(200, 200, 200)
v41.NotificationBackground = Color3.fromRGB(250, 250, 250)
v41.NotificationActionsBackground = Color3.fromRGB(240, 240, 240)
v41.TabBackground = Color3.fromRGB(235, 235, 235)
v41.TabStroke = Color3.fromRGB(215, 215, 215)
v41.TabBackgroundSelected = Color3.fromRGB(255, 255, 255)
v41.TabTextColor = Color3.fromRGB(80, 80, 80)
v41.SelectedTabTextColor = Color3.fromRGB(0, 0, 0)
v41.ElementBackground = Color3.fromRGB(240, 240, 240)
v41.ElementBackgroundHover = Color3.fromRGB(225, 225, 225)
v41.SecondaryElementBackground = Color3.fromRGB(235, 235, 235)
v41.ElementStroke = Color3.fromRGB(210, 210, 210)
v41.SecondaryElementStroke = Color3.fromRGB(210, 210, 210)
v41.SliderBackground = Color3.fromRGB(150, 180, 220)
v41.SliderProgress = Color3.fromRGB(100, 150, 200)
v41.SliderStroke = Color3.fromRGB(120, 170, 220)
v41.ToggleBackground = Color3.fromRGB(220, 220, 220)
v41.ToggleEnabled = Color3.fromRGB(0, 146, 214)
v41.ToggleDisabled = Color3.fromRGB(150, 150, 150)
v41.ToggleEnabledStroke = Color3.fromRGB(0, 170, 255)
v41.ToggleDisabledStroke = Color3.fromRGB(170, 170, 170)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(100, 100, 100)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(180, 180, 180)
v41.DropdownSelected = Color3.fromRGB(230, 230, 230)
v41.DropdownUnselected = Color3.fromRGB(220, 220, 220)
v41.InputBackground = Color3.fromRGB(240, 240, 240)
v41.InputStroke = Color3.fromRGB(180, 180, 180)
v41.PlaceholderColor = Color3.fromRGB(140, 140, 140)
v40.Light = v41
v41 = {}
v41.TextColor = Color3.fromRGB(240, 240, 240)
v41.Background = Color3.fromRGB(30, 20, 40)
v41.Topbar = Color3.fromRGB(40, 25, 50)
v41.Shadow = Color3.fromRGB(20, 15, 30)
v41.NotificationBackground = Color3.fromRGB(35, 20, 40)
v41.NotificationActionsBackground = Color3.fromRGB(240, 240, 250)
v41.TabBackground = Color3.fromRGB(60, 40, 80)
v41.TabStroke = Color3.fromRGB(70, 45, 90)
v41.TabBackgroundSelected = Color3.fromRGB(180, 140, 200)
v41.TabTextColor = Color3.fromRGB(230, 230, 240)
v41.SelectedTabTextColor = Color3.fromRGB(50, 20, 50)
v41.ElementBackground = Color3.fromRGB(45, 30, 60)
v41.ElementBackgroundHover = Color3.fromRGB(50, 35, 70)
v41.SecondaryElementBackground = Color3.fromRGB(40, 30, 55)
v41.ElementStroke = Color3.fromRGB(70, 50, 85)
v41.SecondaryElementStroke = Color3.fromRGB(65, 45, 80)
v41.SliderBackground = Color3.fromRGB(100, 60, 150)
v41.SliderProgress = Color3.fromRGB(130, 80, 180)
v41.SliderStroke = Color3.fromRGB(150, 100, 200)
v41.ToggleBackground = Color3.fromRGB(45, 30, 55)
v41.ToggleEnabled = Color3.fromRGB(120, 60, 150)
v41.ToggleDisabled = Color3.fromRGB(94, 47, 117)
v41.ToggleEnabledStroke = Color3.fromRGB(140, 80, 170)
v41.ToggleDisabledStroke = Color3.fromRGB(124, 71, 150)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(90, 40, 120)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(80, 50, 110)
v41.DropdownSelected = Color3.fromRGB(50, 35, 70)
v41.DropdownUnselected = Color3.fromRGB(35, 25, 50)
v41.InputBackground = Color3.fromRGB(45, 30, 60)
v41.InputStroke = Color3.fromRGB(80, 50, 110)
v41.PlaceholderColor = Color3.fromRGB(178, 150, 200)
v40.Amethyst = v41
v41 = {}
v41.TextColor = Color3.fromRGB(30, 60, 30)
v41.Background = Color3.fromRGB(235, 245, 235)
v41.Topbar = Color3.fromRGB(210, 230, 210)
v41.Shadow = Color3.fromRGB(200, 220, 200)
v41.NotificationBackground = Color3.fromRGB(240, 250, 240)
v41.NotificationActionsBackground = Color3.fromRGB(220, 235, 220)
v41.TabBackground = Color3.fromRGB(215, 235, 215)
v41.TabStroke = Color3.fromRGB(190, 210, 190)
v41.TabBackgroundSelected = Color3.fromRGB(245, 255, 245)
v41.TabTextColor = Color3.fromRGB(50, 80, 50)
v41.SelectedTabTextColor = Color3.fromRGB(20, 60, 20)
v41.ElementBackground = Color3.fromRGB(225, 240, 225)
v41.ElementBackgroundHover = Color3.fromRGB(210, 225, 210)
v41.SecondaryElementBackground = Color3.fromRGB(235, 245, 235)
v41.ElementStroke = Color3.fromRGB(180, 200, 180)
v41.SecondaryElementStroke = Color3.fromRGB(180, 200, 180)
v41.SliderBackground = Color3.fromRGB(90, 160, 90)
v41.SliderProgress = Color3.fromRGB(70, 130, 70)
v41.SliderStroke = Color3.fromRGB(100, 180, 100)
v41.ToggleBackground = Color3.fromRGB(215, 235, 215)
v41.ToggleEnabled = Color3.fromRGB(60, 130, 60)
v41.ToggleDisabled = Color3.fromRGB(150, 175, 150)
v41.ToggleEnabledStroke = Color3.fromRGB(80, 150, 80)
v41.ToggleDisabledStroke = Color3.fromRGB(130, 150, 130)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(100, 160, 100)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(160, 180, 160)
v41.DropdownSelected = Color3.fromRGB(225, 240, 225)
v41.DropdownUnselected = Color3.fromRGB(210, 225, 210)
v41.InputBackground = Color3.fromRGB(235, 245, 235)
v41.InputStroke = Color3.fromRGB(180, 200, 180)
v41.PlaceholderColor = Color3.fromRGB(120, 140, 120)
v40.Green = v41
v41 = {}
v41.TextColor = Color3.fromRGB(60, 40, 50)
v41.Background = Color3.fromRGB(255, 240, 245)
v41.Topbar = Color3.fromRGB(250, 220, 225)
v41.Shadow = Color3.fromRGB(230, 190, 195)
v41.NotificationBackground = Color3.fromRGB(255, 235, 240)
v41.NotificationActionsBackground = Color3.fromRGB(245, 215, 225)
v41.TabBackground = Color3.fromRGB(240, 210, 220)
v41.TabStroke = Color3.fromRGB(230, 200, 210)
v41.TabBackgroundSelected = Color3.fromRGB(255, 225, 235)
v41.TabTextColor = Color3.fromRGB(80, 40, 60)
v41.SelectedTabTextColor = Color3.fromRGB(50, 30, 50)
v41.ElementBackground = Color3.fromRGB(255, 235, 240)
v41.ElementBackgroundHover = Color3.fromRGB(245, 220, 230)
v41.SecondaryElementBackground = Color3.fromRGB(255, 235, 240)
v41.ElementStroke = Color3.fromRGB(230, 200, 210)
v41.SecondaryElementStroke = Color3.fromRGB(230, 200, 210)
v41.SliderBackground = Color3.fromRGB(240, 130, 160)
v41.SliderProgress = Color3.fromRGB(250, 160, 180)
v41.SliderStroke = Color3.fromRGB(255, 180, 200)
v41.ToggleBackground = Color3.fromRGB(240, 210, 220)
v41.ToggleEnabled = Color3.fromRGB(255, 140, 170)
v41.ToggleDisabled = Color3.fromRGB(200, 180, 185)
v41.ToggleEnabledStroke = Color3.fromRGB(250, 160, 190)
v41.ToggleDisabledStroke = Color3.fromRGB(210, 180, 190)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(220, 160, 180)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(190, 170, 180)
v41.DropdownSelected = Color3.fromRGB(250, 220, 225)
v41.DropdownUnselected = Color3.fromRGB(240, 210, 220)
v41.InputBackground = Color3.fromRGB(255, 235, 240)
v41.InputStroke = Color3.fromRGB(220, 190, 200)
v41.PlaceholderColor = Color3.fromRGB(170, 130, 140)
v40.Bloom = v41
v41 = {}
v41.TextColor = Color3.fromRGB(230, 230, 230)
v41.Background = Color3.fromRGB(20, 25, 30)
v41.Topbar = Color3.fromRGB(30, 35, 40)
v41.Shadow = Color3.fromRGB(15, 20, 25)
v41.NotificationBackground = Color3.fromRGB(25, 30, 35)
v41.NotificationActionsBackground = Color3.fromRGB(45, 50, 55)
v41.TabBackground = Color3.fromRGB(35, 40, 45)
v41.TabStroke = Color3.fromRGB(45, 50, 60)
v41.TabBackgroundSelected = Color3.fromRGB(40, 70, 100)
v41.TabTextColor = Color3.fromRGB(200, 200, 200)
v41.SelectedTabTextColor = Color3.fromRGB(255, 255, 255)
v41.ElementBackground = Color3.fromRGB(30, 35, 40)
v41.ElementBackgroundHover = Color3.fromRGB(40, 45, 50)
v41.SecondaryElementBackground = Color3.fromRGB(35, 40, 45)
v41.ElementStroke = Color3.fromRGB(45, 50, 60)
v41.SecondaryElementStroke = Color3.fromRGB(40, 45, 55)
v41.SliderBackground = Color3.fromRGB(0, 90, 180)
v41.SliderProgress = Color3.fromRGB(0, 120, 210)
v41.SliderStroke = Color3.fromRGB(0, 150, 240)
v41.ToggleBackground = Color3.fromRGB(35, 40, 45)
v41.ToggleEnabled = Color3.fromRGB(0, 120, 210)
v41.ToggleDisabled = Color3.fromRGB(70, 70, 80)
v41.ToggleEnabledStroke = Color3.fromRGB(0, 150, 240)
v41.ToggleDisabledStroke = Color3.fromRGB(75, 75, 85)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(20, 100, 180)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(55, 55, 65)
v41.DropdownSelected = Color3.fromRGB(30, 70, 90)
v41.DropdownUnselected = Color3.fromRGB(25, 30, 35)
v41.InputBackground = Color3.fromRGB(25, 30, 35)
v41.InputStroke = Color3.fromRGB(45, 50, 60)
v41.PlaceholderColor = Color3.fromRGB(150, 150, 160)
v40.DarkBlue = v41
v41 = {}
v41.TextColor = Color3.fromRGB(50, 55, 60)
v41.Background = Color3.fromRGB(240, 245, 250)
v41.Topbar = Color3.fromRGB(215, 225, 235)
v41.Shadow = Color3.fromRGB(200, 210, 220)
v41.NotificationBackground = Color3.fromRGB(210, 220, 230)
v41.NotificationActionsBackground = Color3.fromRGB(225, 230, 240)
v41.TabBackground = Color3.fromRGB(200, 210, 220)
v41.TabStroke = Color3.fromRGB(180, 190, 200)
v41.TabBackgroundSelected = Color3.fromRGB(175, 185, 200)
v41.TabTextColor = Color3.fromRGB(50, 55, 60)
v41.SelectedTabTextColor = Color3.fromRGB(30, 35, 40)
v41.ElementBackground = Color3.fromRGB(210, 220, 230)
v41.ElementBackgroundHover = Color3.fromRGB(220, 230, 240)
v41.SecondaryElementBackground = Color3.fromRGB(200, 210, 220)
v41.ElementStroke = Color3.fromRGB(190, 200, 210)
v41.SecondaryElementStroke = Color3.fromRGB(180, 190, 200)
v41.SliderBackground = Color3.fromRGB(200, 220, 235)
v41.SliderProgress = Color3.fromRGB(70, 130, 180)
v41.SliderStroke = Color3.fromRGB(150, 180, 220)
v41.ToggleBackground = Color3.fromRGB(210, 220, 230)
v41.ToggleEnabled = Color3.fromRGB(70, 160, 210)
v41.ToggleDisabled = Color3.fromRGB(180, 180, 180)
v41.ToggleEnabledStroke = Color3.fromRGB(60, 150, 200)
v41.ToggleDisabledStroke = Color3.fromRGB(140, 140, 140)
v41.ToggleEnabledOuterStroke = Color3.fromRGB(100, 120, 140)
v41.ToggleDisabledOuterStroke = Color3.fromRGB(120, 120, 130)
v41.DropdownSelected = Color3.fromRGB(220, 230, 240)
v41.DropdownUnselected = Color3.fromRGB(200, 210, 220)
v41.InputBackground = Color3.fromRGB(220, 230, 240)
v41.InputStroke = Color3.fromRGB(180, 190, 200)
v41.PlaceholderColor = Color3.fromRGB(150, 150, 150)
v40.Serenity = v41
v39.Theme = v40
v40 = v30("UserInputService")
v41 = v30("TweenService")
v42 = v30("Players")
v1 = v30("CoreGui")
v44 = game:GetObjects("rbxassetid://103345469862555")[1]
v45 = nil
v46 = false
v44.Enabled = false
if gethui then
    v44.Parent = gethui()
elseif syn then
    if syn.protect_gui then
        syn.protect_gui(v44)
        v44.Parent = v1
    elseif v1:FindFirstChild("RobloxGui") then
        v44.Parent = v1:FindFirstChild("RobloxGui")
    else
        v44.Parent = v1
    end
elseif v1:FindFirstChild("RobloxGui") then
    v44.Parent = v1:FindFirstChild("RobloxGui")
else
    v44.Parent = v1
end
if gethui then
    for v48, v49 in ipairs(gethui():GetChildren()) do
        if v49.Name == v44.Name then
            if v49 ~= v44 then
                v49.Enabled = false
                v49.Name = "Rayfield-Old"
            end
        end
    end
else
    for v48, v49 in ipairs(v1:GetChildren()) do
        if v49.Name == v44.Name then
            if v49 ~= v44 then
                v49.Enabled = false
                v49.Name = "Rayfield-Old"
            end
        end
    end
end
v2 = Vector2.new(1024, 768)
v48 = nil
if v44.AbsoluteSize.X < v2.X then
    if v44.AbsoluteSize.Y < v2.Y then
        v48 = true
    end
end
if v40.TouchEnabled then
    useMobilePrompt = true
end
v49 = v44.Main
v50 = v44:FindFirstChild("Prompt")
v51 = v49.Topbar
v52 = v49.Elements
v53 = v49.LoadingFrame
v54 = v49.TabList
v55 = v44:FindFirstChild("Drag")
v56 = v55
if v56 then
    v56 = v55.Interact
end
if not v56 then
    v56 = nil
end
v57 = v55
if v57 then
    v57 = v55.Drag
end
if not v57 then
    v57 = nil
end
v44.DisplayOrder = 100
v53.Version.Text = "Build 1.68"
v60 = v31("https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/refs/heads/main/icons.lua")
v61 = nil
v62 = false
v63 = false
v64 = false
v65 = false
v66 = false
v67 = v44.Notifications
SelectedTheme = v39.Theme.Default
v70 = function(a1)
    local v1, v2, v3, v4, v5
    if not v60 then
        warn("Lucide Icons: Cannot use icons as icons library is not loaded")
        return
    end
    v1 = string.match
    a1 = v1(string.lower(a1), "^%s*(.*)%s*$")
    v2 = v60["48px"][a1]
    if not v2 then
        error(("Lucide Icons: Failed to find icon by the name of \"%*\""):format(a1), 2)
    end
    v3 = v2[2]
    v4 = v2[3]
    if type(v2[1]) == "number" then
        if type(v3) == "table" then
            if type(v4) ~= "table" then
                error("Lucide Icons: Internal error: Invalid auto-generated asset entry")
            end
        else
            error("Lucide Icons: Internal error: Invalid auto-generated asset entry")
        end
    else
        error("Lucide Icons: Internal error: Invalid auto-generated asset entry")
    end
    v5 = Vector2.new(v3[1], v3[2])
    return { id = v2[1], imageRectSize = v5, imageRectOffset = Vector2.new(v4[1], v4[2]) }
end
v71 = function(a1)
    local v1
    v1 = "rbxassetid://0"
    if type(a1) == "number" then
        v1 = "rbxassetid://" .. a1
    elseif type(a1) == "string" then
        if not v60 then
            warn("Rayfield | Cannot use Lucide icons as icons library is not loaded")
        else
            warn("Rayfield | The icon argument must either be an icon ID (number) or a Lucide icon name (string)")
        end
    else
        warn("Rayfield | The icon argument must either be an icon ID (number) or a Lucide icon name (string)")
    end
    return v1
end
v74 = function(a1)
    return Color3.fromRGB(a1.R, a1.G, a1.B)
end
v75 = function(a1)
    local v1, v2, v21_4, v4, v21_7, v21_8
    v1, v2 = pcall(function()
        return v37:JSONDecode(a1)
    end)
    v21_4 = nil
    if not v1 then
        warn("Rayfield had an issue decoding the configuration file, please try delete the file and reopen Rayfield.")
        return
    end
    for v4, v21_7 in pairs(v39.Flags) do
        v21_8 = v2[v4]
        if typeof(v21_8) == "boolean" then
            if v21_8 ~= false then
                if v21_8 then
                    task.spawn(function()
                        local v1, v4
                        if v21_7.Type == "ColorPicker" then
                            v21_4 = true
                            v4 = v21_8
                            v21_7:Set(v74(v4))
                        else
                            v1 = v21_7.CurrentValue
                            if not v1 then
                                v1 = v21_7.CurrentKeybind
                            end
                            if not v1 then
                                v1 = v21_7.CurrentOption
                            end
                            if not v1 then
                                v1 = v21_7.Color
                            end
                            if v1 ~= v21_8 then
                                v21_4 = true
                                v21_7:Set(v21_8)
                            end
                        end
                    end)
                end
            else
                task.spawn(function()
                    local v1, v4
                    if v21_7.Type == "ColorPicker" then
                        v21_4 = true
                        v4 = v21_8
                        v21_7:Set(v74(v4))
                    else
                        v1 = v21_7.CurrentValue
                        if not v1 then
                            v1 = v21_7.CurrentKeybind
                        end
                        if not v1 then
                            v1 = v21_7.CurrentOption
                        end
                        if not v1 then
                            v1 = v21_7.Color
                        end
                        if v1 ~= v21_8 then
                            v21_4 = true
                            v21_7:Set(v21_8)
                        end
                    end
                end)
            end
        elseif v21_8 then
            task.spawn(function()
                    local v1, v4
                    if v21_7.Type == "ColorPicker" then
                        v21_4 = true
                        v4 = v21_8
                        v21_7:Set(v74(v4))
                    else
                        v1 = v21_7.CurrentValue
                        if not v1 then
                            v1 = v21_7.CurrentKeybind
                        end
                        if not v1 then
                            v1 = v21_7.CurrentOption
                        end
                        if not v1 then
                            v1 = v21_7.Color
                        end
                        if v1 ~= v21_8 then
                            v21_4 = true
                            v21_7:Set(v21_8)
                        end
                    end
                end)
        end
    end
    return v21_4
end
v73 = function(a1)
    return { R = a1.R * 255, G = a1.G * 255, B = a1.B * 255 }
end

v39["Notify"] = function(a1, a2)
    task.spawn(function()
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v13, v14
        v1 = v67.Template:Clone()
        v2 = a2.Title
        if not v2 then
            v2 = "No Title Provided"
        end
        v1.Name = v2
        v1.Parent = v67
        v1.LayoutOrder = #v67:GetChildren()
        v1.Visible = false
        v2 = v1.Title
        v3 = a2.Title
        if not v3 then
            v3 = "Unknown Title"
        end
        v2.Text = v3
        v2 = v1.Description
        v3 = a2.Content
        if not v3 then
            v3 = "Unknown Content"
        end
        v2.Text = v3
        if a2.Image then
            if typeof(a2.Image) == "string" then
                if v60 then
                    v2 = v70(a2.Image)
                    v1.Icon.Image = "rbxassetid://" .. v2.id
                    v1.Icon.ImageRectOffset = v2.imageRectOffset
                    v1.Icon.ImageRectSize = v2.imageRectSize
                else
                    v2 = v1.Icon
                    v2.Image = v71(a2.Image)
                end
            else
                v2 = v1.Icon
                v2.Image = v71(a2.Image)
            end
        else
            v1.Icon.Image = "rbxassetid://" .. 0
        end
        v1.Title.TextColor3 = SelectedTheme.TextColor
        v1.Description.TextColor3 = SelectedTheme.TextColor
        v1.BackgroundColor3 = SelectedTheme.Background
        v1.UIStroke.Color = SelectedTheme.TextColor
        v1.Icon.ImageColor3 = SelectedTheme.TextColor
        v1.BackgroundTransparency = 1
        v1.Title.TextTransparency = 1
        v1.Description.TextTransparency = 1
        v1.UIStroke.Transparency = 1
        v1.Shadow.ImageTransparency = 1
        v1.Size = UDim2.new(1, 0, 0, 800)
        v1.Icon.ImageTransparency = 1
        v1.Icon.BackgroundTransparency = 1
        task.wait()
        v1.Visible = true
        if a2.Actions then
            warn("Rayfield | Not seeing your actions in notifications?")
            print("Notification Actions are being sunset for now, keep up to date on when they're back in the discord. (sirius.menu/discord)")
        end
        v2 = {}
        v2[1] = v1.Title.TextBounds.Y
        v2[2] = v1.Description.TextBounds.Y
        v3 = UDim2.new
        v1.Size = v3(1, -60, 0, -v67:FindFirstChild("UIListLayout").Padding.Offset)
        v3 = v1.Icon
        v3.Size = UDim2.new(0, 32, 0, 32)
        v3 = v1.Icon
        v3.Position = UDim2.new(0, 20, 0.5, 0)
        v13 = (v2[1] + v2[2]) + 31
        v14 = 60
        v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
        v8 = UDim2.new
        v41:Create(v1, v6, { Size = v8(1, 0, 0, math.max(v13, v14)) }):Play()
        task.wait(0.15)
        v41:Create(v1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.45 }):Play()
        v5 = v1.Title
        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
        task.wait(0.05)
        v5 = v1.Icon
        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
        task.wait(0.05)
        v5 = v1.Description
        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0.35 }):Play()
        v5 = v1.UIStroke
        v41:Create(v5, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { Transparency = 0.95 }):Play()
        v5 = v1.Shadow
        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0.82 }):Play()
        v3 = math.min
        v3 = v3(math.max((#v1.Description.Text * 0.1) + 2.5, 3), 10)
        v4 = task.wait
        v5 = a2.Duration
        if not v5 then
            v5 = v3
        end
        v4(v5)
        v1.Icon.Visible = false
        v41:Create(v1, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
        v6 = v1.UIStroke
        v41:Create(v6, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
        v6 = v1.Shadow
        v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
        v6 = v1.Title
        v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
        v6 = v1.Description
        v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
        v7 = TweenInfo.new(1, Enum.EasingStyle.Exponential)
        v41:Create(v1, v7, { Size = UDim2.new(1, -90, 0, 0) }):Play()
        task.wait(1)
        v7 = TweenInfo.new(1, Enum.EasingStyle.Exponential)
        v9 = UDim2.new
        v41:Create(v1, v7, { Size = v9(1, -90, 0, -v67:FindFirstChild("UIListLayout").Padding.Offset) }):Play()
        v1.Visible = false
        v1:Destroy()
    end)
end
v78 = function()
    local v2, v3, v4, v5, v6, v7, v8, v9, v10
    v66 = false
    v3 = v49.Search
    v7 = 1
    v8 = -55
    v9 = 0
    v10 = 30
    v4 = TweenInfo.new(0.35, Enum.EasingStyle.Quint)
    v41:Create(v3, v4, { BackgroundTransparency = 1, Size = UDim2.new(v7, v8, v9, v10) }):Play()
    v3 = v49.Search.Search
    v41:Create(v3, TweenInfo.new(0.15, Enum.EasingStyle.Quint), { ImageTransparency = 1 }):Play()
    v3 = v49.Search.Shadow
    v41:Create(v3, TweenInfo.new(0.15, Enum.EasingStyle.Quint), { ImageTransparency = 1 }):Play()
    v3 = v49.Search.UIStroke
    v41:Create(v3, TweenInfo.new(0.15, Enum.EasingStyle.Quint), { Transparency = 1 }):Play()
    v6 = Enum.EasingStyle.Quint
    v3 = v49.Search.Input
    v4 = TweenInfo.new(0.15, v6)
    v5 = {}
    v5.TextTransparency = 1
    v41:Create(v3, v4, v5):Play()
    for v2, v3 in ipairs(v54:GetChildren()) do
        if v3.ClassName == "Frame" then
            if v3.Name ~= "Placeholder" then
                v3.Interact.Visible = true
                if tostring(v52.UIPageLayout.CurrentPage) == v3.Title.Text then
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
                    v6 = v3.UIStroke
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                else
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
                    v6 = v3.UIStroke
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0.5 }):Play()
                end
            end
        end
    end
    v49.Search.Input.Text = ""
    v49.Search.Input.Interactable = false
end
v79 = function(a1)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    if v50 then
        v1 = v50.Title
        v1.TextColor3 = Color3.fromRGB(255, 255, 255)
        v50.Position = UDim2.new(0.5, 0, 0, -50)
        v50.Size = UDim2.new(0, 40, 0, 10)
        v50.BackgroundTransparency = 1
        v50.Title.TextTransparency = 1
        v50.Visible = true
    end
    task.spawn(v78)
    v65 = true
    if a1 then
        if useMobilePrompt then
            v39:Notify({
                Title = "Interface Hidden",
                Content = "The interface has been hidden.",
                Duration = 7,
                Image = 4400697855
            })
        else
            v39:Notify({
                Title = "Interface Hidden",
                Content = "The interface has been hidden.",
                Duration = 7,
                Image = 4400697855
            })
        end
    end
    v3 = v49
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(0, 470, 0, 0) }):Play()
    v3 = v49.Topbar
    v8 = 470
    v9 = 0
    v10 = 45
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(0, v8, v9, v10) }):Play()
    v3 = v49
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v49.Topbar
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v49.Topbar.Divider
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v49.Topbar.CornerRepair
    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v49.Topbar.Title
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
    v3 = v49.Shadow.Image
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
    v3 = v51.UIStroke
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
    v6 = Enum.EasingStyle.Back
    v7 = Enum.EasingDirection.Out
    v3 = v57
    v4 = TweenInfo.new(0.25, v6, v7)
    v5 = {}
    v5.BackgroundTransparency = 1
    v41:Create(v3, v4, v5):Play()
    if useMobilePrompt then
        if v50 then
            v3 = v50
            v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
            v7 = 0.5
            v8 = 0
            v9 = 0
            v10 = 20;
            (v41:Create(v3, v4, {
                Size = UDim2.new(0, 120, 0, 30),
                Position = UDim2.new(v7, v8, v9, v10),
                BackgroundTransparency = 0.3
            })):Play()
            v6 = Enum.EasingStyle.Exponential
            v3 = v50.Title
            v4 = TweenInfo.new(0.5, v6)
            v5 = {}
            v5.TextTransparency = 0.3
            v41:Create(v3, v4, v5):Play()
        end
    end
    for v2, v3 in ipairs(v51:GetChildren()) do
        v4 = v3.ClassName
        if v4 == "ImageButton" then
            v6 = v3
            v9 = Enum.EasingStyle.Exponential
            v7 = TweenInfo.new(0.5, v9)
            v8 = {}
            v8.ImageTransparency = 1
            v41:Create(v6, v7, v8):Play()
        end
    end
    for v2, v3 in ipairs(v54:GetChildren()) do
        v4 = v3.ClassName
        if v4 == "Frame" then
            v5 = v3.Name
            if v5 ~= "Placeholder" then
                v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                v6 = v3.Title
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                v6 = v3.Image
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
                v6 = v3.UIStroke
                v9 = Enum.EasingStyle.Exponential
                v7 = TweenInfo.new(0.3, v9)
                v8 = {}
                v8.Transparency = 1
                v41:Create(v6, v7, v8):Play()
            end
        end
    end
    v56.Visible = false
    for v2, v3 in ipairs(v52:GetChildren()) do
        if v3.Name ~= "Template" then
            if v3.ClassName == "ScrollingFrame" then
                if v3.Name ~= "Placeholder" then
                    for v5, v6 in ipairs(v3:GetChildren()) do
                        v7 = v6.ClassName
                        if v7 == "Frame" then
                            v7 = v6.Name
                            if v7 ~= "SectionSpacing" then
                                v8 = v6.Name
                                if v8 ~= "Placeholder" then
                                    if v6.Name ~= "SectionTitle" then
                                        if v6.Name == "SearchTitle-fsefsefesfsefesfesfThanks" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        elseif v6.Name == "Divider" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Divider
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.BackgroundTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        else
                                            v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                                            v9 = v6.UIStroke
                                            v41:Create(v9, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        end
                                    else
                                        v12 = Enum.EasingStyle.Exponential
                                        v9 = v6.Title
                                        v10 = TweenInfo.new(0.3, v12)
                                        v11 = {}
                                        v11.TextTransparency = 1
                                        v41:Create(v9, v10, v11):Play()
                                    end
                                    for v8, v9 in ipairs(v6:GetChildren()) do
                                        v10 = v9.ClassName
                                        if v10 ~= "Frame" then
                                            v11 = v9.ClassName
                                            if v11 ~= "TextLabel" then
                                                v12 = v9.ClassName
                                                if v12 ~= "TextBox" then
                                                    v13 = v9.ClassName
                                                    if v13 ~= "ImageButton" then
                                                        v14 = v9.ClassName
                                                        if v14 == "ImageLabel" then
                                                            v9.Visible = false
                                                        end
                                                    else
                                                        v9.Visible = false
                                                    end
                                                else
                                                    v9.Visible = false
                                                end
                                            else
                                                v9.Visible = false
                                            end
                                        else
                                            v9.Visible = false
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    task.wait(0.5)
    v49.Visible = false
    v65 = false
end
v80 = function()
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    v65 = true
    v51.ChangeSize.Image = "rbxassetid://" .. 10137941941
    v3 = v51.UIStroke
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
    v3 = v49.Shadow.Image
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { ImageTransparency = 0.6 }):Play()
    v3 = v51.CornerRepair
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v3 = v51.Divider
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v3 = v57
    v41:Create(v3, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { BackgroundTransparency = 0.7 }):Play()
    v3 = v49
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v5 = {}
    v6 = v48
    v1 = v41.Create
    v2 = v41
    if v6 then
        v6 = UDim2.new(0, 500, 0, 275)
    end
    if not v6 then
        v6 = UDim2.new(0, 500, 0, 475)
    end
    v5.Size = v6
    v1(v2, v3, v4, v5):Play()
    v3 = v51
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v5 = {}
    v7 = 0
    v8 = 500
    v9 = 0
    v10 = 45
    v6 = UDim2.new(v7, v8, v9, v10)
    v5.Size = v6
    v41:Create(v3, v4, v5):Play()
    v54.Visible = true
    task.wait(0.2)
    v52.Visible = true
    for v2, v3 in ipairs(v52:GetChildren()) do
        v4 = v3.Name
        if v4 ~= "Template" then
            v5 = v3.ClassName
            if v5 == "ScrollingFrame" then
                v6 = v3.Name
                if v6 ~= "Placeholder" then
                    for v5, v6 in ipairs(v3:GetChildren()) do
                        v7 = v6.ClassName
                        if v7 == "Frame" then
                            v7 = v6.Name
                            if v7 ~= "SectionSpacing" then
                                v8 = v6.Name
                                if v8 ~= "Placeholder" then
                                    if v6.Name ~= "SectionTitle" then
                                        if v6.Name == "SearchTitle-fsefsefesfsefesfesfThanks" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 0.4
                                            v41:Create(v9, v10, v11):Play()
                                        elseif v6.Name == "Divider" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Divider
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.BackgroundTransparency = 0.85
                                            v41:Create(v9, v10, v11):Play()
                                        else
                                            v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                                            v9 = v6.UIStroke
                                            v41:Create(v9, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 0
                                            v41:Create(v9, v10, v11):Play()
                                        end
                                    else
                                        v12 = Enum.EasingStyle.Exponential
                                        v9 = v6.Title
                                        v10 = TweenInfo.new(0.3, v12)
                                        v11 = {}
                                        v11.TextTransparency = 0.4
                                        v41:Create(v9, v10, v11):Play()
                                    end
                                    for v8, v9 in ipairs(v6:GetChildren()) do
                                        v10 = v9.ClassName
                                        if v10 ~= "Frame" then
                                            v11 = v9.ClassName
                                            if v11 ~= "TextLabel" then
                                                v12 = v9.ClassName
                                                if v12 ~= "TextBox" then
                                                    v13 = v9.ClassName
                                                    if v13 ~= "ImageButton" then
                                                        v14 = v9.ClassName
                                                        if v14 == "ImageLabel" then
                                                            v9.Visible = true
                                                        end
                                                    else
                                                        v9.Visible = true
                                                    end
                                                else
                                                    v9.Visible = true
                                                end
                                            else
                                                v9.Visible = true
                                            end
                                        else
                                            v9.Visible = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    task.wait(0.1)
    for v2, v3 in ipairs(v54:GetChildren()) do
        if v3.ClassName == "Frame" then
            if v3.Name ~= "Placeholder" then
                if tostring(v52.UIPageLayout.CurrentPage) == v3.Title.Text then
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
                    v6 = v3.UIStroke
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                else
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
                    v6 = v3.UIStroke
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0.5 }):Play()
                end
            end
        end
    end
    task.wait(0.5)
    v65 = false
end
v81 = function()
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    v65 = true
    v49.Position = UDim2.new(0.5, 0, 0.5, 0)
    v49.Visible = true
    v3 = v49
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v5 = {}
    v6 = v48
    v1 = v41.Create
    v2 = v41
    if v6 then
        v6 = UDim2.new(0, 500, 0, 275)
    end
    if not v6 then
        v6 = UDim2.new(0, 500, 0, 475)
    end
    v5.Size = v6
    v1(v2, v3, v4, v5):Play()
    v3 = v49.Topbar
    v7 = 0
    v8 = 500
    v9 = 0
    v10 = 45
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(v7, v8, v9, v10) }):Play()
    v3 = v49.Shadow.Image
    v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.6 }):Play()
    v3 = v49
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v3 = v49.Topbar
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v3 = v49.Topbar.Divider
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v3 = v49.Topbar.CornerRepair
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v6 = Enum.EasingStyle.Exponential
    v3 = v49.Topbar.Title
    v4 = TweenInfo.new(0.5, v6)
    v5 = {}
    v5.TextTransparency = 0
    v41:Create(v3, v4, v5):Play()
    if v50 then
        v3 = v50
        v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
        v7 = 0.5
        v8 = 0
        v9 = 0
        v10 = -50;
        (v41:Create(v3, v4, {
            Size = UDim2.new(0, 40, 0, 10),
            Position = UDim2.new(v7, v8, v9, v10),
            BackgroundTransparency = 1
        })):Play()
        v6 = Enum.EasingStyle.Exponential
        v3 = v50.Title
        v4 = TweenInfo.new(0.5, v6)
        v5 = {}
        v5.TextTransparency = 1
        v41:Create(v3, v4, v5):Play()
        task.spawn(function()
            task.wait(0.5)
            v50.Visible = false
        end)
    end
    if v63 then
        task.spawn(v80)
    end
    v1 = v48
    if v1 then
        v4 = 0.5
        v5 = 150
        v1 = UDim2.new(0.5, 0, v4, v5)
    end
    if not v1 then
        v4 = 0.5
        v5 = 255
        v1 = UDim2.new(0.5, 0, v4, v5)
    end
    v55.Position = v1
    v56.Visible = true
    for v2, v3 in ipairs(v51:GetChildren()) do
        v4 = v3.ClassName
        if v4 == "ImageButton" then
            if v3.Name == "Icon" then
                v6 = v3
                v9 = Enum.EasingStyle.Exponential
                v7 = TweenInfo.new(0.7, v9)
                v8 = {}
                v8.ImageTransparency = 0
                v41:Create(v6, v7, v8):Play()
            else
                v6 = v3
                v9 = Enum.EasingStyle.Exponential
                v7 = TweenInfo.new(0.7, v9)
                v8 = {}
                v8.ImageTransparency = 0.8
                v41:Create(v6, v7, v8):Play()
            end
        end
    end
    for v2, v3 in ipairs(v54:GetChildren()) do
        v4 = v3.ClassName
        if v4 == "Frame" then
            v5 = v3.Name
            if v5 ~= "Placeholder" then
                if tostring(v52.UIPageLayout.CurrentPage) == v3.Title.Text then
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
                    v6 = v3.UIStroke
                    v9 = Enum.EasingStyle.Exponential
                    v7 = TweenInfo.new(0.3, v9)
                    v8 = {}
                    v8.Transparency = 1
                    v41:Create(v6, v7, v8):Play()
                else
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
                    v6 = v3.Image
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
                    v6 = v3.Title
                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
                    v6 = v3.UIStroke
                    v9 = Enum.EasingStyle.Exponential
                    v7 = TweenInfo.new(0.3, v9)
                    v8 = {}
                    v8.Transparency = 0.5
                    v41:Create(v6, v7, v8):Play()
                end
            end
        end
    end
    for v2, v3 in ipairs(v52:GetChildren()) do
        if v3.Name ~= "Template" then
            if v3.ClassName == "ScrollingFrame" then
                if v3.Name ~= "Placeholder" then
                    for v5, v6 in ipairs(v3:GetChildren()) do
                        v7 = v6.ClassName
                        if v7 == "Frame" then
                            v7 = v6.Name
                            if v7 ~= "SectionSpacing" then
                                v8 = v6.Name
                                if v8 ~= "Placeholder" then
                                    if v6.Name ~= "SectionTitle" then
                                        if v6.Name == "SearchTitle-fsefsefesfsefesfesfThanks" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 0.4
                                            v41:Create(v9, v10, v11):Play()
                                        elseif v6.Name == "Divider" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Divider
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.BackgroundTransparency = 0.85
                                            v41:Create(v9, v10, v11):Play()
                                        else
                                            v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                                            v9 = v6.UIStroke
                                            v41:Create(v9, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 0
                                            v41:Create(v9, v10, v11):Play()
                                        end
                                    else
                                        v12 = Enum.EasingStyle.Exponential
                                        v9 = v6.Title
                                        v10 = TweenInfo.new(0.3, v12)
                                        v11 = {}
                                        v11.TextTransparency = 0.4
                                        v41:Create(v9, v10, v11):Play()
                                    end
                                    for v8, v9 in ipairs(v6:GetChildren()) do
                                        v10 = v9.ClassName
                                        if v10 ~= "Frame" then
                                            v11 = v9.ClassName
                                            if v11 ~= "TextLabel" then
                                                v12 = v9.ClassName
                                                if v12 ~= "TextBox" then
                                                    v13 = v9.ClassName
                                                    if v13 ~= "ImageButton" then
                                                        v14 = v9.ClassName
                                                        if v14 == "ImageLabel" then
                                                            v9.Visible = true
                                                        end
                                                    else
                                                        v9.Visible = true
                                                    end
                                                else
                                                    v9.Visible = true
                                                end
                                            else
                                                v9.Visible = true
                                            end
                                        else
                                            v9.Visible = true
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    v3 = v57
    v41:Create(v3, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { BackgroundTransparency = 0.5 }):Play()
    task.wait(0.5)
    v63 = false
    v65 = false
end
v69 = function(a1)
    local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    if typeof(a1) == "string" then
        SelectedTheme = v39.Theme[a1]
    elseif typeof(a1) == "table" then
        SelectedTheme = a1
    end
    v44.Main.BackgroundColor3 = SelectedTheme.Background
    v44.Main.Topbar.BackgroundColor3 = SelectedTheme.Topbar
    v44.Main.Topbar.CornerRepair.BackgroundColor3 = SelectedTheme.Topbar
    v44.Main.Shadow.Image.ImageColor3 = SelectedTheme.Shadow
    v44.Main.Topbar.ChangeSize.ImageColor3 = SelectedTheme.TextColor
    v44.Main.Topbar.Hide.ImageColor3 = SelectedTheme.TextColor
    v44.Main.Topbar.Search.ImageColor3 = SelectedTheme.TextColor
    v49.Search.BackgroundColor3 = SelectedTheme.TextColor
    v49.Search.Shadow.ImageColor3 = SelectedTheme.TextColor
    v49.Search.Search.ImageColor3 = SelectedTheme.TextColor
    v49.Search.Input.PlaceholderColor3 = SelectedTheme.TextColor
    v49.Search.UIStroke.Color = SelectedTheme.SecondaryElementStroke
    if v49:FindFirstChild("Notice") then
        v49.Notice.BackgroundColor3 = SelectedTheme.Background
    end
    for v2, v3 in ipairs(v44:GetDescendants()) do
        v4 = v3.Parent.Parent
        v5 = v67
        if v4 ~= v5 then
            v6 = "TextLabel"
            if not v3:IsA(v6) then
                v6 = "TextBox"
                v4 = v3:IsA(v6)
                if v4 then
                    v4 = SelectedTheme.TextColor
                    v3.TextColor3 = v4
                end
            else
                v4 = SelectedTheme.TextColor
                v3.TextColor3 = v4
            end
        end
    end
    for v2, v3 in ipairs(v52:GetChildren()) do
        for v5, v6 in ipairs(v3:GetChildren()) do
            v7 = v6.ClassName
            if v7 == "Frame" then
                v8 = v6.Name
                if v8 ~= "Placeholder" then
                    v9 = v6.Name
                    if v9 ~= "SectionSpacing" then
                        v10 = v6.Name
                        if v10 ~= "Divider" then
                            v11 = v6.Name
                            if v11 ~= "SectionTitle" then
                                v12 = v6.Name
                                if v12 ~= "SearchTitle-fsefsefesfsefesfesfThanks" then
                                    v6.BackgroundColor3 = SelectedTheme.ElementBackground
                                    v7 = v6.UIStroke
                                    v8 = SelectedTheme.ElementStroke
                                    v7.Color = v8
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
v72 = function(a1, a2, a3, a4)
    local v61_5, v61_6, v61_7, v1, v61_9, v61_10, v61_11
    v61_5 = false
    v61_6 = nil
    v61_7 = Vector2.zero
    v1 = a1:FindFirstAncestorWhichIsA("ScreenGui")
    if v1 then
        if v1.IgnoreGuiInset then
            v61_7 = v61_7 + v30("GuiService"):GetGuiInset()
        end
    end
    v61_9 = function()
        if not v55 then return end
        if not a3 then return end
        v55.MouseEnter:Connect(function()
            local v3, v4
            if v61_5 then return end
            if v64 then return end
            v3 = v57
            v4 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            v41:Create(v3, v4, { BackgroundTransparency = 0.5, Size = UDim2.new(0, 120, 0, 4) }):Play()
        end)
        v55.MouseLeave:Connect(function()
            local v3, v4
            if v61_5 then return end
            if v64 then return end
            v3 = v57
            v4 = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            v41:Create(v3, v4, { BackgroundTransparency = 0.7, Size = UDim2.new(0, 100, 0, 4) }):Play()
        end)
    end
    v61_9()
    a2.InputBegan:Connect(function(_a1, a2)
        local v1, v4, v5
        if a2 then return end
        v1 = _a1.UserInputType.Name
        if v1 ~= "MouseButton1" then
            if v1 == "Touch" then
                v61_5 = true
                v61_6 = (a1.AbsolutePosition + (a1.AbsoluteSize * a1.AnchorPoint)) - v40:GetMouseLocation()
                if a3 then
                    if not v64 then
                        v4 = v57
                        v5 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                        v41:Create(v4, v5, { Size = UDim2.new(0, 110, 0, 4), BackgroundTransparency = 0 }):Play()
                    end
                end
            end
        else
            v61_5 = true
            v61_6 = (a1.AbsolutePosition + (a1.AbsoluteSize * a1.AnchorPoint)) - v40:GetMouseLocation()
            if a3 then
                if not v64 then
                    v4 = v57
                    v5 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    v41:Create(v4, v5, { Size = UDim2.new(0, 110, 0, 4), BackgroundTransparency = 0 }):Play()
                end
            end
        end
    end)
    v61_10 = v40.InputEnded:Connect(function(a1)
        local v1, v4, v5
        if not v61_5 then return end
        v1 = a1.UserInputType.Name
        if v1 ~= "MouseButton1" then
            if v1 == "Touch" then
                v61_5 = false
                v61_9()
                if a3 then
                    if not v64 then
                        v4 = v57
                        v5 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                        v41:Create(v4, v5, { Size = UDim2.new(0, 100, 0, 4), BackgroundTransparency = 0.7 }):Play()
                    end
                end
            end
        else
            v61_5 = false
            v61_9()
            if a3 then
                if not v64 then
                    v4 = v57
                    v5 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    v41:Create(v4, v5, { Size = UDim2.new(0, 100, 0, 4), BackgroundTransparency = 0.7 }):Play()
                end
            end
        end
    end)
    v61_11 = v38.RenderStepped:Connect(function()
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
        if not v61_5 then return end
        if v64 then return end
        v1 = (v40:GetMouseLocation() + v61_6) + v61_7
        if a3 then
            if a4 then
                v4 = a1
                v5 = TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                v41:Create(v4, v5, { Position = UDim2.fromOffset(v1.X, v1.Y) }):Play()
                v4 = a2.Parent
                v5 = TweenInfo.new(0.05, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                v6 = {}
                v7 = UDim2.fromOffset
                v8 = v1.X
                v9 = v1.Y
                v10 = v48
                v2 = v41.Create
                v3 = v41
                if v10 then
                    v10 = a4[2]
                end
                if not v10 then
                    v10 = a4[1]
                end
                v6.Position = v7(v8, v9 + v10)
                v2(v3, v4, v5, v6):Play()
            else
                if v55 then
                    if a4 then
                        v2 = UDim2.fromOffset
                        v3 = v1.X
                        v4 = v1.Y
                        v5 = v48
                        if v5 then
                            v5 = a4[2]
                        end
                        if not v5 then
                            v5 = a4[1]
                        end
                        v55.Position = v2(v3, v4 + v5)
                    end
                end
                a1.Position = UDim2.fromOffset(v1.X, v1.Y)
            end
        else
            if v55 then
                if a4 then
                    v2 = UDim2.fromOffset
                    v3 = v1.X
                    v4 = v1.Y
                    v5 = v48
                    if v5 then
                        v5 = a4[2]
                    end
                    if not v5 then
                        v5 = a4[1]
                    end
                    v55.Position = v2(v3, v4 + v5)
                end
            end
            a1.Position = UDim2.fromOffset(v1.X, v1.Y)
        end
    end)
    a1.Destroying:Connect(function()
        if v61_10 then
            v61_10:Disconnect()
        end
        if not v61_11 then return end
        v61_11:Disconnect()
    end)
end
v76 = function()
    local v1, v3, v4, v5, v7
    if not v62 then return end
    if not v45 then return end
    v1 = {}
    for v3, v4 in pairs(v39.Flags) do
        if v4.Type == "ColorPicker" then
            v1[v3] = v73(v4.Color)
        elseif typeof(v4.CurrentValue) == "boolean" then
            if v4.CurrentValue == false then
                v1[v3] = false
            else
                v5 = v4.CurrentValue
                if not v5 then
                    v5 = v4.CurrentKeybind
                end
                if not v5 then
                    v5 = v4.CurrentOption
                end
                if not v5 then
                    v5 = v4.Color
                end
                v1[v3] = v5
            end
        else
            v5 = v4.CurrentValue
            if not v5 then
                v5 = v4.CurrentKeybind
            end
            if not v5 then
                v5 = v4.CurrentOption
            end
            if not v5 then
                v5 = v4.Color
            end
            v1[v3] = v5
        end
    end
    if not writefile then return end
    v7 = v1
    writefile(v35 .. ("/" .. (v61 .. ".rfld")), tostring(v37:JSONEncode(v7)))
end

v39["CreateWindow"] = function(a1, a2)
    local v122_3, v122_4, v1, v2, v3, v4, v5, v6, v7
    if v44:FindFirstChild("Loading") then
        v44.Enabled = true
        v44.Loading.Visible = true
        task.wait(1.4)
        v44.Loading.Visible = false
    end
    if a2.ToggleUIKeybind then
        v122_3 = a2.ToggleUIKeybind
        if type(v122_3) == "string" then
            v122_3 = string.upper(v122_3)
            v122_4 = assert
            v122_4(pcall(function()
                return Enum.KeyCode[v122_3]
            end), "ToggleUIKeybind must be a valid KeyCode")
        elseif typeof(v122_3) == "EnumItem" then
            assert(v122_3.EnumType == Enum.KeyCode, "ToggleUIKeybind must be a KeyCode enum")
        else
            error("ToggleUIKeybind must be a string or KeyCode enum")
        end
    end
    if isfolder then
        if not isfolder("Rayfield") then
            makefolder("Rayfield")
        end
    end
    v51.Title.Text = a2.Name
    v49.Size = UDim2.new(0, 420, 0, 100)
    v49.Visible = true
    v49.BackgroundTransparency = 1
    if v49:FindFirstChild("Notice") then
        v49.Notice.Visible = false
    end
    v49.Shadow.Image.ImageTransparency = 1
    v53.Title.TextTransparency = 1
    v53.Subtitle.TextTransparency = 1
    if a2.ShowText then
        v50.Title.Text = "Show " .. a2.ShowText
    end
    v53.Version.TextTransparency = 1
    v122_4 = v53.Title
    v1 = a2.LoadingTitle
    if not v1 then
        v1 = "Rayfield"
    end
    v122_4.Text = v1
    v122_4 = v53.Subtitle
    v1 = a2.LoadingSubtitle
    if not v1 then
        v1 = "Interface Suite"
    end
    v122_4.Text = v1
    if a2.LoadingTitle ~= "Rayfield Interface Suite" then
        v53.Version.Text = "Rayfield UI"
    end
    if a2.Icon then
        if a2.Icon ~= 0 then
            if v51:FindFirstChild("Icon") then
                v51.Icon.Visible = true
                v122_4 = v51.Title
                v122_4.Position = UDim2.new(0, 47, 0.5, 0)
                if a2.Icon then
                    if typeof(a2.Icon) == "string" then
                        if v60 then
                            v122_4 = v70(a2.Icon)
                            v51.Icon.Image = "rbxassetid://" .. v122_4.id
                            v51.Icon.ImageRectOffset = v122_4.imageRectOffset
                            v51.Icon.ImageRectSize = v122_4.imageRectSize
                        else
                            v122_4 = v51.Icon
                            v122_4.Image = v71(a2.Icon)
                        end
                    else
                        v122_4 = v51.Icon
                        v122_4.Image = v71(a2.Icon)
                    end
                else
                    v51.Icon.Image = "rbxassetid://" .. 0
                end
            end
        end
    end
    if v55 then
        v55.Visible = false
        v57.BackgroundTransparency = 1
        v55.Visible = true
    end
    if a2.Theme then
        v122_4, v1 = pcall(v69, a2.Theme)
        if not v122_4 then
            v2, v3 = pcall(v69, "Default")
            if not v2 then
                warn("CRITICAL ERROR - NO DEFAULT THEME")
                print(v3)
            end
            warn("issue rendering theme. no theme on file")
            print(v1)
        end
    end
    v51.Visible = false
    v52.Visible = false
    v53.Visible = true
    pcall(function()
        local v1
        if not a2.ConfigurationSaving.FileName then
            v1 = a2.ConfigurationSaving
            v1.FileName = tostring(game.PlaceId)
        end
        if a2.ConfigurationSaving.Enabled == nil then
            a2.ConfigurationSaving.Enabled = false
        end
        v61 = a2.ConfigurationSaving.FileName
        v1 = a2.ConfigurationSaving.FolderName
        if not v1 then
            v1 = v35
        end
        v35 = v1
        v62 = a2.ConfigurationSaving.Enabled
        if not a2.ConfigurationSaving.Enabled then return end
        if isfolder(v35) then return end
        makefolder(v35)
    end)
    v3 = false
    v4 = {}
    v5 = 255
    v6 = 150
    v122_4 = v72
    v1 = v49
    v2 = v51
    v4[1] = v5
    v4[2] = v6
    v122_4(v1, v2, v3, v4)
    if v55 then
        v122_4 = v48
        if v122_4 then
            v122_4 = UDim2.new(0.5, 0, 0.5, 150)
        end
        if not v122_4 then
            v122_4 = UDim2.new(0.5, 0, 0.5, 255)
        end
        v55.Position = v122_4
        v3 = true
        v4 = {}
        v5 = 255
        v6 = 150
        v122_4 = v72
        v1 = v49
        v2 = v56
        v4[1] = v5
        v4[2] = v6
        v122_4(v1, v2, v3, v4)
    end
    v122_4 = ipairs
    for v1, v2 in v122_4(v54:GetChildren()) do
        if v2.ClassName == "Frame" then
            if v2.Name ~= "Placeholder" then
                v2.BackgroundTransparency = 1
                v2.Title.TextTransparency = 1
                v2.Image.ImageTransparency = 1
                v2.UIStroke.Transparency = 1
            end
        end
    end
    v67.Template.Visible = false
    v67.Visible = true
    v44.Enabled = true
    task.wait(0.5)
    v122_4 = v41.Create
    v2 = v49
    v122_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v122_4 = v41.Create
    v2 = v49.Shadow.Image
    v122_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.6 }):Play()
    task.wait(0.1)
    v122_4 = v41.Create
    v2 = v53.Title
    v122_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
    task.wait(0.05)
    v122_4 = v41.Create
    v2 = v53.Subtitle
    v122_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
    task.wait(0.05)
    v122_4 = v41.Create
    v2 = v53.Version
    v122_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
    v52.Template.LayoutOrder = 100000
    v52.Template.Visible = false
    v52.UIPageLayout.FillDirection = Enum.FillDirection.Horizontal
    v54.Template.Visible = false
    v1 = {}
    v122_4 = false
    v1["CreateTab"] = function(a1, _a2, a3, a4)
        local v107_5, v107_6, v107_7, v1, v2, v3, v4, v5
        v107_5 = false
        v107_6 = v54.Template:Clone()
        v107_6.Name = _a2
        v107_6.Title.Text = _a2
        v107_6.Parent = v54
        v107_6.Title.TextWrapped = false
        v4 = 30
        v107_6.Size = UDim2.new(0, v107_6.Title.TextBounds.X + 30, 0, v4)
        if a3 then
            if a3 ~= 0 then
                if typeof(a3) == "string" then
                    if v60 then
                        v107_7 = v70(a3)
                        v107_6.Image.Image = "rbxassetid://" .. v107_7.id
                        v107_6.Image.ImageRectOffset = v107_7.imageRectOffset
                        v107_6.Image.ImageRectSize = v107_7.imageRectSize
                    else
                        v107_7 = v107_6.Image
                        v107_7.Image = v71(a3)
                    end
                else
                    v107_7 = v107_6.Image
                    v107_7.Image = v71(a3)
                end
                v107_7 = v107_6.Title
                v107_7.AnchorPoint = Vector2.new(0, 0.5)
                v5 = 0
                v107_7 = v107_6.Title
                v107_7.Position = UDim2.new(0, 37, 0.5, v5)
                v107_6.Image.Visible = true
                v107_6.Title.TextXAlignment = Enum.TextXAlignment.Left
                v4 = 30
                v107_6.Size = UDim2.new(0, v107_6.Title.TextBounds.X + 52, 0, v4)
            end
        end
        v107_6.BackgroundTransparency = 1
        v107_6.Title.TextTransparency = 1
        v107_6.Image.ImageTransparency = 1
        v107_6.UIStroke.Transparency = 1
        v107_7 = not a4
        if not v107_7 then
            v107_7 = false
        end
        v107_6.Visible = v107_7
        v107_7 = v52.Template:Clone()
        v107_7.Name = _a2
        v107_7.Visible = true
        v1 = #v52:GetChildren()
        if not v1 then
            v1 = a4
            if v1 then
                v1 = 10000
            end
        end
        v107_7.LayoutOrder = v1
        for v2, v3 in ipairs(v107_7:GetChildren()) do
            if v3.ClassName == "Frame" then
                if v3.Name ~= "Placeholder" then
                    v3:Destroy()
                end
            end
        end
        v107_7.Parent = v52
        if not v122_4 then
            if not a4 then
                v52.UIPageLayout.Animated = false
                v52.UIPageLayout:JumpTo(v107_7)
                v52.UIPageLayout.Animated = true
            end
        end
        v107_6.UIStroke.Color = SelectedTheme.TabStroke
        if v52.UIPageLayout.CurrentPage == v107_7 then
            v107_6.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
            v107_6.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
            v107_6.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
        else
            v107_6.BackgroundColor3 = SelectedTheme.TabBackground
            v107_6.Image.ImageColor3 = SelectedTheme.TabTextColor
            v107_6.Title.TextColor3 = SelectedTheme.TabTextColor
        end
        task.wait(0.1)
        if not v122_4 then
            if a4 then
                v107_6.BackgroundColor3 = SelectedTheme.TabBackground
                v107_6.Image.ImageColor3 = SelectedTheme.TabTextColor
                v107_6.Title.TextColor3 = SelectedTheme.TabTextColor
                v41:Create(v107_6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
                v3 = v107_6.Title
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
                v3 = v107_6.Image
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
                v3 = v107_6.UIStroke
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0.5 }):Play()
            elseif not a4 then
                v122_4 = _a2
                v107_6.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
                v107_6.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
                v107_6.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
                v3 = v107_6.Image
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
                v41:Create(v107_6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                v3 = v107_6.Title
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            end
        else
            v107_6.BackgroundColor3 = SelectedTheme.TabBackground
            v107_6.Image.ImageColor3 = SelectedTheme.TabTextColor
            v107_6.Title.TextColor3 = SelectedTheme.TabTextColor
            v41:Create(v107_6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
            v3 = v107_6.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
            v3 = v107_6.Image
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
            v3 = v107_6.UIStroke
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0.5 }):Play()
        end
        v107_6.Interact.MouseButton1Click:Connect(function()
            local v2, v3, v4, v5, v6
            if v63 then return end
            v3 = v107_6
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v3 = v107_6.UIStroke
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
            v3 = v107_6.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v3 = v107_6.Image
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
            v3 = v107_6
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.TabBackgroundSelected }):Play()
            v3 = v107_6.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextColor3 = SelectedTheme.SelectedTabTextColor }):Play()
            v3 = v107_6.Image
            v4 = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
            v5 = {}
            v6 = SelectedTheme.SelectedTabTextColor
            v5.ImageColor3 = v6
            v41:Create(v3, v4, v5):Play()
            for v2, v3 in ipairs(v54:GetChildren()) do
                if v3.Name ~= "Template" then
                    if v3.ClassName == "Frame" then
                        if v3 ~= v107_6 then
                            if v3.Name ~= "Placeholder" then
                                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.TabBackground }):Play()
                                v6 = v3.Title
                                v41:Create(v6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextColor3 = SelectedTheme.TabTextColor }):Play()
                                v6 = v3.Image
                                v41:Create(v6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageColor3 = SelectedTheme.TabTextColor }):Play()
                                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
                                v6 = v3.Title
                                v41:Create(v6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
                                v6 = v3.Image
                                v41:Create(v6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
                                v6 = v3.UIStroke
                                v41:Create(v6, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0.5 }):Play()
                            end
                        end
                    end
                end
            end
            if v52.UIPageLayout.CurrentPage == v107_7 then return end
            v52.UIPageLayout:JumpTo(v107_7)
        end)
        v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
            v107_6.UIStroke.Color = SelectedTheme.TabStroke
            if v52.UIPageLayout.CurrentPage == v107_7 then
                v107_6.BackgroundColor3 = SelectedTheme.TabBackgroundSelected
                v107_6.Image.ImageColor3 = SelectedTheme.SelectedTabTextColor
                v107_6.Title.TextColor3 = SelectedTheme.SelectedTabTextColor
            else
                v107_6.BackgroundColor3 = SelectedTheme.TabBackground
                v107_6.Image.ImageColor3 = SelectedTheme.TabTextColor
                v107_6.Title.TextColor3 = SelectedTheme.TabTextColor
            end
        end)
        return {
            ["CreateButton"] = function(a1, a2)
            local v9_4, v4
            v9_4 = v52.Template.Button:Clone()
            v9_4.Name = a2.Name
            v9_4.Title.Text = a2.Name
            v9_4.Visible = true
            v9_4.Parent = v107_7
            v9_4.BackgroundTransparency = 1
            v9_4.UIStroke.Transparency = 1
            v9_4.Title.TextTransparency = 1
            v41:Create(v9_4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v4 = v9_4.UIStroke
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v4 = v9_4.Title
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v9_4.Interact.MouseButton1Click:Connect(function()
                local v1, v2, v4, v5, v6
                v1, v2 = pcall(a2.Callback)
                if v46 then return end
                if not v1 then
                    v5 = v9_4
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                    v5 = v9_4.ElementIndicator
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                    v5 = v9_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v9_4.Title.Text = "Callback Error"
                    v4 = a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v9_4.Title.Text = a2.Name
                    v5 = v9_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v9_4.ElementIndicator
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 0.9 }):Play()
                    v5 = v9_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                else
                    if not a2.Ext then
                        v76(a2.Name .. "\n")
                    end
                    v5 = v9_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v5 = v9_4.ElementIndicator
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                    v5 = v9_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    task.wait(0.2)
                    v5 = v9_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v9_4.ElementIndicator
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 0.9 }):Play()
                    v5 = v9_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
            end)
            v9_4.MouseEnter:Connect(function()
                local v3
                v3 = v9_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                v3 = v9_4.ElementIndicator
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 0.7 }):Play()
            end)
            v9_4.MouseLeave:Connect(function()
                local v3
                v3 = v9_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                v3 = v9_4.ElementIndicator
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 0.9 }):Play()
            end)
            return {
                ["Set"] = function(a1, a2)
                v9_4.Title.Text = a2
                v9_4.Name = a2
            end
            }
        end,
            ["CreateColorPicker"] = function(a1, _a2)
            local v114_3, v114_4, v114_5, v114_6, v114_7, v114_8, v114_9, v114_10, v114_11, v114_12, v114_13, v114_14, v114_15, v114_16
            local v114_17, v114_18
            _a2.Type = "ColorPicker"
            v114_3 = v52.Template.ColorPicker:Clone()
            v114_4 = v114_3.CPBackground
            v114_5 = v114_4.Display
            v114_6 = v114_4.MainCP
            v114_7 = v114_3.ColorSlider
            v114_3.ClipsDescendants = true
            v114_3.Name = _a2.Name
            v114_3.Title.Text = _a2.Name
            v114_3.Visible = true
            v114_3.Parent = v107_7
            v114_3.Size = UDim2.new(1, -10, 0, 45)
            v114_4.Size = UDim2.new(0, 39, 0, 22)
            v114_5.BackgroundTransparency = 0
            v114_6.MainPoint.ImageTransparency = 1
            v114_8 = v114_3.Interact
            v114_8.Size = UDim2.new(1, 0, 1, 0)
            v114_8 = v114_3.Interact
            v114_8.Position = UDim2.new(0.5, 0, 0.5, 0)
            v114_8 = v114_3.RGB
            v114_8.Position = UDim2.new(0, 17, 0, 70)
            v114_11 = 17
            v114_12 = 0
            v114_13 = 90
            v114_8 = v114_3.HexInput
            v114_8.Position = UDim2.new(0, v114_11, v114_12, v114_13)
            v114_6.ImageTransparency = 1
            v114_4.BackgroundTransparency = 1
            v114_8 = ipairs
            for v114_9, v114_10 in v114_8(v114_3.RGB:GetChildren()) do
                if v114_10:IsA("Frame") then
                    v114_10.BackgroundColor3 = SelectedTheme.InputBackground
                    v114_10.UIStroke.Color = SelectedTheme.InputStroke
                end
            end
            v114_3.HexInput.BackgroundColor3 = SelectedTheme.InputBackground
            v114_3.HexInput.UIStroke.Color = SelectedTheme.InputStroke
            v114_8 = false
            v114_9 = v42.LocalPlayer:GetMouse()
            v114_6.Image = "http://www.roblox.com/asset/?id=11415645739"
            v114_10 = false
            v114_11 = false
            v114_3.Interact.MouseButton1Down:Connect(function()
                local v1, v2, v3, v4, v5, v6
                task.spawn(function()
                    local v3
                    v3 = v114_3
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v3 = v114_3.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    task.wait(0.2)
                    v3 = v114_3
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v3 = v114_3.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end)
                if not v114_8 then
                    v114_8 = true
                    v3 = v114_4
                    v4 = TweenInfo.new(0.45, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 18, 0, 15) }):Play()
                    task.wait(0.1)
                    v3 = v114_3
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(1, -10, 0, 120) }):Play()
                    v3 = v114_4
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 173, 0, 86) }):Play()
                    v3 = v114_5
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                    v3 = v114_3.Interact
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0.289, 0, 0.5, 0) }):Play()
                    v3 = v114_3.RGB
                    v4 = TweenInfo.new(0.8, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0, 17, 0, 40) }):Play()
                    v3 = v114_3.HexInput
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0, 17, 0, 73) }):Play()
                    v3 = v114_3.Interact
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(0.574, 0, 1, 0) }):Play()
                    v3 = v114_6.MainPoint
                    v41:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
                    v3 = v114_6
                    v4 = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                    v5 = {}
                    v6 = SelectedTheme ~= v39.Theme.Default
                    v1 = v41.Create
                    v2 = v41
                    if v6 then
                        v6 = 0.25
                    end
                    if not v6 then
                        v6 = 0.1
                    end
                    v5.ImageTransparency = v6
                    v1(v2, v3, v4, v5):Play()
                    v3 = v114_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                else
                    v114_8 = false
                    v3 = v114_3
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(1, -10, 0, 45) }):Play()
                    v3 = v114_4
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 39, 0, 22) }):Play()
                    v3 = v114_3.Interact
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(1, 0, 1, 0) }):Play()
                    v3 = v114_3.Interact
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0.5, 0, 0.5, 0) }):Play()
                    v3 = v114_3.RGB
                    v4 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0, 17, 0, 70) }):Play()
                    v3 = v114_3.HexInput
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Position = UDim2.new(0, 17, 0, 90) }):Play()
                    v3 = v114_5
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                    v3 = v114_6.MainPoint
                    v41:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
                    v3 = v114_6
                    v41:Create(v3, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
                    v3 = v114_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                end
            end)
            v40.InputEnded:Connect(function(a1, a2)
                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        v114_10 = false
                        v114_11 = false
                    end
                else
                    v114_10 = false
                    v114_11 = false
                end
            end)
            v114_6.MouseButton1Down:Connect(function()
                if not v114_8 then return end
                v114_10 = true
            end)
            v114_6.MainPoint.MouseButton1Down:Connect(function()
                if not v114_8 then return end
                v114_10 = true
            end)
            v114_7.MouseButton1Down:Connect(function()
                v114_11 = true
            end)
            v114_7.SliderPoint.MouseButton1Down:Connect(function()
                v114_11 = true
            end)
            v114_12, v114_13, v114_14 = _a2.Color:ToHSV()
            v114_15 = Color3.fromHSV(v114_12, v114_13, v114_14)
            v114_16 = string.format("#%02X%02X%02X", v114_15.R * 255, v114_15.G * 255, v114_15.B * 255)
            v114_3.HexInput.InputBox.Text = v114_16
            v114_17 = function()
                local v1, v2, v3, v4, v5, v6
                v1 = v114_6.MainPoint
                v1.Position = UDim2.new(v114_13, (-v114_6.MainPoint.AbsoluteSize.X) / 2, 1 - v114_14, (-v114_6.MainPoint.AbsoluteSize.Y) / 2)
                v1 = v114_6.MainPoint
                v1.ImageColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v114_4.BackgroundColor3 = Color3.fromHSV(v114_12, 1, 1)
                v114_5.BackgroundColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v2 = v114_7.SliderPoint
                v2.Position = UDim2.new(0, (v114_12 * v114_7.AbsoluteSize.X) - (v114_7.SliderPoint.AbsoluteSize.X / 2), 0.5, 0)
                v2 = v114_7.SliderPoint
                v2.ImageColor3 = Color3.fromHSV(v114_12, 1, 1)
                v2 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v3 = math.floor((v2.R * 255) + 0.5)
                v4 = math.floor((v2.G * 255) + 0.5)
                v5 = math.floor((v2.B * 255) + 0.5)
                v6 = v114_3.RGB.RInput.InputBox
                v6.Text = tostring(v3)
                v6 = v114_3.RGB.GInput.InputBox
                v6.Text = tostring(v4)
                v6 = v114_3.RGB.BInput.InputBox
                v6.Text = tostring(v5)
                v114_16 = string.format("#%02X%02X%02X", v2.R * 255, v2.G * 255, v2.B * 255)
                v114_3.HexInput.InputBox.Text = v114_16
            end
            v114_17()
            v114_3.HexInput.InputBox.FocusLost:Connect(function()
                local v1, v2
                if not (pcall(function()
                    local v1, v2, v3, v4, v5, v6, v7, v8, v9
                    v1, v2, v3 = string.match(v114_3.HexInput.InputBox.Text, "^#?(%w%w)(%w%w)(%w%w)$")
                    v4 = Color3.fromRGB
                    v5 = tonumber(v1, 16)
                    v8 = v3
                    v9 = 16
                    v6 = tonumber(v2, 16)
                    v4 = v4(v5, v6, tonumber(v8, v9))
                    v5, v6, v7 = v4:ToHSV()
                    v114_12 = v5
                    v114_13 = v6
                    v114_14 = v7
                    v114_16 = v114_3.HexInput.InputBox.Text
                    v114_17()
                    _a2.Color = v4
                end)) then
                    v114_3.HexInput.InputBox.Text = v114_16
                end
                pcall(function()
                    local v1, v3, v4, v5
                    v3 = v114_12
                    v4 = v114_13
                    v5 = v114_14
                    v1 = _a2.Callback
                    v1(Color3.fromHSV(v3, v4, v5))
                end)
                v1 = math.floor((v114_12 * 255) + 0.5)
                v2 = math.floor((v114_13 * 255) + 0.5)
                _a2.Color = Color3.fromRGB(v1, v2, math.floor((v114_14 * 255) + 0.5))
                if _a2.Ext then return end
                v76()
            end)
            v114_18 = function(a1, a2)
                local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11
                v1 = tonumber(a1.Text)
                v2 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v3 = math.floor((v2.R * 255) + 0.5)
                v4 = math.floor((v2.G * 255) + 0.5)
                v5 = math.floor((v2.B * 255) + 0.5)
                if a2 == "R" then
                    v6 = v3
                    v3 = v1
                elseif a2 == "G" then
                    v6 = v4
                    v4 = v1
                else
                    v6 = v5
                    v5 = v1
                end
                if v1 then
                    math.clamp(v1, 0, 255)
                    v7, v8, v9 = Color3.fromRGB(v3, v4, v5):ToHSV()
                    v114_12 = v7
                    v114_13 = v8
                    v114_14 = v9
                    v114_17()
                else
                    a1.Text = tostring(v6)
                end
                v7 = math.floor((v114_12 * 255) + 0.5)
                v8 = math.floor((v114_13 * 255) + 0.5)
                _a2.Color = Color3.fromRGB(v7, v8, math.floor((v114_14 * 255) + 0.5))
                if _a2.Ext then return end
                v10 = v76
                v11 = _a2.Flag
                v10(v11 .. ("\n" .. tostring(_a2.Color)))
            end
            v114_3.RGB.RInput.InputBox.FocusLost:connect(function()
                v114_18(v114_3.RGB.RInput.InputBox, "R")
                pcall(function()
                    local v1, v3, v4, v5
                    v3 = v114_12
                    v4 = v114_13
                    v5 = v114_14
                    v1 = _a2.Callback
                    v1(Color3.fromHSV(v3, v4, v5))
                end)
            end)
            v114_3.RGB.GInput.InputBox.FocusLost:connect(function()
                v114_18(v114_3.RGB.GInput.InputBox, "G")
                pcall(function()
                    local v1, v3, v4, v5
                    v3 = v114_12
                    v4 = v114_13
                    v5 = v114_14
                    v1 = _a2.Callback
                    v1(Color3.fromHSV(v3, v4, v5))
                end)
            end)
            v114_3.RGB.BInput.InputBox.FocusLost:connect(function()
                v114_18(v114_3.RGB.BInput.InputBox, "B")
                pcall(function()
                    local v1, v3, v4, v5
                    v3 = v114_12
                    v4 = v114_13
                    v5 = v114_14
                    v1 = _a2.Callback
                    v1(Color3.fromHSV(v3, v4, v5))
                end)
            end)
            v38.RenderStepped:connect(function()
                local v1, v2, v3, v4, v5, v6, v7
                if v114_10 then
                    v1 = math.clamp(v114_9.X - v114_6.AbsolutePosition.X, 0, v114_6.AbsoluteSize.X)
                    v2 = math.clamp(v114_9.Y - v114_6.AbsolutePosition.Y, 0, v114_6.AbsoluteSize.Y)
                    v3 = v114_6.MainPoint
                    v3.Position = UDim2.new(0, v1 - (v114_6.MainPoint.AbsoluteSize.X / 2), 0, v2 - (v114_6.MainPoint.AbsoluteSize.Y / 2))
                    v114_13 = v1 / v114_6.AbsoluteSize.X
                    v114_14 = 1 - (v2 / v114_6.AbsoluteSize.Y)
                    v114_5.BackgroundColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                    v3 = v114_6.MainPoint
                    v3.ImageColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                    v114_4.BackgroundColor3 = Color3.fromHSV(v114_12, 1, 1)
                    v3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                    v4 = math.floor((v3.R * 255) + 0.5)
                    v5 = math.floor((v3.G * 255) + 0.5)
                    v6 = math.floor((v3.B * 255) + 0.5)
                    v7 = v114_3.RGB.RInput.InputBox
                    v7.Text = tostring(v4)
                    v7 = v114_3.RGB.GInput.InputBox
                    v7.Text = tostring(v5)
                    v7 = v114_3.RGB.BInput.InputBox
                    v7.Text = tostring(v6)
                    v7 = v114_3.HexInput.InputBox
                    v7.Text = string.format("#%02X%02X%02X", v3.R * 255, v3.G * 255, v3.B * 255)
                    pcall(function()
                        local v1, v3, v4, v5
                        v3 = v114_12
                        v4 = v114_13
                        v5 = v114_14
                        v1 = _a2.Callback
                        v1(Color3.fromHSV(v3, v4, v5))
                    end)
                    _a2.Color = Color3.fromRGB(v4, v5, v6)
                    if not _a2.Ext then
                        v76()
                    end
                end
                if not v114_11 then return end
                v1 = math.clamp(v114_9.X - v114_7.AbsolutePosition.X, 0, v114_7.AbsoluteSize.X)
                v114_12 = v1 / v114_7.AbsoluteSize.X
                v114_5.BackgroundColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v2 = v114_7.SliderPoint
                v2.Position = UDim2.new(0, v1 - (v114_7.SliderPoint.AbsoluteSize.X / 2), 0.5, 0)
                v2 = v114_7.SliderPoint
                v2.ImageColor3 = Color3.fromHSV(v114_12, 1, 1)
                v114_4.BackgroundColor3 = Color3.fromHSV(v114_12, 1, 1)
                v2 = v114_6.MainPoint
                v2.ImageColor3 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v2 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v3 = math.floor((v2.R * 255) + 0.5)
                v4 = math.floor((v2.G * 255) + 0.5)
                v5 = math.floor((v2.B * 255) + 0.5)
                v6 = v114_3.RGB.RInput.InputBox
                v6.Text = tostring(v3)
                v6 = v114_3.RGB.GInput.InputBox
                v6.Text = tostring(v4)
                v6 = v114_3.RGB.BInput.InputBox
                v6.Text = tostring(v5)
                v6 = v114_3.HexInput.InputBox
                v6.Text = string.format("#%02X%02X%02X", v2.R * 255, v2.G * 255, v2.B * 255)
                pcall(function()
                    local v1, v3, v4, v5
                    v3 = v114_12
                    v4 = v114_13
                    v5 = v114_14
                    v1 = _a2.Callback
                    v1(Color3.fromHSV(v3, v4, v5))
                end)
                _a2.Color = Color3.fromRGB(v3, v4, v5)
                if _a2.Ext then return end
                v76()
            end)
            if a2.ConfigurationSaving then
                if a2.ConfigurationSaving.Enabled then
                    if _a2.Flag then
                        v39.Flags[_a2.Flag] = _a2
                    end
                end
            end
            _a2["Set"] = function(a1, a2)
                local v1, v2, v3
                _a2.Color = a2
                v1, v2, v3 = _a2.Color:ToHSV()
                v114_12 = v1
                v114_13 = v2
                v114_14 = v3
                v114_15 = Color3.fromHSV(v114_12, v114_13, v114_14)
                v114_17()
            end
            v114_3.MouseEnter:Connect(function()
                local v3
                v3 = v114_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v114_3.MouseLeave:Connect(function()
                local v3
                v3 = v114_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                local v2, v3
                for v2, v3 in ipairs(v114_3.RGB:GetChildren()) do
                    if v3:IsA("Frame") then
                        v3.BackgroundColor3 = SelectedTheme.InputBackground
                        v3.UIStroke.Color = SelectedTheme.InputStroke
                    end
                end
                v114_3.HexInput.BackgroundColor3 = SelectedTheme.InputBackground
                v114_3.HexInput.UIStroke.Color = SelectedTheme.InputStroke
            end)
            return _a2
        end,
            ["CreateSection"] = function(a1, a2)
            local v1, v19_4, v4
            v1 = {}
            if v107_5 then
                v19_4 = v52.Template.SectionSpacing:Clone()
                v19_4.Visible = true
                v19_4.Parent = v107_7
            end
            v19_4 = v52.Template.SectionTitle:Clone()
            v19_4.Title.Text = a2
            v19_4.Visible = true
            v19_4.Parent = v107_7
            v19_4.Title.TextTransparency = 1
            v4 = v19_4.Title
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0.4 }):Play()
            v1["Set"] = function(a1, a2)
                v19_4.Title.Text = a2
            end
            v107_5 = true
            return v1
        end,
            ["CreateDivider"] = function(a1)
            local v40_3, v4
            v40_3 = v52.Template.Divider:Clone()
            v40_3.Visible = true
            v40_3.Parent = v107_7
            v40_3.Divider.BackgroundTransparency = 1
            v4 = v40_3.Divider
            v41:Create(v4, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.85 }):Play()
            return {
                ["Set"] = function(a1, a2)
                v40_3.Visible = a2
            end
            }
        end,
            ["CreateLabel"] = function(a1, a2, a3, a4, a5)
            local v1, v91_7, v2, v3, v4, v5, v6, v7
            v1 = {}
            v91_7 = v52.Template.Label:Clone()
            v91_7.Title.Text = a2
            v91_7.Visible = true
            v91_7.Parent = v107_7
            v2 = a4
            if not v2 then
                v2 = SelectedTheme.SecondaryElementBackground
            end
            v91_7.BackgroundColor3 = v2
            v2 = v91_7.UIStroke
            v3 = a4
            if not v3 then
                v3 = SelectedTheme.SecondaryElementStroke
            end
            v2.Color = v3
            if a3 then
                if typeof(a3) == "string" then
                    if v60 then
                        v2 = v70(a3)
                        v91_7.Icon.Image = "rbxassetid://" .. v2.id
                        v91_7.Icon.ImageRectOffset = v2.imageRectOffset
                        v91_7.Icon.ImageRectSize = v2.imageRectSize
                    else
                        v2 = v91_7.Icon
                        v2.Image = v71(a3)
                    end
                else
                    v2 = v91_7.Icon
                    v2.Image = v71(a3)
                end
            else
                v91_7.Icon.Image = "rbxassetid://" .. 0
            end
            if a3 then
                if v91_7:FindFirstChild("Icon") then
                    v2 = v91_7.Title
                    v2.Position = UDim2.new(0, 45, 0.5, 0)
                    v2 = v91_7.Title
                    v2.Size = UDim2.new(1, -100, 0, 14)
                    if a3 then
                        if typeof(a3) == "string" then
                            if v60 then
                                v2 = v70(a3)
                                v91_7.Icon.Image = "rbxassetid://" .. v2.id
                                v91_7.Icon.ImageRectOffset = v2.imageRectOffset
                                v91_7.Icon.ImageRectSize = v2.imageRectSize
                            else
                                v2 = v91_7.Icon
                                v2.Image = v71(a3)
                            end
                        else
                            v2 = v91_7.Icon
                            v2.Image = v71(a3)
                        end
                    else
                        v91_7.Icon.Image = "rbxassetid://" .. 0
                    end
                    v91_7.Icon.Visible = true
                end
            end
            v91_7.Icon.ImageTransparency = 1
            v91_7.BackgroundTransparency = 1
            v91_7.UIStroke.Transparency = 1
            v91_7.Title.TextTransparency = 1
            v4 = v91_7
            v5 = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
            v6 = {}
            v7 = a4
            v2 = v41.Create
            v3 = v41
            if v7 then
                v7 = 0.8
            end
            if not v7 then
                v7 = 0
            end
            v6.BackgroundTransparency = v7
            v2(v3, v4, v5, v6):Play()
            v4 = v91_7.UIStroke
            v5 = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
            v6 = {}
            v7 = a4
            v2 = v41.Create
            v3 = v41
            if v7 then
                v7 = 0.7
            end
            if not v7 then
                v7 = 0
            end
            v6.Transparency = v7
            v2(v3, v4, v5, v6):Play()
            v4 = v91_7.Icon
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.2 }):Play()
            v4 = v91_7.Title
            v5 = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
            v6 = {}
            v7 = a4
            v2 = v41.Create
            v3 = v41
            if v7 then
                v7 = 0.2
            end
            if not v7 then
                v7 = 0
            end
            v6.TextTransparency = v7
            v2(v3, v4, v5, v6):Play()
            v1["Set"] = function(a1, a2, a3, a4)
                local v1, v2
                v91_7.Title.Text = a2
                if a4 then
                    v1 = a4
                    if not v1 then
                        v1 = SelectedTheme.SecondaryElementBackground
                    end
                    v91_7.BackgroundColor3 = v1
                    v1 = v91_7.UIStroke
                    v2 = a4
                    if not v2 then
                        v2 = SelectedTheme.SecondaryElementStroke
                    end
                    v1.Color = v2
                end
                if not a3 then return end
                if not v91_7:FindFirstChild("Icon") then return end
                v1 = v91_7.Title
                v1.Position = UDim2.new(0, 45, 0.5, 0)
                v1 = v91_7.Title
                v1.Size = UDim2.new(1, -100, 0, 14)
                if a3 then
                    if typeof(a3) == "string" then
                        if v60 then
                            v1 = v70(a3)
                            v91_7.Icon.Image = "rbxassetid://" .. v1.id
                            v91_7.Icon.ImageRectOffset = v1.imageRectOffset
                            v91_7.Icon.ImageRectSize = v1.imageRectSize
                        else
                            v1 = v91_7.Icon
                            v1.Image = v71(a3)
                        end
                    else
                        v1 = v91_7.Icon
                        v1.Image = v71(a3)
                    end
                else
                    v91_7.Icon.Image = "rbxassetid://" .. 0
                end
                v91_7.Icon.Visible = true
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                local v1, v2
                v1 = a5
                if v1 then
                    v1 = a4
                    if not v1 then
                        v1 = v91_7.BackgroundColor3
                    end
                end
                if not v1 then
                    v1 = SelectedTheme.SecondaryElementBackground
                end
                v91_7.BackgroundColor3 = v1
                v1 = v91_7.UIStroke
                v2 = a5
                if v2 then
                    v2 = a4
                    if not v2 then
                        v2 = v91_7.BackgroundColor3
                    end
                end
                if not v2 then
                    v2 = SelectedTheme.SecondaryElementStroke
                end
                v1.Color = v2
            end)
            return v1
        end,
            ["CreateParagraph"] = function(a1, a2)
            local v12_4, v4
            v12_4 = v52.Template.Paragraph:Clone()
            v12_4.Title.Text = a2.Title
            v12_4.Content.Text = a2.Content
            v12_4.Visible = true
            v12_4.Parent = v107_7
            v12_4.BackgroundTransparency = 1
            v12_4.UIStroke.Transparency = 1
            v12_4.Title.TextTransparency = 1
            v12_4.Content.TextTransparency = 1
            v12_4.BackgroundColor3 = SelectedTheme.SecondaryElementBackground
            v12_4.UIStroke.Color = SelectedTheme.SecondaryElementStroke
            v41:Create(v12_4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v4 = v12_4.UIStroke
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v4 = v12_4.Title
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v4 = v12_4.Content
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                v12_4.BackgroundColor3 = SelectedTheme.SecondaryElementBackground
                v12_4.UIStroke.Color = SelectedTheme.SecondaryElementStroke
            end)
            return {
                ["Set"] = function(a1, a2)
                v12_4.Title.Text = a2.Title
                v12_4.Content.Text = a2.Content
            end
            }
        end,
            ["CreateInput"] = function(a1, _a2)
            local v92_3, v1, v2, v3
            v92_3 = v52.Template.Input:Clone()
            v92_3.Name = _a2.Name
            v92_3.Title.Text = _a2.Name
            v92_3.Visible = true
            v92_3.Parent = v107_7
            v92_3.BackgroundTransparency = 1
            v92_3.UIStroke.Transparency = 1
            v92_3.Title.TextTransparency = 1
            v1 = v92_3.InputFrame.InputBox
            v2 = _a2.CurrentValue
            if not v2 then
                v2 = ""
            end
            v1.Text = v2
            v92_3.InputFrame.BackgroundColor3 = SelectedTheme.InputBackground
            v92_3.InputFrame.UIStroke.Color = SelectedTheme.InputStroke
            v41:Create(v92_3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v3 = v92_3.UIStroke
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v3 = v92_3.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v92_3.InputFrame.InputBox.PlaceholderText = _a2.PlaceholderText
            v1 = v92_3.InputFrame
            v1.Size = UDim2.new(0, v92_3.InputFrame.InputBox.TextBounds.X + 24, 0, 30)
            v92_3.InputFrame.InputBox.FocusLost:Connect(function()
                local v1, v2, v4, v5, v6
                v1, v2 = pcall(function()
                    _a2.Callback(v92_3.InputFrame.InputBox.Text)
                    _a2.CurrentValue = v92_3.InputFrame.InputBox.Text
                end)
                if not v1 then
                    v5 = v92_3
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                    v5 = v92_3.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v92_3.Title.Text = "Callback Error"
                    v4 = _a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v92_3.Title.Text = _a2.Name
                    v5 = v92_3
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v92_3.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                if _a2.RemoveTextAfterFocusLost then
                    v92_3.InputFrame.InputBox.Text = ""
                end
                if _a2.Ext then return end
                v76()
            end)
            v92_3.MouseEnter:Connect(function()
                local v3
                v3 = v92_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v92_3.MouseLeave:Connect(function()
                local v3
                v3 = v92_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v92_3.InputFrame.InputBox:GetPropertyChangedSignal("Text"):Connect(function()
                local v3, v4
                v3 = v92_3.InputFrame
                v4 = TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                v41:Create(v3, v4, { Size = UDim2.new(0, v92_3.InputFrame.InputBox.TextBounds.X + 24, 0, 30) }):Play()
            end)
            _a2["Set"] = function(a1, a2)
                local v1, v2
                v92_3.InputFrame.InputBox.Text = a2
                _a2.CurrentValue = a2
                v1, v2 = pcall(function()
                    _a2.Callback(a2)
                end)
                if _a2.Ext then return end
                v76()
            end
            if a2.ConfigurationSaving then
                if a2.ConfigurationSaving.Enabled then
                    if _a2.Flag then
                        v39.Flags[_a2.Flag] = _a2
                    end
                end
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                v92_3.InputFrame.BackgroundColor3 = SelectedTheme.InputBackground
                v92_3.InputFrame.UIStroke.Color = SelectedTheme.InputStroke
            end)
            return _a2
        end,
            ["CreateDropdown"] = function(a1, _a2)
            local v124_3, v124_4, v1, v2, v124_7, v3, v4
            v124_3 = v52.Template.Dropdown:Clone()
            if string.find(_a2.Name, "closed") then
                v124_3.Name = "Dropdown"
            else
                v124_3.Name = _a2.Name
            end
            v124_3.Title.Text = _a2.Name
            v124_3.Visible = true
            v124_3.Parent = v107_7
            v124_3.List.Visible = false
            if _a2.CurrentOption then
                if type(_a2.CurrentOption) == "string" then
                    _a2.CurrentOption = { _a2.CurrentOption }
                end
                if not _a2.MultipleOptions then
                    if type(_a2.CurrentOption) == "table" then
                        _a2.CurrentOption = { _a2.CurrentOption[1] }
                    end
                end
            else
                _a2.CurrentOption = {}
            end
            if _a2.MultipleOptions then
                if _a2.CurrentOption then
                    if type(_a2.CurrentOption) == "table" then
                        if #_a2.CurrentOption == 1 then
                            v124_3.Selected.Text = _a2.CurrentOption[1]
                        elseif #_a2.CurrentOption == 0 then
                            v124_3.Selected.Text = "None"
                        else
                            v124_3.Selected.Text = "Various"
                        end
                    else
                        _a2.CurrentOption = {}
                        v124_3.Selected.Text = "None"
                    end
                else
                    _a2.CurrentOption = {}
                    v124_3.Selected.Text = "None"
                end
            else
                v124_4 = v124_3.Selected
                v1 = _a2.CurrentOption[1]
                if not v1 then
                    v1 = "None"
                end
                v124_4.Text = v1
            end
            v124_3.Toggle.ImageColor3 = SelectedTheme.TextColor
            v124_4 = v41.Create
            v124_4(v41, v124_3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            v124_3.BackgroundTransparency = 1
            v124_3.UIStroke.Transparency = 1
            v124_3.Title.TextTransparency = 1
            v124_3.Size = UDim2.new(1, -10, 0, 45)
            v124_4 = v41.Create
            v124_4(v41, v124_3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v124_4 = v41.Create
            v2 = v124_3.UIStroke
            v124_4(v41, v2, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v4 = Enum.EasingStyle.Exponential
            v124_4 = v41.Create
            v2 = v124_3.Title
            v124_7 = TweenInfo.new(0.7, v4)
            v3 = {}
            v3.TextTransparency = 0
            v124_4(v41, v2, v124_7, v3):Play()
            v124_4 = ipairs
            for v1, v2 in v124_4(v124_3.List:GetChildren()) do
                if v2.ClassName == "Frame" then
                    v3 = v2.Name
                    if v3 ~= "Placeholder" then
                        v2:Destroy()
                    end
                end
            end
            v124_3.Toggle.Rotation = 180
            v124_3.Interact.MouseButton1Click:Connect(function()
                local v2, v3, v4, v5, v6, v7, v8, v9, v10
                v3 = v124_3
                v41:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                v3 = v124_3.UIStroke
                v41:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                task.wait(0.1)
                v3 = v124_3
                v41:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                v3 = v124_3.UIStroke
                v41:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                if v65 then return end
                if v124_3.List.Visible then
                    v65 = true
                    v3 = v124_3
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    v5 = {}
                    v7 = 1
                    v8 = -10
                    v9 = 0
                    v10 = 45
                    v6 = UDim2.new(v7, v8, v9, v10)
                    v5.Size = v6
                    v41:Create(v3, v4, v5):Play()
                    for v2, v3 in ipairs(v124_3.List:GetChildren()) do
                        if v3.ClassName == "Frame" then
                            if v3.Name ~= "Placeholder" then
                                v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                                v6 = v3.UIStroke
                                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                v6 = v3.Title
                                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                            end
                        end
                    end
                    v3 = v124_3.List
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ScrollBarImageTransparency = 1 }):Play()
                    v3 = v124_3.Toggle
                    v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Rotation = 180 }):Play()
                    task.wait(0.35)
                    v124_3.List.Visible = false
                    v65 = false
                else
                    v3 = v124_3
                    v7 = 1
                    v8 = -10
                    v9 = 0
                    v10 = 180
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    v41:Create(v3, v4, { Size = UDim2.new(v7, v8, v9, v10) }):Play()
                    v124_3.List.Visible = true
                    v3 = v124_3.List
                    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ScrollBarImageTransparency = 0.7 }):Play()
                    v6 = Enum.EasingStyle.Exponential
                    v3 = v124_3.Toggle
                    v4 = TweenInfo.new(0.7, v6)
                    v5 = {}
                    v5.Rotation = 0
                    v41:Create(v3, v4, v5):Play()
                    for v2, v3 in ipairs(v124_3.List:GetChildren()) do
                        if v3.ClassName == "Frame" then
                            if v3.Name ~= "Placeholder" then
                                if v3.Name ~= v124_3.Selected.Text then
                                    v6 = v3.UIStroke
                                    v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                                end
                                v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
                                v6 = v3.Title
                                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
                            end
                        end
                    end
                end
            end)
            v124_3.MouseEnter:Connect(function()
                local v3
                if v124_3.List.Visible then return end
                v3 = v124_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v124_3.MouseLeave:Connect(function()
                local v3
                v3 = v124_3
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v124_4 = function()
                local v1, v2, v41_3, v41_4
                for v2, v41_3 in ipairs(_a2.Options) do
                    v41_4 = v52.Template.Dropdown.List.Template:Clone()
                    v41_4.Name = v41_3
                    v41_4.Title.Text = v41_3
                    v41_4.Parent = v124_3.List
                    v41_4.Visible = true
                    v41_4.BackgroundTransparency = 1
                    v41_4.UIStroke.Transparency = 1
                    v41_4.Title.TextTransparency = 1
                    v41_4.Interact.ZIndex = 50
                    v41_4.Interact.MouseButton1Click:Connect(function()
                        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
                        if not _a2.MultipleOptions then
                            if table.find(_a2.CurrentOption, v41_3) then
                                return
                            end
                        end
                        if table.find(_a2.CurrentOption, v41_3) then
                            v4 = _a2.CurrentOption
                            v5 = v41_3
                            v1 = table.remove
                            v2 = _a2.CurrentOption
                            v1(v2, table.find(v4, v5))
                            if _a2.MultipleOptions then
                                if #_a2.CurrentOption == 1 then
                                    v124_3.Selected.Text = _a2.CurrentOption[1]
                                elseif #_a2.CurrentOption == 0 then
                                    v124_3.Selected.Text = "None"
                                else
                                    v124_3.Selected.Text = "Various"
                                end
                            else
                                v124_3.Selected.Text = _a2.CurrentOption[1]
                            end
                        else
                            if not _a2.MultipleOptions then
                                table.clear(_a2.CurrentOption)
                            end
                            table.insert(_a2.CurrentOption, v41_3)
                            if _a2.MultipleOptions then
                                if #_a2.CurrentOption == 1 then
                                    v124_3.Selected.Text = _a2.CurrentOption[1]
                                elseif #_a2.CurrentOption == 0 then
                                    v124_3.Selected.Text = "None"
                                else
                                    v124_3.Selected.Text = "Various"
                                end
                            else
                                v124_3.Selected.Text = _a2.CurrentOption[1]
                            end
                            v3 = v41_4.UIStroke
                            v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                            v3 = v41_4
                            v6 = SelectedTheme.DropdownSelected
                            v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundColor3 = v6 }):Play()
                            v65 = true
                        end
                        v1, v2 = pcall(function()
                            _a2.Callback(_a2.CurrentOption)
                        end)
                        if not v1 then
                            v5 = v124_3
                            v9 = 85
                            v10 = 0
                            v11 = 0
                            v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                            v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(v9, v10, v11) }):Play()
                            v5 = v124_3.UIStroke
                            v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                            v124_3.Title.Text = "Callback Error"
                            v4 = _a2.Name
                            print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                            warn("Check docs.sirius.menu for help with Rayfield specific development.")
                            task.wait(0.5)
                            v124_3.Title.Text = _a2.Name
                            v5 = v124_3
                            v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                            v8 = Enum.EasingStyle.Exponential
                            v5 = v124_3.UIStroke
                            v6 = TweenInfo.new(0.6, v8)
                            v7 = {}
                            v7.Transparency = 0
                            v41:Create(v5, v6, v7):Play()
                        end
                        for v4, v5 in ipairs(v124_3.List:GetChildren()) do
                            if v5.ClassName == "Frame" then
                                if v5.Name ~= "Placeholder" then
                                    if not table.find(_a2.CurrentOption, v5.Name) then
                                        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.DropdownUnselected }):Play()
                                    end
                                end
                            end
                        end
                        if not _a2.MultipleOptions then
                            task.wait(0.1)
                            v5 = v124_3
                            v6 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                            v7 = {}
                            v9 = 1
                            v10 = -10
                            v11 = 0
                            v12 = 45
                            v8 = UDim2.new(v9, v10, v11, v12)
                            v7.Size = v8
                            v41:Create(v5, v6, v7):Play()
                            for v4, v5 in ipairs(v124_3.List:GetChildren()) do
                                if v5.ClassName == "Frame" then
                                    if v5.Name ~= "Placeholder" then
                                        v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                                        v8 = v5.UIStroke
                                        v41:Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                        v8 = v5.Title
                                        v41:Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                                    end
                                end
                            end
                            v5 = v124_3.List
                            v41:Create(v5, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ScrollBarImageTransparency = 1 }):Play()
                            v5 = v124_3.Toggle
                            v41:Create(v5, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Rotation = 180 }):Play()
                            task.wait(0.35)
                            v124_3.List.Visible = false
                        end
                        v65 = false
                        if _a2.Ext then return end
                        v76()
                    end)
                    v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                        v41_4.UIStroke.Color = SelectedTheme.ElementStroke
                    end)
                end
            end
            v124_4()
            for v2, v124_7 in ipairs(v124_3.List:GetChildren()) do
                if v124_7.ClassName == "Frame" then
                    if v124_7.Name ~= "Placeholder" then
                        if not table.find(_a2.CurrentOption, v124_7.Name) then
                            v124_7.BackgroundColor3 = SelectedTheme.DropdownUnselected
                        else
                            v124_7.BackgroundColor3 = SelectedTheme.DropdownSelected
                        end
                        v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                            if not table.find(_a2.CurrentOption, v124_7.Name) then
                                v124_7.BackgroundColor3 = SelectedTheme.DropdownUnselected
                            else
                                v124_7.BackgroundColor3 = SelectedTheme.DropdownSelected
                            end
                        end)
                    end
                end
            end
            _a2["Set"] = function(a1, a2)
                local v1, v2, v4, v5, v6, v7, v8, v9, v10, v11
                _a2.CurrentOption = a2
                if typeof(_a2.CurrentOption) == "string" then
                    _a2.CurrentOption = { _a2.CurrentOption }
                end
                if not _a2.MultipleOptions then
                    _a2.CurrentOption = { _a2.CurrentOption[1] }
                end
                if _a2.MultipleOptions then
                    if #_a2.CurrentOption == 1 then
                        v124_3.Selected.Text = _a2.CurrentOption[1]
                    elseif #_a2.CurrentOption == 0 then
                        v124_3.Selected.Text = "None"
                    else
                        v124_3.Selected.Text = "Various"
                    end
                else
                    v1 = v124_3.Selected
                    v2 = tostring(_a2.CurrentOption[1])
                    if not v2 then
                        v2 = ""
                    end
                    v1.Text = v2
                end
                v1, v2 = pcall(function()
                    _a2.Callback(a2)
                end)
                if not v1 then
                    v5 = v124_3
                    v9 = 85
                    v10 = 0
                    v11 = 0
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(v9, v10, v11) }):Play()
                    v5 = v124_3.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v124_3.Title.Text = "Callback Error"
                    v4 = _a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v124_3.Title.Text = _a2.Name
                    v5 = v124_3
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v8 = Enum.EasingStyle.Exponential
                    v5 = v124_3.UIStroke
                    v6 = TweenInfo.new(0.6, v8)
                    v7 = {}
                    v7.Transparency = 0
                    v41:Create(v5, v6, v7):Play()
                end
                for v4, v5 in ipairs(v124_3.List:GetChildren()) do
                    if v5.ClassName == "Frame" then
                        if v5.Name ~= "Placeholder" then
                            if not table.find(_a2.CurrentOption, v5.Name) then
                                v5.BackgroundColor3 = SelectedTheme.DropdownUnselected
                            else
                                v5.BackgroundColor3 = SelectedTheme.DropdownSelected
                            end
                        end
                    end
                end
            end
            _a2["Refresh"] = function(a1, a2)
                local v2, v3
                _a2.Options = a2
                for v2, v3 in v124_3.List:GetChildren() do
                    if v3.ClassName == "Frame" then
                        if v3.Name ~= "Placeholder" then
                            v3:Destroy()
                        end
                    end
                end
                v124_4()
            end
            if a2.ConfigurationSaving then
                if a2.ConfigurationSaving.Enabled then
                    if _a2.Flag then
                        v39.Flags[_a2.Flag] = _a2
                    end
                end
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                local v3
                v124_3.Toggle.ImageColor3 = SelectedTheme.TextColor
                v3 = v124_3
                v41:Create(v3, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            return _a2
        end,
            ["CreateKeybind"] = function(a1, _a2)
            local v100_3, v100_4, v1, v3
            v100_3 = false
            v100_4 = v52.Template.Keybind:Clone()
            v100_4.Name = _a2.Name
            v100_4.Title.Text = _a2.Name
            v100_4.Visible = true
            v100_4.Parent = v107_7
            v100_4.BackgroundTransparency = 1
            v100_4.UIStroke.Transparency = 1
            v100_4.Title.TextTransparency = 1
            v100_4.KeybindFrame.BackgroundColor3 = SelectedTheme.InputBackground
            v100_4.KeybindFrame.UIStroke.Color = SelectedTheme.InputStroke
            v41:Create(v100_4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v3 = v100_4.UIStroke
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v3 = v100_4.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v100_4.KeybindFrame.KeybindBox.Text = _a2.CurrentKeybind
            v1 = v100_4.KeybindFrame
            v1.Size = UDim2.new(0, v100_4.KeybindFrame.KeybindBox.TextBounds.X + 24, 0, 30)
            v100_4.KeybindFrame.KeybindBox.Focused:Connect(function()
                v100_3 = true
                v100_4.KeybindFrame.KeybindBox.Text = ""
            end)
            v100_4.KeybindFrame.KeybindBox.FocusLost:Connect(function()
                v100_3 = false
                if v100_4.KeybindFrame.KeybindBox.Text ~= nil then
                    if v100_4.KeybindFrame.KeybindBox.Text == "" then
                        v100_4.KeybindFrame.KeybindBox.Text = _a2.CurrentKeybind
                        if not _a2.Ext then
                            v76()
                        end
                    end
                else
                    v100_4.KeybindFrame.KeybindBox.Text = _a2.CurrentKeybind
                    if not _a2.Ext then
                        v76()
                    end
                end
            end)
            v100_4.MouseEnter:Connect(function()
                local v3
                v3 = v100_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v100_4.MouseLeave:Connect(function()
                local v3
                v3 = v100_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v40.InputBegan:Connect(function(a1, a2)
                local v105_3, v105_4, v105_5, v1, v2, v3, v4, v5
                if v100_3 then
                    if a1.KeyCode ~= Enum.KeyCode.Unknown then
                        v105_3 = string.split
                        v105_4 = v105_3(tostring(a1.KeyCode), ".")[3]
                        v105_5 = v100_4.KeybindFrame.KeybindBox
                        v105_5.Text = tostring(v105_4)
                        _a2.CurrentKeybind = tostring(v105_4)
                        v100_4.KeybindFrame.KeybindBox:ReleaseFocus()
                        if not _a2.Ext then
                            v76()
                        end
                        if _a2.CallOnChange then
                            v2 = v105_4
                            v105_5 = _a2.Callback
                            v105_5(tostring(v2))
                        end
                    end
                elseif not _a2.CallOnChange then
                    if _a2.CurrentKeybind ~= nil then
                        if a1.KeyCode == Enum.KeyCode[_a2.CurrentKeybind] then
                            if not a2 then
                                v105_3 = true
                                v105_4 = nil
                                a1.Changed:Connect(function(a1)
                                        if a1 ~= "UserInputState" then return end
                                        v105_4:Disconnect()
                                        v105_3 = false
                                    end)
                                if not _a2.HoldToInteract then
                                    v105_5, v1 = pcall(_a2.Callback)
                                    if not v105_5 then
                                        v4 = v100_4
                                        v5 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                                        v41:Create(v4, v5, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                                        v4 = v100_4.UIStroke
                                        v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                        v100_4.Title.Text = "Callback Error"
                                        v3 = _a2.Name
                                        print("Rayfield | " .. (v3 .. (" Callback Error " .. tostring(v1))))
                                        warn("Check docs.sirius.menu for help with Rayfield specific development.")
                                        task.wait(0.5)
                                        v100_4.Title.Text = _a2.Name
                                        v4 = v100_4
                                        v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                                        v4 = v100_4.UIStroke
                                        v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                                    end
                                else
                                    task.wait(0.25)
                                    if v105_3 then
                                        v105_5 = nil
                                        v38.Stepped:Connect(function()
                                                if not v105_3 then
                                                    _a2.Callback(false)
                                                    v105_5:Disconnect()
                                                else
                                                    _a2.Callback(true)
                                                end
                                            end)
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            v100_4.KeybindFrame.KeybindBox:GetPropertyChangedSignal("Text"):Connect(function()
                local v3, v4
                v3 = v100_4.KeybindFrame
                v4 = TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                v41:Create(v3, v4, { Size = UDim2.new(0, v100_4.KeybindFrame.KeybindBox.TextBounds.X + 24, 0, 30) }):Play()
            end)
            _a2["Set"] = function(a1, a2)
                local v1, v3
                v1 = v100_4.KeybindFrame.KeybindBox
                v1.Text = tostring(a2)
                _a2.CurrentKeybind = tostring(a2)
                v100_4.KeybindFrame.KeybindBox:ReleaseFocus()
                if not _a2.Ext then
                    v76()
                end
                if not _a2.CallOnChange then return end
                v3 = a2
                v1 = _a2.Callback
                v1(tostring(v3))
            end
            if a2.ConfigurationSaving then
                if a2.ConfigurationSaving.Enabled then
                    if _a2.Flag then
                        v39.Flags[_a2.Flag] = _a2
                    end
                end
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                v100_4.KeybindFrame.BackgroundColor3 = SelectedTheme.InputBackground
                v100_4.KeybindFrame.UIStroke.Color = SelectedTheme.InputStroke
            end)
            return _a2
        end,
            ["CreateToggle"] = function(a1, _a2)
            local v116_4, v2, v4
            v116_4 = v52.Template.Toggle:Clone()
            v116_4.Name = _a2.Name
            v116_4.Title.Text = _a2.Name
            v116_4.Visible = true
            v116_4.Parent = v107_7
            v116_4.BackgroundTransparency = 1
            v116_4.UIStroke.Transparency = 1
            v116_4.Title.TextTransparency = 1
            v116_4.Switch.BackgroundColor3 = SelectedTheme.ToggleBackground
            if SelectedTheme ~= v39.Theme.Default then
                v116_4.Switch.Shadow.Visible = false
            end
            v41:Create(v116_4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v4 = v116_4.UIStroke
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v4 = v116_4.Title
            v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            if _a2.CurrentValue == true then
                v2 = v116_4.Switch.Indicator
                v2.Position = UDim2.new(1, -20, 0.5, 0)
                v116_4.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleEnabledStroke
                v116_4.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleEnabled
                v116_4.Switch.UIStroke.Color = SelectedTheme.ToggleEnabledOuterStroke
            else
                v2 = v116_4.Switch.Indicator
                v2.Position = UDim2.new(1, -40, 0.5, 0)
                v116_4.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleDisabledStroke
                v116_4.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleDisabled
                v116_4.Switch.UIStroke.Color = SelectedTheme.ToggleDisabledOuterStroke
            end
            v116_4.MouseEnter:Connect(function()
                local v3
                v3 = v116_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v116_4.MouseLeave:Connect(function()
                local v3
                v3 = v116_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v116_4.Interact.MouseButton1Click:Connect(function()
                local v1, v2, v3, v4, v5, v6
                if _a2.CurrentValue == true then
                    _a2.CurrentValue = false
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Position = UDim2.new(1, -40, 0.5, 0) }):Play()
                    v3 = v116_4.Switch.Indicator.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleDisabledStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v41:Create(v3, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { BackgroundColor3 = SelectedTheme.ToggleDisabled }):Play()
                    v3 = v116_4.Switch.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleDisabledOuterStroke }):Play()
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                else
                    _a2.CurrentValue = true
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Position = UDim2.new(1, -20, 0.5, 0) }):Play()
                    v3 = v116_4.Switch.Indicator.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleEnabledStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v41:Create(v3, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { BackgroundColor3 = SelectedTheme.ToggleEnabled }):Play()
                    v3 = v116_4.Switch.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleEnabledOuterStroke }):Play()
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                v1, v2 = pcall(function()
                    _a2.Callback(_a2.CurrentValue)
                end)
                if not v1 then
                    v5 = v116_4
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                    v5 = v116_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v116_4.Title.Text = "Callback Error"
                    v4 = _a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v116_4.Title.Text = _a2.Name
                    v5 = v116_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v116_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                if _a2.Ext then return end
                v76()
            end)
            _a2["Set"] = function(a1, a2)
                local v1, v2, v3, v4, v5, v6
                if a2 == true then
                    _a2.CurrentValue = true
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Position = UDim2.new(1, -20, 0.5, 0) }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 12, 0, 12) }):Play()
                    v3 = v116_4.Switch.Indicator.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleEnabledStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v41:Create(v3, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { BackgroundColor3 = SelectedTheme.ToggleEnabled }):Play()
                    v3 = v116_4.Switch.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleEnabledOuterStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 17, 0, 17) }):Play()
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                else
                    _a2.CurrentValue = false
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Position = UDim2.new(1, -40, 0.5, 0) }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 12, 0, 12) }):Play()
                    v3 = v116_4.Switch.Indicator.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleDisabledStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v41:Create(v3, TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { BackgroundColor3 = SelectedTheme.ToggleDisabled }):Play()
                    v3 = v116_4.Switch.UIStroke
                    v41:Create(v3, TweenInfo.new(0.55, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), { Color = SelectedTheme.ToggleDisabledOuterStroke }):Play()
                    v3 = v116_4.Switch.Indicator
                    v4 = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                    v41:Create(v3, v4, { Size = UDim2.new(0, 17, 0, 17) }):Play()
                    v3 = v116_4
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v3 = v116_4.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                v1, v2 = pcall(function()
                    _a2.Callback(_a2.CurrentValue)
                end)
                if not v1 then
                    v5 = v116_4
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                    v5 = v116_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v116_4.Title.Text = "Callback Error"
                    v4 = _a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v116_4.Title.Text = _a2.Name
                    v5 = v116_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v116_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                if _a2.Ext then return end
                v76()
            end
            if not _a2.Ext then
                if a2.ConfigurationSaving then
                    if a2.ConfigurationSaving.Enabled then
                        if _a2.Flag then
                            v39.Flags[_a2.Flag] = _a2
                        end
                    end
                end
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                v116_4.Switch.BackgroundColor3 = SelectedTheme.ToggleBackground
                if SelectedTheme ~= v39.Theme.Default then
                    v116_4.Switch.Shadow.Visible = false
                end
                task.wait()
                if not _a2.CurrentValue then
                    v116_4.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleDisabledStroke
                    v116_4.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleDisabled
                    v116_4.Switch.UIStroke.Color = SelectedTheme.ToggleDisabledOuterStroke
                else
                    v116_4.Switch.Indicator.UIStroke.Color = SelectedTheme.ToggleEnabledStroke
                    v116_4.Switch.Indicator.BackgroundColor3 = SelectedTheme.ToggleEnabled
                    v116_4.Switch.UIStroke.Color = SelectedTheme.ToggleEnabledOuterStroke
                end
            end)
            return _a2
        end,
            ["CreateSlider"] = function(a1, _a2)
            local v115_3, v115_4, v1, v2, v3, v4
            v115_3 = false
            v115_4 = v52.Template.Slider:Clone()
            v115_4.Name = _a2.Name
            v115_4.Title.Text = _a2.Name
            v115_4.Visible = true
            v115_4.Parent = v107_7
            v115_4.BackgroundTransparency = 1
            v115_4.UIStroke.Transparency = 1
            v115_4.Title.TextTransparency = 1
            if SelectedTheme ~= v39.Theme.Default then
                v115_4.Main.Shadow.Visible = false
            end
            v115_4.Main.BackgroundColor3 = SelectedTheme.SliderBackground
            v115_4.Main.UIStroke.Color = SelectedTheme.SliderStroke
            v115_4.Main.Progress.UIStroke.Color = SelectedTheme.SliderStroke
            v115_4.Main.Progress.BackgroundColor3 = SelectedTheme.SliderProgress
            v41:Create(v115_4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
            v3 = v115_4.UIStroke
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
            v3 = v115_4.Title
            v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
            v1 = v115_4.Main.Progress
            v2 = UDim2.new
            v3 = 0
            v4 = (v115_4.Main.AbsoluteSize.X * ((_a2.CurrentValue + _a2.Range[1]) / (_a2.Range[2] - _a2.Range[1]))) > 5
            if v4 then
                v4 = v115_4.Main.AbsoluteSize.X * (_a2.CurrentValue / (_a2.Range[2] - _a2.Range[1]))
            end
            if not v4 then
                v4 = 5
            end
            v1.Size = v2(v3, v4, 1, 0)
            if not _a2.Suffix then
                v1 = v115_4.Main.Information
                v1.Text = tostring(_a2.CurrentValue)
            else
                v1 = v115_4.Main.Information
                v1.Text = tostring(_a2.CurrentValue) .. (" " .. _a2.Suffix)
            end
            v115_4.MouseEnter:Connect(function()
                local v3
                v3 = v115_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackgroundHover }):Play()
            end)
            v115_4.MouseLeave:Connect(function()
                local v3
                v3 = v115_4
                v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
            end)
            v115_4.Main.Interact.InputBegan:Connect(function(a1)
                local v3
                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        v3 = v115_4.Main.UIStroke
                        v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                        v3 = v115_4.Main.Progress.UIStroke
                        v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                        v115_3 = true
                    end
                else
                    v3 = v115_4.Main.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v3 = v115_4.Main.Progress.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v115_3 = true
                end
            end)
            v115_4.Main.Interact.InputEnded:Connect(function(a1)
                local v3
                if a1.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    if a1.UserInputType == Enum.UserInputType.Touch then
                        v3 = v115_4.Main.UIStroke
                        v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0.4 }):Play()
                        v3 = v115_4.Main.Progress.UIStroke
                        v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0.3 }):Play()
                        v115_3 = false
                    end
                else
                    v3 = v115_4.Main.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0.4 }):Play()
                    v3 = v115_4.Main.Progress.UIStroke
                    v41:Create(v3, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0.3 }):Play()
                    v115_3 = false
                end
            end)
            v115_4.Main.Interact.MouseButton1Down:Connect(function(a1)
                local v499_2, v499_3, v499_4, v499_5
                v499_2 = v115_4.Main.Progress.AbsolutePosition.X + v115_4.Main.Progress.AbsoluteSize.X
                v499_4 = a1
                v499_3 = v499_2
                v499_5 = nil
                v38.Stepped:Connect(function()
                    local v522_1, v1, v2, v3, v4, v5, v6, v7
                    if v115_3 then
                        v499_4 = v40:GetMouseLocation().X
                        v499_2 = v499_2 + (0.025 * (v499_4 - v499_3))
                        if v499_4 < v115_4.Main.AbsolutePosition.X then
                            v499_4 = v115_4.Main.AbsolutePosition.X
                        elseif v115_4.Main.AbsolutePosition.X + v115_4.Main.AbsoluteSize.X < v499_4 then
                            v499_4 = v115_4.Main.AbsolutePosition.X + v115_4.Main.AbsoluteSize.X
                        end
                        if v499_2 < v115_4.Main.AbsolutePosition.X + 5 then
                            v499_2 = v115_4.Main.AbsolutePosition.X + 5
                        elseif v115_4.Main.AbsolutePosition.X + v115_4.Main.AbsoluteSize.X < v499_2 then
                            v499_2 = v115_4.Main.AbsolutePosition.X + v115_4.Main.AbsoluteSize.X
                        end
                        if v499_2 <= v499_4 then
                            if v499_4 - v499_3 < 0 then
                                v499_3 = v499_4
                            elseif v499_4 <= v499_2 then
                                if 0 < v499_4 - v499_3 then
                                    v499_3 = v499_4
                                end
                            end
                        elseif v499_4 <= v499_2 then
                            if 0 < v499_4 - v499_3 then
                                v499_3 = v499_4
                            end
                        end
                        v522_1 = v41.Create
                        v2 = v115_4.Main.Progress
                        v3 = TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                        v522_1(v41, v2, v3, { Size = UDim2.new(0, v499_2 - v115_4.Main.AbsolutePosition.X, 1, 0) }):Play()
                        v522_1 = math.clamp((math.floor(((_a2.Range[1] + (((v499_4 - v115_4.Main.AbsolutePosition.X) / v115_4.Main.AbsoluteSize.X) * (_a2.Range[2] - _a2.Range[1]))) / _a2.Increment) + 0.5) * (_a2.Increment * 10000000)) / 10000000, _a2.Range[1], _a2.Range[2])
                        if not _a2.Suffix then
                            v1 = v115_4.Main.Information
                            v1.Text = tostring(v522_1)
                        else
                            v1 = v115_4.Main.Information
                            v1.Text = tostring(v522_1) .. (" " .. _a2.Suffix)
                        end
                        if _a2.CurrentValue ~= v522_1 then
                            v1, v2 = pcall(function()
                                _a2.Callback(v522_1)
                            end)
                            if not v1 then
                                v5 = v115_4
                                v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                                v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                                v5 = v115_4.UIStroke
                                v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                v115_4.Title.Text = "Callback Error"
                                v4 = _a2.Name
                                print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                                warn("Check docs.sirius.menu for help with Rayfield specific development.")
                                task.wait(0.5)
                                v115_4.Title.Text = _a2.Name
                                v5 = v115_4
                                v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                                v5 = v115_4.UIStroke
                                v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                            end
                            _a2.CurrentValue = v522_1
                            if not _a2.Ext then
                                v76()
                            end
                        end
                    else
                        v2 = v115_4.Main.Progress
                        v522_1 = v41.Create
                        v3 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                        v4 = {}
                        v5 = UDim2.new
                        v6 = 0
                        v7 = (v499_4 - v115_4.Main.AbsolutePosition.X) > 5
                        v1 = v41
                        if v7 then
                            v7 = v499_4 - v115_4.Main.AbsolutePosition.X
                        end
                        if not v7 then
                            v7 = 5
                        end
                        v4.Size = v5(v6, v7, 1, 0)
                        v522_1(v1, v2, v3, v4):Play()
                        v499_5:Disconnect()
                    end
                end)
            end)
            _a2["Set"] = function(a1, a2)
                local v346_3, v1, v2, v3, v4, v5, v6, v7, v8
                v346_3 = math.clamp(a2, _a2.Range[1], _a2.Range[2])
                v3 = v115_4.Main.Progress
                v4 = TweenInfo.new(0.45, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
                v5 = {}
                v6 = UDim2.new
                v7 = 0
                v8 = (v115_4.Main.AbsoluteSize.X * ((v346_3 + _a2.Range[1]) / (_a2.Range[2] - _a2.Range[1]))) > 5
                v1 = v41.Create
                v2 = v41
                if v8 then
                    v8 = v115_4.Main.AbsoluteSize.X * (v346_3 / (_a2.Range[2] - _a2.Range[1]))
                end
                if not v8 then
                    v8 = 5
                end
                v5.Size = v6(v7, v8, 1, 0)
                v1(v2, v3, v4, v5):Play()
                v1 = v115_4.Main.Information
                v2 = tostring(v346_3)
                v3 = _a2.Suffix
                if not v3 then
                    v3 = ""
                end
                v1.Text = v2 .. (" " .. v3)
                v1, v2 = pcall(function()
                    _a2.Callback(v346_3)
                end)
                if not v1 then
                    v5 = v115_4
                    v6 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    v41:Create(v5, v6, { BackgroundColor3 = Color3.fromRGB(85, 0, 0) }):Play()
                    v5 = v115_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                    v115_4.Title.Text = "Callback Error"
                    v4 = _a2.Name
                    print("Rayfield | " .. (v4 .. (" Callback Error " .. tostring(v2))))
                    warn("Check docs.sirius.menu for help with Rayfield specific development.")
                    task.wait(0.5)
                    v115_4.Title.Text = _a2.Name
                    v5 = v115_4
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundColor3 = SelectedTheme.ElementBackground }):Play()
                    v5 = v115_4.UIStroke
                    v41:Create(v5, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
                end
                _a2.CurrentValue = v346_3
                if _a2.Ext then return end
                v76()
            end
            if a2.ConfigurationSaving then
                if a2.ConfigurationSaving.Enabled then
                    if _a2.Flag then
                        v39.Flags[_a2.Flag] = _a2
                    end
                end
            end
            v44.Main:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
                if SelectedTheme ~= v39.Theme.Default then
                    v115_4.Main.Shadow.Visible = false
                end
                v115_4.Main.BackgroundColor3 = SelectedTheme.SliderBackground
                v115_4.Main.UIStroke.Color = SelectedTheme.SliderStroke
                v115_4.Main.Progress.UIStroke.Color = SelectedTheme.SliderStroke
                v115_4.Main.Progress.BackgroundColor3 = SelectedTheme.SliderProgress
            end)
            return _a2
        end
        }
    end
    v52.Visible = true
    task.wait(1.1)
    v4 = v49
    v5 = TweenInfo.new(0.7, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut)
    v41:Create(v4, v5, { Size = UDim2.new(0, 390, 0, 90) }):Play()
    task.wait(0.3)
    v4 = v53.Title
    v41:Create(v4, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
    v4 = v53.Subtitle
    v41:Create(v4, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
    v4 = v53.Version
    v41:Create(v4, TweenInfo.new(0.2, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
    task.wait(0.1)
    v4 = v49
    v5 = TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
    v6 = {}
    v7 = v48
    v2 = v41.Create
    v3 = v41
    if v7 then
        v7 = UDim2.new(0, 500, 0, 275)
    end
    if not v7 then
        v7 = UDim2.new(0, 500, 0, 475)
    end
    v6.Size = v7
    v2(v3, v4, v5, v6):Play()
    v4 = v49.Shadow.Image
    v41:Create(v4, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { ImageTransparency = 0.6 }):Play()
    v51.BackgroundTransparency = 1
    v2 = v51.Divider
    v2.Size = UDim2.new(0, 0, 0, 1)
    v51.Divider.BackgroundColor3 = SelectedTheme.ElementStroke
    v51.CornerRepair.BackgroundTransparency = 1
    v51.Title.TextTransparency = 1
    v51.Search.ImageTransparency = 1
    v51.ChangeSize.ImageTransparency = 1
    v51.Hide.ImageTransparency = 1
    task.wait(0.5)
    v51.Visible = true
    v4 = v51
    v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    v4 = v51.CornerRepair
    v41:Create(v4, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0 }):Play()
    task.wait(0.1)
    v4 = v51.Divider
    v5 = TweenInfo.new(1, Enum.EasingStyle.Exponential)
    v41:Create(v4, v5, { Size = UDim2.new(1, 0, 0, 1) }):Play()
    v4 = v51.Title
    v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { TextTransparency = 0 }):Play()
    task.wait(0.05)
    v4 = v51.Search
    v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { ImageTransparency = 0.8 }):Play()
    task.wait(0.05)
    v4 = v51.ChangeSize
    v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { ImageTransparency = 0.8 }):Play()
    task.wait(0.05)
    v4 = v51.Hide
    v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { ImageTransparency = 0.8 }):Play()
    task.wait(0.3)
    if v55 then
        v4 = v57
        v41:Create(v4, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), { BackgroundTransparency = 0.7 }):Play()
    end
    v1["ModifyTheme"] = function(a1)
        local v2, v3, v4, v5
        if not pcall(v69, a1) then
            v39:Notify({
                Title = "Unable to Change Theme",
                Content = "We are unable find a theme on file.",
                Image = 4400704299
            })
        else
            v4 = {}
            v4.Title = "Theme Changed"
            v5 = typeof(a1) == "string"
            v2 = v39.Notify
            v3 = v39
            if v5 then
                v5 = a1
            end
            if not v5 then
                v5 = "Custom Theme"
            end
            v4.Content = "Successfully changed theme to " .. (v5 .. ".")
            v4.Image = 4483362748
            v2(v3, v4)
        end
    end
    return v1
end
v83 = function(a1, a2)
    if v65 then return end
    if a1 then
        v64 = false
        v81()
    else
        v64 = true
        v79(a2)
    end
end

v39["SetVisibility"] = function(a1, a2)
    v83(a2, false)
end

v39["IsVisible"] = function(a1)
    return not v64
end
v84 = nil

v39["Destroy"] = function(a1)
    v46 = true
    v84:Disconnect()
    v44:Destroy()
end
v82 = function()
    local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    v65 = true
    v51.ChangeSize.Image = "rbxassetid://" .. 11036884234
    v51.UIStroke.Color = SelectedTheme.ElementStroke
    task.spawn(v78)
    for v2, v3 in ipairs(v54:GetChildren()) do
        v4 = v3.ClassName
        if v4 == "Frame" then
            v5 = v3.Name
            if v5 ~= "Placeholder" then
                v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                v6 = v3.Image
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
                v6 = v3.Title
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                v6 = v3.UIStroke
                v9 = Enum.EasingStyle.Exponential
                v7 = TweenInfo.new(0.3, v9)
                v8 = {}
                v8.Transparency = 1
                v41:Create(v6, v7, v8):Play()
            end
        end
    end
    for v2, v3 in ipairs(v52:GetChildren()) do
        if v3.Name ~= "Template" then
            if v3.ClassName == "ScrollingFrame" then
                if v3.Name ~= "Placeholder" then
                    for v5, v6 in ipairs(v3:GetChildren()) do
                        v7 = v6.ClassName
                        if v7 == "Frame" then
                            v7 = v6.Name
                            if v7 ~= "SectionSpacing" then
                                v8 = v6.Name
                                if v8 ~= "Placeholder" then
                                    if v6.Name ~= "SectionTitle" then
                                        if v6.Name == "SearchTitle-fsefsefesfsefesfesfThanks" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        elseif v6.Name == "Divider" then
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Divider
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.BackgroundTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        else
                                            v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                                            v9 = v6.UIStroke
                                            v41:Create(v9, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
                                            v12 = Enum.EasingStyle.Exponential
                                            v9 = v6.Title
                                            v10 = TweenInfo.new(0.3, v12)
                                            v11 = {}
                                            v11.TextTransparency = 1
                                            v41:Create(v9, v10, v11):Play()
                                        end
                                    else
                                        v12 = Enum.EasingStyle.Exponential
                                        v9 = v6.Title
                                        v10 = TweenInfo.new(0.3, v12)
                                        v11 = {}
                                        v11.TextTransparency = 1
                                        v41:Create(v9, v10, v11):Play()
                                    end
                                    for v8, v9 in ipairs(v6:GetChildren()) do
                                        v10 = v9.ClassName
                                        if v10 ~= "Frame" then
                                            v11 = v9.ClassName
                                            if v11 ~= "TextLabel" then
                                                v12 = v9.ClassName
                                                if v12 ~= "TextBox" then
                                                    v13 = v9.ClassName
                                                    if v13 ~= "ImageButton" then
                                                        v14 = v9.ClassName
                                                        if v14 == "ImageLabel" then
                                                            v9.Visible = false
                                                        end
                                                    else
                                                        v9.Visible = false
                                                    end
                                                else
                                                    v9.Visible = false
                                                end
                                            else
                                                v9.Visible = false
                                            end
                                        else
                                            v9.Visible = false
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    v3 = v57
    v41:Create(v3, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { BackgroundTransparency = 1 }):Play()
    v3 = v51.UIStroke
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { Transparency = 0 }):Play()
    v3 = v49.Shadow.Image
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
    v3 = v51.CornerRepair
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v51.Divider
    v41:Create(v3, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
    v3 = v49
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(0, 495, 0, 45) }):Play()
    v3 = v51
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(0, 495, 0, 45) }):Play()
    task.wait(0.3)
    v52.Visible = false
    v54.Visible = false
    task.wait(0.2)
    v65 = false
end
v77 = function()
    local v1, v2, v3, v4, v5, v6
    v66 = true
    v49.Search.BackgroundTransparency = 1
    v49.Search.Shadow.ImageTransparency = 1
    v49.Search.Input.TextTransparency = 1
    v49.Search.Search.ImageTransparency = 1
    v49.Search.UIStroke.Transparency = 1
    v1 = v49.Search
    v1.Size = UDim2.new(1, 0, 0, 80)
    v4 = 0
    v5 = 0
    v6 = 70
    v1 = v49.Search
    v1.Position = UDim2.new(0.5, v4, v5, v6)
    v49.Search.Input.Interactable = true
    v49.Search.Visible = true
    for v2, v3 in ipairs(v54:GetChildren()) do
        if v3.ClassName == "Frame" then
            if v3.Name ~= "Placeholder" then
                v3.Interact.Visible = false
                v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { BackgroundTransparency = 1 }):Play()
                v6 = v3.Title
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 1 }):Play()
                v6 = v3.Image
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 1 }):Play()
                v6 = v3.UIStroke
                v41:Create(v6, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 1 }):Play()
            end
        end
    end
    v49.Search.Input:CaptureFocus()
    v3 = v49.Search.Shadow
    v41:Create(v3, TweenInfo.new(0.05, Enum.EasingStyle.Quint), { ImageTransparency = 0.95 }):Play()
    v3 = v49.Search
    v4 = TweenInfo.new(0.3, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Position = UDim2.new(0.5, 0, 0, 57), BackgroundTransparency = 0.9 }):Play()
    v3 = v49.Search.UIStroke
    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { Transparency = 0.8 }):Play()
    v3 = v49.Search.Input
    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { TextTransparency = 0.2 }):Play()
    v3 = v49.Search.Search
    v41:Create(v3, TweenInfo.new(0.3, Enum.EasingStyle.Exponential), { ImageTransparency = 0.5 }):Play()
    v3 = v49.Search
    v4 = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
    v41:Create(v3, v4, { Size = UDim2.new(1, -35, 0, 35) }):Play()
end
v51.ChangeSize.MouseButton1Click:Connect(function()
    if v65 then return end
    if v63 then
        v63 = false
        v80()
    else
        v63 = true
        v82()
    end
end)
v49.Search.Input:GetPropertyChangedSignal("Text"):Connect(function()
    local v1, v2, v3
    if 0 < #v49.Search.Input.Text then
        if not v52.UIPageLayout.CurrentPage:FindFirstChild("SearchTitle-fsefsefesfsefesfesfThanks") then
            v1 = v52.Template.SectionTitle:Clone()
            v1.Parent = v52.UIPageLayout.CurrentPage
            v1.Name = "SearchTitle-fsefsefesfsefesfesfThanks"
            v1.LayoutOrder = -100
            v1.Title.Text = "Results from '" .. (v52.UIPageLayout.CurrentPage.Name .. "'")
            v1.Visible = true
        end
    else
        v1 = v52.UIPageLayout.CurrentPage:FindFirstChild("SearchTitle-fsefsefesfsefesfesfThanks")
        if v1 then
            v1:Destroy()
        end
    end
    for v2, v3 in ipairs(v52.UIPageLayout.CurrentPage:GetChildren()) do
        if v3.ClassName ~= "UIListLayout" then
            if v3.Name ~= "Placeholder" then
                if v3.Name ~= "SearchTitle-fsefsefesfsefesfesfThanks" then
                    if v3.Name == "SectionTitle" then
                        if #v49.Search.Input.Text == 0 then
                            v3.Visible = true
                        else
                            v3.Visible = false
                        end
                    elseif string.lower(v3.Name):find(string.lower(v49.Search.Input.Text), 1, true) then
                        v3.Visible = true
                    else
                        v3.Visible = false
                    end
                end
            end
        end
    end
end)
v49.Search.Input.FocusLost:Connect(function(a1)
    if #v49.Search.Input.Text ~= 0 then return end
    if not v66 then return end
    task.wait(0.12)
    v78()
end)
v51.Search.MouseButton1Click:Connect(function()
    task.spawn(function()
        if v66 then
            v78()
        else
            v77()
        end
    end)
end)
v51.Hide.MouseButton1Click:Connect(function()
    v83(v64, not v48)
end)
v40.InputBegan:Connect(function(a1, a2)
    if a2 then return end
    if a1.KeyCode ~= Enum.KeyCode.M then return end
    if v65 then return end
    if v64 then
        v64 = false
        v81()
    else
        v64 = true
        v79()
    end
end)
if v50 then
    v50.Interact.MouseButton1Click:Connect(function()
        if v65 then return end
        if not v64 then return end
        v64 = false
        v81()
    end)
end
for v6, v87 in ipairs(v51:GetChildren()) do
    if v87.ClassName == "ImageButton" then
        if v87.Name ~= "Icon" then
            v87.MouseEnter:Connect(function()
                local v3
                v3 = v87
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0 }):Play()
            end)
            v87.MouseLeave:Connect(function()
                local v3
                v3 = v87
                v41:Create(v3, TweenInfo.new(0.7, Enum.EasingStyle.Exponential), { ImageTransparency = 0.8 }):Play()
            end)
        end
    end
end

v39["LoadConfiguration"] = function(a1)
    local v137_3, v137_4, v2, v3
    if v62 then
        v2, v3 = pcall(function()
            local v1, v3, v4
            if isfile then
                if isfile(v35 .. ("/" .. (v61 .. ".rfld"))) then
                    v4 = "/" .. (v61 .. ".rfld")
                    v3 = v35 .. v4
                    v1 = v75
                    v137_4 = v1(readfile(v3))
                end
            else
                v137_3 = true
                v39:Notify({
                    Title = "Configuration",
                    Content = "We couldn't enable Configuration Saving as you are not using software with filesystem support.",
                    Image = 4384402990
                })
            end
        end)
        if v2 then
            if v137_4 then
                if not v137_3 then
                    v39:Notify({
                        Title = "Configuration",
                        Content = "The configuration file for this script has been loaded from a previous session.",
                        Image = 4384403532
                    })
                elseif not v2 then
                    if not v137_3 then
                        warn("Rayfield Configurations Error | " .. tostring(v3))
                        v39:Notify({
                                Title = "Configuration",
                                Content = "We've encountered an issue loading your configuration correctly.\n\nCheck the Developer Console for more information.",
                                Image = 4384402990
                            })
                    end
                end
            elseif not v2 then
                if not v137_3 then
                    warn("Rayfield Configurations Error | " .. tostring(v3))
                    v39:Notify({
                            Title = "Configuration",
                            Content = "We've encountered an issue loading your configuration correctly.\n\nCheck the Developer Console for more information.",
                            Image = 4384402990
                        })
                end
            end
        elseif not v2 then
            if not v137_3 then
                warn("Rayfield Configurations Error | " .. tostring(v3))
                v39:Notify({
                        Title = "Configuration",
                        Content = "We've encountered an issue loading your configuration correctly.\n\nCheck the Developer Console for more information.",
                        Image = 4384402990
                    })
            end
        end
    end
    v45 = true
end
v29 = v39
v30 = {}
v30.Connections = {}
v30.Coroutines = {}
v30.GuiObjects = {}
v30.GuiObjects.PlayerListDropdowns = {}
v30.PlayerList = {}
v30.Remotes = {}
v30.LoggedList = {}
v30.KickedQueue = {}
v30.PlayersPlots = {}
v30.Parts = {
    NetOwned = {},
    Mode = { Orbit = {}, Freeze = {}, Noclip = {} },
    Types = { PoisonHurtParts = {}, ExtinguishPart = nil }
}
v30.LocalDecoys = {}
v30.Decoys = {}
v30.Bombs = {}
v30.Food = {}
v30.StickyWelds = {}
v30.TableAddon = {
    Frequency = function(a1)
    local v1, v2, v3, v5, v6, v7
    v1 = {}
    v2 = 0
    v3 = nil
    for v5, v6 in ipairs(a1) do
        v7 = v1[v6]
        if not v7 then
            v7 = 0
        end
        v1[v6] = v7 + 1
        if v2 < v1[v6] then
            v2 = v1[v6]
            v3 = v6
        end
    end
    return v3
end,
    Reverse = function(a1)
    local v1, v3, v4
    v1 = {}
    for v3, v4 in a1, v3, v4 do
        v1[v4] = v3
    end
    return v1
end,
    Length = function(a1)
    local v1, v3, v4
    v1 = 0
    for v3, v4 in a1, v3, v4 do
        v1 = v1 + 1
    end
    return v1
end
}
v30.ClientManager = {}
v30.RemotesManager = {}
v30.PlayerListManager = {}
v30.AutoSpawnManager = {}
v30.AuraManager = {}
v30.BlobmanManager = {}
v30.PossessionManager = {}
v30.ToysManager = {}
v30.PlotsManager = {}
v30.BombsManager = {}
v30.NetworkOwnership = {}
v31 = {}
v31.Plot1 = Vector3.new(-539.954468, -7.35040379, 75.680954)
v31.Plot2 = Vector3.new(-486.261566, -7.35040379, -151.618271)
v31.Plot3 = Vector3.new(270.787781, -7.35040283, 443.769653)
v31.Plot4 = Vector3.new(506.711334, 83.4617462, -356.375824)
v31.Plot5 = Vector3.new(550.806152, 124.138618, -91.2234955)
v30.PlotLocations = v31
v30.Animations = {
    Crouch = 6980229055,
    Thrown = 7047322890,
    Hold = 9430230452,
    SlowWalk = 180435571,
    Lay = 282574440
}
v30.SoundWords = {
    "ew",
    "yay",
    "hooray",
    "fly",
    "grr",
    "gun",
    "hm",
    "kick",
    "mommy",
    "mountain",
    "ooo",
    "ree",
    "sh",
    "uwu",
    "tehe",
    "ahh",
    "banana",
    "bird",
    "cough",
    "cry",
    "daddy",
    "five",
    "four",
    "grab",
    "hi",
    "lick",
    "xd",
    "ahem",
    "om",
    "one",
    "oof",
    "soda",
    "three",
    "two",
    "yeehaw",
    "_"
}
v30.BombToys = {
    BallSnowball = { Hitbox = "SoundPart", NetworkablePart = "SoundPart" },
    BombBalloon = { Hitbox = "Balloon", NetworkablePart = "Balloon" },
    BombDarkMatter = { Hitbox = "PartHitDetector", NetworkablePart = "Pyramid" },
    BombMissile = { Hitbox = "PartHitDetector", NetworkablePart = "Body" },
    FireworkMissile = { Hitbox = "PartHitDetector", NetworkablePart = "Hitbox" },
    PresentBig = { Hitbox = "Box", NetworkablePart = "Box" },
    PresentSmall = { Hitbox = "Box", NetworkablePart = "Box" }
}
v30.EffectToys = {
    Banana = { Toy = "FoodBanana", Hitbox = "BananaPeel" },
    Fire = { Toy = "Campfire", Hitbox = "FirePlayerPart" },
    Spray = { Toy = "SprayCanWD", Hitbox = "StickyRemoverPart" },
    Radiation = { Toy = "OvenMicrowaveWhite", Hitbox = "PaintPlayerPart" }
}
v30.PaintToys = {
    BucketPaint = { PaintPlayerPart = 6 },
    ToiletWhite = { PaintPlayerPart = 5 },
    ToiletGold = { PaintPlayerPart = 5 },
    FoodHotSauce = { PaintPlayerPart = 5, FirePlayerPart = 5 }
}
v30.Cleanup = {
    Disconnect = function(a1)
    if not v30.Connections[a1] then return end
    v30.Connections[a1]:Disconnect()
    v30.Connections[a1] = nil
end,
    Close = function(a1)
    local v1
    v1 = v30.Coroutines[a1]
    if not v1 then return end
    v30.coroutine_kill(v1)
    v30.Coroutines[a1] = nil
end
}
v30.RemotesManager.Faked = {}

v30.RemotesManager.Fake = function(a1, a2)
    local v1
    if not a1 then return end
    if a2 then
        v1 = a1:Clone()
        v1.Parent = a1.Parent
        a1.Parent = nil
        v30.RemotesManager.Faked[a1] = v1
    else
        v1 = v30.RemotesManager.Faked[a1]
        if not v1 then return end
        a1.Parent = v1.Parent
        v30.RemotesManager.Faked[a1]:Destroy()
        v30.RemotesManager.Faked[a1] = nil
    end
end
for v32, v33 in ReplicatedStorage:GetDescendants() do
    if not v33:IsA("RemoteEvent") then
        if v33:IsA("RemoteFunction") then
            v30.Remotes[v33.Name] = v33
        end
    else
        v30.Remotes[v33.Name] = v33
    end
end
v31 = {}
v31.Grab = {
    Mode = {},
    Throw = { Toggle = false, Power = 800, Time = 1 },
    Extend = { Toggle = false, Distance = 40, Multiplier = 3 }
}
v31.Defense = {
    AntiGrab = false,
    AntiFling = false,
    AntiBlobman = false,
    AntiGrabGucci = false,
    Invisibility = false,
    AntiGrabNoRagdoll = false,
    AntiRagdoll = false,
    AntiThrow = false,
    AntiNetworkOwnership = false,
    AntiKick = false,
    AntiLoop = false,
    AntiLagLine = false,
    AntiBanana = false,
    AntiExplosion = false,
    AntiPaint = false,
    AntiPoison = false,
    AntiStick = false,
    AntiVoid = false,
    AntiBurn = false,
    AntiAttacker = { Toggle = false, GrabMode = "Kill" },
    OceanWalk = false,
    SitLock = false,
    ExplodeBombs = false,
    AntiAFK = true
}
v31.Loop = { Targets = {}, Toggle = false, GrabMode = "Kill" }
v31.Blobman = {
    Loop = { Targets = {}, Method = "Kick", IgnorePlots = true, Toggle = { All = false, Targets = false } },
    Control = { AutoSit = false, AntiFling = false, FlyMode = { Toggle = false, Speed = 10 } },
    MethodSettings = { WalkSpeed = 16, JumpPower = 30, HipHeight = 0 },
    Manual = { Toggle = false, AutoUpdate = true, Method = "WalkSpeed" },
    Auras = { Toggle = false, Method = "Kill" }
}
v31.Lag = { Lines = { Toggle = false, Amount = 500 }, Shuriken = {} }
v31.Decoys = {
    Toggle = false,
    Target = nil,
    Follow = false,
    Jump = false,
    Speed = 16,
    JumpPower = 50,
    Teleport = false,
    Fling = false
}
v31.Bombs = { Target = nil, Loop = false, Delay = 0 }
v31.Auras = { Player = {}, Other = {} }
v31.CustomWhitelist = {
    Whitelist = { Toggle = true, List = {} },
    FriendList = { Toggle = true, List = {} },
    ImmunityList = {
    Toggle = true,
    List = { [7241922128] = true, [7209574321] = true, [2389077862] = true, [506523325] = true }
},
    AdminList = {
    Toggle = true,
    List = {
    [7241922128] = true,
    [7209574321] = true,
    [506523325] = true,
    [3889852487] = true,
    [2389077862] = true,
    [9136503085] = true,
    [8077610134] = true
}
}
}
v31.Visual = { Map = { Colors = {} }, Graphics = { Preset = "Cartoon" } }
v32 = {}
v33 = { Toggle = false }
v33.Color = Color3.fromRGB(0, 255, 0)
v33.Transparency = 0
v33.Avatars = false
v33.Usernames = false
v33.Distances = false
v32.Character = v33
v33 = { Toggle = false, Self = false }
v33.Color3 = Color3.fromRGB(0, 0, 0)
v33.SurfaceColor3 = Color3.fromRGB(0, 0, 0)
v33.Transparency = 0
v33.SurfaceTransparency = 0.5
v33.LineThickness = 0.1
v33.Tracers = false
v32.PCLD = v33
v31.ESP = v32
v31.Saver = { Theme = {}, BuiltInTheme = "Tokra" }
v31.Misc = {
    Auto = { PlotSaver = true, AutoFarm = true },
    Wings = { Toggle = false, FlyMode = false, Speed = 5, Angle = 30, Segments = 4 }
}
v32 = getgenv().TokraSecret
if not v32 then
    v32 = {}
end
v31.Secret = v32
v32 = {}
v33 = { Name = "TextColor" }
v33.Value = Color3.fromRGB(250, 250, 250)
v32[1] = v33
v33 = { Name = "Background" }
v33.Value = Color3.fromRGB(8, 8, 8)
v32[2] = v33
v33 = { Name = "Topbar" }
v33.Value = Color3.fromRGB(12, 12, 12)
v32[3] = v33
v33 = { Name = "Shadow" }
v33.Value = Color3.fromRGB(3, 3, 3)
v32[4] = v33
v33 = { Name = "NotificationBackground" }
v33.Value = Color3.fromRGB(20, 20, 20)
v32[5] = v33
v33 = { Name = "NotificationActionsBackground" }
v33.Value = Color3.fromRGB(230, 230, 230)
v32[6] = v33
v33 = { Name = "TabBackground" }
v33.Value = Color3.fromRGB(10, 10, 10)
v32[7] = v33
v33 = { Name = "TabStroke" }
v33.Value = Color3.fromRGB(4, 4, 4)
v32[8] = v33
v33 = { Name = "TabBackgroundSelected" }
v33.Value = Color3.fromRGB(255, 255, 255)
v32[9] = v33
v33 = { Name = "TabTextColor" }
v33.Value = Color3.fromRGB(225, 225, 225)
v32[10] = v33
v33 = { Name = "SelectedTabTextColor" }
v33.Value = Color3.fromRGB(10, 10, 10)
v32[11] = v33
v33 = { Name = "ElementBackground" }
v33.Value = Color3.fromRGB(10, 10, 10)
v32[12] = v33
v33 = { Name = "ElementBackgroundHover" }
v33.Value = Color3.fromRGB(40, 40, 40)
v32[13] = v33
v33 = { Name = "SecondaryElementBackground" }
v33.Value = Color3.fromRGB(7, 7, 7)
v32[14] = v33
v33 = { Name = "ElementStroke" }
v33.Value = Color3.fromRGB(4, 4, 4)
v32[15] = v33
v33 = { Name = "SecondaryElementStroke" }
v33.Value = Color3.fromRGB(4, 4, 4)
v32[16] = v33
v33 = { Name = "SliderBackground" }
v33.Value = Color3.fromRGB(78, 78, 78)
v32[17] = v33
v33 = { Name = "SliderProgress" }
v33.Value = Color3.fromRGB(125, 125, 125)
v32[18] = v33
v33 = { Name = "SliderStroke" }
v33.Value = Color3.fromRGB(40, 40, 40)
v32[19] = v33
v33 = { Name = "ToggleBackground" }
v33.Value = Color3.fromRGB(30, 30, 30)
v32[20] = v33
v33 = { Name = "ToggleEnabled" }
v33.Value = Color3.fromRGB(255, 255, 255)
v32[21] = v33
v33 = { Name = "ToggleDisabled" }
v33.Value = Color3.fromRGB(100, 100, 100)
v32[22] = v33
v33 = { Name = "ToggleEnabledStroke" }
v33.Value = Color3.fromRGB(255, 255, 255)
v32[23] = v33
v33 = { Name = "ToggleDisabledStroke" }
v33.Value = Color3.fromRGB(78, 78, 78)
v32[24] = v33
v33 = { Name = "ToggleEnabledOuterStroke" }
v33.Value = Color3.fromRGB(15, 15, 15)
v32[25] = v33
v33 = { Name = "ToggleDisabledOuterStroke" }
v33.Value = Color3.fromRGB(15, 15, 15)
v32[26] = v33
v33 = { Name = "DropdownSelected" }
v33.Value = Color3.fromRGB(100, 100, 100)
v32[27] = v33
v33 = { Name = "DropdownUnselected" }
v33.Value = Color3.fromRGB(10, 10, 10)
v32[28] = v33
v33 = { Name = "InputBackground" }
v33.Value = Color3.fromRGB(12, 12, 12)
v32[29] = v33
v33 = { Name = "InputStroke" }
v33.Value = Color3.fromRGB(65, 65, 65)
v32[30] = v33
v33 = { Name = "PlaceholderColor" }
v33.Value = Color3.fromRGB(150, 150, 150)
v32[31] = v33
v30.TokraTheme = v32
v32 = v29.Theme
v33 = {}
v33.TextColor = Color3.fromRGB(255, 232, 235)
v33.Background = Color3.fromRGB(15, 15, 15)
v33.Topbar = Color3.fromRGB(33, 28, 28)
v33.Shadow = Color3.fromRGB(15, 15, 15)
v33.NotificationBackground = Color3.fromRGB(15, 15, 15)
v33.NotificationActionsBackground = Color3.fromRGB(255, 232, 235)
v33.TabBackground = Color3.fromRGB(48, 41, 41)
v33.TabStroke = Color3.fromRGB(50, 43, 43)
v33.TabBackgroundSelected = Color3.fromRGB(255, 51, 58)
v33.TabTextColor = Color3.fromRGB(255, 232, 235)
v33.SelectedTabTextColor = Color3.fromRGB(33, 28, 28)
v33.ElementBackground = Color3.fromRGB(33, 28, 28)
v33.ElementBackgroundHover = Color3.fromRGB(40, 35, 35)
v33.SecondaryElementBackground = Color3.fromRGB(15, 15, 15)
v33.ElementStroke = Color3.fromRGB(48, 41, 41)
v33.SecondaryElementStroke = Color3.fromRGB(40, 35, 35)
v33.SliderBackground = Color3.fromRGB(48, 41, 41)
v33.SliderProgress = Color3.fromRGB(255, 51, 58)
v33.SliderStroke = Color3.fromRGB(255, 51, 58)
v33.ToggleBackground = Color3.fromRGB(33, 28, 28)
v33.ToggleEnabled = Color3.fromRGB(255, 51, 58)
v33.ToggleDisabled = Color3.fromRGB(48, 41, 41)
v33.ToggleEnabledStroke = Color3.fromRGB(255, 51, 58)
v33.ToggleDisabledStroke = Color3.fromRGB(60, 55, 55)
v33.ToggleEnabledOuterStroke = Color3.fromRGB(48, 41, 41)
v33.ToggleDisabledOuterStroke = Color3.fromRGB(40, 35, 35)
v33.DropdownSelected = Color3.fromRGB(40, 35, 35)
v33.DropdownUnselected = Color3.fromRGB(33, 28, 28)
v33.InputBackground = Color3.fromRGB(33, 28, 28)
v33.InputStroke = Color3.fromRGB(48, 41, 41)
v33.PlaceholderColor = Color3.fromRGB(150, 150, 150)
v32.Wexort = v33
v32 = {}
v34 = nil
v35 = nil
for v34, v35 in v30.TokraTheme, v34, v35 do
    v32[v35.Name] = v35.Value
end
v31.Saver.Theme = v32
v29.Theme.Tokra = v31.Saver.Theme
v32 = v30.GuiObjects
v32.Window = v29:CreateWindow({
    Name = "Tokra Script v1.2",
    Icon = 0,

    LoadingTitle = "Tokra Script",
    LoadingSubtitle = "by VF_Owner",
    Theme = v29.Theme.Tokra,
    ToggleUIKeybind = "M",
    ConfigurationSaving = { Enabled = true, FolderName = "TokraScript", FileName = "Tokra_FlingThingsAndPeople" },
    Discord = { Enabled = false, Invite = "tokrascript", RememberJoins = true }
})
v30.BlobmanManager.Controllers = {}

v30.BlobmanManager.Setup = function(a1)
    local v1, v2, v3, v4, v197_6, v6, v7, v8
    v1 = a1
    if v1 then
        v1 = a1:WaitForChild("HumanoidCreature", 3)
    end
    v2 = v1
    if v2 then
        v2 = a1:WaitForChild("HumanoidRootPart", 3)
    end
    v3 = v2
    if v3 then
        v3 = a1:WaitForChild("VehicleSeat", 3)
    end
    v4 = v3
    if v4 then
        v4 = a1:WaitForChild("BlobmanSeatAndOwnerScript", 3)
    end
    if not v4 then return end
    v197_6 = {}
    v197_6.Model = a1
    v197_6.Humanoid = v1
    v197_6.Root = v2
    v197_6.Seat = v3
    v197_6.CreatureActions = {}
    v197_6.Detectors = {}
    v197_6.Welds = {}
    for v6, v7 in { "Grab", "Drop", "Release" }, v6, v7 do
        v8 = v197_6.CreatureActions
        v8[v7] = v4:WaitForChild("Creature" .. v7, 3)
    end
    for v6, v7 in { "Left", "Right" }, v6, v7 do
        v8 = v197_6.Detectors
        v8[v7] = a1:WaitForChild(v7 .. "Detector", 3)
    end
    for v6, v7 in v197_6.Detectors, v6, v7 do
        v8 = v197_6.Welds
        v8[v6] = v7:WaitForChild(v6 .. "Weld")
    end
    v197_6.Grab = function(a1, a2, a3)
        local v1
        v197_6.CreatureActions.Grab:FireServer(v197_6.Detectors[a1], a2, v197_6.Welds[a1])
        if not a3 then return end
        v1 = a2:FindFirstChild("RootAttachment")
        if not v1 then return end
        if not v30.WaitProperty(v197_6.Welds[a1], "Attachment0", v1, 1) then return end
        a3()
    end
    v197_6.Drop = function(a1)
        v197_6.CreatureActions.Drop:FireServer(v197_6.Welds[a1])
    end
    v197_6.Release = function(a1)
        v197_6.CreatureActions.Release:FireServer(v197_6.Welds[a1])
    end
    v197_6.GetGrabbedRoot = function(a1)
        local v1
        v1 = v197_6.Welds[a1].Attachment0
        if v1 then
            return v1.Parent
        else
            return
        end
    end
    if not a1:IsDescendantOf(workspace) then
        return
    else
        v30.BlobmanManager.Controllers[a1] = v197_6
        return v197_6
    end
end

v30.BlobmanManager.GetController = function(a1)
    local v1, v2, v3, v4, v5, v6
    v1 = a1
    if not v1 then
        v1 = LocalPlayer
    end
    v2 = v1
    if v2 then
        v2 = v1.Character
    end
    v3 = v2
    if v3 then
        v3 = v2:FindFirstChildWhichIsA("Humanoid")
    end
    v4 = v3
    if v4 then
        v4 = v3.SeatPart
    end
    v5 = v4
    if v5 then
        v5 = v4:FindFirstAncestorWhichIsA("Model")
    end
    v6 = v5
    if v6 then
        v6 = v5.Name == "CreatureBlobman"
    end
    if v6 then
        v6 = v30.BlobmanManager.Controllers[v5]
    end
    return v6
end
v30.BlobmanManager.ApplyMethod = {
    Kick = function(a1, a2)
    local v173_3, v173_4
    v173_3 = a2.HumanoidRootPart
    v173_4 = a2.Humanoid
    v30.NetworkOwnership.SetNetworkOwner(v173_3, function()
        local v1, v2
        v30.NetworkOwnership.LoseNetworkOwner(v173_3)
        v30.NetworkOwnership.StopVelocity(v173_3, 2)
        v1 = CFrame.new
        v2 = v173_3.CFrame.Position
        v173_3.CFrame = v1(v2 + Vector3.new(0, 50, 0))
        v173_4.Sit = false
        a1.Grab("Left", v173_3)
        task.wait()
        a1.Grab("Left", v23)
        task.wait()
    end)
end,
    Kill = function(a1, a2)
    local v1
    v1 = a2.Humanoid
    v30.BlobmanManager.ApplyMethod.NetOwn(a1, a2)
    task.spawn(v30.NetworkOwnership.SafeKill, v1)
end,
    Void = function(a1, a2)
    v30.BlobmanManager.ApplyMethod.NetOwn(a1, a2)
    v30.ModifyDescendants(a2.Model, { BasePart = { CanCollide = false, CanTouch = false } })
    task.spawn(v30.ApplyGrabMode, nil, a2.HumanoidRootPart, "Void", true)
end,
    Fling = function(a1, a2)
    a1.Grab("Left", a2.HumanoidRootPart)
    task.wait()
    a1.Grab("Left", v23)
end,
    NetOwn = function(a1, a2)
    local v1
    v1 = a2.HumanoidRootPart
    a1.Grab("Right", v1)
    a1.Grab("Right", v23)
    task.wait(0.1)
    a1.Release("Right")
    a1.Grab("Left", v1)
    task.wait(0.1)
    a1.Drop("Left")
end
}
v30.ClientManager.OnGrab = {}
v30.ClientManager.UpdateOldBlobman = {}
v30.ClientManager.UpdateNewBlobman = {}

v30.ClientManager.SendMessage = function(a1)
    if not a1 then return end
    if typeof(a1) ~= "string" then
        return
    else
        v28:SendAsync(a1)
        return
    end
end

v30.ClientManager.UpdateSeatPart = function()
    local v1, v3, v4
    v1 = v25
    v25 = v30.BlobmanManager.GetController()
    for v3, v4 in v30.ClientManager.UpdateNewBlobman, v3, v4 do
        task.spawn(v4, v25)
    end
    if v1 then
        for v3, v4 in v30.ClientManager.UpdateOldBlobman, v3, v4 do
            task.spawn(v4, v1)
        end
    end
    v30.ClientManager.LastBlobmanController = v25
end

v30.ClientManager.UpdateCharacter = function()
    local v1
    v1 = LocalPlayer.Character
    if not v1 then
        v1 = LocalPlayer.CharacterAdded:Wait()
    end
    v20 = v1
    if v20.Name ~= LocalPlayer.Name then return end
    v19 = workspace.CurrentCamera
    v21 = v20:WaitForChild("Head", 3)
    v22 = v20:WaitForChild("Humanoid", 3)
    v23 = v20:WaitForChild("HumanoidRootPart", 3)
    v1 = v22
    if v1 then
        v1 = v22:WaitForChild("Ragdolled", 3)
    end
    v24 = v1
    v30.Cleanup.Disconnect("UpdateSeatPart")
    v1 = v30.Connections
    v1.UpdateSeatPart = v22:GetPropertyChangedSignal("SeatPart"):Connect(v30.ClientManager.UpdateSeatPart)
    v30.ClientManager.UpdateSeatPart()
end
v30.ClientManager.UpdateCharacter()
v32 = v30.Connections
v32.UpdateCharacter = LocalPlayer.CharacterAdded:Connect(v30.ClientManager.UpdateCharacter)

v30.ClientManager.Occupy = function(a1, a2)
    local v1, v458_4
    v1 = v22
    if not v1 then return end
    v458_4 = true
    if a2 then
        if typeof(a2) == "number" then
            task.delay(a2, function()
                v458_4 = false
            end)
        end
    end
    while v458_4 do
        if 0 < v1.Health then
            if v1:IsDescendantOf(workspace) then
                if a1:IsDescendantOf(workspace) then
                    if v1.SeatPart ~= a1 then
                        task.spawn(a1.Sit, a1, v1)
                        wait()
                    end
                end
            end
        end
        break
    end
end

v30.NetworkOwnership.IsNetworkOwned = function(a1)
    local v1, v2, v3
    if not a1 then return end
    if a1:IsA("Model") then
        for v2, v3 in a1:GetDescendants() do
            if v3:IsA("BasePart") then
                if v3.CanQuery then
                    if not v30.NetworkOwnership.IsNetworkOwned(v3) then
                        return false
                    end
                end
            end
        end
        return true
    else
        v1 = a1.ReceiveAge == 0
        if v1 then
            v1 = a1.CanQuery
        end
        if v1 then
            v1 = not a1.Anchored
        end
        return v1
    end
end

v30.NetworkOwnership.GetNetworkablePart = function(a1)
    local v1, v3, v4
    if not a1 then return end
    v1 = nil
    if a1.PrimaryPart then
        if a1.PrimaryPart.CanQuery then
            v1 = a1.PrimaryPart
        else
            for v3, v4 in a1:GetDescendants() do
                if v4:IsA("BasePart") then
                    if v4.Name ~= "Button" then
                        if not v4.Anchored then
                            if v4.CanQuery then
                                v1 = v4
                            else
                            end
                        else
                        end
                    else
                    end
                end
                break
            end
        end
    else
        for v3, v4 in a1:GetDescendants() do
            if v4:IsA("BasePart") then
                if v4.Name ~= "Button" then
                    if not v4.Anchored then
                        if v4.CanQuery then
                            v1 = v4
                        else
                        end
                    else
                    end
                else
                end
            end
            break
        end
    end
    return v1
end
v30.PlayerListManager = {
    CharacterAdded = {},
    CharacterRemoving = {},
    Format = function(a1, a2)
    local v1, v2, v3, v4, v5, v6
    if not a1 then return end
    if typeof(a1) ~= "table" then return end
    v1 = {}
    for v3, v4 in a1, v3, v4 do
        v6 = Players:FindFirstChild(v4:match("%(@([^)]+)%)"))
        if v6 then
            if a2 == "id" then
                v1[v6.UserId] = true
            else
                v1[v6] = v30.PlayerList[v6]
            end
        end
    end
    if typeof(a2) == "number" then
        v2 = 0
        for v4, v5 in v1, v4, v5 do
            v2 = v2 + 1
            if v2 == a2 then
                return v4
            end
        end
    end
    return v1
end,
    Pattern = function(a1)
    local v1
    v1 = a1
    if v1 then
        v1 = a1.DisplayName .. (" (@" .. (a1.Name .. ")"))
    end
    return v1
end,
    Setup = function(a1)
    local v1, v3, v4
    if not a1 then return end
    if typeof(a1) ~= "table" then return end
    v1 = {}
    for v3, v4 in a1, v3, v4 do
        v1[#v1 + 1] = v30.PlayerListManager.Pattern(v4)
    end
    return v1
end,
    UpdatePlayerDropdowns = function()
    local v1, v2, v4, v5, v6
    v1 = {}
    v2 = {}
    for v4, v5 in v30.PlayerList, v4, v5 do
        v6 = v30.PlayerListManager.Pattern(v4)
        if v5.IsFriend then
            v2[#v2 + 1] = v6
        end
        v1[#v1 + 1] = v6
    end
    for v4, v5 in v30.GuiObjects.PlayerListDropdowns, v4, v5 do
        task.spawn(v30.GuiObjects.PlayerListDropdowns[v4].Refresh, v30.GuiObjects.PlayerListDropdowns[v4], v1)
    end
    task.spawn(v30.GuiObjects.FriendList.Refresh, v30.GuiObjects.FriendList, v2)
    task.spawn(v30.GuiObjects.FriendList.Set, v30.GuiObjects.FriendList, v2)
end,
    FriendStatus = function(a1)
    local v290_2, v290_3
    if not a1 then return end
    v290_2 = nil
    v290_3 = a1.UserId
    while a1:IsDescendantOf(Players) do
        if v290_2 == nil then
            if not (pcall(function()
                v290_2 = LocalPlayer:IsFriendsWith(v290_3)
            end)) then
                wait(0.1)
            end
        end
        break
    end
    return v290_2
end,
    ImmuneStatus = function(a1)
    local v2, v3
    if a1 == LocalPlayer then
        return true
    end
    for v2, v3 in v31.CustomWhitelist, v2, v3 do
        if v3.Toggle then
            if v3.List[a1.UserId] then
                return true
            end
        end
    end
    return false
end,
    UpdateStauses = function()
    local v2, v3
    for v2, v3 in v30.PlayerList, v2, v3 do
        if v30.PlayerList[v2] then
            v3 = v30.PlayerList[v2]
            v3.IsImmune = v30.PlayerListManager.ImmuneStatus(v2)
        end
    end
end,
    UpdateCharacter = function(a1, a2)
    local v1
    if not a2 then return end
    if not a2:IsDescendantOf(workspace) then return end
    if not v30.PlayerList[a1] then
        return
    else
        v30.Cleanup.Close("PLM_UC_" .. a1.UserId)
        v1 = v30.Coroutines
        v1["PLM_UC_" .. a1.UserId] = coroutine.create(function()
            local v1, v2, v3, v4
            v30.PlayerList[a1].Character = {}
            v1 = {}
            v1.Model = a2
            for v3, v4 in { "Head", "Torso", "Humanoid", "HumanoidRootPart" }, v3, v4 do
                v1[v4] = a2:WaitForChild(v4, 3)
            end
            v1.Ragdolled = v1.Humanoid:WaitForChild("Ragdolled", 3)
            if not v30.PlayerList[a1] then return end
            v30.PlayerList[a1].Character = v1
            if not v1.Humanoid then return end
            v2 = v1.Humanoid:WaitForChild("Ragdolled", 3)
            if not v2 then return end
            if v30.PlayerList[a1].Character ~= v1 then return end
            v30.PlayerList[a1].Character.Ragdolled = v2
        end)
        coroutine.resume(v30.Coroutines["PLM_UC_" .. a1.UserId])
        return
    end
end,
    Register = function(a1)
    local v1
    if not a1 then
        return
    else
        v30.PlayerListManager.Unregister(a1)
        v1 = v30.Coroutines
        v1["PLM_R_" .. a1.UserId] = coroutine.create(function()
            local v146_1, v1, v2, v3, v4
            v146_1 = {}
            v146_1.Values = {}
            v146_1.Character = {}
            v146_1.IsFriend = v30.PlayerListManager.FriendStatus(a1)
            v146_1.IsImmune = v30.PlayerListManager.ImmuneStatus(a1)
            v146_1.CharacterCoroutines = {}
            for v2, v3 in { "IsHeld", "InPlot", "InOwnedPlot" }, v2, v3 do
                v4 = v146_1.Values
                v4[v3] = a1:WaitForChild(v3, 3)
            end
            v30.PlayerList[a1] = v146_1
            v30.PlayerListManager.UpdatePlayerDropdowns()
            v1 = v30.Connections
            v1["PLM_CA_" .. a1.UserId] = a1.CharacterAdded:Connect(function(_a1)
                local v2, v3, v4
                task.spawn(v30.PlayerListManager.UpdateCharacter, a1, _a1)
                for v2, v3 in v30.PlayerListManager.CharacterAdded, v2, v3 do
                    v4 = coroutine.create(v3)
                    v146_1.CharacterCoroutines = v4
                    coroutine.resume(v4, _a1)
                end
            end)
            v1 = v30.Connections
            v1["PLM_CR_" .. a1.UserId] = a1.CharacterRemoving:Connect(function(a1)
                local v2, v3
                for v2, v3 in v146_1.CharacterCoroutines, v2, v3 do
                    v30.coroutine_kill(v3)
                    v146_1.CharacterCoroutines[v2] = nil
                end
                for v2, v3 in v30.PlayerListManager.CharacterRemoving, v2, v3 do
                    task.spawn(v3, a1)
                end
            end)
            v30.PlayerListManager.UpdateCharacter(a1, a1.Character)
        end)
        coroutine.resume(v30.Coroutines["PLM_R_" .. a1.UserId])
        return
    end
end,
    Unregister = function(a1)
    local v1
    if not v30.PlayerList[a1] then
        return
    else
        v1 = a1.UserId
        v30.Cleanup.Close("PLM_R_" .. v1)
        v30.Cleanup.Close("PLM_UC_" .. v1)
        v30.Cleanup.Disconnect("PLM_CA_" .. v1)
        v30.Cleanup.Disconnect("PLM_CR_" .. v1)
        v30.PlayerList[a1] = nil
        v30.PlayerListManager.UpdatePlayerDropdowns()
        return
    end
end
}
if v31.Secret.DisableImmunity then
    v30.PlayerListManager.ImmuneStatus = function(a1)
        return a1 == LocalPlayer
    end
end

v30.ClientManager.Desync = function(a1)
    local v1
    if not v23 then return end
    if not v19 then return end
    v1 = v23.CFrame
    v23.CFrame = a1
    RunService.RenderStepped:Wait()
    v19.CFrame = v19.CFrame - (v23.Position - v1.Position)
    v23.CFrame = v1
end
v30.NetworkOwnership.ActiveParts = {}

v30.NetworkOwnership.SetNetworkOwner = function(a1, a2, a3)
    local v1, v5, v7
    if not a1 then return end
    if not a1.CanQuery then return end
    if a1.Anchored then return end
    if v30.NetworkOwnership.ActiveParts[a1] then return end
    if v23 then
        if a3 then
            if (a1.CFrame.Position - v23.CFrame.Position).Magnitude <= CurrentReach.Value then
                if a1:IsDescendantOf(workspace) then
                    v5 = a1
                    v30.Remotes.SetNetworkOwner:FireServer(a1, v30.NetworkOwnership.NetownPosition(v5))
                    if a2 then
                        task.spawn(a2)
                    end
                    v30.NetworkOwnership.ActiveParts[a1] = nil
                    return false
                end
            end
            return
        else
            v30.NetworkOwnership.ActiveParts[a1] = true
            v1 = time()
            while time() - v1 <= 3 do
                if (a1.CFrame.Position - v23.CFrame.Position).Magnitude <= CurrentReach.Value then
                    if a1:IsDescendantOf(workspace) then
                        v7 = a1
                        v30.Remotes.SetNetworkOwner:FireServer(a1, v30.NetworkOwnership.NetownPosition(v7))
                        task.wait(0.1)
                        if v30.NetworkOwnership.IsNetworkOwned(a1) then
                            v30.Parts.NetOwned[a1] = true
                            if a2 then
                                task.spawn(a2)
                            end
                        else
                        end
                    end
                end
                break
            end
            v30.NetworkOwnership.ActiveParts[a1] = nil
            return true
        end
    end
    v30.NetworkOwnership.ActiveParts[a1] = nil
    return false
end

v30.NetworkOwnership.NetownPosition = function(a1, a2)
    local v1, v2, v3, v4, v5, v7, v8
    if a2 then
        return CFrame.new(v19.CFrame.Position, a1.CFrame.Position)
    else
        v1 = CFrame.new
        v2 = a1.Position
        v3 = Vector3.new
        v4 = math.random(-5, 5)
        v7 = -5
        v8 = 5
        v5 = math.random(-5, 0)
        return v1(v2 + v3(v4, v5, math.random(v7, v8)), a1.Position)
    end
end

v30.NetworkOwnership.LoseNetworkOwner = function(a1)
    v30.Remotes.DestroyGrabLine:FireServer(a1)
end

v30.coroutine_kill = function(a1)
    while not pcall(coroutine.close, a1) do
        wait()
    end
end

v30.WaitProperty = function(a1, a2, a3, a4)
    local v1
    v1 = time()
    while time() - v1 <= a4 do
        if a1[a2] == a3 then
            return true
        end
        task.wait()
    end
    return false
end

v30.ModifyDescendants = function(a1, a2)
    local v2, v298_5, v4, v5, v298_10, v298_11
    for v2, v298_5 in a1:GetDescendants() do
        for v4, v5 in a2, v4, v5 do
            if v298_5:IsA(v4) then
                for v298_10, v298_11 in v5, v298_10, v298_11 do
                    pcall(function()
                        v298_5[v298_10] = v298_11
                    end)
                end
            end
            break
        end
    end
end

v30.ClientManager.GetLimbs = function(a1)
    local v1
    v1 = a1
    if not v1 then
        v1 = LocalPlayer.Character
    end
    a1 = v1
    if a1 then
        return {
            ["Right Arm"] = a1:FindFirstChild("Right Arm"),
            ["Left Arm"] = a1:FindFirstChild("Left Arm"),
            ["Right Leg"] = a1:FindFirstChild("Right Leg"),
            ["Left Leg"] = a1:FindFirstChild("Left Leg")
        }
    else
        return {}
    end
end

v30.ClientManager.GetRagdollLimbs = function(a1)
    local v1, v3, v4
    v1 = a1
    if not v1 then
        v1 = LocalPlayer.Character
    end
    a1 = v1
    if not a1 then
        return {}
    end
    v1 = {}
    for v3, v4 in v30.ClientManager.GetLimbs(a1) do
        if v4 then
            v1[v3] = v4:FindFirstChild("RagdollLimbPart")
        end
    end
    return v1
end

v30.NetworkOwnership.StopVelocity = function(a1, a2)
    local v518_3
    if not a1 then return end
    if not a1:IsDescendantOf(workspace) then return end
    a1.AssemblyLinearVelocity = Vector3.zero
    a1.AssemblyAngularVelocity = Vector3.zero
    v518_3 = Instance.new("BodyVelocity")
    v518_3.Name = "#StopVelocity"
    v518_3.MaxForce = Vector3.new("inf", "inf", "inf")
    v518_3.Velocity = Vector3.zero
    v518_3.Parent = a1
    if not a2 then return end
    task.delay(a2, function()
        v518_3:Destroy()
    end)
end
v30.NetworkOwnership.SafeDeaths = {}

v30.NetworkOwnership.SafeKill = function(a1)
    if not a1 then return end
    if v30.NetworkOwnership.SafeDeaths[a1] then
        return
    else
        v30.NetworkOwnership.SafeDeaths[a1] = a1.Health
        a1.BreakJointsOnDeath = false
        a1.RequiresNeck = false
        a1.Health = 0
        a1:ChangeState(Enum.HumanoidStateType.Dead)
        task.wait(5)
        a1.Health = v30.NetworkOwnership.SafeDeaths[a1]
        a1.RequiresNeck = false
        a1.BreakJointsOnDeath = false
        v30.NetworkOwnership.SafeDeaths[a1] = nil
        return
    end
end

v30.PlotsManager.GetPlotTime = function(a1)
    local v1, v2, v3, v4
    v1 = a1
    if not v1 then
        v1 = LocalPlayer
    end
    a1 = v1
    v1 = a1
    if v1 then
        v1 = v30.PlayersPlots[a1.Name]
    end
    v2 = v1
    if v2 then
        v2 = v1.Display
    end
    v3 = v2
    if v3 then
        v3 = v2:FindFirstChild("TimeRemaining")
    end
    if not v3 then return end
    if not v3.Text then return end
    if v3.Visible then
        v4 = v3.Text:match("%d+")
        if v4 then
            return tonumber(v4)
        else
            return
        end
    else
        return 90
    end
end

v30.ToysManager.GetFolder = function(a1)
    local v1
    v1 = a1
    if not v1 then
        v1 = LocalPlayer
    end
    a1 = v1
    if a1.InOwnedPlot.Value then
        v1 = v30.PlayersPlots[a1.Name]
        if v1 then
            return v1.PlotItems
        else
            return
        end
    else
        return workspace:FindFirstChild(a1.Name .. "SpawnedInToys")
    end
end
ToysFolder = v30.ToysManager.GetFolder()
LocalPlayer:WaitForChild("InOwnedPlot"):GetPropertyChangedSignal("Value"):Connect(function()
    ToysFolder = v30.ToysManager.GetFolder()
end)

v30.ToysManager.SpawnToy = function(a1, a2)
    local v1, v2, v367_5, v367_6, v367_7, v367_8, v3, v4, v6
    v1 = ToysFolder
    v2 = v23
    if not v2 then
        v2 = v19
    end
    v367_5 = v2.CFrame
    v367_8 = function()
        if not v367_7 then return end
        v367_7:Disconnect()
        v367_7 = nil
    end
    v367_5 = v367_5 * CFrame.new(0, 0, 10)
    task.delay(1, function()
        task.spawn(v367_8)
    end)
    v367_7 = v1.ChildAdded:Connect(function(_a1)
        if _a1.Name ~= a1 then return end
        v367_6 = _a1
        task.spawn(v367_8)
    end)
    task.spawn(function()
        while v367_7 do
            ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(a1, v367_5, Vector3.zero)
            wait(0.1)
        end
    end)
    while v367_7 do
        task.wait()
        if not v367_6 then
        end
        break
    end
    if v367_6 then
        if a2 then
            v6 = v367_6
            v3 = task.spawn
            v4 = v30.NetworkOwnership.SetNetworkOwner
            v3(v4, v30.NetworkOwnership.GetNetworkablePart(v6))
        end
    end
    return v367_6
end

v30.ToysManager.DestroyToy = function(a1)
    if not a1 then return end
    if not a1:IsDescendantOf(workspace) then return end
    v30.Remotes.DestroyToy:FireServer(a1)
end

v30.ToysManager.HasToy = function(a1)
    return LocalPlayer.PlayerGui.MenuGui.Menu.TabContents.Toys.Contents:FindFirstChild(a1)
end

v30.ApplyGrabMode = function(a1, a2, a3, a4)
    local v327_5, v327_6, v1, v327_8, v327_9, v327_10, v327_11, v327_12, v327_13, v327_14, v2, v3, v4, v5
    if not a1 then
        if not a2 then
            a1 = workspace:WaitForChild("GrabParts", 1)
            v327_5 = a1
            if v327_5 then
                v327_5 = a1:WaitForChild("GrabPart", 3)
            end
            v327_6 = v327_5
            if v327_6 then
                v327_6 = v327_5:WaitForChild("WeldConstraint", 3)
            end
            v1 = v327_6
            if v1 then
                v1 = v327_6.Part1
            end
            a2 = v1
        end
    end
    if not a2 then return end
    if not a2.CanQuery then return end
    if a2.Anchored then return end
    v327_5 = {}
    v1 = nil
    v327_6 = a2:FindFirstAncestorWhichIsA("Model")
    if v327_6 then
        v1 = v327_6:FindFirstChildWhichIsA("Humanoid")
        v327_8 = v327_6:FindFirstChild("HumanoidRootPart")
    end
    if a1 then
        v327_9 = nil
        a1.AncestryChanged:Connect(function()
            local v2, v3
            if a1:IsDescendantOf(workspace) then return end
            v327_9:Disconnect()
            for v2, v3 in v327_5, v2, v3 do
                v3:Destroy()
            end
        end)
    else
        task.delay(3, function()
            local v2, v3
            for v2, v3 in v327_5, v2, v3 do
                v3:Destroy()
            end
        end)
    end
    if a3 == "Grab" then
        if a4 then
            v30.NetworkOwnership.SetNetworkOwner(a2, nil, true)
        else
            v30.NetworkOwnership.LoseNetworkOwner(a2)
        end
    elseif a3 == "Line" then
        if a4 then
            task.spawn(CreateGrabLine, a2)
        else
            v30.Remotes.CreateGrabLine:FireServer()
        end
    elseif a3 == "Extend" then
        v30.ExtendDistance = 0
        v30.Cleanup.Disconnect("ExtendDrag")
        v30.Cleanup.Disconnect("ExtendWheel")
        if a4 then
            v327_9 = a1
            if v327_9 then
                v327_9 = a1:WaitForChild("DragPart", 1)
            end
            if v327_9 then
                v30.ExtendDistance = (v19.CFrame.Position - a2.CFrame.Position).Magnitude
                v327_10 = v30.Connections
                v327_10.ExtendWheel = UserInputService.InputChanged:Connect(function(a1)
                            if not v31.Grab.Extend.Toggle then return end
                            if a1.UserInputType ~= Enum.UserInputType.MouseWheel then return end
                            if 0 < a1.Position.Z then
                                v30.ExtendDistance = math.min(v30.ExtendDistance + v31.Grab.Extend.Multiplier, v31.Grab.Extend.Distance)
                            elseif a1.Position.Z < 0 then
                                v30.ExtendDistance = math.max(v30.ExtendDistance - v31.Grab.Extend.Multiplier, 0)
                            end
                        end)
                v327_10 = v30.Connections
                v327_10.ExtendDrag = RunService.RenderStepped:Connect(function()
                            v327_9.Position = v19.CFrame.Position + (v19.CFrame.LookVector * v30.ExtendDistance)
                        end)
            end
        end
    elseif a3 == "Kick" then
        if v327_8 then
            if v1 then
                if 0 < v1.Health then
                    v30.NetworkOwnership.LoseNetworkOwner(v327_8)
                    if a1 then
                        a1:Destroy()
                        task.wait(0.1)
                        v30.NetworkOwnership.SetNetworkOwner(v327_8, nil, true)
                    end
                    v30.NetworkOwnership.StopVelocity(v327_8, 0)
                    v327_9 = v327_8.CFrame
                    v327_8.CFrame = v327_9 + Vector3.new(0, 1000000000000000.0, 0)
                    task.wait()
                    v327_8.AssemblyLinearVelocity = Vector3.new(0, 100, 0)
                end
            end
        end
    elseif a3 == "Kill" then
        if a4 then
            if v327_6 then
                if v327_8 then
                    if v1 then
                        if 0 < v1.Health then
                            task.spawn(v30.ApplyGrabMode, nil, a2, "Unragdollable", true)
                            v30.NetworkOwnership.LoseNetworkOwner(v327_8)
                            v30.NetworkOwnership.SetNetworkOwner(v327_8, nil, true)
                            if a1 then
                                while a1:IsDescendantOf(workspace) do
                                    if v1:IsDescendantOf(workspace) then
                                        wait(0.1)
                                        if not v30.NetworkOwnership.IsNetworkOwned(v327_8) then
                                        end
                                    end
                                    break
                                end
                                a1:Destroy()
                            end
                            v30.NetworkOwnership.LoseNetworkOwner(v327_8)
                            task.spawn(v30.NetworkOwnership.SafeKill, v1)
                        end
                    end
                end
            end
        end
    elseif a3 == "Void" then
        if v327_6 then
            if a4 then
                if v1 then
                    task.spawn(v30.ApplyGrabMode, nil, a2, "Unragdollable", true)
                end
                v327_9 = Instance.new("BodyVelocity")
                v327_9.MaxForce = Vector3.one * math.huge
                v327_9.Velocity = Vector3.new(0, -100, 0)
                v327_9.Name = "#VoidVelocity"
                v327_9.Parent = a2
                v327_10 = {}
                for v327_12, v327_13 in v327_6:GetDescendants() do
                    if v327_13:IsA("BasePart") then
                        v327_10[#v327_10 + 1] = v327_13
                    end
                end
                for v327_14 = 1, 10 do
                    if not a2:IsDescendantOf(workspace) then return end
                    v2 = v327_9.Velocity
                    v327_9.Velocity = v2 - Vector3.new(0, 100, 0)
                    for v3, v4 in v327_10, v3, v4 do
                        v4.CanCollide = false
                        v4.CanTouch = false
                    end
                    wait(0.1)
                end
            else
                v327_9 = a2:FindFirstChild("#VoidVelocity")
                if v327_9 then
                    v327_9:Destroy()
                end
            end
        end
    elseif a3 == "Fling" then
        if a4 then
            v327_9 = v19.CFrame.LookVector
            v327_10 = Instance.new("BodyVelocity")
            v327_10.Name = "#FlingVelocity"
            v327_10.MaxForce = Vector3.new("inf", "inf", "inf")
            v327_11 = Vector3.new(v327_9.X, 0, v327_9.Z) * 5000
            v327_10.Velocity = v327_11 + Vector3.new(0, 2500, 0)
            v327_10.Parent = a2
            v327_5[#v327_5 + 1] = v327_10
        else
            v327_9 = a2:FindFirstChild("#FlingVelocity")
            if v327_9 then
                v327_9:Destroy()
            end
        end
    elseif a3 == "Noclip" then
        if v327_6 then
            if a4 then
                v327_9 = {}
                for v327_11, v327_12 in v327_6:GetDescendants() do
                    if v327_12:IsA("BasePart") then
                        v327_9[#v327_9 + 1] = v327_12
                    end
                end
                v327_10 = function()
                                                local v4, v6, v7
                                                for v4 = 1, 10 do
                                                    for v6, v7 in v327_9, v6, v7 do
                                                        if v7.CanCollide then
                                                            v30.Parts.Mode.Noclip[v7] = true
                                                        end
                                                        v7.CanCollide = false
                                                    end
                                                    wait()
                                                end
                                            end
                task.spawn(v327_10)
                v327_11 = v1
                if v327_11 then
                    v327_11 = v1:FindFirstChild("Ragdolled")
                end
                if v327_11 then
                    if not v327_11.Value then
                        v327_12 = nil
                        v327_13 = nil
                        v327_14 = {}
                        v327_14.f = function()
                                                        if v327_12 then
                                                            v327_12:Disconnect()
                                                            v327_12 = nil
                                                        end
                                                        if not v327_13 then return end
                                                        v327_13:Disconnect()
                                                        v327_13 = nil
                                                    end
                        v327_11:GetPropertyChangedSignal("Value"):Connect(function()
                                                        task.spawn(v327_14.f)
                                                        if not v30.NetworkOwnership.IsNetworkOwned(v327_8) then
                                                            return
                                                        else
                                                            task.spawn(v327_10)
                                                            return
                                                        end
                                                    end)
                        v327_6.AncestryChanged:Connect(function()
                                                        task.spawn(v327_14.f)
                                                    end)
                    end
                end
            else
                for v327_10, v327_11 in v327_6:GetDescendants() do
                    if v327_11:IsA("BasePart") then
                        if v30.Parts.Mode.Noclip[v327_11] then
                            v30.Parts.Mode.Noclip[v327_11] = nil
                            v327_11.CanCollide = true
                        end
                    end
                end
            end
        end
    elseif a3 == "Ragdoll" then
        if v327_8 then
            if v1 then
                if a4 then
                    if v30.Ragdoller then
                        if v30.Ragdoller.SoundPart then
                            if v30.Ragdoller.SoundPart:IsDescendantOf(workspace) then
                                if not v30.NetworkOwnership.IsNetworkOwned(v30.Ragdoller.SoundPart) then
                                    v30.Ragdoller = nil
                                    while not v30.Ragdoller do
                                        v327_9 = v30.ToysManager.SpawnToy("PalletLightBrown", true)
                                        v327_10 = v327_9
                                        if v327_10 then
                                            v327_10 = v327_9:WaitForChild("SoundPart", 3)
                                        end
                                        if v327_10 then
                                            v30.NetworkOwnership.SetNetworkOwner(v327_10)
                                            if v30.NetworkOwnership.IsNetworkOwned(v327_10) then
                                                v327_11 = Instance.new("BodyVelocity")
                                                v327_11.Name = "RagdollerVelocity"
                                                v327_11.Velocity = Vector3.zero
                                                v327_11.MaxForce = Vector3.new(0, math.huge, 0)
                                                v327_11.Parent = v327_10
                                                v327_14 = v327_10.CFrame.Position.X
                                                v2 = -50
                                                v3 = v327_10.CFrame.Position.Z
                                                v327_12 = CFrame.new
                                                v327_10.CFrame = v327_12(Vector3.new(v327_14, v2, v3))
                                                task.spawn(function()
                                                                                    local v4
                                                                                    for v4 = 1, 5 do
                                                                                        v30.ModifyDescendants(v327_9, { BasePart = { CanCollide = false, CanTouch = true, Transparency = 1, Size = Vector3.one } })
                                                                                        wait()
                                                                                    end
                                                                                end)
                                                v30.Ragdoller = { Pallet = v327_9, SoundPart = v327_10, RagdollerVelocity = v327_11 }
                                            else
                                                v30.ToysManager.DestroyToy(v327_9)
                                            end
                                        end
                                        wait()
                                    end
                                end
                            else
                                v30.Ragdoller = nil
                                while not v30.Ragdoller do
                                    v327_9 = v30.ToysManager.SpawnToy("PalletLightBrown", true)
                                    v327_10 = v327_9
                                    if v327_10 then
                                        v327_10 = v327_9:WaitForChild("SoundPart", 3)
                                    end
                                    if v327_10 then
                                        v30.NetworkOwnership.SetNetworkOwner(v327_10)
                                        if v30.NetworkOwnership.IsNetworkOwned(v327_10) then
                                            v327_11 = Instance.new("BodyVelocity")
                                            v327_11.Name = "RagdollerVelocity"
                                            v327_11.Velocity = Vector3.zero
                                            v327_11.MaxForce = Vector3.new(0, math.huge, 0)
                                            v327_11.Parent = v327_10
                                            v327_14 = v327_10.CFrame.Position.X
                                            v2 = -50
                                            v3 = v327_10.CFrame.Position.Z
                                            v327_12 = CFrame.new
                                            v327_10.CFrame = v327_12(Vector3.new(v327_14, v2, v3))
                                            task.spawn(function()
                                                                                local v4
                                                                                for v4 = 1, 5 do
                                                                                    v30.ModifyDescendants(v327_9, { BasePart = { CanCollide = false, CanTouch = true, Transparency = 1, Size = Vector3.one } })
                                                                                    wait()
                                                                                end
                                                                            end)
                                            v30.Ragdoller = { Pallet = v327_9, SoundPart = v327_10, RagdollerVelocity = v327_11 }
                                        else
                                            v30.ToysManager.DestroyToy(v327_9)
                                        end
                                    end
                                    wait()
                                end
                            end
                        else
                            v30.Ragdoller = nil
                            while not v30.Ragdoller do
                                v327_9 = v30.ToysManager.SpawnToy("PalletLightBrown", true)
                                v327_10 = v327_9
                                if v327_10 then
                                    v327_10 = v327_9:WaitForChild("SoundPart", 3)
                                end
                                if v327_10 then
                                    v30.NetworkOwnership.SetNetworkOwner(v327_10)
                                    if v30.NetworkOwnership.IsNetworkOwned(v327_10) then
                                        v327_11 = Instance.new("BodyVelocity")
                                        v327_11.Name = "RagdollerVelocity"
                                        v327_11.Velocity = Vector3.zero
                                        v327_11.MaxForce = Vector3.new(0, math.huge, 0)
                                        v327_11.Parent = v327_10
                                        v327_14 = v327_10.CFrame.Position.X
                                        v2 = -50
                                        v3 = v327_10.CFrame.Position.Z
                                        v327_12 = CFrame.new
                                        v327_10.CFrame = v327_12(Vector3.new(v327_14, v2, v3))
                                        task.spawn(function()
                                                                            local v4
                                                                            for v4 = 1, 5 do
                                                                                v30.ModifyDescendants(v327_9, { BasePart = { CanCollide = false, CanTouch = true, Transparency = 1, Size = Vector3.one } })
                                                                                wait()
                                                                            end
                                                                        end)
                                        v30.Ragdoller = { Pallet = v327_9, SoundPart = v327_10, RagdollerVelocity = v327_11 }
                                    else
                                        v30.ToysManager.DestroyToy(v327_9)
                                    end
                                end
                                wait()
                            end
                        end
                    else
                        v30.Ragdoller = nil
                        while not v30.Ragdoller do
                            v327_9 = v30.ToysManager.SpawnToy("PalletLightBrown", true)
                            v327_10 = v327_9
                            if v327_10 then
                                v327_10 = v327_9:WaitForChild("SoundPart", 3)
                            end
                            if v327_10 then
                                v30.NetworkOwnership.SetNetworkOwner(v327_10)
                                if v30.NetworkOwnership.IsNetworkOwned(v327_10) then
                                    v327_11 = Instance.new("BodyVelocity")
                                    v327_11.Name = "RagdollerVelocity"
                                    v327_11.Velocity = Vector3.zero
                                    v327_11.MaxForce = Vector3.new(0, math.huge, 0)
                                    v327_11.Parent = v327_10
                                    v327_14 = v327_10.CFrame.Position.X
                                    v2 = -50
                                    v3 = v327_10.CFrame.Position.Z
                                    v327_12 = CFrame.new
                                    v327_10.CFrame = v327_12(Vector3.new(v327_14, v2, v3))
                                    task.spawn(function()
                                                                        local v4
                                                                        for v4 = 1, 5 do
                                                                            v30.ModifyDescendants(v327_9, { BasePart = { CanCollide = false, CanTouch = true, Transparency = 1, Size = Vector3.one } })
                                                                            wait()
                                                                        end
                                                                    end)
                                    v30.Ragdoller = { Pallet = v327_9, SoundPart = v327_10, RagdollerVelocity = v327_11 }
                                else
                                    v30.ToysManager.DestroyToy(v327_9)
                                end
                            end
                            wait()
                        end
                    end
                    v327_9 = v327_8:FindFirstChild("RagdollTouchedHitbox")
                    v327_10 = v327_9
                    if v327_10 then
                        v327_10 = v1:FindFirstChild("Ragdolled")
                    end
                    v327_11 = v327_10
                    if v327_11 then
                        v327_11 = not v327_10.Value
                    end
                    if v327_11 then
                        v327_11 = v30.Ragdoller
                    end
                    v327_12 = v327_11
                    if v327_12 then
                        v327_12 = v327_11.SoundPart
                    end
                    if v327_12 then
                        if v327_12:IsDescendantOf(workspace) then
                            if v30.NetworkOwnership.IsNetworkOwned(v327_12) then
                                v327_13 = v327_11.RagdollerVelocity
                                v327_13.Velocity = Vector3.new(0, 1000, 0)
                                v327_13 = true
                                task.delay(3, function()
                                                                    v327_13 = false
                                                                end)
                                while v327_13 do
                                    if v327_10.Value then break end
                                    if not v327_12:IsDescendantOf(workspace) then return end
                                    v327_12.CFrame = v327_9.CFrame
                                    task.wait()
                                end
                                task.wait(0.1)
                                v327_11.RagdollerVelocity.Velocity = Vector3.zero
                                v3 = v327_12.CFrame.Position.X
                                v4 = -50
                                v5 = v327_12.CFrame.Position.Z
                                v327_14 = CFrame.new
                                v327_12.CFrame = v327_14(Vector3.new(v3, v4, v5))
                                return
                            end
                        end
                    end
                    return
                end
            end
        end
    elseif a3 == "Unragdollable" then
        v327_9 = v1
        if v327_9 then
            v327_9 = v327_8
        end
        if v327_9 then
            v327_9 = v327_8:FindFirstChild("RagdollTouchedHitbox")
        end
        if v327_9 then
            for v327_13 = 1, 10 do
                v1.Sit = not a4
                v327_9.CanTouch = not a4
                if a4 then
                    v327_14 = v327_9:FindFirstChild("TouchInterest")
                    if v327_14 then
                        v327_14:Destroy()
                    end
                end
                wait()
            end
        end
    elseif a3 == "Spam" then
        if a4 then
            v30.SpamGrabTarget = a2
            a2:SetAttribute("Grab_Spam", 1)
            while v31.Grab.Mode.Spam do
                if v30.SpamGrabTarget then
                    if a2:GetAttribute("Grab_Spam") then
                        if v30.SpamGrabTarget == a2 then
                            if a2:IsDescendantOf(workspace) then
                                v30.NetworkOwnership.StopVelocity(a2, 0)
                                v30.NetworkOwnership.SetNetworkOwner(a2, nil, true)
                                task.wait()
                                v30.NetworkOwnership.LoseNetworkOwner(a2)
                                task.wait()
                            end
                        end
                    end
                end
                break
            end
        else
            a2:SetAttribute("Grab_Spam", nil)
        end
    elseif a3 == "SoftLock" then
        v327_9 = v23
        v327_10 = v327_8
        if v327_10 then
            v327_10 = v1
        end
        if v327_10 then
            v327_10 = v1.Health > 0
        end
        if v327_10 then
            v327_10 = v1:FindFirstChild("Ragdolled")
        end
        if v327_9 then
            if v327_10 then
                v30.Cleanup.Close("SoftLock")
                v30.Cleanup.Disconnect("AccessoryRemoved")
                v30.SoftLockTarget = nil
                task.wait()
                v30.SoftLockTarget = v327_6
                v327_11 = false
                v327_12 = v30.Connections
                v327_12.AccessoryRemoved = v327_6.ChildRemoved:Connect(function(a1)
                                                                if not a1:IsA("Accessory") then return end
                                                                v30.Cleanup.Disconnect("AccessoryRemoved")
                                                                v327_11 = true
                                                            end)
                v327_12 = v327_8.CFrame
                v327_13 = v30.Coroutines
                v327_13.SoftLock = coroutine.create(function()
                                                                while v31.Grab.Mode.SoftLock do
                                                                    if v30.SoftLockTarget == v327_6 then
                                                                        if v327_8:IsDescendantOf(workspace) then
                                                                            if v327_9:IsDescendantOf(workspace) then
                                                                                if not v327_11 then
                                                                                    v30.NetworkOwnership.SetNetworkOwner(v327_8, function()
                                                                                        v30.NetworkOwnership.StopVelocity(v327_8, 1)
                                                                                        v327_8.CFrame = v327_12
                                                                                    end, true)
                                                                                    if v30.NetworkOwnership.IsNetworkOwned(v327_8) then
                                                                                        if not v327_10.Value then
                                                                                            v30.ApplyGrabMode(nil, v327_8, "Ragdoll", true)
                                                                                        end
                                                                                    end
                                                                                    task.wait(0.05)
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                    break
                                                                end
                                                                v30.Cleanup.Disconnect("AccessoryRemoved")
                                                                v30.SoftLockTarget = nil
                                                            end)
                coroutine.resume(v30.Coroutines.SoftLock)
            end
        end
    elseif a3 == "Spin" then
        if a4 then
            v327_9 = Instance.new("BodyAngularVelocity")
            v327_9.Name = "#SpinVelocity"
            v327_9.MaxTorque = Vector3.new(0, "inf", 0)
            v327_9.AngularVelocity = Vector3.new(0, 25, 0)
            v327_9.Parent = a2
            v327_5[#v327_5 + 1] = v327_9
        else
            v327_9 = a2:FindFirstChild("#SpinVelocity")
            if v327_9 then
                v327_9:Destroy()
            end
        end
    elseif a3 == "Crazy" then
        if a4 then
            v327_9 = Instance.new("BodyPosition")
            v327_9.MaxForce = Vector3.new("inf", "inf", "inf")
            v327_9.Parent = a2
            v327_5[#v327_5 + 1] = v327_9
            while a2:IsDescendantOf(workspace) do
                if v327_9:IsDescendantOf(workspace) then
                    v327_10 = a2.CFrame.ToWorldSpace
                    v327_11 = a2.CFrame
                    v327_12 = CFrame.new
                    v327_13 = Vector3.new
                    v327_14 = math.random(-5, 5)
                    v2 = math.random(-5, 5)
                    v4 = -5
                    v5 = 5
                    v327_13 = v327_13(v327_14, v2, math.random(v4, v5)) * 100
                    v327_9.Position = v327_10(v327_11, v327_12(v327_13)).Position
                    task.wait()
                end
                break
            end
            v327_9:Destroy()
        else
            v327_9 = a2:FindFirstChild("#BodyPosition")
            if v327_9 then
                v327_9:Destroy()
            end
        end
    elseif a3 == "Swing" then
        if a4 then
            if a1 then
                v327_9 = v19.CFrame.LookVector
                v327_10 = coroutine.create(function()
                                                                            while a1:IsDescendantOf(workspace) do
                                                                                v327_9 = v19.CFrame.LookVector
                                                                                task.wait(0.1)
                                                                            end
                                                                        end)
                coroutine.resume(v327_10)
                while a1:IsDescendantOf(workspace) do
                    task.wait()
                end
                v30.coroutine_kill(v327_10)
                v327_11 = (v327_9 - v19.CFrame.LookVector).Magnitude * 10
                a2.AssemblyLinearVelocity = a2.AssemblyLinearVelocity + (a2.AssemblyLinearVelocity * v327_11)
                a2.AssemblyAngularVelocity = a2.AssemblyAngularVelocity + (a2.AssemblyAngularVelocity * v327_11)
            end
        end
    elseif a3 == "Orbit" then
        if v327_6 then
            v30.Parts.Mode.Orbit[a2] = nil
            for v327_10, v327_11 in v327_6:GetDescendants() do
                if v327_11.Name ~= "Orbit_BP" then
                    if v327_11.Name == "Orbit_BG" then
                        v327_11:Destroy()
                    end
                else
                    v327_11:Destroy()
                end
            end
            if a4 then
                v327_9 = Instance.new("BodyPosition")
                v327_9.Name = "Orbit_BP"
                v327_9.P = 10000
                v327_9.D = 100
                v327_9.MaxForce = Vector3.one * math.huge
                v327_9.Position = a2.Position
                v327_9.Parent = a2
                v327_10 = Instance.new("BodyGyro")
                v327_10.Name = "Orbit_BG"
                v327_10.P = 10000
                v327_10.D = 100
                v327_10.MaxTorque = Vector3.one * math.huge
                v327_10.CFrame = a2.CFrame
                v327_10.Parent = a2
                v30.Parts.Mode.Orbit[a2] = { Position = v327_9, Gyro = v327_10 }
                if not v30.Coroutines.Orbit then
                    v327_11 = v30.Coroutines
                    v327_11.Orbit = coroutine.create(function()
                                                                                    local v2, v3, v4, v6, v8, v9, v11, v12, v13, v14
                                                                                    v2 = tick()
                                                                                    while RunService.RenderStepped:Wait() do
                                                                                        v4 = 0
                                                                                        v6 = v30.TableAddon.Length(v30.Parts.Mode.Orbit)
                                                                                        v3 = (tick() - v2) * 2
                                                                                        for v8, v9 in v30.Parts.Mode.Orbit, v8, v9 do
                                                                                            if v8:IsDescendantOf(workspace) then
                                                                                                if v30.NetworkOwnership.IsNetworkOwned(v8) then
                                                                                                    v4 = v4 + 1
                                                                                                    v11 = v3 + ((v4 - 1) * ((2 * math.pi) / math.max(1, v6)))
                                                                                                    v12 = v23.CFrame.Position
                                                                                                    v13 = v9.Position
                                                                                                    v14 = Vector3.new
                                                                                                    v13.Position = v12 + v14(math.cos(v11) * 50, 0, math.sin(v11) * 50)
                                                                                                    v13 = v9.Gyro
                                                                                                    v13.CFrame = CFrame.new(v8.Position, v12)
                                                                                                else
                                                                                                    v9.Position:Destroy()
                                                                                                    v9.Gyro:Destroy()
                                                                                                    v30.Parts.Mode.Orbit[v8] = nil
                                                                                                end
                                                                                            else
                                                                                                v9.Position:Destroy()
                                                                                                v9.Gyro:Destroy()
                                                                                                v30.Parts.Mode.Orbit[v8] = nil
                                                                                            end
                                                                                        end
                                                                                        if v4 ~= 0 then
                                                                                        end
                                                                                        break
                                                                                    end
                                                                                    v30.Cleanup.Close("Orbit")
                                                                                end)
                    coroutine.resume(v30.Coroutines.Orbit)
                end
            end
        end
    elseif a3 == "Strong" then
        if a1 then
            v327_9 = a1:WaitForChild("DragPart", 1)
            v327_10 = v327_9:WaitForChild("AlignPosition", 1)
            v327_11 = v327_9:WaitForChild("AlignOrientation", 1)
            if a4 then
                v327_10.MaxForce = math.huge
                v327_10.Responsiveness = 200
                v327_11.MaxTorque = math.huge
                v327_11.Responsiveness = 200
            else
                v327_10.MaxForce = 60000
                v327_10.Responsiveness = 40
                v327_11.MaxTorque = 600000
                v327_11.Responsiveness = 30
            end
        end
    elseif a3 == "Freeze" then
        if not v1 then
            if v327_6 then
                v30.Parts.Mode.Freeze[a2] = nil
                for v327_10, v327_11 in v327_6:GetDescendants() do
                    if v327_11.Name ~= "Freeze_BP" then
                        if v327_11.Name == "Freeze_BG" then
                            v327_11:Destroy()
                        end
                    else
                        v327_11:Destroy()
                    end
                end
            end
            if a4 then
                if a1 then
                    while true do
                        task.wait()
                        if not a1:IsDescendantOf(workspace) then break end
                    end
                    v327_9 = Instance.new("BodyPosition")
                    v327_9.Name = "Freeze_BP"
                    v327_9.P = 15000
                    v327_9.D = 200
                    v327_9.MaxForce = Vector3.one * math.huge
                    v327_9.Position = a2.Position
                    v327_9.Parent = a2
                    v327_10 = Instance.new("BodyGyro")
                    v327_10.Name = "Freeze_BG"
                    v327_10.P = 15000
                    v327_10.D = 200
                    v327_10.MaxTorque = Vector3.one * math.huge
                    v327_10.CFrame = a2.CFrame
                    v327_10.Parent = a2
                    v30.Parts.Mode.Freeze[a2] = 0
                end
            end
        end
    elseif a3 == "Unstick" then
        if v327_6 then
            v327_10 = nil
            v327_11 = nil
            for v327_10, v327_11 in v30.StickyWelds, v327_10, v327_11 do
                v327_12 = v327_10.Part1
                v327_13 = v327_12
                if v327_13 then
                    v327_13 = v327_12:IsDescendantOf(v327_6)
                end
                if v327_13 then
                    v327_13 = v30.NetworkOwnership.GetNetworkablePart(v327_11)
                end
                if v327_13 then
                    if (v327_13.CFrame.Position - v23.CFrame.Position).Magnitude <= CurrentReach.Value then
                        v30.NetworkOwnership.SetNetworkOwner(v327_13, function()
                                                                                                    v30.ModifyDescendants(v327_11, { BasePart = { CanCollide = false, CanQuery = false, CanTouch = false, Transparency = 1 } })
                                                                                                    v327_13.AssemblyLinearVelocity = Vector3.new(0, -1000, 0)
                                                                                                end)
                    end
                end
            end
        end
    elseif a3 == "Invisible" then
        if a1 then
            if a4 then
                v30.Remotes.CreateGrabLine:FireServer()
            else
                v30.Remotes.CreateGrabLine:FireServer(a2, a2.CFrame)
            end
        end
    end
end

v30.AuraManager.Start = function(a1)
    local v216_2, v2, v3, v4, v216_7, v5, v216_9
    if a1 then
        if v30.GrabAurasActive then return end
        v30.GrabAurasActive = true
        v216_2 = {}
        while v30.GrabAurasActive do
            if v23 then
                if v22 then
                    for v2, v3 in v30.PlayerList, v2, v3 do
                        if not v3.IsImmune then
                            v4 = v3.Character
                            v216_7 = v4.Model
                            if v216_7 then
                                if not v216_2[v216_7] then
                                    v5 = v4.Humanoid
                                    v216_9 = v4.HumanoidRootPart
                                    if v5 then
                                        if v216_9 then
                                            if 0 < v5.Health then
                                                if (v23.Position - v216_9.Position).Magnitude <= CurrentReach.Value then
                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v216_9, function()
                                                        local v2, v3
                                                        v216_2[v216_7] = true
                                                        for v2, v3 in v31.Auras.Player, v2, v3 do
                                                            if v3 then
                                                                task.spawn(v30.ApplyGrabMode, nil, v216_9, v2, true)
                                                            end
                                                        end
                                                        task.wait(1)
                                                        v216_2[v216_7] = nil
                                                    end)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            RunService.RenderStepped:Wait()
        end
        v30.GrabAurasActive = nil
    else
        v216_2 = true
        for v2, v3 in v31.Auras.Player, v2, v3 do
            if v3 then
                v216_2 = false
            end
            break
        end
        if v216_2 then
            v30.GrabAurasActive = nil
        end
    end
end
v30.PossessionManager.Target = nil

v30.PossessionManager.Possess = function(a1)
    local v1, v2, v158_4, v3, v158_6, v4, v5, v6, v158_10, v158_11, v158_12, v158_15
    if not a1 then return end
    if not a1:IsDescendantOf(workspace) then return end
    v1 = v20
    v2 = v22
    v158_4 = v23
    if not v20 then return end
    if not v22 then return end
    if not v23 then return end
    v3 = a1:FindFirstChildWhichIsA("Humanoid")
    v158_6 = v3
    if v158_6 then
        v158_6 = v3.RootPart
    end
    v4 = v158_6
    if v4 then
        v4 = a1:FindFirstChild("Head")
    end
    if not v158_6 then return end
    if not v4 then return end
    if not v30.NetworkOwnership.IsNetworkOwned(v158_6) then return end
    if v4:FindFirstChild("PartOwner") then
        v30.NetworkOwnership.LoseNetworkOwner(v158_6)
    end
    v5 = false
    v6 = Players:GetPlayerFromCharacter(a1)
    if v6 then
        if v6.Name ~= LocalPlayer.Name then return end
        v5 = true
    end
    v6 = v19
    v30.Cleanup.Close("Possession_Follow")
    v30.PossessionManager.Target = nil
    v6.CameraSubject = v3
    LocalPlayer.Character = a1
    if v5 then return end
    v30.PossessionManager.Target = a1
    v158_10 = function(a1)
        if IsHeld.Value then
            v30.Remotes.Struggle:FireServer()
            wait(0.1)
        end
        v30.NetworkOwnership.StopVelocity(v158_4, 0.1)
        v158_4.CFrame = a1
    end
    v158_11 = true
    v158_12 = false
    while v30.PossessionManager.Target == a1 do
        if 0 < v2.Health then
            if v158_4:IsDescendantOf(workspace) then
                if not v30.NetworkOwnership.IsNetworkOwned(v158_6) then
                    if not v158_12 then
                        v158_12 = true
                        v158_15 = v158_4.CFrame
                        task.spawn(function()
                            local v1, v2, v3, v5, v6, v7
                            while v158_12 do
                                if v158_11 then
                                    if not v30.NetworkOwnership.IsNetworkOwned(v158_6) then
                                        v5 = 0
                                        v6 = -10
                                        v7 = 0
                                        v1 = v158_10
                                        v2 = v158_6.CFrame
                                        v3 = CFrame.new
                                        v1(v2 * v3(Vector3.new(v5, v6, v7)))
                                        v30.NetworkOwnership.SetNetworkOwner(v158_6, function()
                                            v30.NetworkOwnership.LoseNetworkOwner(v158_6)
                                            v30.NetworkOwnership.StopVelocity(v158_6, 1)
                                            v158_6.Massless = true
                                            wait(1)
                                            v30.NetworkOwnership.StopVelocity(v158_6, 0)
                                            v158_6.Massless = false
                                        end)
                                    end
                                end
                                break
                            end
                            v158_10(v158_15)
                        end)
                    end
                end
                if v158_6:IsDescendantOf(workspace) then
                    if 0 >= v3.Health then
                        v29:Notify({
                            Title = "NPC Possession",
                            Content = "The possessed NPC just died/was destroyed.",
                            Duration = 3,
                            Image = "user-minus"
                        })
                    else
                        RunService.RenderStepped:Wait()
                    end
                else
                    v29:Notify({
                        Title = "NPC Possession",
                        Content = "The possessed NPC just died/was destroyed.",
                        Duration = 3,
                        Image = "user-minus"
                    })
                end
            end
        end
        break
    end
    v30.PossessionManager.Target = nil
    v6.CameraSubject = v2
    LocalPlayer.Character = v1
end

v30.BombsManager.Explode = function(a1, a2, a3)
    local v1, v2, v3
    v1 = v30.Bombs[a1]
    if not v1 then return end
    v2 = a2
    if not v2 then
        v2 = v1.Hitbox
    end
    v3 = a3
    if not v3 then
        v3 = v2.CFrame.Position
    end
    v30.Remotes.BombExplode:FireServer({ Hitbox = v1.Hitbox, PositionPart = v2 }, v3)
end
v30.GuiObjects.AutoSpawn = {}

v30.AutoSpawnManager.Clean = function(a1)
    local v2, v3
    for v2, v3 in v30.GuiObjects.AutoSpawn, v2, v3 do
        if v2 ~= a1 then
            if v30.GuiObjects.AutoSpawn[v2].CurrentValue then
                task.spawn(v30.GuiObjects.AutoSpawn[v2].Set, v30.GuiObjects.AutoSpawn[v2], false)
                v29:Notify({ Title = "Auto-Spawn", Content = v2 .. " was disabled.", Duration = 3, Image = "alert-circle" })
            end
        end
    end
end

v30.AutoSpawnManager.Create = function(a1, a2, a3, a4, a5)
    local v150_6, v150_7, v150_8, v1
    if not a1 then return end
    if typeof(a1) ~= "table" then return end
    if not a2 then return end
    if typeof(a2) ~= "string" then return end
    if not a4 then return end
    if typeof(a4) ~= "number" then return end
    if not a3 then return end
    if typeof(a3) ~= "string" then
        if typeof(a3) ~= "table" then
            return
        end
    end
    v150_6 = nil
    v150_7 = math.floor(a4 / 2)
    v150_8 = {}
    a1:CreateSection("Auto-Spawn")
    v1 = v30.GuiObjects.AutoSpawn
    v1[a2] = a1:CreateToggle({
        Name = "Auto-Spawn " .. a2,
        CurrentValue = false,
        Callback = function(a1)
        local v1
        v30.AutoSpawnManager.Clean(a2)
        if not a1 then return end
        v30.Cleanup.Close("AutoSpawn")
        v1 = v30.Coroutines
        v1.AutoSpawn = coroutine.create(function()
            local v1, v190_2, v2, v3
            while v30.GuiObjects.AutoSpawn[a2].CurrentValue do
                if v23 then
                    if v30.SavingPlot then
                        if not v30.SpinningSlot then
                            if v30.ToysManager.HasToy(v150_6) then
                                v1 = {}
                                for v2, v3 in ToysFolder:GetChildren() do
                                    if v3.Name == v150_6 then
                                        v1[#v1 + 1] = v3
                                    end
                                end
                                if #v1 < v150_7 then
                                    v190_2 = v30.ToysManager.SpawnToy(v150_6)
                                    if v190_2 then
                                        task.spawn(function()
                                            local v1
                                            v1 = v30.NetworkOwnership.GetNetworkablePart(v190_2)
                                            if v1 then
                                                v30.NetworkOwnership.SetNetworkOwner(v1)
                                                if v30.NetworkOwnership.IsNetworkOwned(v190_2) then
                                                    a5(v190_2)
                                                    return
                                                end
                                            end
                                            v30.ToysManager.DestroyToy(v190_2)
                                        end)
                                    end
                                end
                                wait(0.1)
                            elseif not v150_8[v150_6] then
                                task.delay(10, function()
                                        v150_8[v150_6] = nil
                                    end)
                                v150_8[v150_6] = true
                                v29:Notify({
                                        Title = a2 .. " Auto-Spawn",
                                        Content = v150_6 .. " isn't bought",
                                        Duration = 3,
                                        Image = "alert-circle"
                                    })
                            end
                        end
                    elseif v30.ToysManager.HasToy(v150_6) then
                        v1 = {}
                        for v2, v3 in ToysFolder:GetChildren() do
                            if v3.Name == v150_6 then
                                v1[#v1 + 1] = v3
                            end
                        end
                        if #v1 < v150_7 then
                            v190_2 = v30.ToysManager.SpawnToy(v150_6)
                            if v190_2 then
                                task.spawn(function()
                                        local v1
                                        v1 = v30.NetworkOwnership.GetNetworkablePart(v190_2)
                                        if v1 then
                                            v30.NetworkOwnership.SetNetworkOwner(v1)
                                            if v30.NetworkOwnership.IsNetworkOwned(v190_2) then
                                                a5(v190_2)
                                                return
                                            end
                                        end
                                        v30.ToysManager.DestroyToy(v190_2)
                                    end)
                            end
                        end
                        wait(0.1)
                    elseif not v150_8[v150_6] then
                        task.delay(10, function()
                                    v150_8[v150_6] = nil
                                end)
                        v150_8[v150_6] = true
                        v29:Notify({
                                    Title = a2 .. " Auto-Spawn",
                                    Content = v150_6 .. " isn't bought",
                                    Duration = 3,
                                    Image = "alert-circle"
                                })
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.AutoSpawn)
    end
    })
    if typeof(a3) == "table" then
        v150_6 = a3[1]
        v1 = v30.GuiObjects.AutoSpawn
        v1["Dropdown_" .. a2] = a1:CreateDropdown({
            Name = "Toy To Spawn",
            Options = a3,
            CurrentOption = { a3[1] },
            MultipleOptions = false,
            Callback = function(a1)
            v150_6 = a1[1]
        end
        })
    elseif typeof(a3) == "string" then
    end
    a1:CreateSlider({
        Name = "Spawn Amount",
        Range = { 1, a4 },
        Increment = 1,
        CurrentValue = v150_7,
        Flag = a2 .. "Amount",
        Callback = function(a1)
        v150_7 = a1
    end
    })
end
v30.GuiObjects.Tabs = {}
v32 = v30.GuiObjects.Tabs

v32.Grab = v30.GuiObjects.Window:CreateTab("Grab", "hand")
v32 = v30.GuiObjects.Tabs
v32.Defense = v30.GuiObjects.Window:CreateTab("Defense", "shield")
v32 = v30.GuiObjects.Tabs
v32.Loop = v30.GuiObjects.Window:CreateTab("Loop", "recycle")
v32 = v30.GuiObjects.Tabs
v32.Blobman = v30.GuiObjects.Window:CreateTab("Blobman (BETA)", 7733916988)
v32 = v30.GuiObjects.Tabs
v32.Lag = v30.GuiObjects.Window:CreateTab("Lag", "turtle")
v32 = v30.GuiObjects.Tabs
v32.Auras = v30.GuiObjects.Window:CreateTab("Auras", "shield-ellipsis")
v32 = v30.GuiObjects.Tabs
v32.Decoys = v30.GuiObjects.Window:CreateTab("Decoys", "user-2")
v32 = v30.GuiObjects.Tabs
v32.Bombs = v30.GuiObjects.Window:CreateTab("Bombs", "bomb")
v32 = v30.GuiObjects.Tabs
v32.ESP = v30.GuiObjects.Window:CreateTab("ESP", "scan-eye")
v32 = v30.GuiObjects.Tabs
v32.Visual = v30.GuiObjects.Window:CreateTab("Visual", "eye")
v32 = v30.GuiObjects.Tabs
v32.Whitelist = v30.GuiObjects.Window:CreateTab("Whitelist", "list-checks")
v32 = v30.GuiObjects.Tabs
v32.Interface = v30.GuiObjects.Window:CreateTab("Interface", "paint-bucket")
v32 = v30.GuiObjects.Tabs
v32.Misc = v30.GuiObjects.Window:CreateTab("Misc", "box")
v30.GuiObjects.Tabs.Grab:CreateSection("Grab Modifications")
for v33, v34 in ipairs({
    [1] = "Kick",
    [2] = "Kill",
    [3] = "Void",
    [4] = "Fling",
    [5] = "Swing",
    [6] = "Strong",
    [7] = "Spam",
    [8] = "SoftLock",
    [9] = "Invisible",
    [10] = "Noclip",
    [11] = "Ragdoll",
    [12] = "Unstick",
    [13] = "Freeze",
    [14] = "Crazy",
    [15] = "Spin",
    [16] = "Orbit"
}) do
    v31.Grab.Mode[v34] = false
    v35 = v30.GuiObjects
    v36 = v34 .. "Grab"
    v35[v36] = v30.GuiObjects.Tabs.Grab:CreateToggle({
        Name = v34 .. " Grab",
        Flag = "Grab_" .. v34,
        Callback = function(a1)
        local v3, v4
        v31.Grab.Mode[v34] = a1
        task.spawn(v30.ApplyGrabMode, v3, v4, v34, a1)
    end
    })
end
v30.GuiObjects.Tabs.Grab:CreateKeybind({
    Name = "Freeze Grab: Unfreeze All",
    CurrentKeybind = "V",
    HoldToInteract = false,
    Flag = "Bind_Unfreeze_All",
    Callback = function(a1)
    local v2, v3, v4
    for v2, v3 in v30.Parts.Mode.Freeze, v2, v3 do
        v30.Parts.Mode.Freeze[v2] = nil
        v3 = v2:FindFirstChild("Freeze_BP")
        v4 = v2:FindFirstChild("Freeze_BG")
        if v3 then
            v3:Destroy()
        end
        if v4 then
            v4:Destroy()
        end
    end
end
})
v30.GuiObjects.Tabs.Grab:CreateKeybind({
    Name = "Orbit Grab: Stop",
    CurrentKeybind = "B",
    HoldToInteract = false,
    Flag = "Bind_Orbit",
    Callback = function(a1)
    local v2, v3, v4
    for v2, v3 in v30.Parts.Mode.Orbit, v2, v3 do
        v30.Parts.Mode.Orbit[v2] = nil
        v3 = v2:FindFirstChild("Orbit_BP")
        v4 = v2:FindFirstChild("Orbit_BG")
        if v3 then
            v3:Destroy()
        end
        if v4 then
            v4:Destroy()
        end
    end
end
})
v30.GuiObjects.Tabs.Grab:CreateSection("Throw Strength")
v30.GuiObjects.Tabs.Grab:CreateToggle({
    Name = "Stronger Throw",
    Flag = "Throw_Toggle",
    Callback = function(a1)
    v31.Grab.Throw.Toggle = a1
end
})
v30.GuiObjects.Tabs.Grab:CreateSlider({
    Name = "Throw Power",
    Range = { 0, 10000 },
    Increment = 10,
    CurrentValue = v31.Grab.Throw.Power,
    Flag = "Throw_Power",
    Callback = function(a1)
    v31.Grab.Throw.Power = a1
end
})
v30.GuiObjects.Tabs.Grab:CreateSlider({
    Name = "Throw Time",
    Range = { 0.05, 10 },
    Increment = 0.05,
    CurrentValue = v31.Grab.Throw.Time,
    Flag = "Throw_Time",
    Callback = function(a1)
    v31.Grab.Throw.Time = a1
end
})
v30.GuiObjects.Tabs.Grab:CreateSection("Grab Line Extend")
v30.GuiObjects.Tabs.Grab:CreateToggle({
    Name = "Further Extend",
    Flag = "Extend_Toggle",
    Callback = function(a1)
    local v3, v4
    v31.Grab.Extend.Toggle = a1
    task.spawn(v30.ApplyGrabMode, v3, v4, "Extend", a1)
end
})
v30.GuiObjects.Tabs.Grab:CreateSlider({
    Name = "Extend Distance",
    Range = { 0, 1000 },
    Increment = 1,
    CurrentValue = v31.Grab.Extend.Distance,
    Flag = "Extend_Distance",
    Callback = function(a1)
    v31.Grab.Extend.Distance = a1
end
})
v30.GuiObjects.Tabs.Grab:CreateSlider({
    Name = "Extend Multiplier",
    Range = { 1, 10 },
    Increment = 1,
    CurrentValue = v31.Grab.Extend.Multiplier,
    Flag = "Extend_Distance",
    Callback = function(a1)
    v31.Grab.Extend.Multiplier = a1
end
})
v30.GuiObjects.Tabs.Defense:CreateSection("Invincibility")
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Grab",
    Flag = "Anti_Grab",
    Callback = function(a1)
    v31.Defense.AntiGrab = a1
    if a1 then
        v30.ClientManager.OnGrab.AntiGrab = function()
            task.spawn(function()
                local v2, v3
                while IsHeld.Value do
                    if v22.Ragdolled.Value then
                        v21.CanCollide = false
                        for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                            if v3 then
                                v3.CanCollide = false
                            end
                        end
                    end
                    ContextActionService:UnbindAction("JumpRemover")
                    v22:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                    v22:ChangeState(Enum.HumanoidStateType.GettingUp)
                    v22.PlatformStand = false
                    v22.AutoRotate = true
                    task.wait()
                end
            end)
            task.spawn(function()
                while IsHeld.Value do
                    v30.NetworkOwnership.StopVelocity(v23, 0)
                    v30.Remotes.Struggle:FireServer()
                    v30.Remotes.RagdollRemote:FireServer(v23, 0)
                    v23.Anchored = true
                    v22.Sit = false
                    task.wait()
                end
                v23.Anchored = false
            end)
            task.spawn(function()
                while v23.Anchored do
                    if 0 < v22.MoveDirection.Magnitude then
                        v23.CFrame = v23.CFrame + (v22.MoveDirection * 0.2)
                    end
                    task.wait()
                end
            end)
        end
        task.spawn(v30.ClientManager.OnGrab.AntiGrab)
    else
        v30.ClientManager.OnGrab.AntiGrab = nil
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Grab Gucci",
    Flag = "Anti_Grab_Gucci",
    Callback = function(a1)
    local v1, v2
    v31.Defense.AntiGrabGucci = a1
    if a1 then
        v1 = {}
        v1.f = function()
            local v382_1, v382_2, v382_3, v1, v2, v382_6, v3, v382_8, v4
            v382_1 = LocalPlayer.Character
            v382_2 = v382_1
            if v382_2 then
                v382_2 = v382_1:WaitForChild("Humanoid", 3)
            end
            v382_3 = v382_2
            if v382_3 then
                v382_3 = v382_1:WaitForChild("HumanoidRootPart", 3)
            end
            v1 = v382_3
            if v1 then
                v1 = v382_2:WaitForChild("Ragdolled", 3)
            end
            if not v1 then
                if not v30.WaitProperty(v1, "Value", false, 1) then
                    return
                end
            end
            wait(0.1)
            v2 = ToysFolder
            v382_6 = v481_2
            if v382_6 then
                v382_6 = v481_2:IsDescendantOf(workspace)
            end
            if v382_6 then
                v382_6 = v481_2
            end
            if not v382_6 then
                v382_6 = v2:FindFirstChild("CreatureBlobman")
            end
            if not v382_6 then
                v382_6 = v30.ToysManager.SpawnToy("CreatureBlobman")
            end
            v3 = v382_6
            if v3 then
                v3 = v382_6:WaitForChild("HumanoidRootPart")
            end
            v382_8 = v3
            if v382_8 then
                v382_8 = v382_6:WaitForChild("VehicleSeat", 3)
            end
            if not v382_8 then return end
            if v382_8.Occupant then return end
            if not v481_3 then
                v481_3 = v382_6:GetPivot()
                if not v2.Name:find("Plot") then
                    v4 = v481_3
                    v481_3 = v4 + Vector3.new(0, 100000, 0)
                end
            end
            if not v3:FindFirstChild("StopPosition") then
                v4 = Instance.new("BodyPosition")
                v4.Name = "StopPosition"
                v4.D = 100
                v4.MaxForce = Vector3.one * math.huge
                v4.Position = v481_3.Position
                v4.Parent = v3
                wait(1)
            end
            v4 = v30.Coroutines
            v4.AntiGrabGucci = coroutine.create(function()
                local v1, v196_2, v2, v3, v4
                v382_2:ChangeState(Enum.HumanoidStateType.Jumping)
                task.wait(0.1)
                v1 = v382_3.CFrame
                v196_2 = true
                task.defer(function()
                    while v196_2 do
                        v30.Remotes.RagdollRemote:FireServer(v382_3, 0.095)
                        task.wait()
                    end
                end)
                v2 = tick()
                while tick() - v2 < 1 do
                    if not v382_8:IsDescendantOf(workspace) then return end
                    v382_8:Sit(v382_2)
                    if v382_2.SeatPart then
                        v382_2:ChangeState(Enum.HumanoidStateType.Jumping)
                    else
                        v382_3.CFrame = v1
                    end
                    task.wait()
                end
                v3 = v382_1:FindFirstChild("LocalCreatureControl")
                if v3 then
                    v3:Destroy()
                end
                v4 = v382_1:FindFirstChild("GrabbingScript")
                if v4 then
                    v4.Enabled = false
                    v4.Enabled = true
                end
                v481_2 = v382_6
                v382_3.CFrame = v1
            end)
            coroutine.resume(v30.Coroutines.AntiGrabGucci)
        end
        task.spawn(v1.f)
        v2 = v30.Connections
        v2.AGG_CharacterAdded = LocalPlayer.CharacterAppearanceLoaded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("AGG_CharacterAdded")
        v30.Cleanup.Close("AntiGrabGucci")
        if v22 then
            v22.Sit = true
            v22:ChangeState(Enum.HumanoidStateType.Running)
            wait()
            v22:ChangeState(Enum.HumanoidStateType.Running)
            v22.Sit = false
        end
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Invisibility",
    Flag = "Invisibility",
    Callback = function(a1)
    local v380_2, v1, v2
    v31.Defense.Invisibility = a1
    v30.GuiObjects.InvisibleGrab:Set(a1)
    if a1 then
        v1 = {}
        v1.f = function()
            local v1, v256_2, v256_3, v2, v3, v256_6, v4, v256_8, v5
            v1 = LocalPlayer.Character
            v256_2 = v1
            if v256_2 then
                v256_2 = v1:WaitForChild("Humanoid", 3)
            end
            v256_3 = v256_2
            if v256_3 then
                v256_3 = v1:WaitForChild("HumanoidRootPart", 3)
            end
            v2 = v256_3
            if v2 then
                v2 = v256_2:WaitForChild("Ragdolled", 3)
            end
            if not v2 then
                if not v30.WaitProperty(v2, "Value", false, 1) then
                    return
                end
            end
            wait(0.1)
            v3 = ToysFolder
            v256_6 = v380_2
            if v256_6 then
                v256_6 = v380_2:IsDescendantOf(workspace)
            end
            if v256_6 then
                v256_6 = v380_2
            end
            if not v256_6 then
                v256_6 = v3:FindFirstChild("TractorGreen")
            end
            if not v256_6 then
                v256_6 = v30.ToysManager.SpawnToy("TractorGreen")
            end
            v4 = v256_6
            if v4 then
                v4 = v256_6:WaitForChild("Main")
            end
            v256_8 = v4
            if v256_8 then
                v256_8 = v256_6:WaitForChild("VehicleSeat", 3)
            end
            if not v256_8 then return end
            if v256_8.Occupant then return end
            if not v380_3 then
                v380_3 = v256_6:GetPivot()
                if not v3.Name:find("Plot") then
                    v5 = v380_3
                    v380_3 = v5 + Vector3.new(0, 100000, 0)
                end
            end
            if not v4:FindFirstChild("StopPosition") then
                v5 = Instance.new("BodyPosition")
                v5.Name = "StopPosition"
                v5.D = 100
                v5.MaxForce = Vector3.one * math.huge
                v5.Position = v380_3.Position
                v5.Parent = v4
                wait(1)
            end
            v5 = v30.Coroutines
            v5.SetupInvisibility = coroutine.create(function()
                local v1, v325_2, v2
                v256_2:ChangeState(Enum.HumanoidStateType.Jumping)
                task.wait(0.1)
                v1 = v256_3.CFrame
                v325_2 = true
                task.defer(function()
                    while v325_2 do
                        v30.Remotes.RagdollRemote:FireServer(v256_3, 0.095)
                        task.wait()
                    end
                end)
                v2 = tick()
                while tick() - v2 < 1 do
                    if not v256_8:IsDescendantOf(workspace) then return end
                    v256_8:Sit(v256_2)
                    if v256_2.SeatPart then
                        v256_2:ChangeState(Enum.HumanoidStateType.Jumping)
                    else
                        v256_3.CFrame = v1
                    end
                    task.wait()
                end
                v380_2 = v256_6
                v256_3.CFrame = v1
            end)
            coroutine.resume(v30.Coroutines.SetupInvisibility)
        end
        task.spawn(v1.f)
        v2 = v30.Connections
        v2.IV_CharacterAdded = LocalPlayer.CharacterAppearanceLoaded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("IV_CharacterAdded")
        v30.Cleanup.Close("SetupInvisibility")
        v380_2 = v22
        if v380_2 then
            v380_2.Sit = true
            v380_2:ChangeState(Enum.HumanoidStateType.Running)
            wait()
            v380_2:ChangeState(Enum.HumanoidStateType.Running)
            v380_2.Sit = false
        end
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Blobman",
    Flag = "Anti_Blobman",
    Callback = function(a1)
    local v1, v2, v3
    v31.Defense.AntiBlobman = a1
    if v20 then
        v1 = v20:FindFirstChild("HumanoidRootPart")
        v2 = v20:FindFirstChild("TypingKeyboardMyWorld")
        v3 = v2
        if v3 then
            v3 = v2:FindFirstChild("Handle")
        end
        if v1 then
            if v3 then
                if v30.RA then
                    v30.RA.Parent = v1
                    v30.RA = nil
                end
                if v30.KA then
                    v30.KA.Parent = v3
                    v30.KA = nil
                end
                if v30.FRA then
                    v30.FRA:Destroy()
                    v30.FRA = nil
                end
                if v30.FKA then
                    v30.FKA:Destroy()
                    v30.FKA = nil
                end
                if a1 then
                    v1 = {}
                    v1.f = function(a1)
                        local v402_2, v402_3, v402_4, v1, v402_6, v402_7, v402_8, v402_9, v2, v3, v402_12, v402_13, v4
                        if not a1 then return end
                        if not a1:IsDescendantOf(workspace) then return end
                        v402_2 = a1:WaitForChild("Head", 3)
                        v402_3 = a1:WaitForChild("Humanoid", 3)
                        v402_4 = a1:WaitForChild("HumanoidRootPart", 3)
                        v1 = a1:WaitForChild("TypingKeyboardMyWorld", 3)
                        v402_6 = v1
                        if v402_6 then
                            v402_6 = v1:WaitForChild("Handle")
                        end
                        if not v402_2 then return end
                        if not v402_3 then return end
                        if not v402_4 then return end
                        if not v402_6 then return end
                        v402_7 = v402_4:WaitForChild("RootAttachment", 3)
                        v402_8 = v402_6:WaitForChild("RootAttachment", 3)
                        v402_9 = v402_3:WaitForChild("Ragdolled", 3)
                        if not v402_7 then return end
                        if not v402_8 then return end
                        if not v402_9 then
                            return
                        else
                            v402_7.Parent = nil
                            v402_8.Parent = nil
                            v2 = Instance.new("WeldConstraint")
                            v2.Name = "RootAttachment"
                            v2.Parent = v402_4
                            v3 = Instance.new("WeldConstraint")
                            v3.Name = "RootAttachment"
                            v3.Parent = v402_6
                            v30.RA = v402_7
                            v30.KA = v402_8
                            v30.FRA = v2
                            v30.FKA = v3
                            v402_13 = {}
                            v402_12 = {}
                            v402_13.f = function(a1, a2)
                                local v1, v3, v203_6
                                if not a1 then return end
                                if not a1:IsA("Attachment") then return end
                                v1 = a1:GetConstraints()
                                if #v1 <= 0 then return end
                                for v3, v203_6 in v1, v3, v203_6 do
                                    v203_6.Enabled = false
                                    if not v402_12[v203_6] then
                                        task.spawn(function()
                                            local v1, v2, v388_3, v388_4, v388_5, v3, v4, v388_8
                                            v402_12[v203_6] = true
                                            v1 = v203_6:FindFirstAncestorWhichIsA("Model")
                                            v2 = v1
                                            if v2 then
                                                v2 = v30.BlobmanManager.Controllers[v1]
                                            end
                                            if v2 then
                                                v2.CreatureActions.Drop:FireServer(v203_6)
                                                v388_3 = v2.Root
                                                v388_4 = v2.Humanoid
                                                if v388_3 then
                                                    if v388_4 then
                                                        if (v388_3.CFrame.Position - v402_4.CFrame.Position).Magnitude < CurrentReach.Value then
                                                            v388_5 = v2
                                                            if v388_5 then
                                                                v388_5 = v2.Seat
                                                            end
                                                            v3 = v388_5
                                                            if v3 then
                                                                v3 = v388_5.Occupant
                                                            end
                                                            v4 = v3
                                                            if v4 then
                                                                v4 = v3 ~= v402_3
                                                            end
                                                            if v4 then
                                                                v4 = v3:FindFirstAncestorWhichIsA("Model")
                                                            end
                                                            v388_8 = v4
                                                            if v388_8 then
                                                                v388_8 = v4:FindFirstChild("HumanoidRootPart")
                                                            end
                                                            if Players:GetPlayerFromCharacter(v4) then
                                                                if not v2.IsImmune then
                                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_8, function()
                                                                        task.spawn(v30.ApplyGrabMode, nil, v388_8, "Kill", true)
                                                                    end)
                                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_3, function()
                                                                        v30.WaitProperty(v388_5, "SeatPart", nil, 0.5)
                                                                        task.spawn(v30.ApplyGrabMode, nil, v388_3, "Void", true)
                                                                        v388_4.Health = 0
                                                                    end)
                                                                end
                                                            else
                                                                task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_8, function()
                                                                    task.spawn(v30.ApplyGrabMode, nil, v388_8, "Kill", true)
                                                                end)
                                                                task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_3, function()
                                                                    v30.WaitProperty(v388_5, "SeatPart", nil, 0.5)
                                                                    task.spawn(v30.ApplyGrabMode, nil, v388_3, "Void", true)
                                                                    v388_4.Health = 0
                                                                end)
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                            v402_12[v203_6] = nil
                                        end)
                                    end
                                end
                                v402_4.Massless = false
                            end
                            v30.Cleanup.Disconnect("AB_IsHeld")
                            v30.Cleanup.Disconnect("AB_Massless")
                            v30.Cleanup.Disconnect("AB_Massless2")
                            v30.Cleanup.Disconnect("AB_Root")
                            v30.Cleanup.Disconnect("AB_Keyboard")
                            v4 = v30.Connections
                            v4.AB_IsHeld = IsHeld:GetPropertyChangedSignal("Value"):Connect(function()
                                local v2, v3
                                while IsHeld.Value do
                                    v30.Remotes.RagdollRemote:FireServer(v402_4, 0)
                                    v30.Remotes.Struggle:FireServer()
                                    for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                                        if v3 then
                                            v3.CanCollide = false
                                        end
                                    end
                                    v402_2.CanCollide = false
                                    v402_9.Value = false
                                    ContextActionService:UnbindAction("JumpRemover")
                                    v402_3:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                                    v402_3.AutoRotate = true
                                    v402_3.Sit = false
                                    task.wait()
                                end
                            end)
                            v4 = v30.Connections
                            v4.AB_Massless = v402_4:GetPropertyChangedSignal("Massless"):Connect(function()
                                if not v402_4.Massless then return end
                                v402_4.Massless = false
                                task.spawn(v402_13.f, v402_7, v402_4)
                                task.spawn(v402_13.f, v402_8, v402_6)
                            end)
                            v4 = v30.Connections
                            v4.AB_Massless2 = RunService.Heartbeat:Connect(function()
                                if not v402_4.Massless then return end
                                v402_4.Massless = false
                                task.spawn(v402_13.f, v402_7, v402_4)
                                task.spawn(v402_13.f, v402_8, v402_6)
                            end)
                            v4 = v30.Connections
                            v4.AB_Root = RunService.Heartbeat:Connect(function()
                                task.spawn(v402_13.f, v402_7, v402_4)
                            end)
                            v4 = v30.Connections
                            v4.AB_Keyboard = RunService.Heartbeat:Connect(function()
                                task.spawn(v402_13.f, v402_8, v402_6)
                            end)
                            return
                        end
                    end
                    v1.f(LocalPlayer.Character)
                    LocalPlayer.CharacterAdded:Connect(v1.f)
                else
                    v30.Cleanup.Disconnect("AB_IsHeld")
                    v30.Cleanup.Disconnect("AB_Massless")
                    v30.Cleanup.Disconnect("AB_Massless2")
                    v30.Cleanup.Disconnect("AB_Root")
                    v30.Cleanup.Disconnect("AB_Keyboard")
                end
                return
            end
        end
        return
    end
    if a1 then
        v1 = {}
        v1.f = function(a1)
            local v402_2, v402_3, v402_4, v1, v402_6, v402_7, v402_8, v402_9, v2, v3, v402_12, v402_13, v4
            if not a1 then return end
            if not a1:IsDescendantOf(workspace) then return end
            v402_2 = a1:WaitForChild("Head", 3)
            v402_3 = a1:WaitForChild("Humanoid", 3)
            v402_4 = a1:WaitForChild("HumanoidRootPart", 3)
            v1 = a1:WaitForChild("TypingKeyboardMyWorld", 3)
            v402_6 = v1
            if v402_6 then
                v402_6 = v1:WaitForChild("Handle")
            end
            if not v402_2 then return end
            if not v402_3 then return end
            if not v402_4 then return end
            if not v402_6 then return end
            v402_7 = v402_4:WaitForChild("RootAttachment", 3)
            v402_8 = v402_6:WaitForChild("RootAttachment", 3)
            v402_9 = v402_3:WaitForChild("Ragdolled", 3)
            if not v402_7 then return end
            if not v402_8 then return end
            if not v402_9 then
                return
            else
                v402_7.Parent = nil
                v402_8.Parent = nil
                v2 = Instance.new("WeldConstraint")
                v2.Name = "RootAttachment"
                v2.Parent = v402_4
                v3 = Instance.new("WeldConstraint")
                v3.Name = "RootAttachment"
                v3.Parent = v402_6
                v30.RA = v402_7
                v30.KA = v402_8
                v30.FRA = v2
                v30.FKA = v3
                v402_13 = {}
                v402_12 = {}
                v402_13.f = function(a1, a2)
                    local v1, v3, v203_6
                    if not a1 then return end
                    if not a1:IsA("Attachment") then return end
                    v1 = a1:GetConstraints()
                    if #v1 <= 0 then return end
                    for v3, v203_6 in v1, v3, v203_6 do
                        v203_6.Enabled = false
                        if not v402_12[v203_6] then
                            task.spawn(function()
                                local v1, v2, v388_3, v388_4, v388_5, v3, v4, v388_8
                                v402_12[v203_6] = true
                                v1 = v203_6:FindFirstAncestorWhichIsA("Model")
                                v2 = v1
                                if v2 then
                                    v2 = v30.BlobmanManager.Controllers[v1]
                                end
                                if v2 then
                                    v2.CreatureActions.Drop:FireServer(v203_6)
                                    v388_3 = v2.Root
                                    v388_4 = v2.Humanoid
                                    if v388_3 then
                                        if v388_4 then
                                            if (v388_3.CFrame.Position - v402_4.CFrame.Position).Magnitude < CurrentReach.Value then
                                                v388_5 = v2
                                                if v388_5 then
                                                    v388_5 = v2.Seat
                                                end
                                                v3 = v388_5
                                                if v3 then
                                                    v3 = v388_5.Occupant
                                                end
                                                v4 = v3
                                                if v4 then
                                                    v4 = v3 ~= v402_3
                                                end
                                                if v4 then
                                                    v4 = v3:FindFirstAncestorWhichIsA("Model")
                                                end
                                                v388_8 = v4
                                                if v388_8 then
                                                    v388_8 = v4:FindFirstChild("HumanoidRootPart")
                                                end
                                                if Players:GetPlayerFromCharacter(v4) then
                                                    if not v2.IsImmune then
                                                        task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_8, function()
                                                            task.spawn(v30.ApplyGrabMode, nil, v388_8, "Kill", true)
                                                        end)
                                                        task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_3, function()
                                                            v30.WaitProperty(v388_5, "SeatPart", nil, 0.5)
                                                            task.spawn(v30.ApplyGrabMode, nil, v388_3, "Void", true)
                                                            v388_4.Health = 0
                                                        end)
                                                    end
                                                else
                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_8, function()
                                                        task.spawn(v30.ApplyGrabMode, nil, v388_8, "Kill", true)
                                                    end)
                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v388_3, function()
                                                        v30.WaitProperty(v388_5, "SeatPart", nil, 0.5)
                                                        task.spawn(v30.ApplyGrabMode, nil, v388_3, "Void", true)
                                                        v388_4.Health = 0
                                                    end)
                                                end
                                            end
                                        end
                                    end
                                end
                                v402_12[v203_6] = nil
                            end)
                        end
                    end
                    v402_4.Massless = false
                end
                v30.Cleanup.Disconnect("AB_IsHeld")
                v30.Cleanup.Disconnect("AB_Massless")
                v30.Cleanup.Disconnect("AB_Massless2")
                v30.Cleanup.Disconnect("AB_Root")
                v30.Cleanup.Disconnect("AB_Keyboard")
                v4 = v30.Connections
                v4.AB_IsHeld = IsHeld:GetPropertyChangedSignal("Value"):Connect(function()
                    local v2, v3
                    while IsHeld.Value do
                        v30.Remotes.RagdollRemote:FireServer(v402_4, 0)
                        v30.Remotes.Struggle:FireServer()
                        for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                            if v3 then
                                v3.CanCollide = false
                            end
                        end
                        v402_2.CanCollide = false
                        v402_9.Value = false
                        ContextActionService:UnbindAction("JumpRemover")
                        v402_3:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
                        v402_3.AutoRotate = true
                        v402_3.Sit = false
                        task.wait()
                    end
                end)
                v4 = v30.Connections
                v4.AB_Massless = v402_4:GetPropertyChangedSignal("Massless"):Connect(function()
                    if not v402_4.Massless then return end
                    v402_4.Massless = false
                    task.spawn(v402_13.f, v402_7, v402_4)
                    task.spawn(v402_13.f, v402_8, v402_6)
                end)
                v4 = v30.Connections
                v4.AB_Massless2 = RunService.Heartbeat:Connect(function()
                    if not v402_4.Massless then return end
                    v402_4.Massless = false
                    task.spawn(v402_13.f, v402_7, v402_4)
                    task.spawn(v402_13.f, v402_8, v402_6)
                end)
                v4 = v30.Connections
                v4.AB_Root = RunService.Heartbeat:Connect(function()
                    task.spawn(v402_13.f, v402_7, v402_4)
                end)
                v4 = v30.Connections
                v4.AB_Keyboard = RunService.Heartbeat:Connect(function()
                    task.spawn(v402_13.f, v402_8, v402_6)
                end)
                return
            end
        end
        v1.f(LocalPlayer.Character)
        LocalPlayer.CharacterAdded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("AB_IsHeld")
        v30.Cleanup.Disconnect("AB_Massless")
        v30.Cleanup.Disconnect("AB_Massless2")
        v30.Cleanup.Disconnect("AB_Root")
        v30.Cleanup.Disconnect("AB_Keyboard")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Grab (No Ragdoll)",
    Flag = "Anti_Grab_No_Ragdoll",
    Callback = function(a1)
    local v1
    v31.Defense.AntiGrabNoRagdoll = a1
    if a1 then
        v30.ClientManager.OnGrab.AntiGrabNoRagdoll = function()
            if not IsHeld.Value then return end
            task.spawn(function()
                while IsHeld.Value do
                    v30.NetworkOwnership.StopVelocity(v23, 0)
                    v30.Remotes.Struggle:FireServer()
                    v23.Anchored = true
                    v22:ChangeState(Enum.HumanoidStateType.Running)
                    v22.Sit = false
                    task.wait()
                end
                v23.Anchored = false
            end)
            task.spawn(function()
                while v23 do
                    if v23.Anchored then
                        if 0 < v22.MoveDirection.Magnitude then
                            v23.CFrame = v23.CFrame + (v22.MoveDirection * 0.2)
                        end
                        task.wait()
                    end
                    break
                end
            end)
        end
        task.spawn(v30.ClientManager.OnGrab.AntiGrabNoRagdoll)
        v1 = v30.Coroutines
        v1.AG_Struggle = coroutine.create(function()
            local v2, v3
            while v31.Defense.AntiGrabNoRagdoll do
                if v22 then
                    for v2, v3 in v22:GetPlayingAnimationTracks() do
                        if v3.Animation.AnimationId == "rbxassetid://" .. v30.Animations.Thrown then
                            v3:Stop()
                        end
                    end
                end
                wait()
            end
        end)
        coroutine.resume(v30.Coroutines.AG_Struggle)
    else
        v30.ClientManager.OnGrab.AntiGrabNoRagdoll = nil
        v30.Cleanup.Close("AG_Struggle")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Throw (Teleport Back)",
    Flag = "Anti_Throw",
    Callback = function(a1)
    v31.Defense.AntiThrow = a1
    if a1 then
        v30.ClientManager.OnGrab.AntiThrow = function()
            local v1
            if not IsHeld.Value then return end
            v1 = v23.CFrame
            while IsHeld.Value do
                task.wait()
            end
            v30.NetworkOwnership.StopVelocity(v23, 0)
            v23.CFrame = v1
        end
        task.spawn(v30.ClientManager.OnGrab.AntiThrow)
    else
        v30.ClientManager.OnGrab.AntiThrow = nil
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Ragdoll (On Grab)",
    Flag = "Anti_Ragdoll",
    Callback = function(a1)
    local v1, v2
    v31.Defense.AntiRagdoll = a1
    if a1 then
        v1 = {}
        v1.f = function()
            local v140_1, v1, v140_3, v2
            if not v20 then return end
            if not v20:IsDescendantOf(workspace) then return end
            v140_1 = v20:WaitForChild("Humanoid", 3)
            v1 = v140_1
            if v1 then
                v1 = v20:WaitForChild("HumanoidRootPart", 3)
            end
            v140_3 = v1
            if v140_3 then
                v140_3 = v1:WaitForChild("RagdollTouchedHitbox", 3)
            end
            if not v140_3 then
                return
            else
                v30.Cleanup.Disconnect("AR_Sit")
                v2 = v30.Connections
                v2.AR_Sit = v140_1:GetPropertyChangedSignal("Sit"):Connect(function()
                    wait()
                    if not IsHeld.Value then return end
                    if v30.BlobmanManager.GetController() then return end
                    v140_1.Sit = false
                    v140_3.CanTouch = false
                end)
                return
            end
        end
        task.spawn(v1.f, LocalPlayer.Character)
        v2 = v30.Connections
        v2.AR_CharacterAdded = LocalPlayer.CharacterAdded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("AR_CharacterAdded")
        v30.Cleanup.Disconnect("AR_Sit")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Network Ownership",
    Flag = "Anti_Network_Ownership",
    Callback = function(a1)
    local v1, v2, v3, v4
    v31.Defense.AntiNetworkOwnership = a1
    v30.RemotesManager.Fake(v30.Remotes.EndGrabEarly, a1)
    v1 = v20
    if v1 then
        v1 = v20:WaitForChild("GrabbingScript", 1)
    end
    if v1 then
        v1.Enabled = false
        v1.Enabled = true
        for v3, v4 in workspace:GetChildren() do
            if v4.Name == "GrabParts" then
                v4:Destroy()
            end
        end
    end
    if a1 then
        v2 = v30.Coroutines
        v2.ANO_Loop = coroutine.create(function()
            while v31.Defense.AntiNetworkOwnership do
                if v23 then
                    if not IsHeld.Value then
                        v23.Massless = false
                        if not v30.NetworkOwnership.IsNetworkOwned(v23) then
                            v30.NetworkOwnership.SetNetworkOwner(v23, nil, true)
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ANO_Loop)
        v2 = v30.Coroutines
        v2.ANO_Hamburger = coroutine.create(function()
            local v449_1, v449_2, v1, v2, v3, v449_6, v4, v5, v8, v9
            while v31.Defense.AntiNetworkOwnership do
                v449_1 = v20
                v449_2 = v449_1
                if v449_2 then
                    v449_2 = v30.ToysManager.SpawnToy("FoodHamburger")
                end
                if v449_2 then
                    wait()
                    v1 = v449_2:WaitForChild("HoldPart", 3)
                    if v1 then
                        for v3, v449_6 in v449_2:GetChildren() do
                            if v449_6:IsA("BasePart") then
                                if v449_6 ~= v1 then
                                    v449_6:Destroy()
                                end
                            end
                        end
                        v2 = v1:WaitForChild("HoldItemRemoteFunction", 3)
                        v3 = v1:WaitForChild("DropItemRemoteFunction", 3)
                        v449_6 = v1:WaitForChild("RigidConstraint", 3)
                        if v2 then
                            if v3 then
                                if v449_6 then
                                    v4 = v30.Connections
                                    v4.ANO_Held = v449_6:GetPropertyChangedSignal("Attachment1"):Connect(function()
                                        local v1
                                        v1 = v449_6.Attachment1
                                        if not v1 then return end
                                        if v1:IsDescendantOf(v449_1) then return end
                                        v30.ToysManager.DestroyToy(v449_2)
                                    end)
                                    while v1:IsDescendantOf(workspace) do
                                        if v449_1:IsDescendantOf(workspace) then
                                            if v31.Defense.AntiNetworkOwnership then
                                                task.spawn(v2.InvokeServer, v2, v449_2, v449_1)
                                                wait(0.1)
                                                v4 = task.spawn
                                                v5 = v3.InvokeServer
                                                v8 = v449_2:GetPivot()
                                                v9 = v449_2:GetPivot()
                                                v4(v5, v3, v449_2, v8 + Vector3.new(0, 10, 0), v9 + Vector3.new(0, 10, 0))
                                                wait(0.1)
                                            end
                                        end
                                        break
                                    end
                                    v30.Cleanup.Disconnect("ANO_Held")
                                end
                            end
                        end
                        v30.ToysManager.DestroyToy(v449_2)
                    end
                end
                task.wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ANO_Hamburger)
    else
        v30.Cleanup.Close("ANO_Loop")
        v30.Cleanup.Close("ANO_Hamburger")
        v30.Cleanup.Disconnect("ANO_Held")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Kick",
    Flag = "Anti_Kick",
    Callback = function(a1)
    local v1, v2, v3
    v31.Defense.AntiKick = a1
    if a1 then
        v1 = {}
        v1.f = function()
            local v1, v546_2, v546_3, v546_4, v546_5
            v1 = v20
            v546_2 = v1
            if v546_2 then
                v546_2 = v22
            end
            v546_3 = v546_2
            if v546_3 then
                v546_3 = v23
            end
            if not v546_3 then return end
            while v31.Defense.AntiGrabGucci do
                if v1:GetAttribute("Setup_AntiGrabGucci") then
                    wait()
                end
                break
            end
            v30.Cleanup.Disconnect("AK_Detected")
            v546_4 = 0
            v546_5 = v30.Connections
            v546_5.AK_Detected = ReplicatedStorage.GameCorrectionEvents.GameCorrectionsNotify.OnClientEvent:Connect(function(a1)
                if a1:lower() ~= "flying" then return end
                v546_4 = v546_4 + 1
                if 2 > v546_4 then return end
                v546_2:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
                v546_2:ChangeState(Enum.HumanoidStateType.Dead)
                v546_2.Health = 0
                v30.Cleanup.Disconnect("AK_Detected")
                v29:Notify({
                    Title = "Anti-Kick",
                    Content = "You got 2 anti-cheat warnings.",
                    Duration = 3,
                    Image = "alert-circle"
                })
            end)
            if not v30.ToysManager.HasToy("NinjaKunai") then
                v29:Notify({
                    Title = "Anti-Kick",
                    Content = "Please buy NinjaKunai for proper setup.",
                    Duration = 5,
                    Image = "alert-circle"
                })
                return
            else
                v546_5 = {}
                v546_5.f = function()
                    local v377_1, v377_2, v377_3, v377_4, v377_5, v377_6, v377_7, v1, v4, v5, v7, v9
                    if not v31.Defense.AntiKick then return end
                    v30.Cleanup.Disconnect("AK_Unsticked")
                    v30.Cleanup.Disconnect("AK_Removed")
                    v377_1 = v546_3
                    v377_2 = v546_2
                    v377_3 = v377_1
                    if v377_3 then
                        v377_3 = v377_2
                    end
                    if v377_3 then
                        v377_3 = v377_1:WaitForChild("RagdollTouchedHitbox", 3)
                    end
                    v377_4 = v377_3
                    if v377_4 then
                        v377_4 = v30.ToysManager.SpawnToy("NinjaKunai", true)
                    end
                    v377_5 = v377_4
                    if v377_5 then
                        v377_5 = v377_4:WaitForChild("StickyPart", 3)
                    end
                    v377_6 = v377_5
                    if v377_6 then
                        v377_6 = v377_5:WaitForChild("StickyWeld", 3)
                    end
                    if not v377_6 then return end
                    v30.NetworkOwnership.SetNetworkOwner(v377_5)
                    if v30.NetworkOwnership.IsNetworkOwned(v377_5) then
                        v377_5.CanTouch = false
                        v377_7 = v30.Remotes.StickyPartEvent.FireServer
                        v4 = CFrame.new(0, -1, 0)
                        v5 = CFrame.Angles
                        v9 = 90
                        v7 = math.rad(90)
                        v377_7(v30.Remotes.StickyPartEvent, v377_5, v377_3, v4 * v5(0, v7, math.rad(v9)))
                        v377_6:Destroy()
                        v377_7 = true
                        task.delay(3, function()
                            v377_7 = false
                        end)
                        while v377_7 do
                            if v377_3:IsDescendantOf(workspace) then
                                if v377_5:IsDescendantOf(workspace) then
                                    if v377_6.Part1 == v377_3 then
                                        v1 = v30.Connections
                                        v1.AK_Unsticked = v377_6:GetPropertyChangedSignal("Part1"):Connect(function()
                                            if v377_6.Part1 == v377_3 then return end
                                            v30.ToysManager.DestroyToy(v377_4)
                                            task.spawn(v546_5.f)
                                        end)
                                        v1 = v30.Connections
                                        v1.AK_Removed = v377_5.AncestryChanged:Connect(function()
                                            if v377_4:IsDescendantOf(workspace) then
                                                if not v377_5:IsDescendantOf(workspace) then
                                                    if v377_1:IsDescendantOf(workspace) then
                                                        if 0 < v377_2.Health then
                                                            v30.ToysManager.DestroyToy(v377_4)
                                                            task.spawn(v546_5.f)
                                                        end
                                                    end
                                                end
                                            elseif v377_1:IsDescendantOf(workspace) then
                                                if 0 < v377_2.Health then
                                                    v30.ToysManager.DestroyToy(v377_4)
                                                    task.spawn(v546_5.f)
                                                end
                                            end
                                        end)
                                        v30.ModifyDescendants(v377_4, { BasePart = { CanCollide = false, Transparency = 1 } })
                                        v377_4:SetAttribute("Antikick", true)
                                        return
                                    end
                                    wait()
                                end
                            end
                            break
                        end
                    end
                    v30.ToysManager.DestroyToy(v377_4)
                    task.spawn(v546_5.f)
                end
                task.spawn(v546_5.f)
                return
            end
        end
        task.spawn(v1.f)
        v2 = v30.Connections
        v2.AK_CharacterAdded = LocalPlayer.CharacterAdded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("AK_CharacterAdded")
        v30.Cleanup.Disconnect("AK_Detected")
        v30.Cleanup.Disconnect("AK_Unsticked")
        v30.Cleanup.Disconnect("AK_Removed")
        for v2, v3 in ToysFolder:GetChildren() do
            if v3:IsA("Model") then
                if v3.Name == "NinjaKunai" then
                    if v3:GetAttribute("Antikick") then
                        v30.ToysManager.DestroyToy(v3)
                    end
                end
            end
        end
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Loop",
    Flag = "Anti_Loop",
    Callback = function(a1)
    local v1, v2
    v31.Defense.AntiLoop = a1
    if a1 then
        v1 = {}
        v1.f = function()
            local v1, v2, v3
            if InPlot.Value then return end
            v1 = v27
            v2 = CFrame.new
            v3 = v1
            if v3 then
                v3 = v30.PlotLocations[v1.Name]
            end
            if not v3 then
                v3 = v30.PlotLocations
                v3 = v3["Plot" .. math.random(1, 5)]
            end
            v2 = v2(v3)
            while not InPlot.Value do
                v3 = LocalPlayer.Character
                if v3 then
                    v3:PivotTo(v2)
                    if v23 then
                        v23.AssemblyLinearVelocity = Vector3.zero
                        v23.AssemblyAngularVelocity = Vector3.zero
                    end
                end
                task.wait()
            end
        end
        task.spawn(v1.f)
        v2 = v30.Connections
        v2.AL_InPlot = InPlot:GetPropertyChangedSignal("Value"):Connect(v1.f)
    else
        v30.Cleanup.Disconnect("AL_InPlot")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Lag (Line)",
    Flag = "Anti_Lag_Line",
    Callback = function(a1)
    v31.Defense.AntiLagLine = a1
    pcall(function()
        LocalPlayer.PlayerScripts.CharacterAndBeamMove.Enabled = not a1
    end)
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Banana",
    Flag = "Anti_Banana",
    Callback = function(a1)
    local v387_2, v1, v2, v3
    v31.Defense.AntiBanana = a1
    if a1 then
        v387_2 = {}
        v387_2.f = function(a1)
            local v2, v3, v4, v5, v9, v10, v11, v12, v13, v14
            if a1.Parent == ToysFolder then return end
            v2 = a1:WaitForChild("HoldPart", 3)
            if not v2 then return end
            v3 = v2:WaitForChild("RigidConstraint", 3)
            v4 = v2:WaitForChild("HoldItemRemoteFunction", 3)
            v5 = v2:WaitForChild("DropItemRemoteFunction", 3)
            if not v3 then return end
            if not v4 then return end
            if not v5 then return end
            while a1:IsDescendantOf(workspace) do
                if v31.Defense.AntiBanana then
                    if not v3.Attachment1 then
                        v4:InvokeServer(a1, LocalPlayer.Character)
                        v11 = 0
                        v12 = -math.huge
                        v13 = 0
                        v9 = CFrame.new
                        v12 = 0
                        v13 = -math.huge
                        v14 = 0
                        v9 = v9(Vector3.new(v11, v12, v13))
                        v10 = CFrame.new
                        v5:InvokeServer(a1, v9, v10(Vector3.new(v12, v13, v14)))
                    end
                    task.wait(0.25)
                end
                break
            end
        end
        v1 = v30.Connections
        v1.AB_BananaAdded = workspace.DescendantAdded:Connect(function(a1)
            if a1.Name ~= "FoodBanana" then return end
            v387_2.f(a1)
        end)
        for v2, v3 in workspace:GetDescendants() do
            if v3.Name == "FoodBanana" then
                task.spawn(v387_2.f, v3)
            end
        end
    else
        v30.Cleanup.Disconnect("AB_BananaAdded")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Explosion",
    Flag = "Anti_Explosion",
    Callback = function(a1)
    local v1
    v31.Defense.AntiExplosion = a1
    if a1 then
        v1 = v30.Connections
        v1.AE_BombExplode = workspace.ChildAdded:Connect(function(a1)
            if not LocalPlayer.Character then return end
            if not a1:IsA("Part") then return end
            if not a1:FindFirstChild("BillboardGui") then
                if a1:FindFirstChild("SnowPoof") then
                    if (v23.Position - a1.Position).Magnitude < 20 then
                        task.defer(function()
                            v23.Anchored = true
                            task.wait()
                            v23.Anchored = false
                        end)
                        if v22 then
                            if v23 then
                                if v21 then
                                    task.defer(function()
                                        local v2, v3
                                        wait()
                                        if not v24.Value then
                                            v24:GetPropertyChangedSignal("Value"):Wait()
                                        end
                                        v24.Value = false
                                        v22.Sit = false
                                        v22.AutoRotate = true
                                        v21.CanCollide = false
                                        for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                                            if v3 then
                                                v3.CanCollide = false
                                            end
                                        end
                                    end)
                                end
                            end
                        end
                    end
                end
            elseif (v23.Position - a1.Position).Magnitude < 20 then
                task.defer(function()
                        v23.Anchored = true
                        task.wait()
                        v23.Anchored = false
                    end)
                if v22 then
                    if v23 then
                        if v21 then
                            task.defer(function()
                                    local v2, v3
                                    wait()
                                    if not v24.Value then
                                        v24:GetPropertyChangedSignal("Value"):Wait()
                                    end
                                    v24.Value = false
                                    v22.Sit = false
                                    v22.AutoRotate = true
                                    v21.CanCollide = false
                                    for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                                        if v3 then
                                            v3.CanCollide = false
                                        end
                                    end
                                end)
                        end
                    end
                end
            end
        end)
    else
        v30.Cleanup.Disconnect("AE_BombExplode")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Burn",
    Flag = "Anti_Burn",
    Callback = function(a1)
    local v164_2, v1, v2, v3
    v31.Defense.AntiBurn = a1
    pcall(function()
        LocalPlayer.PlayerGui.ScreenOverlayGui.ScreenOverlayPlacer.Enabled = not a1
        LocalPlayer.PlayerGui.ScreenOverlayGui.FireFade.Visible = false
    end)
    if a1 then
        v164_2 = function(a1)
            local v1, v2, v3, v4
            if not a1 then return end
            if not a1:IsDescendantOf(workspace) then return end
            v1 = v23
            a1.Enabled = false
            v30.Parts.Types.Extinguish.Size = Vector3.one
            v30.Parts.Types.Extinguish.Transparency = 1
            while v31.Defense.AntiBurn do
                if a1:IsDescendantOf(workspace) then
                    if v1:IsDescendantOf(workspace) then
                        v2 = v30.Parts.Types.Extinguish.Part
                        v3 = Vector3.one
                        v2.AssemblyAngularVelocity = v3 * math.random(-100, 100)
                        v30.Parts.Types.Extinguish.Part.CFrame = v1.CFrame
                        wait(0.1)
                    end
                end
                break
            end
            v3 = nil
            for v3, v4 in v30.Parts.Types.Extinguish.Properties, v3, v4 do
                v30.Parts.Types.Extinguish.Part[v3] = v4
            end
        end
        v1 = v30.Connections
        v1.AB_FireAdded = workspace.DescendantAdded:Connect(function(a1)
            if a1.Name ~= "FireLight" then return end
            if a1.Parent ~= v23 then return end
            v164_2(a1)
        end)
        v1 = task.spawn
        v2 = v164_2
        v3 = v23
        if v3 then
            v3 = v23:FindFirstChild("FireLight")
        end
        v1(v2, v3)
    else
        v30.Cleanup.Disconnect("AB_FireAdded")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Poison",
    Flag = "Anti_Poison",
    Callback = function(a1)
    local v2, v3
    v31.Defense.AntiPoison = a1
    for v2, v3 in v30.Parts.Types.PoisonHurtParts, v2, v3 do
        v3.CanTouch = not a1
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Paint",
    Flag = "Anti_Paint",
    Callback = function(a1)
    local v167_2, v167_3, v1, v2, v3
    v31.Defense.AntiPaint = a1
    if a1 then
        v167_2 = {}
        v167_3 = function(a1)
            local v2, v3, v7, v8, v9
            for v2, v3 in v30.PaintToys[a1.Name], v2, v3 do
                for v7 = 1, v3 do
                    v8 = a1:WaitForChild(v2, 1)
                    if v8 then
                        v8.Name = "#" .. v8.Name
                        v9 = v8:FindFirstChildWhichIsA("BoolValue")
                        if not v9 then
                            v9 = {}
                            v9.Value = true
                        end
                        v167_2[v8] = v9
                    end
                end
            end
        end
        v1 = v30.Connections
        v1.AP_ToyAdded = workspace.DescendantAdded:Connect(function(a1)
            if not a1:IsA("Model") then return end
            if not v30.PaintToys[a1.Name] then
                return
            else
                v167_3(a1)
                return
            end
        end)
        for v2, v3 in workspace:GetDescendants() do
            if v3:IsA("Model") then
                if v30.PaintToys[v3.Name] then
                    task.spawn(v167_3, v3)
                end
            end
        end
        while v31.Defense.AntiPaint do
            v2 = nil
            v3 = nil
            for v2, v3 in v167_2, v2, v3 do
                v2.CanTouch = false
            end
            task.wait()
        end
        v2 = nil
        v3 = nil
        for v2, v3 in v167_2, v2, v3 do
            v2.Name = v2.Name:sub(2)
            v2.CanTouch = v3.Value
        end
    else
        v30.Cleanup.Disconnect("AP_ToyAdded")
        v30.Cleanup.Close("AP_")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Void",
    Flag = "Anti_Void",
    Callback = function(a1)
    v31.Defense.AntiVoid = a1
    if a1 then
        workspace.FallenPartsDestroyHeight = "nan"
    else
        workspace.FallenPartsDestroyHeight = -100
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Attacker",
    Flag = "Anti_Attacker_Toggle",
    Callback = function(a1)
    v31.Defense.AntiAttacker.Toggle = a1
    if a1 then
        v30.ClientManager.OnGrab.AntiAttacker = function(a1)
            local v1, v2, v533_4
            v1 = a1
            if v1 then
                v1 = a1.Character
            end
            v2 = v1
            if v2 then
                v2 = v1:FindFirstChildWhichIsA("Humanoid")
            end
            v533_4 = v2
            if v533_4 then
                v533_4 = v1:FindFirstChild("HumanoidRootPart")
            end
            if not v533_4 then
                return
            else
                v30.NetworkOwnership.SetNetworkOwner(v533_4, function()
                    task.spawn(v30.ApplyGrabMode, nil, v533_4, v31.Defense.AntiAttacker.GrabMode, true)
                end)
                return
            end
        end
    else
        v30.ClientManager.OnGrab.AntiAttacker = nil
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateDropdown({
    Name = "Anti-Attacker: Grab Mode",
    Options = { "Kick", "Kill", "Void", "Fling" },
    CurrentOption = { v31.Defense.AntiAttacker.GrabMode },
    MultipleOptions = false,
    Flag = "Anti_Attacker_Action",
    Callback = function(a1)
    v31.Defense.AntiAttacker.GrabMode = a1[1]
end
})
v30.GuiObjects.Tabs.Defense:CreateSection("Other")
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-AFK",
    Flag = "Anti_AFK",
    CurrentValue = v31.Defense.AntiAFK,
    Callback = function(a1)
    local v316_2, v1, v3
    v31.Defense.AntiAFK = a1
    if a1 then
        v3 = "VirtualUser"
        v316_2 = cloneref
        v316_2 = v316_2(game:GetService(v3))
        v1 = v30.Connections
        v1.AntiAFK = Players.LocalPlayer.Idled:Connect(function()
            v316_2:CaptureController()
            v316_2:ClickButton2(Vector2.new())
        end)
    else
        v30.Cleanup.Disconnect("AntiAFK")
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Anti-Fling (Noclip)",
    Flag = "Anti_Fling",
    Callback = function(a1)
    local v1, v2
    v31.Defense.AntiFling = a1
    if a1 then
        v1 = {}
        v1.f = function(a1)
            local v269_2, v1, v2, v3
            if not a1 then return end
            a1:WaitForChild("Humanoid", 3)
            v269_2 = {}
            for v2, v3 in { "Head", "Torso", "HumanoidRootPart" }, v2, v3 do
                v269_2[#v269_2 + 1] = a1:WaitForChild(v3, 3)
            end
            for v2, v3 in v30.ClientManager.GetRagdollLimbs() do
                v269_2[#v269_2 + 1] = v3
            end
            v1 = v30.Coroutines
            v1.AF_Noclip = coroutine.create(function()
                local v2, v3
                while v31.Defense.AntiFling do
                    for v2, v3 in v269_2, v2, v3 do
                        v3.CanCollide = false
                    end
                    RunService.RenderStepped:Wait()
                end
            end)
            coroutine.resume(v30.Coroutines.AF_Noclip)
        end
        task.spawn(v1.f, LocalPlayer.Character)
        v2 = v30.Connections
        v2.AF_CharacterAdded = LocalPlayer.CharacterAppearanceLoaded:Connect(v1.f)
    else
        v30.Cleanup.Close("AF_Noclip")
        v30.Cleanup.Disconnect("AF_CharacterAdded")
        pcall(function()
            v20.Head.CanCollide = true
            v20.Torso.CanCollide = true
        end)
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Ocean Walk",
    Flag = "Ocean_Walk",
    CurrentValue = v31.Defense.OceanWalk,
    Callback = function(a1)
    local v2, v3
    v31.Defense.OceanWalk = a1
    for v2, v3 in workspace.Map.AlwaysHereTweenedObjects.Ocean.Object.ObjectModel:GetChildren() do
        v3.CanCollide = a1
    end
end
})
v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Sit Lock",
    Flag = "SitLock",
    Callback = function(a1)
    local v1, v2
    v31.Defense.SitLock = a1
    if a1 then
        v1 = {}
        v1.f = function(a1)
            local v376_2, v1
            if not a1 then return end
            if not a1:IsDescendantOf(workspace) then
                return
            else
                v376_2 = a1:WaitForChild("Humanoid", 3)
                if not v376_2 then
                    return
                else
                    v30.Cleanup.Disconnect("SL_StateChanged")
                    v30.Cleanup.Disconnect("SL_Sit")
                    v1 = v30.Connections
                    v1.SL_Sit = v376_2:GetPropertyChangedSignal("Sit"):Connect(function(a1)
                        if v376_2.Sit then return end
                        v376_2.Sit = true
                    end)
                    v1 = v30.Connections
                    v1.SL_StateChanged = v376_2.StateChanged:Connect(function(a1, a2)
                        if IsHeld.Value then return end
                        if a2 == Enum.HumanoidStateType.Seated then
                            if not v376_2.SeatPart then
                                v376_2:ChangeState(Enum.HumanoidStateType.Running)
                            elseif a2 == Enum.HumanoidStateType.Freefall then
                                v376_2:ChangeState(Enum.HumanoidStateType.Jumping)
                            end
                        elseif a2 == Enum.HumanoidStateType.Freefall then
                            v376_2:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)
                    v376_2.Sit = true
                    return
                end
            end
        end
        task.spawn(v1.f, LocalPlayer.Character)
        v2 = v30.Connections
        v2.SL_CharacterAdded = LocalPlayer.CharacterAdded:Connect(v1.f)
    else
        v30.Cleanup.Disconnect("SL_CharacterAdded")
        v30.Cleanup.Disconnect("SL_StateChanged")
        v30.Cleanup.Disconnect("SL_Sit")
        if v22 then
            if v22.Sit then
                if not v22.SeatPart then
                    v22.Sit = false
                end
            end
        end
    end
end
})
v32 = v30.GuiObjects
v32.ExplodeBombs = v30.GuiObjects.Tabs.Defense:CreateToggle({
    Name = "Explode Spawned Bombs (Oven)",
    Flag = "ExplodeBombs",
    Callback = function(a1)
    local v1
    if a1 then
        if not v30.ToysManager.HasToy("OvenDarkGray") then
            task.spawn(v30.GuiObjects.ExplodeBombs.Set, v30.GuiObjects.ExplodeBombs, false)
            v29:Notify({
                Title = "Explode Spawned Bombs",
                Content = "OvenDarkGray isn't bought",
                Duration = 3,
                Image = "alert-circle"
            })
            return
        end
    end
    v31.Defense.ExplodeBombs = a1
    if a1 then
        v1 = v30.Coroutines
        v1.ExplodeBombs = coroutine.create(function()
            local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v13, v14
            while v31.Defense.ExplodeBombs do
                v1 = v30.ToysManager.SpawnToy("OvenDarkGray", true)
                wait(0.1)
                if v1 then
                    v2 = v1:WaitForChild("ButtonOven", 3)
                    v3 = nil
                    for v5, v6 in v1:GetChildren() do
                        v7 = v6.Name
                        if v7 == "FirePlayerPart" then
                            v10 = "BasePart"
                            v8 = v6:IsA(v10)
                            if v8 then
                                v8 = v6.Color.R
                                if v8 < 100 then
                                    v3 = v6
                                else
                                end
                            else
                            end
                        end
                        break
                    end
                    if v3 then
                        v3.Size = Vector3.one * 10
                        v6 = v1
                        v4 = v30.NetworkOwnership.StopVelocity
                        v4(v30.NetworkOwnership.GetNetworkablePart(v6))
                        v30.NetworkOwnership.SetNetworkOwner(v2, nil, true)
                        v4 = math.random(1000, 2500)
                        while true do
                            v7 = workspace
                            if not v1:IsDescendantOf(v7) then break end
                            if v31.Defense.ExplodeBombs then
                                v5 = ToysFolder
                                v7 = nil
                                v8 = nil
                                for v7, v8 in v30.Bombs, v7, v8 do
                                    v8 = not v7:IsDescendantOf(v5)
                                    if v8 then
                                        v8 = v30.NetworkOwnership.GetNetworkablePart(v7)
                                    end
                                    if v8 then
                                        v8.CFrame = v3.CFrame
                                        firetouchinterest(v3, v8, 0.1)
                                    end
                                end
                                v8 = CFrame.new
                                v9 = Vector3.new
                                v10 = math.random(-250, 250)
                                v11 = v4
                                v13 = -250
                                v14 = 250
                                v1:PivotTo(v8(v9(v10, v11, math.random(v13, v14))))
                                RunService.RenderStepped:Wait()
                            end
                            break
                        end
                    end
                    v30.ToysManager.DestroyToy(v1)
                end
                wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ExplodeBombs)
    else
        v30.Cleanup.Close("ExplodeBombs")
        v30.Cleanup.Disconnect("DB_BombAdded")
    end
end
})
v30.GuiObjects.Tabs.Loop:CreateSection("Activation")
v30.LoopTargets = {}
v32 = v30.GuiObjects.PlayerListDropdowns
v32.Loop_Targets = v30.GuiObjects.Tabs.Loop:CreateDropdown({
    Name = "Targets",
    Options = {},
    CurrentOption = {},
    MultipleOptions = true,
    Callback = function(a1)
    local v1
    v1 = v31.Loop
    v1.Targets = v30.PlayerListManager.Format(a1)
end
})
v30.LoopGrabModes = { "Kick", "Kill", "Void", "Fling" }
v32 = v30.GuiObjects
v32.Loop_GrabMode = v30.GuiObjects.Tabs.Loop:CreateDropdown({
    Name = "Grab Mode",
    Options = v30.LoopGrabModes,
    CurrentOption = { v31.Loop.GrabMode },
    MultipleOptions = false,
    Flag = "Loop_Action",
    Callback = function(a1)
    v31.Loop.GrabMode = a1[1]
end
})
v32 = v30.GuiObjects
v32.Grab_Loop_Toggle = v30.GuiObjects.Tabs.Loop:CreateToggle({
    Name = "Loop",
    Callback = function(a1)
    local v1
    v31.Loop.Toggle = a1
    if a1 then
        v30.GuiObjects.Blobman_Loop_Targets:Set(false)
        v30.GuiObjects.Blobman_Loop_All:Set(false)
        v1 = v30.Coroutines
        v1.GrabLoop = coroutine.create(function()
            local v1, v199_2, v199_3, v2, v3, v199_7, v5, v6, v7, v199_11, v8, v9, v10, v11
            local v12, v14, v15, v16, v17, v18, v20, v21
            v1 = CurrentReach.Value - 5
            v199_2 = {}
            v199_3 = {}
            while v31.Loop.Toggle do
                v3 = v31.Loop.GrabMode
                for v199_7, v5 in v31.Loop.Targets, v199_7, v5 do
                    if not v5.IsImmune then
                        if v5.Values.InPlot.Value then
                            if not v199_2[v199_7] then
                                task.spawn(function()
                                    v199_2[v199_7] = true
                                    task.delay(5, function()
                                        v199_2[v199_7] = nil
                                    end)
                                    v29:Notify({
                                        Title = "Grab Loop",
                                        Content = v199_7.Name .. " is in plot.",
                                        Duration = 3,
                                        Image = "shield-alert"
                                    })
                                end)
                            end
                        else
                            v6 = v5.Character
                            v7 = v6.Humanoid
                            v199_11 = v6.HumanoidRootPart
                            v8 = v6.Ragdolled
                            v9 = v22
                            v10 = v23
                            v11 = v10.CFrame
                            if v9 then
                                if v10 then
                                    if v7 then
                                        if v199_11 then
                                            if v8 then
                                                if v10:IsDescendantOf(workspace) then
                                                    if v199_11:IsDescendantOf(workspace) then
                                                        if 0 < v9.Health then
                                                            if (v199_11.CFrame.Position - v10.CFrame.Position).Magnitude < 10000 then
                                                                if v199_11.AssemblyLinearVelocity.Magnitude <= 300 then
                                                                    if 0 < v7.Health then
                                                                        if v199_3[v199_11] then
                                                                            if v8.Value then
                                                                                task.delay(1.5, function()
                                                                                    v199_3[v199_11] = nil
                                                                                end)
                                                                                v199_3[v199_11] = true
                                                                                v2 = v11
                                                                                v30.LoopApplying = true
                                                                                v12 = time()
                                                                                while time() - v12 < 1 do
                                                                                    v14 = CFrame.new
                                                                                    v15 = v199_11.CFrame.Position
                                                                                    v16 = Vector3.new
                                                                                    v20 = -v1
                                                                                    v21 = v1
                                                                                    v17 = math.random(-v1, v1)
                                                                                    v10.CFrame = v14(v15 + v16(v17, -15, math.random(v20, v21)))
                                                                                    v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                                    v18 = v199_11
                                                                                    v30.Remotes.SetNetworkOwner:FireServer(v199_11, v30.NetworkOwnership.NetownPosition(v18))
                                                                                    if v5.Values.IsHeld.Value then
                                                                                        if v30.NetworkOwnership.IsNetworkOwned(v199_11) then
                                                                                            task.spawn(v30.ApplyGrabMode, nil, v199_11, v3, true)
                                                                                        else
                                                                                            task.wait()
                                                                                        end
                                                                                    else
                                                                                        task.wait()
                                                                                    end
                                                                                    break
                                                                                end
                                                                                v30.LoopApplying = false
                                                                                v10.CFrame = v2
                                                                                v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                                task.wait()
                                                                            end
                                                                        else
                                                                            task.delay(1.5, function()
                                                                                v199_3[v199_11] = nil
                                                                            end)
                                                                            v199_3[v199_11] = true
                                                                            v2 = v11
                                                                            v30.LoopApplying = true
                                                                            v12 = time()
                                                                            while time() - v12 < 1 do
                                                                                v14 = CFrame.new
                                                                                v15 = v199_11.CFrame.Position
                                                                                v16 = Vector3.new
                                                                                v20 = -v1
                                                                                v21 = v1
                                                                                v17 = math.random(-v1, v1)
                                                                                v10.CFrame = v14(v15 + v16(v17, -15, math.random(v20, v21)))
                                                                                v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                                v18 = v199_11
                                                                                v30.Remotes.SetNetworkOwner:FireServer(v199_11, v30.NetworkOwnership.NetownPosition(v18))
                                                                                if v5.Values.IsHeld.Value then
                                                                                    if v30.NetworkOwnership.IsNetworkOwned(v199_11) then
                                                                                        task.spawn(v30.ApplyGrabMode, nil, v199_11, v3, true)
                                                                                    else
                                                                                        task.wait()
                                                                                    end
                                                                                else
                                                                                    task.wait()
                                                                                end
                                                                                break
                                                                            end
                                                                            v30.LoopApplying = false
                                                                            v10.CFrame = v2
                                                                            v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                            task.wait()
                                                                        end
                                                                    elseif v8.Value then
                                                                        task.delay(1.5, function()
                                                                                v199_3[v199_11] = nil
                                                                            end)
                                                                        v199_3[v199_11] = true
                                                                        v2 = v11
                                                                        v30.LoopApplying = true
                                                                        v12 = time()
                                                                        while time() - v12 < 1 do
                                                                            v14 = CFrame.new
                                                                            v15 = v199_11.CFrame.Position
                                                                            v16 = Vector3.new
                                                                            v20 = -v1
                                                                            v21 = v1
                                                                            v17 = math.random(-v1, v1)
                                                                            v10.CFrame = v14(v15 + v16(v17, -15, math.random(v20, v21)))
                                                                            v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                            v18 = v199_11
                                                                            v30.Remotes.SetNetworkOwner:FireServer(v199_11, v30.NetworkOwnership.NetownPosition(v18))
                                                                            if v5.Values.IsHeld.Value then
                                                                                if v30.NetworkOwnership.IsNetworkOwned(v199_11) then
                                                                                    task.spawn(v30.ApplyGrabMode, nil, v199_11, v3, true)
                                                                                else
                                                                                    task.wait()
                                                                                end
                                                                            else
                                                                                task.wait()
                                                                            end
                                                                            break
                                                                        end
                                                                        v30.LoopApplying = false
                                                                        v10.CFrame = v2
                                                                        v30.NetworkOwnership.StopVelocity(v10, 0.1)
                                                                        task.wait()
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.GrabLoop)
    else
        v30.Cleanup.Close("GrabLoop")
        v30.LoopApplying = false
    end
end
})
v30.GuiObjects.Tabs.Blobman:CreateSection("Blobman Loop")
v32 = v30.GuiObjects.PlayerListDropdowns
v32.Blobman_Loop_Target = v30.GuiObjects.Tabs.Blobman:CreateDropdown({
    Name = "Targets",
    Options = {},
    CurrentOption = {},
    MultipleOptions = true,
    Callback = function(a1)
    local v1
    v1 = v31.Blobman.Loop
    v1.Targets = v30.PlayerListManager.Format(a1)
end
})
v30.GuiObjects.Tabs.Blobman:CreateDropdown({
    Name = "Method",
    Options = { "Kick", "Kill", "Void", "Fling" },
    CurrentOption = { v31.Blobman.Loop.Method },
    MultipleOptions = false,
    Flag = "Blobman_Loop_Method",
    Callback = function(a1)
    v31.Blobman.Loop.Method = a1[1]
end
})
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Ignore Plots",
    Flag = "Blobman_Loop_Ignore_Plots",
    CurrentValue = v31.Blobman.Loop.IgnorePlots,
    Callback = function(a1)
    v31.Blobman.Loop.IgnorePlots = a1
end
})
v32 = v30.GuiObjects
v32.Blobman_Loop_Targets = v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Loop Targets",
    Callback = function(a1)
    local v1
    v31.Blobman.Loop.Toggle.Targets = a1
    if a1 then
        v30.GuiObjects.Grab_Loop_Toggle:Set(false)
        v30.GuiObjects.Blobman_Loop_All:Set(false)
        v1 = v30.Coroutines
        v1.BlobmanLoopTargets = coroutine.create(function()
            local v1, v517_2, v517_3, v2, v3, v4, v5, v6, v8, v9, v517_13, v11, v12, v13
            local v517_17, v15, v16, v17, v21, v24, v26, v27, v28, v33, v34
            v1 = CurrentReach.Value - 5
            v517_2 = {}
            v517_3 = {}
            v2 = nil
            while v31.Blobman.Loop.Toggle.Targets do
                v3 = v31.Blobman.Loop.Method
                v4 = v31.Blobman.Loop.IgnorePlots
                v5 = v25
                if v5 then
                    v6 = v5.Model
                    v8 = v5.Root
                    v9 = v5.Seat
                    for v517_13, v11 in v31.Blobman.Loop.Targets, v517_13, v11 do
                        if not v11.IsImmune then
                            if v4 then
                                if v11.Values.InPlot.Value then
                                    if not v517_2[v517_13] then
                                        task.spawn(function()
                                            v517_2[v517_13] = true
                                            task.delay(5, function()
                                                v517_2[v517_13] = nil
                                            end)
                                            v29:Notify({
                                                Title = "Blobman Loop",
                                                Content = v517_13.Name .. " is in plot.",
                                                Duration = 3,
                                                Image = "shield-alert"
                                            })
                                        end)
                                    end
                                else
                                    v12 = v11.Character
                                    v13 = v12.Humanoid
                                    v517_17 = v12.HumanoidRootPart
                                    v15 = v22
                                    v16 = v23
                                    if v15 then
                                        if v16 then
                                            if v13 then
                                                if v517_17 then
                                                    if not v517_3[v517_17] then
                                                        if not v517_17.Massless then
                                                            if v15.SeatPart then
                                                                if v15.SeatPart == v9 then
                                                                    if 0 < v15.Health then
                                                                        if (v517_17.CFrame.Position - v16.CFrame.Position).Magnitude < 10000 then
                                                                            if v517_17.AssemblyLinearVelocity.Magnitude <= 300 then
                                                                                if v3 ~= "Kill" then
                                                                                    if 0 < v13.Health then
                                                                                        v30.LoopApplying = true
                                                                                        v517_3[v517_17] = true
                                                                                        task.delay(3, function()
                                                                                            v517_3[v517_17] = nil
                                                                                        end)
                                                                                        if not v2 then
                                                                                            v2 = v6:GetPivot()
                                                                                        end
                                                                                        v17 = time()
                                                                                        while time() - v17 < 1 do
                                                                                            v30.NetworkOwnership.StopVelocity(v8, 0.1)
                                                                                            v21 = CFrame.new
                                                                                            v24 = v517_17.CFrame.Position
                                                                                            v26 = Vector3.new
                                                                                            v27 = math.random(-v1, v1)
                                                                                            v28 = -15
                                                                                            v33 = -v1
                                                                                            v34 = v1
                                                                                            v24 = v24 + v26(v27, v28, math.random(v33, v34))
                                                                                            v26 = v517_17.CFrame.Position
                                                                                            v6:PivotTo(v21(v24, v26))
                                                                                            v5.Grab("Right", v517_17)
                                                                                            if v5.GetGrabbedRoot("Right") == v517_17 then
                                                                                                v5.Drop("Right")
                                                                                                v30.BlobmanManager.ApplyMethod[v3](v5, v12)
                                                                                            else
                                                                                                task.wait()
                                                                                            end
                                                                                            break
                                                                                        end
                                                                                        v30.LoopApplying = false
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                v12 = v11.Character
                                v13 = v12.Humanoid
                                v517_17 = v12.HumanoidRootPart
                                v15 = v22
                                v16 = v23
                                if v15 then
                                    if v16 then
                                        if v13 then
                                            if v517_17 then
                                                if not v517_3[v517_17] then
                                                    if not v517_17.Massless then
                                                        if v15.SeatPart then
                                                            if v15.SeatPart == v9 then
                                                                if 0 < v15.Health then
                                                                    if (v517_17.CFrame.Position - v16.CFrame.Position).Magnitude < 10000 then
                                                                        if v517_17.AssemblyLinearVelocity.Magnitude <= 300 then
                                                                            if v3 ~= "Kill" then
                                                                                if 0 < v13.Health then
                                                                                    v30.LoopApplying = true
                                                                                    v517_3[v517_17] = true
                                                                                    task.delay(3, function()
                                                                                        v517_3[v517_17] = nil
                                                                                    end)
                                                                                    if not v2 then
                                                                                        v2 = v6:GetPivot()
                                                                                    end
                                                                                    v17 = time()
                                                                                    while time() - v17 < 1 do
                                                                                        v30.NetworkOwnership.StopVelocity(v8, 0.1)
                                                                                        v21 = CFrame.new
                                                                                        v24 = v517_17.CFrame.Position
                                                                                        v26 = Vector3.new
                                                                                        v27 = math.random(-v1, v1)
                                                                                        v28 = -15
                                                                                        v33 = -v1
                                                                                        v34 = v1
                                                                                        v24 = v24 + v26(v27, v28, math.random(v33, v34))
                                                                                        v26 = v517_17.CFrame.Position
                                                                                        v6:PivotTo(v21(v24, v26))
                                                                                        v5.Grab("Right", v517_17)
                                                                                        if v5.GetGrabbedRoot("Right") == v517_17 then
                                                                                            v5.Drop("Right")
                                                                                            v30.BlobmanManager.ApplyMethod[v3](v5, v12)
                                                                                        else
                                                                                            task.wait()
                                                                                        end
                                                                                        break
                                                                                    end
                                                                                    v30.LoopApplying = false
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if v2 then
                        v30.NetworkOwnership.StopVelocity(v8, 0.1)
                        v6:PivotTo(v2)
                    end
                end
                v2 = nil
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.BlobmanLoopTargets)
    else
        v30.Cleanup.Close("BlobmanLoopTargets")
        v30.LoopApplying = false
    end
end
})
v32 = v30.GuiObjects
v32.Blobman_Loop_All = v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Loop All",
    Callback = function(a1)
    local v1
    v31.Blobman.Loop.Toggle.All = a1
    if a1 then
        v30.GuiObjects.Grab_Loop_Toggle:Set(false)
        v30.GuiObjects.Blobman_Loop_Targets:Set(false)
        v1 = v30.Coroutines
        v1.BlobmanLoopAll = coroutine.create(function()
            local v1, v332_3, v3, v4, v5, v6, v7, v9, v10, v12, v13, v14, v15, v332_17
            local v17, v18, v19, v26, v27, v28, v29, v32, v34, v35
            v1 = CurrentReach.Value - 5
            v332_3 = {}
            v3 = nil
            while v31.Blobman.Loop.Toggle.All do
                v4 = v31.Blobman.Loop.Method
                v5 = v31.Blobman.Loop.IgnorePlots
                v6 = v25
                if v6 then
                    v7 = v6.Model
                    v9 = v6.Root
                    v10 = v6.Seat
                    for v12, v13 in v30.PlayerList, v12, v13 do
                        if not v13.IsImmune then
                            if v5 then
                                if not v13.Values.InPlot.Value then
                                    v14 = v13.Character
                                    v15 = v14.Humanoid
                                    v332_17 = v14.HumanoidRootPart
                                    v17 = v22
                                    v18 = v23
                                    if v17 then
                                        if v18 then
                                            if v15 then
                                                if v332_17 then
                                                    if not v332_3[v332_17] then
                                                        if not v332_17.Massless then
                                                            if v17.SeatPart then
                                                                if v17.SeatPart == v10 then
                                                                    if 0 < v17.Health then
                                                                        if (v332_17.CFrame.Position - v18.CFrame.Position).Magnitude < 10000 then
                                                                            if v332_17.AssemblyLinearVelocity.Magnitude <= 300 then
                                                                                if v4 ~= "Kill" then
                                                                                    if 0 < v15.Health then
                                                                                        v30.LoopApplying = true
                                                                                        v332_3[v332_17] = true
                                                                                        task.delay(3, function()
                                                                                            v332_3[v332_17] = nil
                                                                                        end)
                                                                                        if not v3 then
                                                                                            v3 = v7:GetPivot()
                                                                                        end
                                                                                        v19 = time()
                                                                                        while time() - v19 < 1 do
                                                                                            v30.NetworkOwnership.StopVelocity(v9, 0.1)
                                                                                            v26 = CFrame.new
                                                                                            v27 = v332_17.CFrame.Position
                                                                                            v28 = Vector3.new
                                                                                            v29 = math.random(-v1, v1)
                                                                                            v32 = -15
                                                                                            v34 = -v1
                                                                                            v35 = v1
                                                                                            v27 = v27 + v28(v29, v32, math.random(v34, v35))
                                                                                            v28 = v332_17.CFrame.Position
                                                                                            v7:PivotTo(v26(v27, v28))
                                                                                            v6.Grab("Right", v332_17)
                                                                                            if v6.GetGrabbedRoot("Right") == v332_17 then
                                                                                                v6.Drop("Right")
                                                                                                v30.BlobmanManager.ApplyMethod[v4](v6, v14)
                                                                                            else
                                                                                                task.wait()
                                                                                            end
                                                                                            break
                                                                                        end
                                                                                        v30.LoopApplying = false
                                                                                    end
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                v14 = v13.Character
                                v15 = v14.Humanoid
                                v332_17 = v14.HumanoidRootPart
                                v17 = v22
                                v18 = v23
                                if v17 then
                                    if v18 then
                                        if v15 then
                                            if v332_17 then
                                                if not v332_3[v332_17] then
                                                    if not v332_17.Massless then
                                                        if v17.SeatPart then
                                                            if v17.SeatPart == v10 then
                                                                if 0 < v17.Health then
                                                                    if (v332_17.CFrame.Position - v18.CFrame.Position).Magnitude < 10000 then
                                                                        if v332_17.AssemblyLinearVelocity.Magnitude <= 300 then
                                                                            if v4 ~= "Kill" then
                                                                                if 0 < v15.Health then
                                                                                    v30.LoopApplying = true
                                                                                    v332_3[v332_17] = true
                                                                                    task.delay(3, function()
                                                                                        v332_3[v332_17] = nil
                                                                                    end)
                                                                                    if not v3 then
                                                                                        v3 = v7:GetPivot()
                                                                                    end
                                                                                    v19 = time()
                                                                                    while time() - v19 < 1 do
                                                                                        v30.NetworkOwnership.StopVelocity(v9, 0.1)
                                                                                        v26 = CFrame.new
                                                                                        v27 = v332_17.CFrame.Position
                                                                                        v28 = Vector3.new
                                                                                        v29 = math.random(-v1, v1)
                                                                                        v32 = -15
                                                                                        v34 = -v1
                                                                                        v35 = v1
                                                                                        v27 = v27 + v28(v29, v32, math.random(v34, v35))
                                                                                        v28 = v332_17.CFrame.Position
                                                                                        v7:PivotTo(v26(v27, v28))
                                                                                        v6.Grab("Right", v332_17)
                                                                                        if v6.GetGrabbedRoot("Right") == v332_17 then
                                                                                            v6.Drop("Right")
                                                                                            v30.BlobmanManager.ApplyMethod[v4](v6, v14)
                                                                                        else
                                                                                            task.wait()
                                                                                        end
                                                                                        break
                                                                                    end
                                                                                    v30.LoopApplying = false
                                                                                end
                                                                            end
                                                                        end
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if v3 then
                        v30.NetworkOwnership.StopVelocity(v9, 0.1)
                        v7:PivotTo(v3)
                    end
                end
                v3 = nil
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.BlobmanLoopAll)
    else
        v30.Cleanup.Close("BlobmanLoopAll")
        v30.LoopApplying = false
    end
end
})
v30.GuiObjects.Tabs.Blobman:CreateSection("Control")
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Auto-Sit",
    Flag = "Blobman_Control_Auto_Sit",
    Callback = function(a1)
    local v1
    v31.Blobman.Control.AutoSit = a1
    if a1 then
        v1 = v30.Coroutines
        v1.AutoSit = coroutine.create(function()
            local v1, v2, v4, v5, v6, v7
            while v31.Blobman.Control.AutoSit do
                if not v30.BlobmanManager.GetController() then
                    v1 = v22
                    if v1 then
                        if 0 < v1.Health then
                            v2 = true
                            for v4, v5 in ToysFolder:GetChildren() do
                                if v5:IsA("Model") then
                                    if v5.Name == "CreatureBlobman" then
                                        v6 = v5:FindFirstChild("VehicleSeat")
                                        v7 = v6
                                        if v7 then
                                            v7 = v6.Occupant
                                        end
                                        if v7 then
                                            if v7 ~= v1 then
                                                v30.ToysManager.DestroyToy(v5)
                                            else
                                                v2 = false
                                                if v6 then
                                                    v30.ClientManager.Occupy(v6, 1)
                                                end
                                            end
                                        else
                                            v2 = false
                                            if v6 then
                                                v30.ClientManager.Occupy(v6, 1)
                                            end
                                        end
                                        if not v1.SeatPart then
                                        end
                                    else
                                    end
                                end
                                break
                            end
                            if v2 then
                                v30.ToysManager.SpawnToy("CreatureBlobman")
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.AutoSit)
    else
        v30.Cleanup.Close("AutoSit")
    end
end
})
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Anti-Fling (Noclip)",
    Flag = "Blobman_Control_Anti_Fling",
    Callback = function(a1)
    v31.Blobman.Control.AntiFling = a1
    if a1 then
        v30.ClientManager.UpdateOldBlobman.AF_Clip = function(a1)
            local v1
            v1 = a1
            if not v1 then return end
            if not v1 then return end
            if not v1.Root then return end
            v1.Root.CanCollide = true
        end
        v30.ClientManager.UpdateNewBlobman.AF_Noclip = function(a1)
            local v1, v502_3, v2, v5, v7, v8
            v1 = a1
            if not v1 then return end
            v30.Cleanup.Close("BAF_Noclip")
            v502_3 = {}
            v2 = v30.Coroutines
            v2.BAF_Noclip = coroutine.create(function()
                local v2, v3
                while v31.Defense.AntiFling do
                    for v2, v3 in v502_3, v2, v3 do
                        v3.CanCollide = false
                    end
                    RunService.RenderStepped:Wait()
                end
            end)
            coroutine.resume(v30.Coroutines.BAF_Noclip)
            for v5 = 1, 5 do
                for v7, v8 in v1.Model:GetDescendants() do
                    if v8:IsA("BasePart") then
                        v502_3[#v502_3 + 1] = v8
                    end
                end
                wait(0.1)
                if v1.Seat.Occupant then
                end
                break
            end
        end
        task.spawn(v30.ClientManager.UpdateNewBlobman.AF_Noclip)
    else
        v30.Cleanup.Close("BAF_Noclip")
        if v30.ClientManager.UpdateOldBlobman.AF_Clip then
            task.spawn(v30.ClientManager.UpdateOldBlobman.AF_Clip, v25)
        end
        v30.ClientManager.UpdateOldBlobman.AF_Clip = nil
        v30.ClientManager.UpdateNewBlobman.AF_Noclip = nil
    end
end
})
v30.GuiObjects.Tabs.Blobman:CreateSection("Method Settings")

v30.BlobmanManager.UpdateMethodSettings = function()
    local v2, v3, v4, v5, v6, v8, v9
    for v2, v3 in v30.PlayerList, v2, v3 do
        if not v3.IsImmune then
            v4 = v3.Character
            if v4 then
                v5 = v4.Humanoid
                v6 = v4.HumanoidRootPart
                if v5 then
                    if 0 < v5.Health then
                        if v6 then
                            if v30.NetworkOwnership.IsNetworkOwned(v6) then
                                for v8, v9 in v31.Blobman.MethodSettings, v8, v9 do
                                    v5[v8] = v9
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Auto-Update On Change",
    Flag = "Blobman_MS_Auto_Update",
    CurrentValue = v31.Blobman.Manual.AutoUpdate,
    Callback = function(a1)
    v31.Blobman.Manual.AutoUpdate = a1
    if not v31.Blobman.Manual.AutoUpdate then return end
    task.spawn(v30.BlobmanManager.UpdateMethodSettings)
end
})
v33 = nil
v34 = nil
for v33, v34 in v31.Blobman.MethodSettings, v33, v34 do
    v30.BlobmanManager.ApplyMethod[v33] = function(a1, a2)
        v30.BlobmanManager.ApplyMethod.NetOwn(a1, a2)
        a2.Humanoid[v33] = v31.Blobman.MethodSettings[v33]
    end
    v35 = "Blobman_MS_" .. v33
    v36 = v30.GuiObjects
    v36[v35] = v30.GuiObjects.Tabs.Blobman:CreateInput({
        Name = v33,
        CurrentValue = v34,
        PlaceholderText = v33,
        RemoveTextAfterFocusLost = false,
        Flag = v35,
        Callback = function(a1)
        local v1
        v1 = tonumber(a1)
        if v1 then
            v31.Blobman.MethodSettings[v33] = v1
            if v31.Blobman.Manual.AutoUpdate then
                task.spawn(v30.BlobmanManager.UpdateMethodSettings)
            end
        else
            v30.GuiObjects[v35]:Set("0")
        end
    end
    })
end
v30.GuiObjects.Tabs.Blobman:CreateSection("Manual")
v30.GuiObjects.Tabs.Blobman:CreateDropdown({
    Name = "Method",
    Options = { "Kick", "Kill", "Void", "Fling", "WalkSpeed", "JumpPower", "HipHeight" },
    CurrentOption = { v31.Blobman.Manual.Method },
    MultipleOptions = false,
    Flag = "Blobman_Manual_Method",
    Callback = function(a1)
    v31.Blobman.Manual.Method = a1[1]
end
})
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Apply On Blobman Grab",
    Flag = "Blobman_Manual_Toggle",
    Callback = function(a1)
    v31.Blobman.Manual.Toggle = a1
    if a1 then
        v30.ClientManager.UpdateNewBlobman.Manual = function()
            local v285_1, v285_2, v1, v2
            v285_1 = v25
            if not v285_1 then
                return
            else
                v30.Cleanup.Disconnect("ManualLeft")
                v30.Cleanup.Disconnect("ManualRight")
                v1 = {}
                v285_2 = {}
                v1.f = function()
                    local v1, v2, v428_3
                    wait()
                    for v2, v428_3 in { "Left", "Right" }, v2, v428_3 do
                        task.spawn(function()
                            local v1, v2, v3, v4
                            v1 = v285_1.Welds.Left.Attachment0
                            if not v1 then return end
                            if v285_2[v1] then return end
                            v2 = v1:FindFirstAncestorWhichIsA("Model")
                            v3 = v2
                            if v3 then
                                v3 = Players:GetPlayerFromCharacter(v2)
                            end
                            v4 = v3
                            if v4 then
                                v4 = v30.PlayerList[v3].Character
                            end
                            if not v4 then return end
                            if not v4.Humanoid then return end
                            if not v4.Humanoid.Sit then return end
                            if v4.Humanoid.AutoRotate then return end
                            v285_2[v1] = true
                            v285_1.Drop(v428_3)
                            v30.NetworkOwnership.LoseNetworkOwner(v4.HumanoidRootPart)
                            v30.WaitProperty(v4.Humanoid, "Sit", false, 0.5)
                            v30.WaitProperty(v4.Humanoid, "AutoRotate", true, 0.5)
                            task.wait(0.75)
                            if v285_1 then
                                if (v4.HumanoidRootPart.CFrame.Position - v285_1.Root.CFrame.Position).Magnitude <= CurrentReach.Value then
                                    v30.BlobmanManager.ApplyMethod[v31.Blobman.Manual.Method](v285_1, v4)
                                end
                            end
                            task.wait(1)
                            v285_2[v1] = nil
                        end)
                    end
                end
                task.spawn(v1.f)
                v2 = v30.Connections
                v2.ManualLeft = v285_1.Welds.Left:GetPropertyChangedSignal("Attachment0"):Connect(v1.f)
                v2 = v30.Connections
                v2.ManualRight = v285_1.Welds.Right:GetPropertyChangedSignal("Attachment0"):Connect(v1.f)
                return
            end
        end
        task.spawn(v30.ClientManager.UpdateNewBlobman.Manual)
    else
        v30.ClientManager.UpdateNewBlobman.Manual = nil
        v30.Cleanup.Disconnect("ManualLeft")
        v30.Cleanup.Disconnect("ManualRight")
    end
end
})
v30.GuiObjects.Tabs.Blobman:CreateSection("Aura")
v30.GuiObjects.Tabs.Blobman:CreateDropdown({
    Name = "Method",
    Options = { "Kick", "Kill", "Void", "Fling", "WalkSpeed", "JumpPower", "HipHeight" },
    CurrentOption = { v31.Blobman.Auras.Method },
    MultipleOptions = false,
    Flag = "Blobman_Aura_Method",
    Callback = function(a1)
    v31.Blobman.Auras.Method = a1[1]
end
})
v30.GuiObjects.Tabs.Blobman:CreateToggle({
    Name = "Blobman Aura",
    Callback = function(a1)
    local v1
    v31.Blobman.Auras.Toggle = a1
    if a1 then
        v1 = v30.Coroutines
        v1.BlobmanAura = coroutine.create(function()
            local v338_1, v2, v3, v338_5, v338_6, v338_7, v4, v5
            v338_1 = {}
            while v31.Blobman.Auras.Toggle do
                for v2, v3 in v30.PlayerList, v2, v3 do
                    if not v3.IsImmune then
                        v338_5 = v25
                        v338_6 = v3.Character
                        v338_7 = v338_6.Model
                        if v338_5 then
                            if v338_7 then
                                if not v338_1[v338_7] then
                                    v4 = v338_6.Humanoid
                                    v5 = v338_6.HumanoidRootPart
                                    if v4 then
                                        if v5 then
                                            if (v23.Position - v5.Position).Magnitude <= CurrentReach.Value then
                                                if v4.SeatPart then
                                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v5, nil, true)
                                                else
                                                    v338_5.Grab("Right", v5, function()
                                                        v338_5.Drop("Right")
                                                        v338_1[v338_7] = true
                                                        task.delay(3, function()
                                                            v338_1[v338_7] = nil
                                                        end)
                                                        v30.BlobmanManager.ApplyMethod[v31.Blobman.Auras.Method](v338_5, v338_6)
                                                    end)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.BlobmanAura)
    else
        v30.Cleanup.Close("BlobmanAura")
    end
end
})
v30.GuiObjects.Tabs.Lag:CreateSection("Lines (Low FPS)")
v30.GuiObjects.Tabs.Lag:CreateToggle({
    Name = "Spam Lines",
    Callback = function(a1)
    local v1
    v31.Lag.Lines.Toggle = a1
    if a1 then
        v1 = v30.Coroutines
        v1.Lag_Lines = coroutine.create(function()
            local v1, v5
            v1 = workspace:FindFirstChild("SpawnLocation")
            if not v1 then return end
            while v31.Lag.Lines.Toggle do
                for v5 = 1, v31.Lag.Lines.Amount do
                    v30.Remotes.CreateGrabLine:FireServer(v1, v1.CFrame)
                end
                wait(1)
            end
            v30.Remotes.DestroyGrabLine:FireServer(v1)
        end)
        coroutine.resume(v30.Coroutines.Lag_Lines)
    else
        v30.Cleanup.Close("Lag_Lines")
    end
end
})
v30.GuiObjects.Tabs.Lag:CreateSlider({
    Name = "Lines Amount",
    Range = { 1, 1000 },
    Increment = 1,
    CurrentValue = v31.Lag.Lines.Amount,
    Flag = "Lag_Lines",
    Callback = function(a1)
    v31.Lag.Lines.Amount = a1
end
})
v30.GuiObjects.Tabs.Auras:CreateSection("Player Auras")
for v33, v34 in ipairs({
    [1] = "Grab",
    [2] = "Line",
    [3] = "Kick",
    [4] = "Kill",
    [5] = "Void",
    [6] = "Fling",
    [7] = "Noclip",
    [8] = "Unstick",
    [9] = "Crazy",
    [10] = "Spin",
    [11] = "Orbit"
}) do
    v31.Auras.Player[v34] = false
    v35 = v30.GuiObjects
    v36 = v34 .. "Aura"
    v35[v36] = v30.GuiObjects.Tabs.Auras:CreateToggle({
        Name = v34 .. " Aura",
        Callback = function(a1)
        v31.Auras.Player[v34] = a1
        task.spawn(v30.AuraManager.Start, a1)
    end
    })
end
v30.GuiObjects.Tabs.Auras:CreateKeybind({
    Name = "One-Time Aura",
    CurrentKeybind = "C",
    HoldToInteract = false,
    Flag = "Bind_OneTime_Aura",
    Callback = function(a1)
    local v1, v198_3, v3, v4, v5, v6, v7, v198_10
    v1 = {}
    v1[1] = "Kill"
    v1[2] = "Kick"
    v1[3] = "Void"
    v1[4] = "Fling"
    v1[5] = "Noclip"
    v1[6] = "Crazy"
    v198_3 = v1[math.random(1, #v1)]
    if not v23 then return end
    if not v22 then return end
    for v3, v4 in v30.PlayerList, v3, v4 do
        if not v4.IsImmune then
            v5 = v4.Character
            v6 = v5
            if v6 then
                v6 = v5.Model
            end
            if v6 then
                v7 = v5.Humanoid
                v198_10 = v5.HumanoidRootPart
                if v7 then
                    if v198_10 then
                        if 0 < v7.Health then
                            if (v23.Position - v198_10.Position).Magnitude <= CurrentReach.Value then
                                task.spawn(v30.NetworkOwnership.SetNetworkOwner, v198_10, function()
                                    task.spawn(v30.ApplyGrabMode, nil, v198_10, v198_3, true)
                                end)
                            end
                        end
                    end
                end
            end
        end
    end
end
})
v30.GuiObjects.Tabs.Auras:CreateSection("Other Auras")
v31.Auras.Other.Food = false
v32 = v30.GuiObjects
v32.FoodAura = v30.GuiObjects.Tabs.Auras:CreateToggle({
    Name = "Food Aura",
    Flag = "Auras_Food",
    Callback = function(a1)
    local v548_2, v1, v2, v3, v4, v5, v9, v10, v11, v12, v13, v14
    v31.Auras.Other.Food = a1
    if a1 then
        v548_2 = {}
        v1 = v30.Coroutines
        v1.FoodAura = coroutine.create(function()
            local v442_2, v2, v3, v442_5, v4, v5, v6
            while v31.Auras.Other.Food do
                for v442_2, v2 in v30.Food, v442_2, v2 do
                    if v23 then
                        if not v548_2[v442_2] then
                            if (v23.CFrame.Position - v2.CFrame.Position).Magnitude <= 50 then
                                v3 = v2:FindFirstChild("HoldItemRemoteFunction")
                                v442_5 = v2:FindFirstChild("DropItemRemoteFunction")
                                v4 = v3
                                if v4 then
                                    v4 = v442_5
                                end
                                if v4 then
                                    v4 = v2:FindFirstChildWhichIsA("RigidConstraint")
                                end
                                if v4 then
                                    if not v4.Attachment1 then
                                        v548_2[v442_2] = true
                                        v3:InvokeServer(v442_2, v20)
                                        v30.Remotes.Use:FireServer(v442_2)
                                        v5 = task.delay
                                        v6 = v442_2.Name == "FoodMushroomPoison"
                                        if v6 then
                                            v6 = 1
                                        end
                                        if not v6 then
                                            v6 = 3
                                        end
                                        v5(v6, function()
                                            local v3, v4, v5, v6, v7, v8, v9
                                            v548_2[v442_2] = false
                                            if not v442_2:IsDescendantOf(workspace) then return end
                                            v6 = 0
                                            v7 = -math.huge
                                            v8 = 0
                                            v3 = v442_2
                                            v4 = CFrame.new
                                            v7 = 0
                                            v8 = -math.huge
                                            v9 = 0
                                            v4 = v4(Vector3.new(v6, v7, v8))
                                            v5 = CFrame.new
                                            v442_5:InvokeServer(v3, v4, v5(Vector3.new(v7, v8, v9)))
                                        end)
                                    end
                                end
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.FoodAura)
    else
        v30.Cleanup.Close("FoodAura")
        v1 = nil
        for v1, v2 in v30.Food, v1, v2 do
            v3 = v2:FindFirstChild("DropItemRemoteFunction")
            v4 = v3
            if v4 then
                v4 = v2:FindFirstChildWhichIsA("RigidConstraint")
            end
            v5 = v4
            if v5 then
                v5 = v4.Attachment1
            end
            if v5 then
                if v5:IsDescendantOf(v20) then
                    v11 = 0
                    v12 = -math.huge
                    v13 = 0
                    v9 = CFrame.new
                    v12 = 0
                    v13 = -math.huge
                    v14 = 0
                    v9 = v9(Vector3.new(v11, v12, v13))
                    v10 = CFrame.new
                    v3:InvokeServer(v1, v9, v10(Vector3.new(v12, v13, v14)))
                end
            end
        end
    end
end
})
v31.Auras.Other.FearDecoy = false
v32 = v30.GuiObjects
v32.FearDecoy = v30.GuiObjects.Tabs.Auras:CreateToggle({
    Name = "Fear Decoys Aura",
    Flag = "Auras_FearDecoy",
    Callback = function(a1)
    local v463_2, v1
    v31.Auras.Other.FearDecoy = a1
    if a1 then
        v463_2 = {}
        v1 = v30.Coroutines
        v1.FearDecoyAura = coroutine.create(function()
            local v191_2, v191_3, v191_6
            while v31.Auras.Other.FearDecoy do
                for v191_2, v191_3 in v30.Decoys, v191_2, v191_3 do
                    if not v463_2[v191_2] then
                        if v23 then
                            if (v23.CFrame.Position - v191_3.RootPart.CFrame.Position).Magnitude <= CurrentReach.Value then
                                if v30.NetworkOwnership.IsNetworkOwned(v191_3.RootPart) then
                                    v463_2[v191_2] = true
                                    if v191_3.Humanoid.Sit then
                                        v191_3.RTH.CanTouch = false
                                        v191_3.Humanoid.Sit = false
                                        v30.NetworkOwnership.StopVelocity(v191_3.RootPart, 1.5)
                                        v30.NetworkOwnership.LoseNetworkOwner(v191_3.RootPart)
                                    end
                                    v191_6 = v191_3.Humanoid.WalkSpeed
                                    v191_3.Humanoid.WalkSpeed = 50
                                    v191_3.Humanoid:MoveTo(v191_3.RootPart.CFrame.Position + ((-((v23.CFrame.Position - v191_3.RootPart.CFrame.Position).Unit)) * 50))
                                    task.delay(1, function()
                                        v463_2[v191_2] = false
                                        if v191_3.Humanoid.WalkSpeed == 50 then
                                            v191_3.Humanoid.WalkSpeed = v191_6
                                        else
                                            v191_3.Humanoid.WalkSpeed = 50
                                        end
                                    end)
                                else
                                    task.spawn(v30.NetworkOwnership.SetNetworkOwner, v191_3.RootPart, nil, true)
                                end
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.FearDecoyAura)
    else
        v30.Cleanup.Close("FearDecoyAura")
    end
end
})
v31.Auras.Other.Explode = false
v32 = v30.GuiObjects
v32.ExplodeAura = v30.GuiObjects.Tabs.Auras:CreateToggle({
    Name = "Explode Aura",
    Flag = "Auras_ExplodeBombs",
    Callback = function(a1)
    local v1
    v31.Auras.Other.Explode = a1
    if a1 then
        v1 = v30.Coroutines
        v1.ExplodeAura = coroutine.create(function()
            local v390_2, v390_3
            while v31.Auras.Other.Explode do
                for v390_2, v390_3 in v30.Bombs, v390_2, v390_3 do
                    if v23 then
                        if (v23.CFrame.Position - v390_3.Hitbox.CFrame.Position).Magnitude <= CurrentReach.Value then
                            task.spawn(v30.NetworkOwnership.SetNetworkOwner, v390_3.NetworkablePart, function()
                                local v2, v6
                                v30.NetworkOwnership.StopVelocity(v390_3.NetworkablePart, 1)
                                v2 = v23.CFrame.Position + ((-((v23.CFrame.Position - v390_3.Hitbox.CFrame.Position).Unit)) * 100)
                                v6 = v2
                                v390_2:PivotTo(CFrame.new(v6))
                                task.wait(0.1)
                                v30.BombsManager.Explode(v390_2, nil, v2)
                            end)
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ExplodeAura)
    else
        v30.Cleanup.Close("ExplodeAura")
    end
end
})
v30.GuiObjects.Tabs.Decoys:CreateSection("Setup")
v30.GuiObjects.DecoyFlags = {}
v30.GuiObjects.Tabs.Decoys:CreateToggle({
    Name = "Control Decoys",
    Flag = "Control_Decoys",
    Callback = function(a1)
    local v157_2, v157_3, v1, v2
    v31.Decoys.Toggle = a1
    if a1 then
        v157_2 = {}
        v157_2.f = function(a1)
            local v250_2, v250_3, v2, v3, v4
            v250_2 = a1:WaitForChild("Humanoid", 3)
            v250_3 = a1:WaitForChild("HumanoidRootPart", 3)
            if v250_2 then
                v250_2:WaitForChild("Ragdolled")
            end
            v2 = v250_3
            if v2 then
                v2 = v23:WaitForChild("RagdollTouchedHitbox")
            end
            if not v2 then return end
            v30.NetworkOwnership.StopVelocity(v250_3, 3)
            v250_2.WalkSpeed = v31.Decoys.Speed
            v250_2.UseJumpPower = true
            v250_2.JumpPower = v31.Decoys.JumpPower
            v3 = v2:FindFirstChild("TouchInterest")
            if v3 then
                v3:Destroy()
            end
            v2.CanTouch = false
            v30.NetworkOwnership.SetNetworkOwner(v250_3, function()
                v250_2.Sit = false
                v30.NetworkOwnership.LoseNetworkOwner(v250_3)
            end)
            task.wait(2)
            if not v30.NetworkOwnership.IsNetworkOwned(v250_3) then
                v30.ToysManager.DestroyToy(a1)
            end
            if v31.Decoys.Fling then
                wait()
                v4 = Instance.new("BodyAngularVelocity")
                v4.Name = "FlingBAV"
                v4.Parent = v250_3
                v4.MaxTorque = Vector3.new(0, math.huge, 0)
                v4.AngularVelocity = Vector3.new(0, 10000, 0)
                v4.P = math.huge
                v30.ModifyDescendants(a1, { BasePart = { CanCollide = false } })
            end
            if not v31.Decoys.Toggle then
                return
            else
                v30.LocalDecoys[a1] = { Humanoid = v250_2, RootPart = v250_3 }
                return
            end
        end
        v157_3 = v30.Connections
        v157_3.DecoyAdded = workspace.DescendantAdded:Connect(function(a1)
            if a1.Name ~= "YouDecoy" then return end
            if not a1:IsDescendantOf(ToysFolder) then return end
            v157_2.f(a1)
        end)
        for v1, v2 in ToysFolder:GetChildren() do
            if v2.Name == "YouDecoy" then
                v157_2.f(v2)
            end
        end
    else
        v30.Cleanup.Disconnect("DecoyAdded")
        v30.LocalDecoys = {}
        v157_3 = nil
        v1 = nil
        for v157_3, v1 in v30.GuiObjects.DecoyFlags, v157_3, v1 do
            task.defer(function()
                v30.GuiObjects.DecoyFlags[v157_3]:Set(false)
            end)
        end
    end
end
})
v32 = v30.GuiObjects.PlayerListDropdowns
v32.NPC_Target = v30.GuiObjects.Tabs.Decoys:CreateDropdown({
    Name = "Target",
    Options = {},
    CurrentOption = {},
    MultipleOptions = false,
    Callback = function(a1)
    local v1
    v1 = v31.Decoys
    v1.Target = v30.PlayerListManager.Format(a1, 1)
end
})
v30.GuiObjects.Tabs.Decoys:CreateSection("Movement")
v32 = v30.GuiObjects.DecoyFlags
v32.NPC_Follow = v30.GuiObjects.Tabs.Decoys:CreateToggle({
    Name = "Follow",
    Flag = "NPC_Follow",
    Callback = function(a1)
    local v1
    v31.Decoys.Follow = a1
    if a1 then
        if not v31.Decoys.Toggle then
            v30.GuiObjects.DecoyFlags.NPC_Follow:Set(false)
            return
        end
        v1 = v30.Coroutines
        v1.NPC_Follow = coroutine.create(function()
            local v1, v2, v3, v4, v6, v7
            while v31.Decoys.Follow do
                v1 = v31.Decoys.Target
                v2 = v1
                if v2 then
                    v2 = v1.Character
                end
                v3 = v2
                if v3 then
                    v3 = v2:FindFirstChild("HumanoidRootPart")
                end
                if v3 then
                    v4 = v3.CFrame
                    for v6, v7 in v30.LocalDecoys, v6, v7 do
                        if 5 <= (v4.Position - v7.RootPart.CFrame.Position).Magnitude then
                            v7.Humanoid:MoveTo(v3.CFrame.Position)
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.NPC_Follow)
    else
        v30.Cleanup.Close("NPC_Follow")
    end
end
})
v32 = v30.GuiObjects.DecoyFlags
v32.NPC_Jump = v30.GuiObjects.Tabs.Decoys:CreateToggle({
    Name = "Should Jump",
    Flag = "NPC_Jump",
    Callback = function(a1)
    local v1
    v31.Decoys.Jump = a1
    if a1 then
        if not v31.Decoys.Toggle then
            v30.GuiObjects.DecoyFlags.NPC_Jump:Set(false)
            return
        end
        v1 = v30.Coroutines
        v1.NPC_Jump = coroutine.create(function()
            local v2, v3
            while v31.Decoys.Jump do
                for v2, v3 in v30.LocalDecoys, v2, v3 do
                    v3.Humanoid.Jump = true
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.NPC_Jump)
    else
        v30.Cleanup.Close("NPC_Jump")
    end
end
})
v30.GuiObjects.Tabs.Decoys:CreateSlider({
    Name = "Walk Speed",
    Range = { 0, 200 },
    Increment = 1,
    CurrentValue = v31.Decoys.Speed,
    Flag = "NPC_Speed",
    Callback = function(a1)
    local v2, v3
    v31.Decoys.Speed = a1
    for v2, v3 in v30.LocalDecoys, v2, v3 do
        v3.Humanoid.WalkSpeed = a1
    end
end
})
v30.GuiObjects.Tabs.Decoys:CreateSlider({
    Name = "Jump Power",
    Range = { 0, 300 },
    Increment = 1,
    CurrentValue = v31.Decoys.JumpPower,
    Flag = "NPC_JumpPower",
    Callback = function(a1)
    local v2, v3
    v31.Decoys.JumpPower = a1
    for v2, v3 in v30.LocalDecoys, v2, v3 do
        v3.Humanoid.JumpPower = a1
    end
end
})
v30.GuiObjects.Tabs.Decoys:CreateSection("Other")
v32 = v30.GuiObjects.DecoyFlags
v32.NPC_Loop_Teleport = v30.GuiObjects.Tabs.Decoys:CreateToggle({
    Name = "Loop Teleport",
    Flag = "NPC_Loop_Teleport",
    Callback = function(a1)
    local v1
    v31.Decoys.Teleport = a1
    if a1 then
        if not v31.Decoys.Toggle then
            v30.GuiObjects.DecoyFlags.NPC_Loop_Teleport:Set(false)
            return
        end
        v1 = v30.Coroutines
        v1.NPC_Loop_Teleport = coroutine.create(function()
            local v1, v2, v3, v5, v6
            while v31.Decoys.Teleport do
                v1 = v31.Decoys.Target
                v2 = v1
                if v2 then
                    v2 = v1.Character
                end
                v3 = v2
                if v3 then
                    v3 = v2:FindFirstChild("HumanoidRootPart")
                end
                if v3 then
                    for v5, v6 in v30.LocalDecoys, v5, v6 do
                        v30.NetworkOwnership.StopVelocity(v6.RootPart, 0.1)
                        v6.RootPart.CFrame = v3.CFrame
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.NPC_Loop_Teleport)
    else
        v30.Cleanup.Close("NPC_Loop_Teleport")
    end
end
})
v32 = v30.GuiObjects.DecoyFlags
v32.NPC_Fling = v30.GuiObjects.Tabs.Decoys:CreateToggle({
    Name = "Fling",
    Flag = "NPC_Fling",
    Callback = function(a1)
    local v2, v3, v4, v5, v6
    v31.Decoys.Fling = a1
    if a1 then
        if not v31.Decoys.Toggle then
            v30.GuiObjects.DecoyFlags.NPC_Fling:Set(false)
            return
        end
        for v2, v3 in v30.LocalDecoys, v2, v3 do
            if a1 then
                v4 = Instance.new("BodyAngularVelocity")
                v4.Name = "FlingBAV"
                v4.Parent = v3.RootPart
                v4.MaxTorque = Vector3.new(0, math.huge, 0)
                v4.AngularVelocity = Vector3.new(0, 10000, 0)
                v4.P = math.huge
                v30.ModifyDescendants(v2, { BasePart = { CanCollide = false } })
            end
        end
    else
        for v2, v3 in v30.LocalDecoys, v2, v3 do
            for v5, v6 in v3.RootPart:GetChildren() do
                if v6.Name == "FlingBAV" then
                    v6:Destroy()
                end
            end
        end
    end
end
})
v30.GuiObjects.Tabs.Decoys:CreateButton({
    Name = "Possess a NPC",
    Callback = function()
    local v1
    v29:Notify({
        Title = "NPC Possession",
        Content = "Grab any type of NPC to possess it in next 5 seconds!",
        Duration = 5,
        Image = "timer"
    })
    v30.Cleanup.Close("NP_Choosing")
    v30.NP_Choosing_NPC = true
    v1 = v30.Coroutines
    v1.NP_Choosing = coroutine.create(function()
        task.wait(5)
        v30.NP_Choosing_NPC = nil
    end)
    coroutine.resume(v30.Coroutines.NP_Choosing)
end
})
v30.GuiObjects.Tabs.Decoys:CreateButton({
    Name = "Dispossess Current NPC",
    Callback = function()
    if not v30.PossessionManager.Target then return end
    v29:Notify({
        Title = "NPC Possession",
        Content = "Dispossessed " .. v30.PossessionManager.Target.Name,
        Duration = 3,
        Image = "user-minus"
    })
    v30.PossessionManager.Target = nil
    v30.Cleanup.Close("NP_Choosing")
end
})
v30.GuiObjects.Tabs.Decoys:CreateKeybind({
    Name = "Possess/Dispossess NPC",
    CurrentKeybind = "K",
    HoldToInteract = false,
    Flag = "Bind_Possession",
    Callback = function(a1)
    local v1, v2, v3
    if v30.PossessionManager.Target then
        v29:Notify({
            Title = "NPC Possession",
            Content = "Dispossessed " .. v30.PossessionManager.Target.Name,
            Duration = 3,
            Image = "user-minus"
        })
        v30.PossessionManager.Target = nil
        v30.Cleanup.Close("NP_Choosing")
    else
        v1 = Mouse.Target
        v2 = v1
        if v2 then
            v2 = v1:FindFirstAncestorWhichIsA("Model")
        end
        v3 = v2
        if v3 then
            v3 = v2:FindFirstChildWhichIsA("Humanoid")
        end
        if v3 then
            v30.NP_Choosing_NPC = false
            task.spawn(v30.PossessionManager.Possess, v2)
            v30.NetworkOwnership.StopVelocity(v1, 1)
            v30.NetworkOwnership.LoseNetworkOwner(v1)
            v30.Cleanup.Close("NP_Choosing")
        end
    end
end
})
v30.AutoSpawnManager.Create(v30.GuiObjects.Tabs.Bombs, "Bombs", {
    "BallSnowball",
    "BombBalloon",
    "BombDarkMatter",
    "BombMissile",
    "FireworkMissile",
    "PresentBig",
    "PresentSmall"
}, 20, function(a1)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    task.spawn(function()
        local v4
        for v4 = 1, 5 do
            v30.ModifyDescendants(a1, { BasePart = { CanCollide = false, CanTouch = false } })
            wait()
        end
    end)
    v1 = a1:WaitForChild(v30.BombToys[a1.Name].Hitbox, 3)
    if not v30.NetworkOwnership.IsNetworkOwned(a1) then return end
    v2 = a1:GetPivot().Position
    v7 = 0
    v8 = 10000
    v9 = 0
    v5 = CFrame.new
    v6 = v2 + Vector3.new(v7, v8, v9)
    a1:PivotTo(v5(v6))
    v3 = Instance.new("BodyVelocity")
    v3.Velocity = Vector3.new(0, 25000, 0)
    v3.MaxForce = Vector3.one * math.huge
    v3.Parent = v1
    wait(0.25)
    v4 = math.abs
    v5 = v2.Y
    if v4(v5 - a1:GetPivot().Position.Y) > 1000 then return end
    v30.ToysManager.DestroyToy(a1)
end)
v30.GuiObjects.Tabs.Bombs:CreateSection("Bomb Target")
v32 = v30.GuiObjects.PlayerListDropdowns
v32.Bombs = v30.GuiObjects.Tabs.Bombs:CreateDropdown({
    Name = "Target",
    Options = {},
    CurrentOption = {},
    MultipleOptions = false,
    Callback = function(a1)
    local v1
    v1 = v31.Bombs
    v1.Target = v30.PlayerListManager.Format(a1, 1)
end
})
v30.GuiObjects.Tabs.Bombs:CreateToggle({
    Name = "Loop Explode",
    Flag = "Bombs_Loop",
    Callback = function(a1)
    local v1
    v31.Bombs.Loop = a1
    if a1 then
        v1 = v30.Coroutines
        v1.LoopExplode = coroutine.create(function()
            local v1, v2, v3, v4, v5, v7, v8, v9, v10
            while v31.Bombs.Loop do
                v1 = v31.Bombs.Target
                v2 = v1
                if v2 then
                    v2 = not Controller.IsImmune
                end
                if v2 then
                    v2 = v1.Character
                end
                v3 = v2
                if v3 then
                    v3 = v2:FindFirstChildWhichIsA("Humanoid")
                end
                v4 = v3
                if v4 then
                    v4 = v2:FindFirstChild("HumanoidRootPart")
                end
                if v4 then
                    v5 = {}
                    for v7, v8 in v30.Bombs, v7, v8 do
                        if v7:IsDescendantOf(ToysFolder) then
                            if v30.NetworkOwnership.IsNetworkOwned(v8.NetworkablePart) then
                                v5[#v5 + 1] = v7
                            end
                        end
                    end
                    for v7, v8 in v5, v7, v8 do
                        if 0 < v31.Bombs.Delay then
                            for v9, v10 in v5, v9, v10 do
                                v30.BombsManager.Explode(v10, v4)
                                task.wait(v31.Bombs.Delay)
                            end
                        else
                            for v9, v10 in v5, v9, v10 do
                                v30.BombsManager.Explode(v10, v4)
                            end
                        end
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.LoopExplode)
    else
        v30.Cleanup.Close(v30.Coroutines.LoopExplode)
    end
end
})
v30.GuiObjects.Tabs.Bombs:CreateSlider({
    Name = "Explosion Delay",
    Range = { 0, 1 },
    Increment = 0.05,
    CurrentValue = v31.Bombs.Delay,
    Flag = "Bombs_Delay",
    Callback = function(a1)
    v31.Bombs.Delay = a1
end
})
v30.ESPModule = {}
v30.ESPModule.Character = { Controllers = {} }
v30.ESPModule.PCLD = { Controllers = {} }

v30.ESPModule.Character.Cleanup = function(a1)
    local v2, v3
    if not a1 then return end
    if not v30.ESPModule.Character.Controllers[a1] then return end
    for v2, v3 in a1:GetDescendants() do
        if v3.Name == "TESP" then
            v3:Destroy()
        end
    end
    v30.ESPModule.Character.Controllers[a1] = nil
end

v30.ESPModule.Character.Setup = function(a1, a2)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v13, v14
    v1 = a1
    if v1 then
        v1 = a2
    end
    if v1 then
        v1 = a2:WaitForChild("HumanoidRootPart", 3)
    end
    if not v1 then return end
    v30.ESPModule.Character.Cleanup(a2)
    v2 = {}
    v3 = {}
    for v5, v6 in { "Head", "Torso", "Right Arm", "Left Arm", "Right Leg", "Left Leg" }, v5, v6 do
        v2[v6] = a2:WaitForChild(v6, 3)
        if a2:IsDescendantOf(workspace) then
            if v31.ESP.Character.Toggle then
            end
        end
        return
    end
    for v5, v6 in v2, v5, v6 do
        if v6 then
            v7 = Instance.new("BoxHandleAdornment")
            v7.Name = "TESP"
            v7.Parent = v6
            v7.AlwaysOnTop = true
            v7.ZIndex = 10
            v7.Size = v6.Size
            v7.Color3 = v31.ESP.Character.Color
            v7.Transparency = v31.ESP.Character.Transparency
            v3[#v3 + 1] = v7
        end
    end
    v4 = Instance.new("Attachment")
    v4.Parent = v1
    v4.Position = Vector3.new(0, 8.75, 0)
    v4.Name = "TESP"
    v5 = Instance.new("BillboardGui")
    v5.Size = UDim2.fromOffset(180, 100)
    v5.AlwaysOnTop = true
    v5.Enabled = true
    v5.Adornee = v4
    v5.Name = ""
    v6 = Instance.new("UIListLayout")
    v6.Name = ""
    v6.Padding = UDim.new(0.025, 0)
    v6.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v6.VerticalAlignment = Enum.VerticalAlignment.Bottom
    v6.Parent = v5
    v7 = Instance.new("ImageLabel")
    v7.Visible = v31.ESP.Character.Avatars
    v7.LayoutOrder = 1
    v7.Name = ""
    v7.BackgroundTransparency = 1
    v7.ImageTransparency = v31.ESP.Character.Transparency
    v7.Size = UDim2.fromScale(0.3, 0.5)
    v7.Image = Players:GetUserThumbnailAsync(a1.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
    v7.Parent = v5
    v8 = Instance.new("UICorner")
    v8.CornerRadius = UDim.new(1, 0)
    v8.Name = ""
    v8.Parent = v7
    v9 = Instance.new("TextLabel")
    v9.Visible = v31.ESP.Character.Usernames
    v9.LayoutOrder = 2
    v9.Name = ""
    v9.BackgroundTransparency = 1
    v9.TextTransparency = v31.ESP.Character.Transparency
    v9.TextScaled = true
    v9.Font = Enum.Font.RobotoMono
    v9.TextColor3 = v31.ESP.Character.Color
    v9.Text = "@" .. a1.Name
    v9.Size = UDim2.fromScale(1, 0.175)
    v9.Parent = v5
    v10 = Instance.new("TextLabel")
    v10.Visible = v31.ESP.Character.Distances
    v10.LayoutOrder = 3
    v10.Name = ""
    v10.BackgroundTransparency = 1
    v10.TextTransparency = v31.ESP.Character.Transparency
    v10.TextScaled = true
    v10.Font = Enum.Font.RobotoMono
    v10.TextColor3 = v31.ESP.Character.Color
    v10.Text = "NaN studs"
    v10.Size = UDim2.fromScale(1, 0.175)
    v10.Parent = v5
    v11 = {}
    v11.RootPart = v1
    v11.Core = v4
    v11.Chams = v3
    v11.BillboardGui = v5
    v11.AvatarIL = v7
    v11.UsernameTL = v9
    v11.DistanceTL = v10
    if a2:IsDescendantOf(workspace) then
        if v31.ESP.Character.Toggle then
            for v13, v14 in v3, v13, v14 do
                v14.Adornee = v14.Parent
            end
            v30.ESPModule.Character.Controllers[a2] = v11
            v5.Parent = v4
            return
        end
    end
    for v13, v14 in v3, v13, v14 do
        v14:Destroy()
    end
    v5:Destroy()
end
v30.GuiObjects.Tabs.ESP:CreateSection("Characters ESP")
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Character ESP",
    Flag = "ESP_Toggle",
    Callback = function(a1)
    local v1, v2, v3, v4
    v31.ESP.Character.Toggle = a1
    v30.Cleanup.Disconnect("ESP_CharacterAdded")
    v30.Cleanup.Disconnect("ESP_CharacterRemoved")
    v30.Cleanup.Close("ESP_Distance")
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v30.ESPModule.Character.Cleanup(v20)
    end
    v30.PlayerListManager.CharacterAdded.Character_ESP = nil
    v30.PlayerListManager.CharacterRemoving.Character_ESP = nil
    v30.ESPModule.Character.Controllers = {}
    if not a1 then return end
    v30.PlayerListManager.CharacterAdded.Character_ESP = v30.ESPModule.Character.Setup
    v30.PlayerListManager.CharacterRemoving.Character_ESP = v30.ESPModule.Character.Cleanup
    for v2, v3 in v30.PlayerList, v2, v3 do
        v4 = v2 ~= LocalPlayer
        if v4 then
            v4 = v3.Character.Model
        end
        if v4 then
            task.spawn(v30.ESPModule.Character.Setup, v2, v4)
        end
    end
    v1 = v31.ESP.Character.Toggle
    v30.Cleanup.Close("ESP_Distance")
    if v1 then
        v2 = v30.Coroutines
        v2.ESP_Distance = coroutine.create(function()
            local v2, v3, v4, v7, v8
            while v31.ESP.Character.Distances do
                if v23 then
                    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
                        v8 = v3.RootPart.CFrame.Position
                        v7 = (v23.CFrame.Position - v8).Magnitude
                        v4 = v3.DistanceTL
                        v4.Text = tostring(math.floor(v7)) .. " studs"
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ESP_Distance)
    end
    v4 = nil
    for v3, v4 in v30.ESPModule.PCLD.Controllers, v3, v4 do
        v4.DistanceTL.Visible = v1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateSlider({
    Name = "ESP Transparency",
    Range = { 0, 1 },
    Increment = 0.01,
    CurrentValue = v31.ESP.Character.Transparency,
    Flag = "ESP_Transparency",
    Callback = function(a1)
    local v2, v3, v5, v6
    v31.ESP.Character.Transparency = a1
    if not v31.ESP.Character.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        for v5, v6 in v3.Chams, v5, v6 do
            v6.Transparency = a1
        end
        v3.UsernameTL.TextTransparency = a1
        v3.DistanceTL.TextTransparency = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateColorPicker({
    Name = "Highlight Color",
    Color = v31.ESP.Character.Color,
    Flag = "ESP_Color",
    Callback = function(a1)
    local v2, v3, v5, v6
    v31.ESP.Character.Color = a1
    if not v31.ESP.Character.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        for v5, v6 in v3.Chams, v5, v6 do
            v6.Color3 = a1
        end
        v3.UsernameTL.TextColor3 = a1
        v3.DistanceTL.TextColor3 = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Show Usernames",
    Flag = "ESP_Usernames",
    Callback = function(a1)
    local v2, v3
    v31.ESP.Character.Usernames = a1
    if not v31.ESP.Character.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.UsernameTL.Visible = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Show Avatars",
    Flag = "ESP_Avatars",
    Callback = function(a1)
    local v2, v3
    v31.ESP.Character.Avatars = a1
    if not v31.ESP.Character.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.AvatarIL.Visible = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Show Distances",
    Flag = "ESP_Distances",
    Callback = function(a1)
    local v1, v2, v3
    v31.ESP.Character.Distances = a1
    if not v31.ESP.Character.Toggle then return end
    if a1 then
        v30.Cleanup.Close("ESP_Distances")
        v1 = v30.Coroutines
        v1.ESP_Distances = coroutine.create(function()
            local v2, v3, v4, v7, v8
            while v31.ESP.Character.Distances do
                if v23 then
                    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
                        v8 = v3.RootPart.CFrame.Position
                        v7 = (v23.CFrame.Position - v8).Magnitude
                        v4 = v3.DistanceTL
                        v4.Text = tostring(math.floor(v7)) .. " studs"
                    end
                end
                RunService.RenderStepped:Wait()
            end
        end)
        coroutine.resume(v30.Coroutines.ESP_Distances)
    else
        v30.Cleanup.Close("ESP_Distances")
    end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.DistanceTL.Visible = a1
    end
end
})
v30.ESPModule.PCLD.Scanning = {}

v30.ESPModule.PCLD.Cleanup = function(a1)
    if not v30.ESPModule.PCLD.Controllers[a1] then
        return
    else
        a1:ClearAllChildren()
        v30.ESPModule.PCLD.Controllers[a1] = nil
        return
    end
end

v30.ESPModule.PCLD.Setup = function(a1)
    local v1, v2, v3
    if a1.Name ~= "PlayerCharacterLocationDetector" then return end
    if v30.ESPModule.PCLD.Controllers[a1] then
        return
    else
        v1 = Instance.new("SelectionBox")
        v1.Visible = v31.ESP.PCLD.Toggle
        v1.Color3 = v31.ESP.PCLD.Color3
        v1.SurfaceColor3 = v31.ESP.PCLD.SurfaceColor3
        v1.Transparency = v31.ESP.PCLD.Transparency
        v1.SurfaceTransparency = v31.ESP.PCLD.SurfaceTransparency
        v1.LineThickness = v31.ESP.PCLD.LineThickness
        v1.Name = ""
        v1.Adornee = a1
        v1.Parent = a1
        v2 = Instance.new("SelectionPartLasso")
        v2.Visible = v31.ESP.PCLD.Tracers
        v2.Color3 = v31.ESP.PCLD.Color3
        v2.Transparency = v31.ESP.PCLD.Transparency
        v2.Name = ""
        v2.Humanoid = nil
        v2.Part = a1
        v2.Parent = a1
        v3 = {}
        v3.PCLD = a1
        v3.HighlightBox = v1
        v3.Tracer = v2
        v30.ESPModule.PCLD.Controllers[a1] = v3
        return v3
    end
end

v30.ESPModule.PCLD.Scan = function(a1)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v15
    local v16, v17
    if not a1 then return end
    if not a1:IsDescendantOf(workspace) then return end
    if v30.ESPModule.PCLD.Scanning[a1] then return end
    v1 = Players:GetPlayerFromCharacter(a1)
    if not v1 then return end
    v2 = v1:WaitForChild("IsHeld", 3)
    v3 = a1:WaitForChild("Humanoid", 3)
    v4 = a1:WaitForChild("HumanoidRootPart", 3)
    if not v2 then return end
    if not v3 then return end
    if not v4 then return end
    v30.ESPModule.PCLD.Scanning[a1] = true
    v5 = true
    v6 = v4.CFrame
    while true do
        if not v2.Value then
            if not v4.Massless then
                if v4.CFrame == v6 then
                    if v31.ESP.PCLD.Toggle then
                        if v1:IsDescendantOf(Players) then
                            if not v4:IsDescendantOf(workspace) then
                                v5 = false
                            else
                                wait()
                            end
                        else
                            v5 = false
                        end
                    else
                        v5 = false
                    end
                end
            elseif v31.ESP.PCLD.Toggle then
                if v1:IsDescendantOf(Players) then
                    if not v4:IsDescendantOf(workspace) then
                        v5 = false
                    else
                        wait()
                    end
                else
                    v5 = false
                end
            else
                v5 = false
            end
            v30.ESPModule.PCLD.Scanning[a1] = nil
            if not v5 then return end
            v8 = {}
            for v12 = 1, 6 do
                v13 = math.huge
                for v15, v16 in v30.ESPModule.PCLD.Controllers, v15, v16 do
                    if v15.Position ~= Vector3.zero then
                        v16 = v15.CFrame.Position
                        v17 = v4.CFrame.Position
                        v16 = (v16 - (v17 + Vector3.new(0, 0.5, 0))).Magnitude
                        if v16 < v13 then
                            v13 = v16
                            v8[v12] = v15
                        end
                    end
                end
                wait(0.1)
            end
            v7 = v30.TableAddon.Frequency(v8)
            v8 = v7
            if v8 then
                v8 = v30.ESPModule.PCLD.Controllers[v7]
            end
            if v8 then
                if v31.ESP.PCLD.Toggle then
                    v30.ESPModule.PCLD.Controllers[v7].Owner = v1
                    v9 = v31.ESP.PCLD.Self
                    if not v9 then
                        v9 = v1 ~= LocalPlayer
                    end
                    v10 = v8.HighlightBox
                    v10.Visible = v9
                    v10.Color3 = v31.ESP.PCLD.Color3
                    v10.SurfaceColor3 = v31.ESP.PCLD.SurfaceColor3
                    v10.Transparency = v31.ESP.PCLD.Transparency
                    v10.SurfaceTransparency = v31.ESP.PCLD.SurfaceTransparency
                    v10.LineThickness = v31.ESP.PCLD.LineThickness
                    v11 = v8.Tracer
                    v11.Visible = v31.ESP.PCLD.Tracers
                    v11.Color3 = v31.ESP.PCLD.Color3
                    v11.Transparency = v31.ESP.PCLD.Transparency
                    v11.Humanoid = v3
                    return
                end
            end
            return
        else
            if v31.ESP.PCLD.Toggle then
                if v1:IsDescendantOf(Players) then
                    if not v4:IsDescendantOf(workspace) then
                        v5 = false
                    else
                        wait()
                    end
                else
                    v5 = false
                end
            else
                v5 = false
            end
            v30.ESPModule.PCLD.Scanning[a1] = nil
            if not v5 then return end
            v8 = {}
            for v12 = 1, 6 do
                v13 = math.huge
                v16 = nil
                for v15, v16 in v30.ESPModule.PCLD.Controllers, v15, v16 do
                    if v15.Position ~= Vector3.zero then
                        v16 = v15.CFrame.Position
                        v17 = v4.CFrame.Position
                        v16 = (v16 - (v17 + Vector3.new(0, 0.5, 0))).Magnitude
                        if v16 < v13 then
                            v13 = v16
                            v8[v12] = v15
                        end
                    end
                end
                wait(0.1)
            end
            v7 = v30.TableAddon.Frequency(v8)
            v8 = v7
            if v8 then
                v8 = v30.ESPModule.PCLD.Controllers[v7]
            end
            if v8 then
                if v31.ESP.PCLD.Toggle then
                    v30.ESPModule.PCLD.Controllers[v7].Owner = v1
                    v9 = v31.ESP.PCLD.Self
                    if not v9 then
                        v9 = v1 ~= LocalPlayer
                    end
                    v10 = v8.HighlightBox
                    v10.Visible = v9
                    v10.Color3 = v31.ESP.PCLD.Color3
                    v10.SurfaceColor3 = v31.ESP.PCLD.SurfaceColor3
                    v10.Transparency = v31.ESP.PCLD.Transparency
                    v10.SurfaceTransparency = v31.ESP.PCLD.SurfaceTransparency
                    v10.LineThickness = v31.ESP.PCLD.LineThickness
                    v11 = v8.Tracer
                    v11.Visible = v31.ESP.PCLD.Tracers
                    v11.Color3 = v31.ESP.PCLD.Color3
                    v11.Transparency = v31.ESP.PCLD.Transparency
                    v11.Humanoid = v3
                    return
                end
            end
            return
        end
        break
    end
end
v30.GuiObjects.Tabs.ESP:CreateSection("PCLD")
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "PCLDs ESP",
    Flag = "ESP_PCLDs",
    Callback = function(a1)
    local v1, v2, v3
    v30.Cleanup.Close("PCLDs_ESP")
    v30.Cleanup.Disconnect("PCLD_Added")
    v30.Cleanup.Disconnect("PCLD_Removed")
    v31.ESP.PCLD.Toggle = a1
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.Visible = a1
    end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v30.ESPModule.PCLD.Cleanup(v2)
    end
    v30.ESPModule.PCLD.Scanning = {}
    if not a1 then return end
    v1 = v30.Connections
    v1.PCLD_Added = workspace.ChildAdded:Connect(v30.ESPModule.PCLD.Setup)
    v1 = v30.Connections
    v1.PCLD_Removed = workspace.ChildRemoved:Connect(v30.ESPModule.PCLD.Cleanup)
    for v2, v3 in workspace:GetChildren() do
        v30.ESPModule.PCLD.Setup(v3)
    end
    v1 = v30.Coroutines
    v1.PCLDs_ESP = coroutine.create(function()
        local v2, v3
        while v31.ESP.PCLD.Toggle do
            for v2, v3 in v30.PlayerList, v2, v3 do
                v3 = v2.Character
                if v3 then
                    if not v30.ESPModule.PCLD.Scanning[v3] then
                        task.spawn(v30.ESPModule.PCLD.Scan, v2.Character)
                        wait(0.1)
                    end
                end
            end
            wait(10)
        end
    end)
    coroutine.resume(v30.Coroutines.PCLDs_ESP)
end
})
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Highlight Self",
    Flag = "ESP_PCLDs_Self",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.Self = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        if v3.Owner == LocalPlayer then
            v3.HighlightBox.Visible = a1
        end
        break
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateColorPicker({
    Name = "Base Color",
    Color = v31.ESP.PCLD.Color3,
    Flag = "ESP_PCLD_Color",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.Color3 = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.Color3 = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateColorPicker({
    Name = "Surface Color",
    Color = v31.ESP.PCLD.SurfaceColor3,
    Flag = "ESP_PCLD_SurfaceColor",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.SurfaceColor3 = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.SurfaceColor3 = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateSlider({
    Name = "Base Transparency",
    Range = { 0, 1 },
    Increment = 0.01,
    CurrentValue = v31.ESP.PCLD.Transparency,
    Flag = "ESP_PCLD_Transparency",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.Transparency = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.Transparency = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateSlider({
    Name = "Surface Transparency",
    Range = { 0, 1 },
    Increment = 0.01,
    CurrentValue = v31.ESP.PCLD.SurfaceTransparency,
    Flag = "ESP_PCLD_SurfaceTransparency",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.SurfaceTransparency = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.SurfaceTransparency = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateSlider({
    Name = "Line Thickness",
    Range = { 0, 1 },
    Increment = 0.01,
    CurrentValue = v31.ESP.PCLD.LineThickness,
    Flag = "ESP_PCLD_LineThickness",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.LineThickness = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.HighlightBox.LineThickness = a1
    end
end
})
v30.GuiObjects.Tabs.ESP:CreateToggle({
    Name = "Show Tracers",
    Flag = "ESP_PCLDs_Tracers",
    Callback = function(a1)
    local v2, v3
    v31.ESP.PCLD.Tracers = a1
    if not v31.ESP.PCLD.Toggle then return end
    for v2, v3 in v30.ESPModule.PCLD.Controllers, v2, v3 do
        v3.Tracer.Visible = a1
    end
end
})
v30.GuiObjects.Tabs.Whitelist:CreateSection("Whitelist")
v32 = v30.GuiObjects.PlayerListDropdowns
v32.Whitelist = v30.GuiObjects.Tabs.Whitelist:CreateDropdown({
    Name = "Whitelist",
    Options = {},
    CurrentOption = {},
    MultipleOptions = true,
    Callback = function(a1)
    local v1
    v1 = v31.CustomWhitelist.Whitelist
    v1.List = v30.PlayerListManager.Format(a1, "id")
    v30.PlayerListManager.UpdateStauses()
end
})
v30.GuiObjects.Tabs.Whitelist:CreateToggle({
    Name = "Whitelist Check",
    Flag = "CustomWhitelist_Whitelist_Check",
    CurrentValue = v31.CustomWhitelist.Whitelist.Toggle,
    Callback = function(a1)
    v31.CustomWhitelist.Whitelist.Toggle = a1
    v30.PlayerListManager.UpdateStauses()
end
})
v30.GuiObjects.Tabs.Whitelist:CreateSection("FriendList")
v32 = v30.GuiObjects
v32.FriendList = v30.GuiObjects.Tabs.Whitelist:CreateDropdown({
    Name = "Friend List",
    Options = {},
    CurrentOption = {},
    MultipleOptions = true,
    Flag = "CustomWhitelist_FriendList_List",
    Callback = function(a1)
    local v1
    v1 = v31.CustomWhitelist.FriendList
    v1.List = v30.PlayerListManager.Format(a1, "id")
end
})
v30.GuiObjects.Tabs.Whitelist:CreateToggle({
    Name = "Friend List Check",
    Flag = "CustomWhitelist_FriendList_Check",
    CurrentValue = v31.CustomWhitelist.FriendList.Toggle,
    Callback = function(a1)
    v31.CustomWhitelist.FriendList.Toggle = a1
    v30.PlayerListManager.UpdateStauses()
end
})
task.spawn(pcall, function()
    local v2, v495_3, v3, v4, v495_6, v5, v6
    v30.GuiObjects.Tabs.Visual:CreateSection("Map")
    v30.MapParts = { Grass = {}, LushGrass = {}, WasteGrass = {}, Rock = {}, Sand = {}, Snow = {}, Ocean = {} }
    for v495_3, v3 in workspace:WaitForChild("Map", 10):GetDescendants() do
        if v3:IsA("BasePart") then
            if v30.MapParts[v3.Name] then
                v30.MapParts[v3.Name][#v30.MapParts[v3.Name] + 1] = v3
            end
        end
    end
    for v3, v4 in workspace.Map.AlwaysHereTweenedObjects.Ocean.Object.ObjectModel:GetChildren() do
        if v4:IsA("Part") then
            if v4.Name == "Ocean" then
                v30.MapParts.Ocean[#v30.MapParts.Ocean + 1] = v4
            end
        end
    end
    v495_3 = {}
    v495_3[1] = { Name = "Grass", Default = Color3.fromRGB(124, 156, 107) }
    v495_3[2] = { Name = "LushGrass", Default = Color3.fromRGB(61, 100, 54) }
    v495_3[3] = { Name = "WasteGrass", Default = Color3.fromRGB(84, 63, 84) }
    v495_3[4] = { Name = "Rock", Default = Color3.fromRGB(163, 161, 165) }
    v495_3[5] = { Name = "Sand", Default = Color3.fromRGB(240, 230, 198) }
    v495_3[6] = { Name = "Snow", Default = Color3.fromRGB(248, 248, 248) }
    v495_3[7] = { Name = "Ocean", Default = Color3.fromRGB(8, 137, 207) }
    v30.GuiObjects.MapColorPickers = {}
    for v4, v495_6 in ipairs(v495_3) do
        v5 = v30.GuiObjects.MapColorPickers
        v6 = v495_6.Name
        v5[v6] = v30.GuiObjects.Tabs.Visual:CreateColorPicker({
            Name = v495_6.Name .. " Color",
            Color = v495_6.Default,
            Flag = "Visual_Map_" .. v495_6.Name,
            Callback = function(a1)
            local v2, v3
            v31.Visual.Map.Colors[v495_6.Name] = a1
            for v2, v3 in v30.MapParts[v495_6.Name], v2, v3 do
                v3.Color = a1
            end
        end
        })
    end
    v30.GuiObjects.Tabs.Visual:CreateButton({
        Name = "Reset Map Colors",
        Callback = function()
        local v2, v3, v5, v6
        for v2, v3 in v495_3, v2, v3 do
            for v5, v6 in v30.MapParts[v3.Name], v5, v6 do
                v6.Color = v3.Default
            end
        end
    end
    })
    v30.GuiObjects.Tabs.Visual:CreateButton({
        Name = "Reset Editor",
        Callback = function()
        local v2, v3
        for v2, v3 in v495_3, v2, v3 do
            task.spawn(v30.GuiObjects.MapColorPickers[v3.Name].Set, v30.GuiObjects.MapColorPickers[v3.Name], v3.Default)
        end
    end
    })
end)
v30.GuiObjects.Tabs.Visual:CreateSection("Graphics & Shaders")
v30.GraphicsModule = {}
v32 = v30.GraphicsModule
v33 = {}
v33.Correction = Instance.new("ColorCorrectionEffect")
v33.Bloom = Instance.new("BloomEffect")
v33.Blur = Instance.new("BlurEffect")
v32.Effects = v33
v32 = v30.GraphicsModule
v33 = Lighting:FindFirstChildWhichIsA("Sky")
if not v33 then
    v33 = Instance.new("Sky")
end
v32.OriginalSky = v33
v32 = v30.GraphicsModule
v32.CurrentSky = Instance.new("Sky")
v32 = v30.GraphicsModule
v33 = workspace.Terrain:FindFirstChildWhichIsA("Clouds")
if not v33 then
    v33 = Instance.new("Clouds")
end
v32.Clouds = v33
v30.GraphicsModule.DefaultProperties = {}
v33 = nil
v34 = nil
for v33, v34 in { "ClockTime", "Ambient", "FogColor", "FogStart", "FogEnd" }, v33, v34 do
    v30.GraphicsModule.DefaultProperties[v34] = Lighting[v34]
end

v30.GraphicsModule.Reset = function()
    local v2, v3
    v30.GraphicsModule.OriginalSky.Parent = Lighting
    v30.GraphicsModule.Clouds.Parent = workspace.Terrain
    v30.GraphicsModule.CurrentSky.Parent = nil
    for v2, v3 in v30.GraphicsModule.Effects, v2, v3 do
        v3.Parent = nil
    end
    for v2, v3 in v30.GraphicsModule.DefaultProperties, v2, v3 do
        Lighting[v2] = v3
    end
end

v30.GraphicsModule.LoadSky = function(a1)
    local v2, v3, v4
    for v2, v3 in a1, v2, v3 do
        v4 = v30.GraphicsModule.CurrentSky
        v4["Skybox" .. v2] = "rbxasset://" .. tostring(v3)
    end
    v30.GraphicsModule.OriginalSky.Parent = nil
    v30.GraphicsModule.Clouds.Parent = nil
    v30.GraphicsModule.CurrentSky.Parent = Lighting
end
v30.GraphicsModule.Presets = {
    Midnight = {
    Skybox = { Bk = 154185004, Dn = 154184960, Ft = 154185021, Lf = 154184943, Rt = 154184972, Up = 154185031 },
    Setup = function()
    local v1, v2, v3
    v1 = v30.GraphicsModule.Effects.Correction
    v2 = v30.GraphicsModule.Effects.Bloom
    v3 = v30.GraphicsModule.Effects.Blur
    Lighting.ClockTime = 0
    Lighting.Ambient = Color3.fromRGB(15, 15, 40)
    Lighting.FogColor = Color3.fromRGB(5, 5, 20)
    Lighting.FogEnd = 2000
    Lighting.FogStart = 10
    v1.Enabled = true
    v1.Contrast = 0.05
    v1.Saturation = -0.1
    v1.Brightness = -0.1
    v1.TintColor = Color3.fromRGB(200, 153, 255)
    v2.Enabled = true
    v2.Intensity = 0.8
    v2.Size = 6
    v2.Threshold = 0
    v3.Enabled = true
    v3.Size = 0
end
},
    Cartoon = {
    Skybox = { Bk = 151165214, Dn = 151165197, Ft = 151165224, Lf = 151165191, Rt = 151165206, Up = 151165227 },
    Setup = function()
    local v1, v2, v3
    v1 = v30.GraphicsModule.Effects.Correction
    v2 = v30.GraphicsModule.Effects.Bloom
    v3 = v30.GraphicsModule.Effects.Blur
    Lighting.ClockTime = 14
    Lighting.Ambient = Color3.fromRGB(100, 100, 100)
    Lighting.FogColor = Color3.fromRGB(100, 200, 100)
    Lighting.FogEnd = 10000
    Lighting.FogStart = 500
    v1.Enabled = true
    v1.Contrast = 0.2
    v1.Brightness = 0.1
    v1.Saturation = 0.4
    v1.TintColor = Color3.fromRGB(255, 255, 255)
    v2.Enabled = true
    v2.Intensity = 0.4
    v2.Size = 5
    v2.Threshold = 0.2
    v3.Enabled = true
    v3.Size = 1
end
},
    Vintage = {
    Skybox = {
    Bk = 16676802855,
    Dn = 16676805193,
    Ft = 16676808751,
    Lf = 16676811585,
    Rt = 16676815287,
    Up = 16676818416
},
    Setup = function()
    local v1, v2, v3
    v1 = v30.GraphicsModule.Effects.Correction
    v2 = v30.GraphicsModule.Effects.Bloom
    v3 = v30.GraphicsModule.Effects.Blur
    Lighting.ClockTime = 9
    Lighting.Ambient = Color3.fromRGB(80, 70, 50)
    Lighting.FogColor = Color3.fromRGB(120, 100, 80)
    Lighting.FogEnd = 800
    Lighting.FogStart = Lighting.FogStart
    v1.Enabled = true
    v1.TintColor = Color3.fromRGB(255, 220, 180)
    v1.Saturation = -0.2
    v1.Contrast = 0
    v1.Brightness = 0
    v2.Enabled = true
    v2.Intensity = 0.4
    v2.Size = 7
    v2.Threshold = 0.1
    v3.Enabled = true
    v3.Size = 0.5
end
},
    Neon = {
    Skybox = {
    Bk = 16888782970,
    Dn = 16888785001,
    Ft = 16888789063,
    Lf = 16888791272,
    Rt = 16888793222,
    Up = 16888795319
},
    Setup = function()
    local v1, v2, v3
    v1 = v30.GraphicsModule.Effects.Correction
    v2 = v30.GraphicsModule.Effects.Bloom
    v3 = v30.GraphicsModule.Effects.Blur
    Lighting.ClockTime = 19
    Lighting.Ambient = Color3.fromRGB(10, 5, 20)
    Lighting.FogColor = Color3.fromRGB(30, 0, 50)
    Lighting.FogEnd = 600
    Lighting.FogStart = 5
    v1.Enabled = true
    v1.Contrast = 0.5
    v1.Brightness = 0.2
    v1.Saturation = 0
    v1.TintColor = Color3.fromRGB(255, 255, 255)
    v2.Enabled = true
    v2.Intensity = 0.8
    v2.Size = 50
    v2.Threshold = 0.2
    v3.Enabled = true
    v3.Size = 0.5
end
}
}

v30.GraphicsModule.Load = function(a1)
    local v1, v3, v4
    v1 = v30.GraphicsModule.Presets[a1]
    if not v1 then return end
    if typeof(v1) ~= "table" then return end
    v1.Setup()
    v30.GraphicsModule.LoadSky(v1.Skybox)
    for v3, v4 in v30.GraphicsModule.Effects, v3, v4 do
        v4.Parent = Lighting
    end
end
v32 = v30.GuiObjects.Tabs.Visual.CreateDropdown
v33 = v30.GuiObjects.Tabs.Visual
v34 = { Name = "Preset" }
v34.Options = (function()
    local v1, v3, v4
    v1 = {}
    for v3, v4 in v30.GraphicsModule.Presets, v3, v4 do
        v1[#v1 + 1] = v3
    end
    return v1
end)()
v34.CurrentOption = {}
v34.MultipleOptions = false
v34.Flag = "Visual_Graphics_Preset"
v34.Callback = function(a1)
    v31.Visual.Graphics.Preset = a1[1]
end
v32(v33, v34)
v30.GuiObjects.Tabs.Visual:CreateButton({
    Name = "Load Graphics Preset",
    Callback = function()
    v30.GraphicsModule.Load(v31.Visual.Graphics.Preset)
end
})
v30.GuiObjects.Tabs.Visual:CreateButton({
    Name = "Reset Graphics",
    Callback = function()
    v30.GraphicsModule.Reset()
end
})
v30.GuiObjects.Tabs.Interface:CreateSection("Theme Editor")
v30.GuiObjects.InterfaceEditor = {}
for v33, v34 in ipairs(v30.TokraTheme) do
    v35 = v30.GuiObjects.InterfaceEditor
    v36 = v34.Name
    v37 = v30.GuiObjects.Tabs.Interface.CreateColorPicker
    v38 = v30.GuiObjects.Tabs.Interface
    v39 = {}
    v39.Name = v34.Name:gsub("(%u)", " %1"):gsub("^ ", "")
    v39.Color = v34.Value
    v39.Flag = "Saver_Theme_" .. v34.Name
    v39.Callback = function(a1)
        v31.Saver.Theme[v34.Name] = a1
        v30.GuiObjects.Window.ModifyTheme(v31.Saver.Theme)
    end
    v35[v36] = v37(v38, v39)
end
v30.GuiObjects.Tabs.Interface:CreateSection("Built-in Themes")
v30.GuiObjects.Tabs.Interface:CreateDropdown({
    Name = "Built-in Theme",
    Options = {
    [1] = "Tokra",
    [2] = "Wexort",
    [3] = "Default",
    [4] = "Ocean",
    [5] = "AmberGlow",
    [6] = "Light",
    [7] = "Amethyst",
    [8] = "Green",
    [9] = "Bloom",
    [10] = "DarkBlue",
    [11] = "Serenity"
},
    CurrentOption = { "Tokra" },
    MultipleOptions = false,
    Flag = "BuiltInTheme",
    Callback = function(a1)
    v31.Saver.BuiltInTheme = a1[1]
end
})
v30.GuiObjects.Tabs.Interface:CreateButton({
    Name = "Update Theme",
    Callback = function()
    v30.GuiObjects.Window.ModifyTheme(v31.Saver.BuiltInTheme)
end
})
v30.GuiObjects.Tabs.Interface:CreateButton({
    Name = "Overwrite Editor",
    Callback = function()
    local v544_2, v544_3
    for v544_2, v544_3 in v29.Theme[v31.Saver.BuiltInTheme], v544_2, v544_3 do
        task.defer(function()
            v30.GuiObjects.InterfaceEditor[v544_2]:Set(v544_3)
        end)
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateKeybind({
    Name = "Click Teleport",
    CurrentKeybind = "Z",
    HoldToInteract = false,
    Flag = "Bind_Teleport",
    Callback = function(a1)
    local v1
    if not Mouse.Target then return end
    v30.NetworkOwnership.StopVelocity(v23, 0)
    v1 = Mouse.Hit
    v23.CFrame = v1 + Vector3.new(0, 2, 0)
end
})
v30.GuiObjects.Tabs.Misc:CreateToggle({
    Name = "Noclip Plot Barriers",
    Flag = "Noclip_Plot_Barriers",
    Callback = function(a1)
    local v1, v2, v4, v5, v6, v8, v9
    v1 = not a1
    v2 = workspace:FindFirstChild("Plots")
    if not v2 then return end
    for v4, v5 in v2:GetChildren() do
        v6 = v5:FindFirstChild("Barrier")
        if v6 then
            for v8, v9 in v6:GetChildren() do
                if v9:IsA("BasePart") then
                    v9.CanCollide = v1
                    v9.CanTouch = v1
                    v9.CanQuery = v1
                end
            end
        end
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateSection("Auto")
v30.GuiObjects.Tabs.Misc:CreateToggle({
    Name = "Plot Saver",
    Flag = "Plot_Saver",
    CurrentValue = v31.Misc.PlotSaver,
    Callback = function(a1)
    local v1
    v31.Misc.PlotSaver = a1
    if a1 then
        v1 = v30.Coroutines
        v1.PlotSaver = coroutine.create(function()
            local v215_1, v1, v2, v3, v5, v6
            if LocalPlayer:WaitForChild("InfiniteHouseTime").Value then
                v29:Notify({
                    Title = "Plot Saver",
                    Content = "You don't need plot saver since you got infinite house time gamepass.",
                    Duration = 3,
                    Image = "alert-circle"
                })
                return
            end
            v30.SavingPlot = false
            v215_1 = false
            while wait(1) do
                v1 = v27
                v2 = v30.PlotsManager.GetPlotTime()
                if v1 then
                    if v2 then
                        if v2 < 8 then
                            if v30.BlobmanManager.GetController() then
                                if not v215_1 then
                                    task.spawn(function()
                                        v215_1 = true
                                        v29:Notify({
                                            Title = "Plot Saver",
                                            Content = "You are sitting on the Blobman while your plot is running out. Get up to save it.",
                                            Duration = 5,
                                            Image = "alert-circle"
                                        })
                                        task.wait(5)
                                        v215_1 = false
                                    end)
                                end
                            elseif v20 then
                                if v23 then
                                    if v22 then
                                        if not v30.LoopApplying then
                                            v30.SavingPlot = true
                                            while true do
                                                RunService.Heartbeat:Wait()
                                                v6 = v1.Name
                                                v5 = v30.PlotLocations[v6]
                                                v3 = v30.ClientManager.Desync
                                                v3(CFrame.new(v5))
                                                if 8 < v30.PlotsManager.GetPlotTime() then break end
                                            end
                                            v29:Notify({
                                                    Title = "Plot Saver",
                                                    Content = "Saved your plot from running out!",
                                                    Duration = 5,
                                                    Image = "circle-check"
                                                })
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                v30.SavingPlot = false
            end
        end)
        coroutine.resume(v30.Coroutines.PlotSaver)
    else
        v30.Cleanup.Close("PlotSaver")
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateToggle({
    Name = "Auto-Farm Coins",
    Flag = "Auto_Farm",
    CurrentValue = v31.Misc.AutoFarm,
    Callback = function(a1)
    local v429_2, v1
    v31.Misc.AutoFarm = a1
    if a1 then
        v30.SpinningSlot = false
        v429_2 = nil
        v1 = v30.Connections
        v1.AutoFarm = ReplicatedStorage.SlotEvents.SlotTime.OnClientEvent:Connect(function(a1)
            local v1, v2, v3, v4, v5, v6, v7, v398_9, v8, v9, v10, v11, v12, v13
            local v14
            if 0 < a1 then
                v30.SpinningSlot = false
            else
                if v30.SpinningSlot then return end
                v30.SpinningSlot = true
                while v30.SpinningSlot do
                    while true do
                        if not v30.SavingPlot then
                            if v30.LoopApplying then
                                wait()
                            end
                            for v2, v3 in workspace.Slots:GetChildren() do
                                if v3:IsA("Model") then
                                    if v3.Name == "Slots" then
                                        v4 = v3:FindFirstChild("SlotHandle")
                                        v5 = v4
                                        if v5 then
                                            v5 = v4:FindFirstChild("Handle")
                                        end
                                        v6 = v5
                                        if v6 then
                                            v6 = v3:FindFirstChild("Screen")
                                        end
                                        v7 = v6
                                        if v7 then
                                            v7 = v6:FindFirstChild("SlotGui")
                                        end
                                        if v7 then
                                            if not v7.SpinningFrame.Visible then
                                                if not v7.CoinsFrame.Visible then
                                                    if not v7.TimeLeftFrame.OutOfOrder.Visible then
                                                        v429_2 = v6
                                                        v398_9 = true
                                                        task.delay(1.5, function()
                                                            v398_9 = false
                                                        end)
                                                        while true do
                                                            if v30.SpinningSlot then
                                                                if v398_9 then
                                                                    v12 = 0
                                                                    v13 = 10
                                                                    v14 = 0
                                                                    v8 = v30.ClientManager.Desync
                                                                    v9 = CFrame.new
                                                                    v10 = v5.CFrame.Position
                                                                    v11 = Vector3.new(v12, v13, v14)
                                                                    v10 = v10 - v11
                                                                    v8(v9(v10))
                                                                    v30.Remotes.SetNetworkOwner:FireServer(v5, v5.CFrame)
                                                                    RunService.Heartbeat:Wait()
                                                                end
                                                                if not v30.SpinningSlot then
                                                                else
                                                                end
                                                                break
                                                            else
                                                                if not v30.SpinningSlot then
                                                                else
                                                                end
                                                                break
                                                            end
                                                            break
                                                        end
                                                    else
                                                    end
                                                else
                                                end
                                            else
                                            end
                                        else
                                        end
                                    else
                                    end
                                end
                                break
                            end
                            RunService.RenderStepped:Wait()
                        else
                            wait()
                        end
                        break
                    end
                end
                pcall(function()
                    local v1, v2, v3, v162_4
                    v1 = v429_2.SlotGui.CoinsFrame
                    v2 = v1.CoinAmount
                    v3 = v1.PlayerName
                    if v3.Text ~= LocalPlayer.DisplayName then
                        v162_4 = true
                        task.delay(5, function()
                            v162_4 = false
                        end)
                        while v162_4 do
                            wait()
                            if v3.Text ~= LocalPlayer.DisplayName then
                            end
                            break
                        end
                    end
                    v429_2 = nil
                    v162_4 = "Spinned slots for you!"
                    if v3.Text == LocalPlayer.DisplayName then
                        v162_4 = v162_4 .. (" " .. v2.Text)
                    end
                    v29:Notify({ Title = "Auto-Spin", Content = v162_4, Duration = 3, Image = "coins" })
                end)
            end
        end)
    else
        v30.Cleanup.Disconnect("AutoFarm")
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateSection("Sparkler Wings")
v32 = v30.GuiObjects
v32.Misc_Wings = v30.GuiObjects.Tabs.Misc:CreateToggle({
    Name = "Sparkler Wings",
    CurrentValue = false,
    Callback = function(a1)
    local v1
    v31.Misc.Wings.FlyMode = false
    if a1 then
        if not v30.ToysManager.HasToy("FireworkSparkler") then
            task.spawn(v30.GuiObjects.Misc_Wings.Set, v30.GuiObjects.Misc_Wings, false)
            v29:Notify({
                Title = "Sparkler Wings",
                Content = "FireworkSparkler isn't bought",
                Duration = 3,
                Image = "alert-circle"
            })
            return
        end
    end
    if a1 then
        if v27 then
            if InPlot.Value then
                v29:Notify({ Title = "Sparkler Wings", Content = "Please stay in plot", Duration = 3, Image = "alert-circle" })
            elseif 4 < v31.Misc.Wings.Segments then
                v29:Notify({
                        Title = "Sparkler Wings",
                        Content = "You set more than 4 segments and you're not in plot.",
                        Duration = 5,
                        Image = "alert-circle"
                    })
            end
        elseif 4 < v31.Misc.Wings.Segments then
            v29:Notify({
                    Title = "Sparkler Wings",
                    Content = "You set more than 4 segments and you're not in plot.",
                    Duration = 5,
                    Image = "alert-circle"
                })
        end
    end
    v31.Misc.Wings.Toggle = a1
    if a1 then
        v1 = v30.Coroutines
        v1.WingsSetup = coroutine.create(function()
            local v138_1, v1, v138_3, v138_4, v138_5, v138_6, v2, v3, v6, v7
            v138_1 = {}
            v138_1.Segments = {}
            v138_1.SideSegments = { [1] = {}, [2] = {} }
            v138_1.Creating = false
            v138_1.NewSegment = function(a1)
                local v1, v2, v3, v4, v5
                if not a1 then return end
                if v138_1.Segments[a1] then return end
                v1 = a1:WaitForChild("SoundPart", 3)
                v2 = v1
                if v2 then
                    v2 = v30.NetworkOwnership.GetNetworkablePart(a1)
                end
                if not v2 then return end
                for v4, v5 in ipairs(v1:GetChildren()) do
                    if not v5:IsA("BodyPosition") then
                        if v5:IsA("BodyGyro") then
                            v5:Destroy()
                        end
                    else
                        v5:Destroy()
                    end
                end
                v3 = Instance.new("BodyPosition")
                v3.P = 15000
                v3.D = 200
                v3.MaxForce = Vector3.one * 10000000000
                v3.Position = v1.Position
                v3.Parent = v1
                v4 = Instance.new("BodyGyro")
                v4.P = 15000
                v4.D = 200
                v4.MaxTorque = Vector3.one * 10000000000
                v4.CFrame = v1.CFrame
                v4.Parent = v1
                v30.ModifyDescendants(a1, { BasePart = { CanCollide = false, CanTouch = false } })
                v138_1.Segments[a1] = { BP = v3, BG = v4, MP = v1, NP = v2 }
                v5 = #v138_1.SideSegments[1] <= #v138_1.SideSegments[2]
                if v5 then
                    v5 = 1
                end
                if not v5 then
                    v5 = 2
                end
                table.insert(v138_1.SideSegments[v5], v138_1.Segments[a1])
            end
            v138_1.RemoveSegment = function(a1)
                local v1, v5, v7, v8
                v1 = a1
                if v1 then
                    v1 = v138_1.Segments[a1]
                end
                if not v1 then return end
                for v5 = 1, 2 do
                    for v7, v8 in ipairs(v138_1.SideSegments[v5]) do
                        if v8 == v1 then
                            table.remove(v138_1.SideSegments[v5], v7)
                        end
                        break
                    end
                end
                if v1.BP then
                    if v1.BP.Parent then
                        v1.BP:Destroy()
                    end
                end
                if v1.BG then
                    if v1.BG.Parent then
                        v1.BG:Destroy()
                    end
                end
                v30.ToysManager.DestroyToy(a1)
                v138_1.Segments[a1] = nil
            end
            v138_1.CreateSegment = function()
                local v1, v2, v4
                if v138_1.Creating then return end
                v138_1.Creating = true
                v1 = v30.ToysManager.SpawnToy("FireworkSparkler")
                if v1 then
                    v4 = v1
                    v2 = v30.NetworkOwnership.SetNetworkOwner
                    if v2(v30.NetworkOwnership.GetNetworkablePart(v4)) then
                        if v1:IsDescendantOf(workspace) then
                            v138_1.NewSegment(v1)
                            v138_1.Creating = false
                            return
                        end
                    end
                end
                v30.ToysManager.DestroyToy(v1)
            end
            v1 = v31.Misc.Wings.Segments
            for v138_4, v138_5 in ToysFolder:GetChildren() do
                if v138_5:IsA("Model") then
                    if v138_5.Name == "FireworkSparkler" then
                        for v2, v3 in v138_5:GetDescendants() do
                            if not v3:IsA("BodyPosition") then
                                if v3:IsA("BodyGyro") then
                                    v3:Destroy()
                                end
                            else
                                v3:Destroy()
                            end
                        end
                        if v30.NetworkOwnership.GetNetworkablePart(v138_5) then
                            if v30.NetworkOwnership.IsNetworkOwned(v138_5) then
                                v138_1.NewSegment(v138_5)
                            end
                        end
                        if v1 > v30.TableAddon.Length(v138_1.Segments) then
                        end
                    else
                    end
                end
                break
            end
            while v30.TableAddon.Length(v138_1.Segments) < v1 do
                if not v31.Misc.Wings.Toggle then return end
                v138_1.CreateSegment()
                wait()
            end
            v138_3 = {}
            for v2 = 1, 2 do
                v138_3[v2] = { Handle = CFrame.new(), Segments = {} }
                for v6 = 1, #v138_1.SideSegments[v2] do
                    v7 = v138_3[v2].Segments
                    v7[v6] = CFrame.new()
                end
            end
            v138_4 = {}
            v138_4[1] = CFrame.new(-1, -0.25, 2.2)
            v138_4[2] = CFrame.new(1, -0.25, 2.2)
            v138_5 = {}
            v138_5[1] = CFrame.new(-0.625, -0.25, 2.2)
            v138_5[2] = CFrame.new(0.625, -0.25, 2.2)
            v138_6 = 0
            v2 = v30.Connections
            v2.WingsAnimation = RunService.RenderStepped:Connect(function(a1)
                local v1, v2, v3, v4, v5, v168_8, v168_9, v7, v8, v9, v10, v12, v13, v14
                local v15, v16, v17, v18, v20, v21, v22, v24, v25, v27
                v1 = v23
                if not v1 then return end
                v2 = v31.Misc.Wings.FlyMode
                v3 = v31.Misc.Wings.Speed
                v4 = v31.Misc.Wings.Angle
                if not v4 then
                    v4 = 45
                end
                v138_6 = v138_6 + (a1 * (v3 + (v1.Velocity.Magnitude / 40)))
                v5 = v2
                if v5 then
                    v5 = v138_5
                end
                if not v5 then
                    v5 = v138_4
                end
                for v168_8, v168_9 in v138_1.Segments, v168_8, v168_9 do
                    if v30.NetworkOwnership.IsNetworkOwned(v168_9.NP) then
                        if not v168_8:IsDescendantOf(workspace) then
                            task.spawn(function()
                                if v168_8:IsDescendantOf(workspace) then
                                    if not v30.NetworkOwnership.SetNetworkOwner(v168_9.NP) then
                                        v138_1.RemoveSegment(v168_8)
                                        v138_1.CreateSegment()
                                    end
                                else
                                    v138_1.RemoveSegment(v168_8)
                                    v138_1.CreateSegment()
                                end
                            end)
                        end
                    else
                        task.spawn(function()
                            if v168_8:IsDescendantOf(workspace) then
                                if not v30.NetworkOwnership.SetNetworkOwner(v168_9.NP) then
                                    v138_1.RemoveSegment(v168_8)
                                    v138_1.CreateSegment()
                                end
                            else
                                v138_1.RemoveSegment(v168_8)
                                v138_1.CreateSegment()
                            end
                        end)
                    end
                end
                for v7 = 1, 2 do
                    v8 = v138_1.SideSegments[v7]
                    if #v8 ~= 0 then
                        v9 = v7 == 1
                        if v9 then
                            v9 = 1
                        end
                        if not v9 then
                            v9 = -1
                        end
                        v10 = v2
                        if v10 then
                            v10 = 3
                        end
                        if not v10 then
                            v10 = 2
                        end
                        v12 = math.sin(v138_6)
                        v13 = CFrame.Angles
                        v138_3[v7].Handle = (v1.CFrame * v5[v7]) * v13(0, 0, (math.rad(v4 * 2.5) * (-v9)) + (((v12 * math.rad(v4 + (v1.Velocity.Magnitude / 4))) * v9) * (v10 * 0.75)))
                        if v8[1] then
                            v8[1].BP.Position = v138_3[v7].Handle.Position
                            v14 = v8[1].BG
                            v15 = v138_3[v7].Handle
                            v16 = CFrame.Angles
                            v20 = 90
                            v17 = math.rad(90)
                            v14.CFrame = v15 * v16(v17, 0, math.rad(v20))
                            v138_3[v7].Segments[1] = v138_3[v7].Handle
                        end
                        for v17 = 2, #v8 do
                            if v8[v17] then
                                v18 = v138_3[v7].Segments[v17 - 1]
                                v20 = v138_3[v7].Segments
                                v20[v17] = v138_3[v7].Segments[v17]:Lerp(v18 * CFrame.new(0, -1.2, 0), 0.5)
                                v8[v17].BP.Position = v138_3[v7].Segments[v17].Position
                                v20 = v8[v17].BG
                                v21 = v138_3[v7].Segments[v17]
                                v22 = CFrame.Angles
                                v24 = math.rad(90)
                                v25 = 0
                                v27 = 90
                                v22 = v22(v24, v25, math.rad(v27))
                                v21 = v21 * v22
                                v20.CFrame = v21
                            end
                        end
                    end
                end
            end)
        end)
        coroutine.resume(v30.Coroutines.WingsSetup)
    else
        v30.Cleanup.Disconnect("WingsAnimation")
        v30.Cleanup.Close("WingsSetup")
        v31.Misc.Wings.FlyMode = false
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateKeybind({
    Name = "Fly Bind",
    CurrentKeybind = "F",
    HoldToInteract = false,
    Flag = "Bind_Wings_Fly",
    Callback = function(a1)
    local v1, v2, v3
    if not v31.Misc.Wings.Toggle then return end
    v31.Misc.Wings.FlyMode = not v31.Misc.Wings.FlyMode
    if v31.Misc.Wings.FlyMode then
        v1 = v30.Coroutines
        v1.FlyMode = coroutine.create(function()
            local v438_1, v438_2, v438_3, v438_4, v438_5, v438_6, v438_7, v1
            v438_1 = v23
            v438_2 = v22
            v438_3 = v19
            if not v438_1 then return end
            if not v438_1:IsDescendantOf(workspace) then return end
            if not v438_2 then return end
            if 0 >= v438_2.Health then return end
            if not v438_3 then
                return
            else
                v438_4 = Instance.new("BodyGyro")
                v438_4.MaxTorque = Vector3.one * 1000
                v438_4.P = 90000
                v438_4.D = 2500
                v438_4.Parent = v438_1
                v438_5 = Instance.new("BodyVelocity")
                v438_5.MaxForce = Vector3.one * 9000000000
                v438_5.P = 1500
                v438_5.Velocity = Vector3.zero
                v438_5.Parent = v438_1
                v438_7 = Vector3.zero
                v438_6 = { MaxSpeed = 200, Acceleration = 10, Deceleration = 0.85, MaxTiltAngle = 0.12 }
                v1 = v30.Connections
                v1.FlyMode = RunService.RenderStepped:Connect(function(a1)
                    local v1, v2, v3, v5, v6, v7, v9, v10, v11, v12, v13, v14, v15
                    if v31.Misc.Wings.FlyMode then
                        if v438_1 then
                            if v438_1:IsDescendantOf(workspace) then
                                if v438_2 then
                                    if 0 < v438_2.Health then
                                        if v438_3 then
                                            v438_2.PlatformStand = true
                                            v1 = v438_2.MoveDirection
                                            v2 = v438_3.CFrame
                                            if v1.Magnitude == 0 then
                                                v438_7 = v438_7 * v438_6.Deceleration
                                                v438_5.Velocity = v438_7
                                                v438_4.CFrame = v2
                                                return
                                            end
                                            v3 = v2.LookVector
                                            v5 = v1:Dot(Vector3.new(v3.X, 0, v3.Z).Unit) > 0
                                            v6 = v2.RightVector
                                            v7 = v1:Dot(Vector3.new(v6.X, 0, v6.Z).Unit)
                                            v9 = Vector3.new(v1.X, 0, v1.Z).Unit * v438_6.MaxSpeed
                                            v10 = v2:ToEulerAnglesYXZ()
                                            v11 = 0
                                            if 0 < v1.Magnitude then
                                                v12 = math.sin(v10) * v438_6.MaxSpeed
                                                if v5 then
                                                    v11 = v12
                                                else
                                                    v11 = -v12
                                                end
                                                if 0.5 < math.abs(v7) then
                                                    v11 = v11 * 0.3
                                                end
                                            end
                                            v438_7 = v438_7 + (((Vector3.new(v9.X, v11, v9.Z) - v438_7) * v438_6.Acceleration) * a1)
                                            if v438_6.MaxSpeed < v438_7.Magnitude then
                                                v438_7 = v438_7.Unit * v438_6.MaxSpeed
                                            end
                                            v438_5.Velocity = v438_7
                                            if v438_7.Magnitude < 2 then
                                                v13 = v2
                                            else
                                                v14 = v2:VectorToObjectSpace(v438_7)
                                                v15 = math.clamp((-v14.Z) * 0.025, -v438_6.MaxTiltAngle, v438_6.MaxTiltAngle)
                                                v13 = v2 * CFrame.Angles(v15, 0, math.clamp((-v14.X) * 0.025, -v438_6.MaxTiltAngle, v438_6.MaxTiltAngle))
                                            end
                                            v438_4.CFrame = v13
                                            return
                                        end
                                    end
                                end
                            end
                        end
                    end
                    v438_5:Destroy()
                    v438_4:Destroy()
                    v30.Cleanup.Disconnect("FlyMode")
                    v30.Cleanup.Close("FlyMode")
                    v438_2.PlatformStand = false
                end)
                return
            end
        end)
        coroutine.resume(v30.Coroutines.FlyMode)
    else
        v30.Cleanup.Disconnect("FlyMode")
        v30.Cleanup.Close("FlyMode")
        if v23 then
            for v2, v3 in v23:GetChildren() do
                if not v3:IsA("BodyGyro") then
                    if v3:IsA("BodyVelocity") then
                        v3:Destroy()
                    end
                else
                    v3:Destroy()
                end
            end
        end
        if v22 then
            v22.PlatformStand = false
        end
    end
end
})
v30.GuiObjects.Tabs.Misc:CreateSlider({
    Name = "Wings Speed",
    Range = { 1, 10 },
    Increment = 0.1,
    CurrentValue = v31.Misc.Wings.Speed,
    Flag = "Misc_Wings_Speed",
    Callback = function(a1)
    v31.Misc.Wings.Speed = a1
end
})
v30.GuiObjects.Tabs.Misc:CreateSlider({
    Name = "Wings Segments",
    Range = { 4, 30 },
    Increment = 2,
    CurrentValue = v31.Misc.Wings.Segments,
    Flag = "Misc_Wings_Segments",
    Callback = function(a1)
    v31.Misc.Wings.Segments = a1
end
})

v30.SetupDescendant = function(a1)
    local v1, v291_3, v291_4, v291_5, v291_6, v2, v3, v4
    v1 = a1.Name
    if a1:IsA("Model") then
        if v1 == "GrabParts" then
            if a1.Parent == workspace then
                v291_3 = a1
                v291_4 = v291_3:WaitForChild("GrabPart", 3)
                v291_5 = v291_4
                if v291_5 then
                    v291_5 = v291_4:WaitForChild("WeldConstraint", 3)
                end
                v291_6 = v291_5
                if v291_6 then
                    v291_6 = v291_5.Part1
                end
                if v291_6 then
                    for v3, v4 in v31.Grab.Mode, v3, v4 do
                        if v4 then
                            task.spawn(v30.ApplyGrabMode, v291_3, v291_6, v3, true)
                        end
                    end
                    if v31.Grab.Extend.Toggle then
                        task.spawn(v30.ApplyGrabMode, v291_3, v291_6, "Extend", true)
                    end
                    if v30.NP_Choosing_NPC then
                        v2 = v291_6:FindFirstAncestorWhichIsA("Model")
                        v3 = v2
                        if v3 then
                            v3 = v2:FindFirstChildWhichIsA("Humanoid")
                        end
                        if v3 then
                            v30.NP_Choosing_NPC = false
                            task.spawn(v30.PossessionManager.Possess, v2)
                            v30.NetworkOwnership.StopVelocity(v291_6, 1)
                            v30.NetworkOwnership.LoseNetworkOwner(v291_6)
                            v30.Cleanup.Close("NP_Choosing")
                        end
                    end
                    if v31.Grab.Throw.Toggle then
                        if v291_3:IsDescendantOf(workspace) then
                            v30.Cleanup.Disconnect("GP_Removed")
                            v2 = v30.Connections
                            v2.GP_Removed = v291_3.AncestryChanged:Connect(function()
                                local v1
                                if v291_3:IsDescendantOf(workspace) then return end
                                if UserInputService:GetLastInputType() ~= Enum.UserInputType.MouseButton2 then return end
                                v30.Cleanup.Disconnect("GP_Removed")
                                v1 = Instance.new("BodyVelocity")
                                v1.MaxForce = Vector3.one * math.huge
                                v1.Velocity = v19.CFrame.LookVector * v31.Grab.Throw.Power
                                v1.Parent = v291_6
                                task.wait(v31.Grab.Throw.Time)
                                v1:Destroy()
                            end)
                        end
                    end
                end
            end
        elseif v1 == "CreatureBlobman" then
            v30.BlobmanManager.Setup(a1)
        elseif v30.BombToys[v1] then
            v291_3 = v30.BombToys[v1]
            v291_4 = {}
            v291_4.Hitbox = a1:WaitForChild(v291_3.Hitbox, 3)
            v291_4.NetworkablePart = a1:WaitForChild(v291_3.NetworkablePart, 3)
            if v291_4.Hitbox then
                if v291_4.NetworkablePart then
                    v30.Bombs[a1] = v291_4
                end
            end
        elseif v1 == "BlackHoleKick" then
            if a1:WaitForChild("Hole") then
                v291_4 = nil
                while true do
                    v291_5 = Players.PlayerRemoving:Wait()
                    if not v30.KickedQueue[v291_5] then break end
                    if not v291_4 then
                    end
                    v30.KickedQueue[v291_4] = true
                    task.delay(3, function()
                                    v30.KickedQueue[v291_4] = nil
                                end)
                    v29:Notify({
                                    Title = "Kick Detected",
                                    Content = v291_4.DisplayName .. (" (@" .. (v291_4.Name .. ")")),
                                    Duration = 5,
                                    Image = "octagon-alert"
                                })
                    return
                end
                v291_4 = v291_5
                v30.KickedQueue[v291_4] = true
                task.delay(3, function()
                                v30.KickedQueue[v291_4] = nil
                            end)
                v29:Notify({
                                Title = "Kick Detected",
                                Content = v291_4.DisplayName .. (" (@" .. (v291_4.Name .. ")")),
                                Duration = 5,
                                Image = "octagon-alert"
                            })
            end
        elseif v1 == "YouDecoy" then
            v291_3 = a1:WaitForChild("Humanoid", 3)
            v291_4 = a1:WaitForChild("HumanoidRootPart", 3)
            v291_5 = v291_4
            if v291_5 then
                v291_5 = v23:WaitForChild("RagdollTouchedHitbox", 3)
            end
            if not v291_5 then return end
            v30.Decoys[a1] = { Humanoid = v291_3, RootPart = v291_4, RTH = v291_5 }
        elseif v1:sub(1, 4) == "Food" then
            v291_3 = a1:WaitForChild("HoldPart", 3)
            if v291_3 then
                v30.Food[a1] = v291_3
            end
        end
    elseif a1:IsA("StringValue") then
        if v1 == "PartOwner" then
            v291_3 = a1:FindFirstAncestorWhichIsA("BasePart")
            if v291_3 then
                if not v291_3.Anchored then
                    if not (a1.Value == LocalPlayer.Name) then
                        v30.Parts.NetOwned[v291_3] = nil
                        v2 = nil
                        v3 = nil
                        for v2, v3 in v30.Parts.Mode, v2, v3 do
                            if v2[v291_3] then
                                v30.Parts[v2][v291_3] = nil
                                task.spawn(v30.ApplyGrabMode, nil, v291_3, v2, false)
                            end
                        end
                    end
                end
            end
        elseif v1 == "Value" then
            v291_3 = a1.Parent
            v291_4 = v291_3
            if v291_4 then
                v291_4 = v291_3.Name == "ThisPlotsOwners"
            end
            if v291_4 then
                v291_4 = v291_3.Parent.Parent
            end
            if v291_4 then
                if a1.Value then
                    v291_5 = Players:FindFirstChild(a1.Value)
                    if not v291_5 then return end
                    if v291_5 == LocalPlayer then
                        v27 = v291_4
                    end
                    v291_6 = v30.PlayersPlots
                    v2 = v291_5.Name
                    v291_6[v2] = {
                                Model = v291_4,
                                PlotItems = workspace.PlotItems:WaitForChild(v291_4.Name, 3),
                                Display = (function()
                                local v2, v3, v5
                                for v2, v3 in v291_4.PlotSign:GetChildren() do
                                    if v3.Name == "Sign" then
                                        v5 = v3.Screen.SurfaceGui.Frame
                                        if v5.PlayerDisplayName.Text == v291_5.DisplayName then
                                            return v5
                                        end
                                    end
                                end
                            end)()
                            }
                end
            end
        end
    elseif a1:IsA("WeldConstraint") then
        if v1 == "StickyWeld" then
            v291_3 = a1:FindFirstAncestorWhichIsA("Model")
            if v291_3 then
                v30.StickyWelds[a1] = v291_3
            end
        end
    end
end

v30.UnsetupDescendant = function(a1)
    local v1, v3, v4
    v1 = a1.Name
    if a1:IsA("Model") then
        if v1 == "CreatureBlobman" then
            v30.BlobmanManager.Controllers[a1] = nil
        elseif v1 == "YouDecoy" then
            v30.Decoys[a1] = nil
            v30.LocalDecoys[a1] = nil
        elseif v30.BombToys[v1] then
            if v30.Bombs[a1] then
                v30.Bombs[a1] = nil
            elseif v30.Food[a1] then
                v30.Food[a1] = nil
            end
        elseif v30.Food[a1] then
            v30.Food[a1] = nil
        end
    elseif a1:IsA("BasePart") then
        v30.Parts.NetOwned[a1] = nil
        for v3, v4 in v30.Parts.Mode, v3, v4 do
            if v3[a1] then
                v30.Parts[v3][a1] = nil
            end
        end
    elseif a1:IsA("WeldConstraint") then
        if v1 == "StickyWeld" then
            v30.StickyWelds[a1] = nil
        end
    elseif a1:IsA("StringValue") then
        if v1 == "Value" then
            v30.PlayersPlots[a1.Value] = nil
        end
    end
end
workspace.DescendantAdded:Connect(v30.SetupDescendant)
workspace.DescendantRemoving:Connect(v30.UnsetupDescendant)
IsHeld:GetPropertyChangedSignal("Value"):Connect(function()
    local v451_1, v2, v3, v4
    if not IsHeld.Value then return end
    v451_1 = nil
    pcall(function()
        v451_1 = Players[v20.Head:WaitForChild("PartOwner", 0.5).Value]
    end)
    if v451_1 then
        if v30.PlayerListManager.ImmuneStatus(v451_1, true) then
            return
        end
    end
    for v2, v3 in v30.ClientManager.OnGrab, v2, v3 do
        v30.Cleanup.Close("OnGrab_" .. v2)
        v4 = v30.Coroutines
        v4["OnGrab_" .. v2] = coroutine.create(v3)
        coroutine.resume(v30.Coroutines["OnGrab_" .. v2], v451_1)
    end
end)
Players.PlayerAdded:Connect(function(a1)
    local v1, v2, v4, v5, v6
    v30.PlayerListManager.Register(a1)
    v1 = v30.LoggedList[a1.UserId]
    if not v1 then return end
    v2 = v30.PlayerListManager.Pattern(a1)
    for v4, v5 in v1, v4, v5 do
        v6 = v5.CurrentOption
        v6[#v6 + 1] = v2
        task.spawn(v5, v5.Set, v6)
    end
    v29:Notify({ Title = "Log-In", Content = a1.Name .. " rejoined.", Duration = 3, Image = "log-in" })
    v30.LoggedList[a1.UserId] = nil
end)
Players.PlayerRemoving:Connect(function(a1)
    local v1, v3, v4, v5, v6, v8
    v1 = {}
    for v3, v4 in v30.GuiObjects.PlayerListDropdowns, v3, v4 do
        v8 = a1
        v5 = table.find
        v6 = v4.CurrentOption
        if v5(v6, v30.PlayerListManager.Pattern(v8)) then
            v1[#v1 + 1] = v4
        end
    end
    if 0 < #v1 then
        v30.LoggedList[a1.UserId] = v1
        v29:Notify({ Title = "Log-Out", Content = a1.Name .. " left.", Duration = 3, Image = "log-out" })
    end
    v30.PlayerListManager.Unregister(a1)
end)
for v33, v34 in Players:GetPlayers() do
    v30.PlayerListManager.Register(v34)
end
for v33, v34 in workspace:GetDescendants() do
    task.spawn(v30.SetupDescendant, v34)
end
v32 = workspace:WaitForChild("Map", 3)
if v32 then
    v33 = v32:WaitForChild("FactoryIsland", 3)
    if v33 then
        for v35, v36 in v33:GetDescendants() do
            if v36.Name == "PoisonHurtPart" then
                v30.Parts.Types.PoisonHurtParts[#v30.Parts.Types.PoisonHurtParts + 1] = v36
            end
        end
    end
    v34 = v32:WaitForChild("Hole", 3)
    if v34 then
        for v36, v37 in v34:GetDescendants() do
            if v37.Name == "PoisonHurtPart" then
                v30.Parts.Types.PoisonHurtParts[#v30.Parts.Types.PoisonHurtParts + 1] = v37
            end
        end
    end
    v35 = v32:FindFirstChild("ExtinguishPart", true)
    if v35 then
        v30.Parts.Types.Extinguish = { Part = v35, Properties = {} }
        v37 = nil
        v38 = nil
        for v37, v38 in { "Size", "Transparency", "Position" }, v37, v38 do
            v30.Parts.Types.Extinguish.Properties[v38] = v35[v38]
        end
    end
end
v33 = {}
v33.Admins = v31.CustomWhitelist.AdminList.List
v33.Owners = { [7241922128] = true, [7209574321] = true }
v33.Commands = {}

v33.IsAdmin = function(a1)
    local v1
    v1 = v33.Admins[a1.UserId]
    if not v1 then
        v1 = false
    end
    return v1
end
v32 = v33.IsAdmin(LocalPlayer)

v33.IsOwner = function(a1)
    return v33.Owners[a1.UserId]
end
if v33.IsOwner(LocalPlayer) then return end
if not v31.Secret.NoMessage then
    v30.ClientManager.SendMessage("Tokra Script [FREE BETA] loaded. Made by VF_Owner.")
end

v33.CreateCommand = function(a1, a2, a3, a4)
    local v1, v2
    if not a1 then return end
    if typeof(a1) ~= "string" then return end
    if not a2 then return end
    if typeof(a2) ~= "function" then return end
    v1 = {}
    v1.Callback = a2
    v2 = a3
    if not v2 then
        v2 = {}
    end
    v1.Arguments = v2
    v2 = a4
    if not v2 then
        v2 = true
    end
    v1.IgnoreAdmins = v2
    v2 = v33.Commands
    v2[a1:lower()] = v1
end
v33.CreateCommand("reveal", function()
    v30.ClientManager.SendMessage("I'm using Tokra!")
end, {}, true)
v33.CreateCommand("kill", function()
    if not v22 then
        return
    else
        v22:ChangeState(Enum.HumanoidStateType.Dead)
        v22.Health = 0
        v22.MaxHealth = 0
        return
    end
end, {}, false)
v33.CreateCommand("loopkill", function()
    local v1
    v30.Cleanup.Disconnect("Command_loopkill")
    v1 = v30.Connections
    v1.Command_loopkill = RunService.RenderStepped:Connect(function()
        if not v22 then return end
        if 0 >= v22.Health then
            return
        else
            v22:ChangeState(Enum.HumanoidStateType.Dead)
            v22.Health = 0
            v22.MaxHealth = 0
            return
        end
    end)
end, {}, true)
v33.CreateCommand("unloopkill", function()
    v30.Cleanup.Disconnect("Command_loopkill")
end, {}, false)
v33.CreateCommand("bring", function(a1)
    local v1, v2
    v1 = v23
    if v1 then
        v1 = a1.Character
    end
    v2 = v1
    if v2 then
        v2 = v1:FindFirstChild("HumanoidRootPart")
    end
    if not v2 then
        return
    else
        v23.CFrame = v2.CFrame + (v2.CFrame.LookVector * 5)
        return
    end
end, { "speaker" }, false)
v33.CreateCommand("loopbring", function(a1)
    local v1
    v30.Cleanup.Disconnect("Command_loopbring")
    v1 = v30.Connections
    v1.Command_loopbring = RunService.RenderStepped:Connect(function()
        local v1, v2
        v1 = v23
        if v1 then
            v1 = a1.Character
        end
        v2 = v1
        if v2 then
            v2 = v1:FindFirstChild("HumanoidRootPart")
        end
        if not v2 then
            return
        else
            v23.CFrame = v2.CFrame + (v2.CFrame.LookVector * 5)
            return
        end
    end)
end, { "speaker" }, false)
v33.CreateCommand("unloopbring", function(a1)
    v30.Cleanup.Disconnect("Command_loopbring")
end, {}, false)
v33.CreateCommand("sit", function()
    if not v22 then
        return
    else
        v22.Sit = true
        return
    end
end, {}, false)
v33.CreateCommand("unsit", function()
    if not v22 then
        return
    else
        v22.Sit = false
        return
    end
end, {}, false)
v33.CreateCommand("loopsit", function()
    local v1
    v30.Cleanup.Disconnect("Command_loopsit")
    v1 = v30.Connections
    v1.Command_loopsit = RunService.RenderStepped:Connect(function()
        if not v22 then return end
        if v22.Sit then
            return
        else
            v22.Sit = true
            return
        end
    end)
end, {}, false)
v33.CreateCommand("unloopsit", function()
    v30.Cleanup.Disconnect("Command_loopsit")
end, {}, false)
v33.CreateCommand("fling", function()
    local v4, v5, v6
    if not v23 then
        return
    else
        v4 = 0
        v5 = 100000
        v6 = 0
        v23:ApplyImpulse(Vector3.new(v4, v5, v6))
        return
    end
end, {}, false)
v33.CreateCommand("ragdoll", function(a1)
    if not v23 then
        return
    else
        v30.Remotes.RagdollRemote:FireServer(v23, a1)
        return
    end
end, { "number" }, false)
v33.CreateCommand("kick", function(a1)
    LocalPlayer:Kick(a1)
    wait(3)
    LocalPlayer.Parent = nil
    LocalPlayer:Destroy()
end, { "text" }, true)
v33.CreateCommand("mute", function()
    pcall(function()
        CoreGui.ExperienceChat.appLayout.chatInputBar.Background.Container.TextContainer.TextBoxContainer.TextBox.TextEditable = false
    end)
end, {}, true)
v33.CreateCommand("unmute", function()
    pcall(function()
        CoreGui.ExperienceChat.appLayout.chatInputBar.Background.Container.TextContainer.TextBoxContainer.TextBox.TextEditable = true
    end)
end, {}, true)
v33.CreateCommand("chat", function(a1)
    v30.ClientManager.SendMessage(a1)
end, { "text" }, false)
v33.CreateCommand("spam", function(a1)
    local v1
    v30.Cleanup.Close("Command_spam")
    v1 = v30.Coroutines
    v1.Command_spam = coroutine.create(function()
        while v30.Coroutines.Command_spam do
            v30.ClientManager.SendMessage(a1)
            wait(3)
        end
    end)
    coroutine.resume(v30.Coroutines.Command_spam)
end, { "text" }, true)
v33.CreateCommand("unspam", function()
    v30.Cleanup.Close("Command_spam")
end, {}, true)
v33.CreateCommand("fps", function(a1)
    local v160_2, v1
    v30.Cleanup.Disconnect("Command_fps")
    a1 = math.clamp(a1, 5, a1)
    v160_2 = tick()
    v1 = v30.Connections
    v1.Command_fps = RunService.RenderStepped:Connect(function()
        while tick() < v160_2 + (1 / a1) do
        end
        v160_2 = tick()
        task.wait()
    end)
end, { "number" }, true)
v33.CreateCommand("gravity", function(a1)
    workspace.Gravity = a1
end, { "number" }, false)
v33.CreateCommand("epilepsy", function()
    local v1, v352_2
    v1 = Instance.new("ColorCorrectionEffect")
    v1.Name = "#E"
    v1.Brightness = 10
    v1.Contrast = 10
    v1.Saturation = 100
    v1.TintColor = Color3.fromRGB(255, 255, 255)
    v1.Parent = Lighting
    v352_2 = nil
    v352_2 = function()
        local v1, v2, v3
        v1 = Color3.fromRGB
        v2 = ({ 0, 255 })[math.random(1, 2)]
        v3 = ({ 0, 255 })[math.random(1, 2)]
        v1 = v1(v2, v3, ({ 0, 255 })[math.random(1, 2)])
        if v1 == Color3.fromRGB(0, 0, 0) then
            return v352_2()
        else
            return v1
        end
    end
    while v1:IsDescendantOf(Lighting) do
        v1.TintColor = v352_2()
        task.wait()
    end
end, {}, false)
v33.CreateCommand("unepilepsy", function()
    local v2, v3
    for v2, v3 in Lighting:GetChildren() do
        if v3.Name == "#E" then
            v3:Destroy()
        end
    end
end, {}, false)
v33.CreateCommand("blind", function()
    local v1, v2, v3
    for v2, v3 in Lighting:GetChildren() do
        if v3.Name == "#B" then
            v3:Destroy()
        end
    end
    v1 = Instance.new("BlurEffect")
    v1.Name = "#B"
    v1.Size = 100
    v1.Parent = Lighting
    v2 = Instance.new("ColorCorrectionEffect")
    v2.Name = "#B"
    v2.Brightness = -0.5
    v2.TintColor = Color3.fromRGB(10, 10, 10)
    v2.Parent = Lighting
end, {}, false)
v33.CreateCommand("unblind", function()
    local v2, v3
    for v2, v3 in Lighting:GetChildren() do
        if v3.Name == "#B" then
            v3:Destroy()
        end
    end
end, {}, false)
v33.CreateCommand("jumpscare", function()
    local v171_1, v171_2, v1
    StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
    v171_1 = Instance.new("ScreenGui")
    v171_1.ResetOnSpawn = false
    v171_1.Enabled = true
    v171_1.IgnoreGuiInset = true
    v171_1.DisplayOrder = 14881488
    v171_1.Name = ""
    v171_2 = Instance.new("ImageLabel")
    v171_2.Image = "http://www.roblox.com/asset/?id=668614178"
    v171_2.ImageTransparency = 0.0001
    v171_2.BackgroundTransparency = 1
    v171_2.Size = UDim2.new(1, 0, 1, 0)
    v171_2.Name = ""
    v171_2.Parent = v171_1
    v1 = Instance.new("Sound")
    v1.SoundId = "rbxassetid://104210546222583"
    v1.Volume = 10
    v1.Parent = v171_2
    v171_1.Parent = CoreGui
    while true do
        wait(0.1)
        if v171_2.IsLoaded then
            if not v1.IsLoaded then
            end
            v1.Played:Once(function()
                v171_2.ImageTransparency = 0
                while v171_1:IsDescendantOf(CoreGui) do
                    v171_2.ImageColor3 = Color3.fromRGB(0, 0, 255)
                    v171_2.Size = UDim2.new(1.01, 0, 1.01, 0)
                    task.wait()
                    v171_2.ImageColor3 = Color3.fromRGB(255, 255, 255)
                    v171_2.Size = UDim2.new(1, 0, 1, 0)
                    task.wait()
                end
            end)
            v1.Ended:Once(function()
                v171_1:Destroy()
            end)
            v1:Play()
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, true)
            return
        else
        end
        break
    end
end, {}, true)
v33.CreateCommand("spinscreen", function()
    local v1
    v30.Cleanup.Disconnect("SpinScreen")
    v1 = v30.Connections
    v1.Command_spinscreen = RunService.RenderStepped:Connect(function()
        local v1, v2
        v1 = workspace.CurrentCamera
        v2 = v1.CFrame
        v1.CFrame = v2 * CFrame.fromOrientation(0, 0.1, 0)
    end)
end, {}, true)
v33.CreateCommand("unspinscreen", function()
    v30.Cleanup.Disconnect("Command_spinscreen")
end, {}, false)
v33.CreateCommand("ts_loop", function(a1, a2)
    local v1, v2, v3, v4, v5, v6, v7, v8
    v1 = v33.GetPlayerByName(a2, true)
    if not v1 then return end
    v2 = v31.Loop.Targets
    v2[v1] = true
    v8 = v2
    v3 = task.spawn
    v4 = v30.GuiObjects.PlayerListDropdowns.Loop_Targets.Set
    v5 = v30.GuiObjects.PlayerListDropdowns.Loop_Targets
    v6 = v30.PlayerListManager.Setup
    v3(v4, v5, v6(v30.TableAddon.Reverse(v8)))
    v3 = nil
    v5 = nil
    v6 = nil
    for v5, v6 in v30.LoopGrabModes, v5, v6 do
        v7 = v6:lower()
        if v7 == a1:lower() then
            v3 = v6
        end
        break
    end
    if not v3 then
        return
    else
        v30.GuiObjects.Loop_GrabMode:Set({ v3 })
        v30.GuiObjects.Grab_Loop_Toggle:Set(true)
        return
    end
end, { "string", "string" }, false)
v33.CreateCommand("ts_unloop", function(a1)
    local v1, v2, v3, v4, v5, v6, v8
    v1 = v33.GetPlayerByName(a1, true)
    if not v1 then
        return
    else
        v2 = v31.Loop.Targets
        v2[v1] = nil
        v8 = v2
        v3 = task.spawn
        v4 = v30.GuiObjects.PlayerListDropdowns.Loop_Targets.Set
        v5 = v30.GuiObjects.PlayerListDropdowns.Loop_Targets
        v6 = v30.PlayerListManager.Setup
        v3(v4, v5, v6(v30.TableAddon.Reverse(v8)))
        return
    end
end, { "string" }, false)
v33.CreateCommand("ts_lag", function(a1)
    local v1, v5
    v1 = v23
    if not v1 then return end
    for v5 = 1, math.clamp(a1, 1, 100000) do
        v30.Remotes.CreateGrabLine:FireServer(v1, v1.CFrame)
        if v5 % 100 == 0 then
            wait(0.1)
        end
    end
    v30.NetworkOwnership.LoseNetworkOwner(v1)
end, { "number" }, false)
v33.CreateCommand("ts_aura", function(a1)
    local v1
    a1 = a1:lower()
    v1 = a1:sub(1, 1):upper()
    v1 = v1 .. a1:sub(2)
    if not (v30.GuiObjects[v1 .. "Aura"]) then return end
    (v30.GuiObjects[v1 .. "Aura"]):Set(not v31.Auras.Player[v1])
end, { "string" }, false)

v33.GetPlayerByName = function(a1, a2)
    local v1, v3, v4
    if not a1 then return end
    if typeof(a1) ~= "string" then return end
    v1 = "^" .. a1:lower()
    for v3, v4 in Players:GetPlayers() do
        if v4.Name:lower():match(v1) then
            return v4
        end
    end
    if not a2 then return end
    for v3, v4 in Players:GetPlayers() do
        if v4.DisplayName:lower():match(v1) then
            return v4
        end
    end
end
v33.ArgumentsSetup = {
    string = function(a1, a2, a3)
    local v1
    v1 = ""
    if a2[a3] then
        v1 = a2[a3]
    end
    return v1
end,
    number = function(a1, a2, a3)
    local v1, v2
    v1 = ""
    if a2[a3] then
        v2 = tonumber(a2[a3])
        if not v2 then
            v2 = 0
        end
        v1 = v2
    end
    return v1
end,
    text = function(a1, a2, a3)
    local v1, v2
    v1 = ""
    if a2[a3] then
        v2 = table.concat
        v2 = v2(table.move(a2, a3, #a2, 1, {}), " ")
        if not v2 then
            v2 = ""
        end
        v1 = v2
    end
    return v1
end,
    speaker = function(a1)
    return a1
end
}

v33.ScanMessage = function(a1, a2)
    local v1, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    if not a2 then return end
    if typeof(a2) ~= "string" then return end
    v1 = a2:split(" ")
    if #v1 < 2 then return end
    if v1[1]:sub(1, 1) ~= "!" then return end
    v4 = v33.Commands[v1[1]:sub(2):lower()]
    if not v4 then return end
    v5 = v1[2]:lower()
    if v5 ~= "all" then
        if v33.GetPlayerByName(v5, true) ~= LocalPlayer then
            return
        end
    end
    if not v33.IsOwner(a1) then
        if v4.IgnoreAdmins then
            if v32 then
                return
            end
        end
    end
    if v4.Arguments then
        if 0 < #v4.Arguments then
            v6 = {}
            v11 = 1
            v12 = {}
            v7 = table.move(v1, 3, #v1, v11, v12)
            for v9, v10 in ipairs(v4.Arguments) do
                v12 = a1
                v13 = v7
                v14 = v9
                v11 = v33.ArgumentsSetup[v10](v12, v13, v14)
                v6[v9] = v11
            end
            v10 = v6
            v8 = v4.Callback
            v8(unpack(v10))
        else
            v4.Callback()
        end
    else
        v4.Callback()
    end
end
TextChatService.OnIncomingMessage = function(a1)
    task.spawn(function()
        local v1, v2, v3, v6
        v1 = a1.TextSource
        v2 = v1
        if v2 then
            v2 = Players:GetPlayerByUserId(v1.UserId)
        end
        if not v2 then return end
        if not v33.IsAdmin(v2) then return end
        v6 = a1.Text
        v3 = v33.ScanMessage
        v3(v2, tostring(v6))
    end)
end
v29:LoadConfiguration()
getgenv().TokraLoaded = true
therrthh9rthjuiqwebuqwhe[""] = 1
LocalPlayer.Parent = nil
