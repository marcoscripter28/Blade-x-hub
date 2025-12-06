local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "BLADE X HUB | Blox Fruits",
    LoadingTitle = "BLADE X HUB",
    LoadingSubtitle = "by: snipe",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "BLADE_X_HUB",
        FileName = "Settings"
    },
    Discord = {
        Enabled = true,
        Invite = "D46Chf9znu",
        RememberJoins = true
    },
    KeySystem = false,
})

local MainTab = Window:CreateTab("Main", 4483362458)
local SettingsTab = Window:CreateTab("Settings", 4483362458)
local FightingTab = Window:CreateTab("Fighting Styles", 4483362458)
local BossTab = Window:CreateTab("Boss Farm", 4483362458)
local RaidTab = Window:CreateTab("Raids", 4483362458)
local MiscTab = Window:CreateTab("Misc", 4483362458)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local CombatFramework = require(LocalPlayer.PlayerScripts:WaitForChild("CombatFramework"))
local CombatFrameworkR = getupvalues(CombatFramework)[2]
local cooldownfastattack = tick()
local tween = nil

_G.Settings = {
    Main = {
        ["Auto Farm Level"] = false,
        ["Fast Auto Farm Level"] = false,
        ["Distance Mob Aura"] = 1000,
        ["Mob Aura"] = false,
        ["Auto New World"] = false,
        ["Auto Saber"] = false,
        ["Auto Pole"] = false,
        ["Auto Buy Ablility"] = false,
        ["Auto Third Sea"] = false,
        ["Auto Factory"] = false,
        ["Auto Factory Hop"] = false,
        ["Auto Bartilo Quest"] = false,
        ["Auto True Triple Katana"] = false,
        ["Auto Rengoku"] = false,
        ["Auto Swan Glasses"] = false,
        ["Auto Dark Coat"] = false,
        ["Auto Ectoplasm"] = false,
        ["Auto Buy Legendary Sword"] = false,
        ["Auto Buy Enchanment Haki"] = false,
        ["Auto Holy Torch"] = false,
        ["Auto Buddy Swords"] = false,
        ["Auto Farm Boss Hallow"] = false,
        ["Auto Rainbow Haki"] = false,
        ["Auto Elite Hunter"] = false,
        ["Auto Musketeer Hat"] = false,
        ["Auto Buddy Sword"] = false,
        ["Auto Farm Bone"] = false,
        ["Auto Ken-Haki V2"] = false,
        ["Auto Cavander"] = false,
        ["Auto Yama Sword"] = false,
        ["Auto Tushita Sword"] = false,
        ["Auto Serpent Bow"] = false,
        ["Auto Dark Dagger"] = false,
        ["Auto Cake Prince"] = false,
        ["Auto Dough V2"] = false,
        ["Auto Random Bone"] = false,
        ["Auto Fish Tail Sea 1"] = false,
        ["Auto Fish Tail Sea 3"] = false,
        ["Auto Magma Ore Sea 2"] = false,
        ["Auto Magma Ore Sea 1"] = false,
        ["Auto Mystic Droplet"] = false,
        ["Auto Dragon Scales"] = false,
    },
    FightingStyle = {
        ["Auto God Human"] = false,
        ["Auto Superhuman"] = false,
        ["Auto Electric Claw"] = false,
        ["Auto Death Step"] = false,
        ["Auto Fully Death Step"] = false,
        ["Auto SharkMan Karate"] = false,
        ["Auto Fully SharkMan Karate"] = false,
        ["Auto Dragon Talon"] = false,
    },
    Boss = {
        ["Auto All Boss"] = false,
        ["Auto Boss Select"] = false,
        ["Select Boss"] = {},
        ["Auto Quest"] = false,
    },
    Mastery = {
        ["Select Multi Sword"] = {},
        ["Farm Mastery SwordList"] = false,
        ["Auto Farm Fruit Mastery"] = false,
        ["Auto Farm Gun Mastery"] = false,
        ["Mob Health (%)"] = 15,
    },
    Configs = {
        ["Double Quest"] = false,
        ["Bypass TP"] = false,
        ["Select Team"] = {"Pirate"},
        ["Fast Attack"] = true,
        ["Fast Attack Type"] = {"Fast"},
        ["Select Weapon"] = {},
        ["Auto Haki"] = true,
        ["Distance Auto Farm"] = 20,
        ["Camera Shaker"] = false,
        ["Skill Z"] = true,
        ["Skill X"] = true,
        ["Skill C"] = true,
        ["Skill V"] = true,
        ["Show Hitbox"] = false,
        ["Bring Mob"] = true,
        ["Disabled Damage"] = false,
    },
    Stat = {
        ["Enabled Auto Stats"] = false,
        ["Auto Stats Kaitun"] = false,
        ["Select Stats"] = {"Melee"},
        ["Point Select"] = 3,
        ["Enabled Auto Redeem Code"] = false,
        ["Select Level Redeem Code"] = 1,
    },
    Misc = {
        ["No Soru Cooldown"] = false,
        ["No Dash Cooldown"] = false,
        ["Infinities Geppo"] = false,
        ["Infinities Energy"] = false,
        ["No Fog"] = false,
        ["Wall-TP"] = false,
        ["Fly"] = false,
        ["Fly Speed"] = 1,
        ["Auto Rejoin"] = true,
    },
    Teleport = {
        ["Teleport to Sea Beast"] = false,
    },
    Fruits = {
        ["Auto Buy Random Fruits"] = false,
        ["Auto Store Fruits"] = false,
        ["Select Devil Fruits"] = {},
        ["Auto Buy Devil Fruits Sniper"] = false,
    },
    Raids = {
        ["Auto Raids"] = false,
        ["Kill Aura"] = false,
        ["Auto Awakened"] = false,
        ["Auto Next Place"] = false,
        ["Select Raids"] = {},
    },
    Combat = {
        ["Fov Size"] = 200,
        ["Show Fov"] = false,
        ["Aimbot Skill"] = false,
    },
    HUD = {
        ["FPS"] = 60,
        ["LockFPS"] = true,
        ["Boost FPS Windows"] = false,
        ['White Screen'] = false,
    }
}

_G.AutoFarmLevelReal = false
SelectWeapon = "Melee"

local AutoFarmSection = MainTab:CreateSection("Auto Farm")

local AutoFarmToggle = MainTab:CreateToggle({
    Name = "Auto Farm Level",
    CurrentValue = false,
    Flag = "AutoFarmLevel",
    Callback = function(Value)
        _G.Settings.Main["Auto Farm Level"] = Value
        _G.AutoFarmLevelReal = Value
        if not Value then
            if tween then
                tween:Cancel()
            end
        else
            StartAutoFarm()
        end
    end,
})

local FastAutoFarmToggle = MainTab:CreateToggle({
    Name = "Fast Auto Farm Level",
    CurrentValue = false,
    Flag = "FastAutoFarm",
    Callback = function(Value)
        _G.Settings.Main["Fast Auto Farm Level"] = Value
    end,
})

local FastAttackToggle = MainTab:CreateToggle({
    Name = "Fast Attack",
    CurrentValue = true,
    Flag = "FastAttack",
    Callback = function(Value)
        _G.Settings.Configs["Fast Attack"] = Value
    end,
})

local AttackTypeDropdown = MainTab:CreateDropdown({
    Name = "Attack Type",
    Options = {"Fast", "Normal", "Slow"},
    CurrentOption = "Fast",
    Flag = "AttackType",
    Callback = function(Value)
        _G.Settings.Configs["Fast Attack Type"] = {Value}
    end,
})

local AutoHakiToggle = MainTab:CreateToggle({
    Name = "Auto Haki",
    CurrentValue = true,
    Flag = "AutoHaki",
    Callback = function(Value)
        _G.Settings.Configs["Auto Haki"] = Value
    end,
})

local WeaponSection = MainTab:CreateSection("Weapon Settings")

local WeaponDropdown = MainTab:CreateDropdown({
    Name = "Select Weapon Type",
    Options = {"Melee", "Sword", "Fruit", "Gun"},
    CurrentOption = "Melee",
    Flag = "WeaponType",
    Callback = function(Value)
        SelectWeapon = Value
    end,
})

local World1Section = MainTab:CreateSection("World 1")

local AutoNewWorldToggle = MainTab:CreateToggle({
    Name = "Auto New World",
    CurrentValue = false,
    Flag = "AutoNewWorld",
    Callback = function(Value)
        _G.Settings.Main["Auto New World"] = Value
    end,
})

local AutoSaberToggle = MainTab:CreateToggle({
    Name = "Auto Saber",
    CurrentValue = false,
    Flag = "AutoSaber",
    Callback = function(Value)
        _G.Settings.Main["Auto Saber"] = Value
    end,
})

local AutoPoleToggle = MainTab:CreateToggle({
    Name = "Auto Pole",
    CurrentValue = false,
    Flag = "AutoPole",
    Callback = function(Value)
        _G.Settings.Main["Auto Pole"] = Value
    end,
})

local World2Section = MainTab:CreateSection("World 2")

local AutoThirdSeaToggle = MainTab:CreateToggle({
    Name = "Auto Third Sea",
    CurrentValue = false,
    Flag = "AutoThirdSea",
    Callback = function(Value)
        _G.Settings.Main["Auto Third Sea"] = Value
    end,
})

local AutoFactoryToggle = MainTab:CreateToggle({
    Name = "Auto Factory",
    CurrentValue = false,
    Flag = "AutoFactory",
    Callback = function(Value)
        _G.Settings.Main["Auto Factory"] = Value
    end,
})

local AutoRengokuToggle = MainTab:CreateToggle({
    Name = "Auto Rengoku",
    CurrentValue = false,
    Flag = "AutoRengoku",
    Callback = function(Value)
        _G.Settings.Main["Auto Rengoku"] = Value
    end,
})

local FightingSection = FightingTab:CreateSection("Fighting Styles")

local AutoSuperhumanToggle = FightingTab:CreateToggle({
    Name = "Auto Superhuman",
    CurrentValue = false,
    Flag = "AutoSuperhuman",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto Superhuman"] = Value
    end,
})

local AutoElectricClawToggle = FightingTab:CreateToggle({
    Name = "Auto Electric Claw",
    CurrentValue = false,
    Flag = "AutoElectricClaw",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto Electric Claw"] = Value
    end,
})

local AutoDeathStepToggle = FightingTab:CreateToggle({
    Name = "Auto Death Step",
    CurrentValue = false,
    Flag = "AutoDeathStep",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto Death Step"] = Value
    end,
})

local AutoDragonTalonToggle = FightingTab:CreateToggle({
    Name = "Auto Dragon Talon",
    CurrentValue = false,
    Flag = "AutoDragonTalon",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto Dragon Talon"] = Value
    end,
})

local AutoGodHumanToggle = FightingTab:CreateToggle({
    Name = "Auto God Human",
    CurrentValue = false,
    Flag = "AutoGodHuman",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto God Human"] = Value
    end,
})

local AutoSharkmanKarateToggle = FightingTab:CreateToggle({
    Name = "Auto Sharkman Karate",
    CurrentValue = false,
    Flag = "AutoSharkmanKarate",
    Callback = function(Value)
        _G.Settings.FightingStyle["Auto SharkMan Karate"] = Value
    end,
})

local BossSection = BossTab:CreateSection("Boss Farm")

local AutoAllBossToggle = BossTab:CreateToggle({
    Name = "Auto All Boss",
    CurrentValue = false,
    Flag = "AutoAllBoss",
    Callback = function(Value)
        _G.Settings.Boss["Auto All Boss"] = Value
    end,
})

local AutoBossSelectToggle = BossTab:CreateToggle({
    Name = "Auto Boss Select",
    CurrentValue = false,
    Flag = "AutoBossSelect",
    Callback = function(Value)
        _G.Settings.Boss["Auto Boss Select"] = Value
    end,
})

local RaidSection = RaidTab:CreateSection("Raids")

local AutoRaidsToggle = RaidTab:CreateToggle({
    Name = "Auto Raids",
    CurrentValue = false,
    Flag = "AutoRaids",
    Callback = function(Value)
        _G.Settings.Raids["Auto Raids"] = Value
    end,
})

local KillAuraToggle = RaidTab:CreateToggle({
    Name = "Kill Aura",
    CurrentValue = false,
    Flag = "KillAura",
    Callback = function(Value)
        _G.Settings.Raids["Kill Aura"] = Value
    end,
})

local AutoAwakenedToggle = RaidTab:CreateToggle({
    Name = "Auto Awakened",
    CurrentValue = false,
    Flag = "AutoAwakened",
    Callback = function(Value)
        _G.Settings.Raids["Auto Awakened"] = Value
    end,
})

local FruitSection = MiscTab:CreateSection("Devil Fruits")

local AutoBuyFruitToggle = MiscTab:CreateToggle({
    Name = "Auto Buy Random Fruits",
    CurrentValue = false,
    Flag = "AutoBuyFruits",
    Callback = function(Value)
        _G.Settings.Fruits["Auto Buy Random Fruits"] = Value
    end,
})

local AutoStoreFruitToggle = MiscTab:CreateToggle({
    Name = "Auto Store Fruits",
    CurrentValue = false,
    Flag = "AutoStoreFruits",
    Callback = function(Value)
        _G.Settings.Fruits["Auto Store Fruits"] = Value
    end,
})

local AutoFruitSniperToggle = MiscTab:CreateToggle({
    Name = "Auto Buy Fruit Sniper",
    CurrentValue = false,
    Flag = "AutoFruitSniper",
    Callback = function(Value)
        _G.Settings.Fruits["Auto Buy Devil Fruits Sniper"] = Value
    end,
})

local MiscSection = MiscTab:CreateSection("Miscellaneous")

local NoSoruCooldownToggle = MiscTab:CreateToggle({
    Name = "No Soru Cooldown",
    CurrentValue = false,
    Flag = "NoSoruCooldown",
    Callback = function(Value)
        _G.Settings.Misc["No Soru Cooldown"] = Value
    end,
})

local NoDashCooldownToggle = MiscTab:CreateToggle({
    Name = "No Dash Cooldown",
    CurrentValue = false,
    Flag = "NoDashCooldown",
    Callback = function(Value)
        _G.Settings.Misc["No Dash Cooldown"] = Value
    end,
})

local FlyToggle = MiscTab:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "Fly",
    Callback = function(Value)
        _G.Settings.Misc["Fly"] = Value
        if Value then
            StartFly()
        else
            StopFly()
        end
    end,
})

local FlySpeedSlider = MiscTab:CreateSlider({
    Name = "Fly Speed",
    Range = {1, 100},
    Increment = 1,
    Suffix = "Speed",
    CurrentValue = 1,
    Flag = "FlySpeed",
    Callback = function(Value)
        _G.Settings.Misc["Fly Speed"] = Value
    end,
})

local AutoRejoinToggle = MiscTab:CreateToggle({
    Name = "Auto Rejoin",
    CurrentValue = true,
    Flag = "AutoRejoin",
    Callback = function(Value)
        _G.Settings.Misc["Auto Rejoin"] = Value
    end,
})

local InfiniteEnergyToggle = MiscTab:CreateToggle({
    Name = "Infinite Energy",
    CurrentValue = false,
    Flag = "InfiniteEnergy",
    Callback = function(Value)
        _G.Settings.Misc["Infinities Energy"] = Value
    end,
})

local InfiniteGeppoToggle = MiscTab:CreateToggle({
    Name = "Infinite Geppo",
    CurrentValue = false,
    Flag = "InfiniteGeppo",
    Callback = function(Value)
        _G.Settings.Misc["Infinities Geppo"] = Value
    end,
})

local GeneralSection = SettingsTab:CreateSection("General Settings")

local DistanceSlider = SettingsTab:CreateSlider({
    Name = "Farm Distance",
    Range = {10, 100},
    Increment = 1,
    Suffix = "Studs",
    CurrentValue = 20,
    Flag = "FarmDistance",
    Callback = function(Value)
        _G.Settings.Configs["Distance Auto Farm"] = Value
    end,
})

local BringMobToggle = SettingsTab:CreateToggle({
    Name = "Bring Mobs",
    CurrentValue = true,
    Flag = "BringMobs",
    Callback = function(Value)
        _G.Settings.Configs["Bring Mob"] = Value
    end,
})

local BypassTPToggle = SettingsTab:CreateToggle({
    Name = "Bypass TP",
    CurrentValue = false,
    Flag = "BypassTP",
    Callback = function(Value)
        _G.Settings.Configs["Bypass TP"] = Value
    end,
})

local TeamDropdown = SettingsTab:CreateDropdown({
    Name = "Select Team",
    Options = {"Pirate", "Marine"},
    CurrentOption = "Pirate",
    Flag = "SelectTeam",
    Callback = function(Value)
        _G.Settings.Configs["Select Team"] = {Value}
    end,
})

local DoubleQuestToggle = SettingsTab:CreateToggle({
    Name = "Double Quest",
    CurrentValue = false,
    Flag = "DoubleQuest",
    Callback = function(Value)
        _G.Settings.Configs["Double Quest"] = Value
    end,
})

local SkillZToggle = SettingsTab:CreateToggle({
    Name = "Use Skill Z",
    CurrentValue = true,
    Flag = "SkillZ",
    Callback = function(Value)
        _G.Settings.Configs["Skill Z"] = Value
    end,
})

local SkillXToggle = SettingsTab:CreateToggle({
    Name = "Use Skill X",
    CurrentValue = true,
    Flag = "SkillX",
    Callback = function(Value)
        _G.Settings.Configs["Skill X"] = Value
    end,
})

local SkillCToggle = SettingsTab:CreateToggle({
    Name = "Use Skill C",
    CurrentValue = true,
    Flag = "SkillC",
    Callback = function(Value)
        _G.Settings.Configs["Skill C"] = Value
    end,
})

local SkillVToggle = SettingsTab:CreateToggle({
    Name = "Use Skill V",
    CurrentValue = true,
    Flag = "SkillV",
    Callback = function(Value)
        _G.Settings.Configs["Skill V"] = Value
    end,
})

local SaveButton = SettingsTab:CreateButton({
    Name = "Save Settings",
    Callback = function()
        Rayfield:Notify({
            Title = "BLADE X HUB",
            Content = "Settings saved successfully!",
            Duration = 3,
            Image = 4483362458,
        })
    end,
})

function getAllBladeHits(Sizes)
    local Hits = {}
    local Client = LocalPlayer
    local Enemies = Workspace.Enemies:GetChildren()
    for i = 1, #Enemies do
        local v = Enemies[i]
        local Human = v:FindFirstChildOfClass("Humanoid")
        if Human and Human.RootPart and Human.Health > 0 and Client:DistanceFromCharacter(Human.RootPart.Position) < Sizes + 5 then
            table.insert(Hits, Human.RootPart)
        end
    end
    return Hits
end

function AttackFunction()
    local ac = CombatFrameworkR.activeController
    if ac and ac.equipped then
        for indexincrement = 1, 1 do
            local bladehit = getAllBladeHits(60)
            if #bladehit > 0 then
                local AcAttack8 = debug.getupvalue(ac.attack, 5)
                local AcAttack9 = debug.getupvalue(ac.attack, 6)
                local AcAttack7 = debug.getupvalue(ac.attack, 4)
                local AcAttack10 = debug.getupvalue(ac.attack, 7)
                local NumberAc12 = (AcAttack8 * 798405 + AcAttack7 * 727595) % AcAttack9
                local NumberAc13 = AcAttack7 * 798405
                (function()
                    NumberAc12 = (NumberAc12 * AcAttack9 + NumberAc13) % 1099511627776
                    AcAttack8 = math.floor(NumberAc12 / AcAttack9)
                    AcAttack7 = NumberAc12 - AcAttack8 * AcAttack9
                end)()
                AcAttack10 = AcAttack10 + 1
                debug.setupvalue(ac.attack, 5, AcAttack8)
                debug.setupvalue(ac.attack, 6, AcAttack9)
                debug.setupvalue(ac.attack, 4, AcAttack7)
                debug.setupvalue(ac.attack, 7, AcAttack10)
                for k, v in pairs(ac.animator.anims.basic) do
                    v:Play(0.01, 0.01, 0.01)
                end
                if LocalPlayer.Character:FindFirstChildOfClass("Tool") and ac.blades and ac.blades[1] then
                    game:GetService("ReplicatedStorage").RigControllerEvent:FireServer("weaponChange", tostring(CurrentWeapon()))
                    game.ReplicatedStorage.Remotes.Validator:FireServer(math.floor(NumberAc12 / 1099511627776 * 16777215), AcAttack10)
                    game:GetService("ReplicatedStorage").RigControllerEvent:FireServer("hit", bladehit, 2, "")
                end
            end
        end
    end
end

function CurrentWeapon()
    local ac = CombatFrameworkR.activeController
    local ret = ac.blades[1]
    if not ret then
        return LocalPlayer.Character:FindFirstChildOfClass("Tool").Name
    end
    pcall(function()
        while ret.Parent ~= LocalPlayer.Character do
            ret = ret.Parent
        end
    end)
    if not ret then
        return LocalPlayer.Character:FindFirstChildOfClass("Tool").Name
    end
    return ret
end

function EquipWeapon(ToolName)
    if ToolName and LocalPlayer.Backpack:FindFirstChild(ToolName) then
        local tool = LocalPlayer.Backpack:FindFirstChild(ToolName)
        wait(0.1)
        LocalPlayer.Character.Humanoid:EquipTool(tool)
    end
end

function toTarget(pos)
    if not pos or not LocalPlayer.Character or not LocalPlayer.Character.HumanoidRootPart then
        return
    end
    
    local Distance = (pos.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
    local Speed = 300
    
    if _G.Settings.Configs["Bypass TP"] and Distance > 3000 then
        LocalPlayer.Character.HumanoidRootPart.CFrame = pos
        return
    end
    
    local tween_s = TweenService
    local info = TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear)
    local tween, err = pcall(function()
        tween = tween_s:Create(LocalPlayer.Character.HumanoidRootPart, info, {CFrame = pos})
        tween:Play()
    end)
end

function StartAutoFarm()
    spawn(function()
        while _G.AutoFarmLevelReal do
            task.wait()
            local Enemies = Workspace.Enemies:GetChildren()
            local closestEnemy = nil
            local closestDistance = math.huge
            
            for _, enemy in pairs(Enemies) do
                if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - enemy.HumanoidRootPart.Position).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestEnemy = enemy
                    end
                end
            end
            
            if closestEnemy then
                local weaponName = ""
                if SelectWeapon == "Melee" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Melee" then
                            weaponName = v.Name
                            break
                        end
                    end
                elseif SelectWeapon == "Sword" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Sword" then
                            weaponName = v.Name
                            break
                        end
                    end
                elseif SelectWeapon == "Fruit" then
                    for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                        if v.ToolTip == "Blox Fruit" then
                            weaponName = v.Name
                            break
                        end
                    end
                end
                
                if weaponName ~= "" then
                    EquipWeapon(weaponName)
                end
                
                toTarget(closestEnemy.HumanoidRootPart.CFrame * CFrame.new(0, 5, _G.Settings.Configs["Distance Auto Farm"]))
            end
        end
    end)
end

function StartFly()
    spawn(function()
        local BodyGyro = Instance.new("BodyGyro")
        local BodyVelocity = Instance.new("BodyVelocity")
        
        BodyGyro.Parent = LocalPlayer.Character.HumanoidRootPart
        BodyVelocity.Parent = LocalPlayer.Character.HumanoidRootPart
        
        BodyGyro.P = 9e4
        BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
        BodyGyro.cframe = LocalPlayer.Character.HumanoidRootPart.CFrame
        
        BodyVelocity.velocity = Vector3.new(0, 0, 0)
        BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
        
        while _G.Settings.Misc["Fly"] do
            local MoveDirection = LocalPlayer.Character.Humanoid.MoveDirection
            BodyVelocity.velocity = MoveDirection * _G.Settings.Misc["Fly Speed"] * 50
            
            if LocalPlayer.Character.Humanoid.MoveDirection == Vector3.new(0, 0, 0) then
                BodyVelocity.velocity = Vector3.new(0, 0, 0)
            end
            
            BodyGyro.cframe = Workspace.CurrentCamera.CoordinateFrame
            task.wait()
        end
        
        BodyGyro:Destroy()
        BodyVelocity:Destroy()
    end)
end

function StopFly()
    _G.Settings.Misc["Fly"] = false
end

spawn(function()
    while task.wait(0.1) do
        local ac = CombatFrameworkR.activeController
        if ac and ac.equipped then
            if _G.Settings.Configs["Fast Attack"] then
                AttackFunction()
                if _G.Settings.Configs["Fast Attack Type"][1] == "Normal" then
                    if tick() - cooldownfastattack > 0.9 then
                        wait(0.1)
                        cooldownfastattack = tick()
                    end
                elseif _G.Settings.Configs["Fast Attack Type"][1] == "Fast" then
                    if tick() - cooldownfastattack > 1.5 then
                        wait(0.01)
                        cooldownfastattack = tick()
                    end
                elseif _G.Settings.Configs["Fast Attack Type"][1] == "Slow" then
                    if tick() - cooldownfastattack > 0.3 then
                        wait(0.7)
                        cooldownfastattack = tick()
                    end
                end
            end
        end
    end
end)

spawn(function()
    while task.wait(1) do
        if _G.Settings.Configs["Auto Haki"] then
            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
            end
        end
    end
end)

spawn(function()
    while task.wait(0.5) do
        if SelectWeapon == "Melee" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Melee" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        elseif SelectWeapon == "Sword" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Sword" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        elseif SelectWeapon == "Fruit" then
            for _, v in pairs(LocalPlayer.Backpack:GetChildren()) do
                if v.ToolTip == "Blox Fruit" then
                    if LocalPlayer.Backpack:FindFirstChild(tostring(v.Name)) then
                        _G.Settings.Configs["Select Weapon"] = {v.Name}
                        break
                    end
                end
            end
        end
    end
end)

Rayfield:Notify({
    Title = "BLADE X HUB",
    Content = "Script loaded successfully!",
    Duration = 5,
    Image = 4483362458,
})

print("BLADE X HUB loaded successfully!")
print("Created by: snipe")
print("Discord: https://discord.gg/D46Chf9znu")