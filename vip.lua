local success, OrionLib = pcall(function()
    return loadstring(game:HttpGet('https://githubusercontent.com'))()
end)

if not success then return end

local Window = OrionLib:MakeWindow({Name = "Sailor Piece VIP | Ultra Fast", HidePremium = false, SaveConfig = true, ConfigFolder = "SailorVIP"})

_G.AutoFarmBoss = false
_G.SelectedBoss = "None"
_G.AutoClick = false

task.spawn(function()
    while task.wait() do
        if _G.AutoClick or _G.AutoFarmBoss then
            pcall(function()
                local vim = game:GetService("VirtualUser")
                vim:CaptureController()
                vim:ClickButton1(Vector2.new(0,0))
            end)
        end
    end
end)

task.spawn(function()
    while task.wait(0.5) do
        if _G.AutoFarmBoss and _G.SelectedBoss ~= "None" then
            pcall(function()
                for _, v in pairs(workspace:GetDescendants()) do
                    if v:IsA("Model") and v:FindFirstChild("Humanoid") and v.Name == _G.SelectedBoss and v.Humanoid.Health > 0 then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0)
                        break
                    end
                end
            end)
        end
    end
end)

local Tab = Window:MakeTab({Name = "Main Farm", Icon = "rbxassetid://4483362458"})

Tab:AddDropdown({
	Name = "Pilih Boss",
	Default = "None",
	Options = {"Monkey Boss", "Buggy", "Arlong", "Don Krieg", "Crocodile", "Enel", "Lucci", "Moria", "Akainu", "Kizaru", "Aokiji", "Moon Slayer", "Winter Warden", "Ice Queen", "Aizen", "Renji"},
	Callback = function(v) _G.SelectedBoss = v end    
})

Tab:AddToggle({
	Name = "Auto Kill Boss",
	Default = false,
	Callback = function(v) _G.AutoFarmBoss = v end    
})

OrionLib:Init()
