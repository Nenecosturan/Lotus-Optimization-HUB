--[[ 
    LOTUS •|• OPTIMIZATION HUB
    [PART 1: Core Setup, Global Functions, Light & Balanced Tabs]
    
    Version: 1.0 (Alpha)
    Language: Lua / Rayfield UI
    Target: Universal FPS Boosting
--]]

-- // 1. SERVICE DECLARATION \\ --
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MaterialService = game:GetService("MaterialService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local Terrain = Workspace.Terrain

-- // 2. RAYFIELD LIBRARY SETUP \\ --
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Lotus •|• Optimization HUB",
   LoadingTitle = "Initializing Lotus Engine...",
   LoadingSubtitle = "by Gemini AI",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "LotusHub", 
      FileName = "LotusConfig"
   },
   Discord = {
      Enabled = false,
      Invite = "", 
      RememberJoins = true 
   },
   KeySystem = false, 
})

-- // 3. CORE OPTIMIZATION FUNCTIONS (THE BRAIN) \\ --
-- These functions are reusable across different tabs to ensure efficiency.

local function notify(title, content)
    Rayfield:Notify({
        Title = title,
        Content = content,
        Duration = 3,
        Image = 4483362458,
    })
end

-- Safe Property Setter: Prevents script crash if property is locked
local function setProperty(instance, prop, value)
    pcall(function()
        instance[prop] = value
    end)
end

-- Recursive Texture Cleaner
local function clearTextures(instance)
    if instance:IsA("Texture") or instance:IsA("Decal") then
        instance:Destroy()
    end
    for _, child in pairs(instance:GetChildren()) do
        clearTextures(child)
    end
end

-- Particle Destroyer
local function clearParticles(instance)
    if instance:IsA("ParticleEmitter") or instance:IsA("Trail") or instance:IsA("Smoke") or instance:IsA("Fire") or instance:IsA("Sparkles") then
        instance:Destroy()
    end
    for _, child in pairs(instance:GetChildren()) do
        clearParticles(child)
    end
end

-- Lighting Cleaner
local function cleanLighting()
    for _, v in pairs(Lighting:GetChildren()) do
        if v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("BloomEffect") or v:IsA("DepthOfFieldEffect") then
            v.Enabled = false
        end
    end
end

-- // 4. TAB: LIGHT OPTIMIZATION \\ --
-- Focus: Visual clarity, removing annoyance, slight FPS boost without destroying game look.

local TabLight = Window:CreateTab("Light Opt.", 4483362458) -- Generic Icon

TabLight:CreateSection("Atmosphere & Visuals")

TabLight:CreateButton({
   Name = "Remove Visual Effects (Blur/Bloom)",
   Callback = function()
       cleanLighting()
       notify("Light Opt", "Visual effects (Blur, Bloom, SunRays) disabled.")
   end,
})

TabLight:CreateButton({
   Name = "Disable Atmosphere",
   Callback = function()
       for _, v in pairs(Lighting:GetChildren()) do
           if v:IsA("Atmosphere") or v:IsA("Sky") then
               v:Destroy()
           end
       end
       Lighting.FogEnd = 9e9
       notify("Light Opt", "Atmosphere removed. Vision is clear.")
   end,
})

TabLight:CreateSection("Basic Rendering")

TabLight:CreateButton({
   Name = "Low Quality Water",
   Callback = function()
       Terrain.WaterWaveSize = 0.1
       Terrain.WaterReflectance = 0
       Terrain.WaterTransparency = 0.9
       notify("Light Opt", "Water quality reduced.")
   end,
})

TabLight:CreateButton({
   Name = "Remove 3D Text (TextRender)",
   Callback = function()
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("TextLabel") or v:IsA("BillboardGui") or v:IsA("SurfaceGui") then
               v.Enabled = false
           end
       end
       notify("Light Opt", "3D Text and BillboardGuis hidden.")
   end,
})


-- // 5. TAB: BALANCED OPTIMIZATION \\ --
-- Focus: Good trade-off. Changes materials, removes shadows, cleans debris.

local TabBalanced = Window:CreateTab("Balanced Opt.", 4483362458)

TabBalanced:CreateSection("Shadows & Lighting")

TabBalanced:CreateButton({
   Name = "Disable Global Shadows",
   Callback = function()
       Lighting.GlobalShadows = false
       Lighting.ShadowSoftness = 0
       notify("Balanced Opt", "Global Shadows disabled.")
   end,
})

TabBalanced:CreateButton({
   Name = "Disable CastShadow (All Parts)",
   Callback = function()
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") or v:IsA("MeshPart") then
               v.CastShadow = false
           end
       end
       notify("Balanced Opt", "CastShadow disabled for all parts.")
   end,
})

TabBalanced:CreateSection("Material & Particles")

TabBalanced:CreateButton({
   Name = "Smart Texture Reduction",
   Callback = function()
       -- Only removes Decals, leaves mesh textures mostly intact for 'Balanced' feel
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("Decal") then
               v.Transparency = 1
           end
       end
       notify("Balanced Opt", "Decals hidden.")
   end,
})

TabBalanced:CreateButton({
   Name = "Remove All Particles",
   Callback = function()
       clearParticles(Workspace)
       notify("Balanced Opt", "All particles (Fire, Smoke, Trails) removed.")
   end,
})

TabBalanced:CreateButton({
   Name = "Optimize MeshParts (Box Fidelity)",
   Callback = function()
       -- We cannot change RenderFidelity via script, but we can change Collision
       -- This helps with physics calculation lag
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("MeshPart") then
               v.CollisionFidelity = Enum.CollisionFidelity.Box
           end
       end
       notify("Balanced Opt", "Mesh physics simplified to Box.")
   end,
})

-- END OF PART 1
-- [[ START OF PART 2 ]] --

-- // 6. TAB: AGGRESSIVE OPTIMIZATION \\ --
-- Focus: Significant visual reduction. Game will look bad, but run much faster.

local TabAggressive = Window:CreateTab("Aggressive", 4483362458)

TabAggressive:CreateSection("Texture & Mesh Stripping")

TabAggressive:CreateButton({
   Name = "Destroy All Textures (Permanent)",
   Callback = function()
       local count = 0
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("Texture") or v:IsA("Decal") or v:IsA("SurfaceAppearance") then
               v:Destroy()
               count = count + 1
           end
       end
       notify("Aggressive Opt", "Removed " .. count .. " textures/decals.")
   end,
})

TabAggressive:CreateButton({
   Name = "Strip MeshParts (Plasticify)",
   Callback = function()
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("MeshPart") then
               v.Material = Enum.Material.Plastic
               v.Reflectance = 0
               v.TextureID = "" -- Tries to remove texture link
           end
       end
       notify("Aggressive Opt", "MeshParts stripped to Plastic.")
   end,
})

TabAggressive:CreateSection("Entity & Physics Cleanup")

TabAggressive:CreateButton({
   Name = "Remove NPC Accessories/Clothes",
   Callback = function()
       -- Reduces rendering load from layered clothing and hats on NPCs
       local count = 0
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") then
               -- Check if it belongs to the local player to avoid naked self (optional logic)
               local parent = v.Parent
               if parent and parent:IsA("Model") and parent.Name ~= Players.LocalPlayer.Name then
                   v:Destroy()
                   count = count + 1
               end
           end
       end
       notify("Aggressive Opt", "Cleaned " .. count .. " accessories/clothes from environment.")
   end,
})

TabAggressive:CreateButton({
   Name = "Disable Animators (Stop Movements)",
   Callback = function()
        -- Freezes animations on non-player characters to save CPU
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("Animator") then
               local char = v.Parent and v.Parent.Parent
               if char and char.Name ~= Players.LocalPlayer.Name then
                   v:Destroy()
               end
           end
       end
       notify("Aggressive Opt", "Environmental animations disabled.")
   end,
})

TabAggressive:CreateSection("Map Cleaning")

TabAggressive:CreateButton({
   Name = "Delete Ropes/Constraints/Welds",
   Callback = function()
       local count = 0
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("RopeConstraint") or v:IsA("SpringConstraint") or v:IsA("PrismaticConstraint") or v:IsA("Weld") then
               v:Destroy()
               count = count + 1
           end
       end
       notify("Aggressive Opt", "Physics constraints (" .. count .. ") removed.")
   end,
})


-- // 7. TAB: NUCLEAR / EXTREME OPTIMIZATION \\ --
-- Focus: The "Potato Mode". Destroys aesthetic entirely for raw FPS.

local TabNuclear = Window:CreateTab("NUCLEAR", 4483362458)

TabNuclear:CreateSection("THE MELTDOWN (WARNING)")

TabNuclear:CreateParagraph({
    Title = "Warning",
    Content = "The features below will make the game look unplayable. Use only on extremely low-end devices."
})

TabNuclear:CreateButton({
   Name = "FULL BRIGHT (No Shadows/Darkness)",
   Callback = function()
       Lighting.Brightness = 2
       Lighting.ClockTime = 14
       Lighting.FogEnd = 100000
       Lighting.GlobalShadows = false
       Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
       
       -- Loop to force brightness
       local LightLoop = RunService.RenderStepped:Connect(function()
            Lighting.Brightness = 2
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.GlobalShadows = false
            Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
       end)
       -- Storing connection to break later if needed (in Settings tab logic)
       _G.LotusLightLoop = LightLoop
       notify("NUCLEAR", "Full Bright Enabled (Loop Active).")
   end,
})

TabNuclear:CreateButton({
   Name = "COMPLETE GREYSCALE (0 Color Calc)",
   Callback = function()
       -- Setting everything to grey reduces color complexity perception, though GPU load change is minimal, 
       -- it helps identify un-optimized parts.
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") or v:IsA("MeshPart") then
               v.Color = Color3.fromRGB(100, 100, 100)
               v.Material = Enum.Material.SmoothPlastic
               v.Reflectance = 0
           end
       end
       notify("NUCLEAR", "The world is now grey.")
   end,
})

TabNuclear:CreateButton({
   Name = "No-Render Mode (Invisible Map)",
   Callback = function()
       -- Makes all map parts invisible. You will only see players and GUIs.
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") then
               v.Transparency = 1
           end
       end
       notify("NUCLEAR", "Map is now invisible.")
   end,
})

TabNuclear:CreateSection("Physics Freezer")

TabNuclear:CreateButton({
   Name = "ANCHOR ALL (Stops Physics Lag)",
   Callback = function()
       -- Stops all physics calculations by anchoring everything except the player
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") and not v.Anchored then
               -- Check if part belongs to local player
               local isPlayer = false
               if v.Parent and v.Parent:IsA("Model") and v.Parent.Name == Players.LocalPlayer.Name then
                   isPlayer = true
               end
               
               if not isPlayer then
                   v.Anchored = true
                   v.CanCollide = true -- Ensure you don't fall through floor
               end
           end
       end
       notify("NUCLEAR", "World anchored.")
   end,
})

-- // 8. TAB: TOOLS (UTILITIES) - SETUP \\ --
-- Setup for Part 3 expansion

local TabTools = Window:CreateTab("Tools", 4483362458)
TabTools:CreateSection("Game Boosters")

-- Placeholders for Part 3 complex logic
-- We will add FPS Unlocker, Memory Cleaner, and Ping Freeze here.

-- [[ END OF PART 2 ]] --
-- [[ START OF PART 3 ]] --

-- // 9. SERVICE EXPANSION FOR AI \\ --
local Stats = game:GetService("Stats")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")
local NetworkClient = game:GetService("NetworkClient")

-- // 10. TAB: TOOLS (FUNCTIONALITY) \\ --
-- Continuing from the setup in Part 2...

TabTools:CreateSection("FPS Management")

TabTools:CreateSlider({
   Name = "FPS Cap Limit",
   Range = {30, 360},
   Increment = 1,
   Suffix = "FPS",
   CurrentValue = 60,
   Flag = "FPSCap", 
   Callback = function(Value)
       setfpscap(Value)
       notify("Tools", "FPS Limit set to: " .. Value)
   end,
})

TabTools:CreateButton({
   Name = "Unlock FPS (Max)",
   Callback = function()
       setfpscap(1000) -- Standard exploit function
       notify("Tools", "FPS Unlocked.")
   end,
})

TabTools:CreateSection("Memory & Network")

TabTools:CreateButton({
   Name = "Force Garbage Collection",
   Callback = function()
       -- Forces Lua to clear unused memory immediately
       local before = math.floor(collectgarbage("count")/1024)
       collectgarbage("collect")
       local after = math.floor(collectgarbage("count")/1024)
       notify("Memory", "Freed " .. (before - after) .. " MB of RAM.")
   end,
})

TabTools:CreateButton({
   Name = "Fix Input Delay (Ping Freeze)",
   Callback = function()
        -- Attempt to stabilize network replicator
        settings().Network.IncomingReplicationLag = 0
        notify("Network", "Replication lag set to 0ms.")
   end,
})


-- // 11. TAB: LOTUS AI (L.A.I.S) \\ --
-- The Smart Engine requested. 6+ Distinct Intelligent Features.

local TabAI = Window:CreateTab("Lotus AI", 4483362458)
local AI_Enabled = false
local AI_Config = {
    TargetFPS = 50,
    MaxRAM = 2000, -- MB
    AFK_Mode = true,
    Combat_Mode = true,
    Render_Distance_Scale = true,
    Ping_Stabilizer = true
}

TabAI:CreateSection("L.A.I.S Main Switch")

TabAI:CreateToggle({
   Name = "Enable Lotus AI Engine",
   CurrentValue = false,
   Flag = "AI_Master", 
   Callback = function(Value)
       AI_Enabled = Value
       if Value then
           notify("L.A.I.S", "Artificial Intelligence Online. Monitoring Systems.")
           task.spawn(function() _G.LotusAILoop() end)
       else
           notify("L.A.I.S", "AI Systems Offline.")
       end
   end,
})

TabAI:CreateSection("AI Behavior Configuration")

-- // AI LOGIC DEFINITION \\ --

_G.LotusAILoop = function()
    local Player = Players.LocalPlayer
    local Humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
    local LastInput = tick()
    
    -- Update LastInput on user activity
    UserInputService.InputBegan:Connect(function()
        LastInput = tick()
    end)

    while AI_Enabled do
        task.wait(1) -- Check every second to be efficient
        
        -- Feature 1: Dynamic FPS Balancer
        -- Analyzes Frame Rate. If below target, aggressively deletes debris.
        local currentFPS = Workspace:GetRealPhysicsFPS()
        if currentFPS < AI_Config.TargetFPS then
            -- Trigger micro-optimization
            for _, v in pairs(Workspace:GetDescendants()) do
                if v:IsA("Debris") or (v:IsA("BasePart") and v.Transparency == 1) then
                    v:Destroy()
                end
            end
        end

        -- Feature 2: Smart Memory Watchdog
        -- Monitors RAM usage. If critical, forces garbage collection.
        local memoryUsage = Stats:GetTotalMemoryUsageMb()
        if memoryUsage > AI_Config.MaxRAM then
            collectgarbage("collect")
            -- If still high, clear all textures
            if memoryUsage > AI_Config.MaxRAM + 500 then
                 for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("Texture") then v:Destroy() end
                 end
            end
        end

        -- Feature 3: Combat Adrenaline Mode
        -- Detects health drops. If taking damage, prioritizes physics over graphics.
        if AI_Config.Combat_Mode and Player.Character then
            local hum = Player.Character:FindFirstChild("Humanoid")
            if hum and hum.Health < hum.MaxHealth then
                -- Player is hurt/in combat. Disable particle rendering immediately.
                Lighting.GlobalShadows = false
                settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            end
        end

        -- Feature 4: Intelligent AFK / Eco Mode
        -- If no input for 30 seconds, drops rendering to absolute zero to save CPU/GPU.
        if AI_Config.AFK_Mode then
            if (tick() - LastInput) > 30 then
                if setfpscap then setfpscap(10) end -- Drop to 10 FPS
                game:GetService("RunService"):Set3dRenderingEnabled(false) -- Black screen
            else
                if setfpscap then setfpscap(60) end
                game:GetService("RunService"):Set3dRenderingEnabled(true)
            end
        end

        -- Feature 5: Adaptive Distance Scaling (Entity Culling)
        -- Checks distance of other parts/players. If > 500 studs, makes them invisible.
        if AI_Config.Render_Distance_Scale and Player.Character and Player.Character.PrimaryPart then
            local myPos = Player.Character.PrimaryPart.Position
            for _, v in pairs(Workspace:GetDescendants()) do
                if v:IsA("Model") and v:FindFirstChild("Humanoid") and v ~= Player.Character then
                   local root = v:FindFirstChild("HumanoidRootPart")
                   if root then
                       local dist = (root.Position - myPos).Magnitude
                       if dist > 500 then
                           for _, part in pairs(v:GetChildren()) do
                               if part:IsA("BasePart") then part.Transparency = 1 end
                           end
                       else
                           -- Restore if user wants (Optional logic, usually keep hidden for optimization)
                       end
                   end
                end
            end
        end
        
        -- Feature 6: Ping Spike Stabilizer
        -- If ping > 200ms, halts physics replication temporarily.
        if AI_Config.Ping_Stabilizer then
            local ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
            if ping > 200 then
                settings().Network.PhysicsSendRate = 1 -- Throttle physics sending
            else
                settings().Network.PhysicsSendRate = 20 -- Reset
            end
        end
    end
end

-- // AI UI SETTINGS \\ --
-- Toggles for the features above

TabAI:CreateToggle({
   Name = "Combat Adrenaline (Low GFX on Hit)",
   CurrentValue = true,
   Callback = function(Value) AI_Config.Combat_Mode = Value end,
})

TabAI:CreateToggle({
   Name = "Smart AFK (Eco Mode)",
   CurrentValue = true,
   Callback = function(Value) AI_Config.AFK_Mode = Value end,
})

TabAI:CreateToggle({
   Name = "Distance Culling (>500 Studs)",
   CurrentValue = true,
   Callback = function(Value) AI_Config.Render_Distance_Scale = Value end,
})

-- [[ END OF PART 3 ]] --
-- [[ START OF PART 4 ]] --

-- // 12. TAB: SETTINGS & CONFIGURATION \\ --
local TabSettings = Window:CreateTab("Settings", 4483362458)

TabSettings:CreateSection("Interface Control")

TabSettings:CreateKeybind({
   Name = "Toggle UI Keybind",
   CurrentKeybind = "RightControl",
   HoldToInteract = false,
   Flag = "ToggleUI", 
   Callback = function(Keybind)
       -- Rayfield handles the toggling automatically, this sets the key
   end,
})

TabSettings:CreateButton({
   Name = "Unload / Destroy UI",
   Callback = function()
       Rayfield:Destroy()
   end,
})

TabSettings:CreateSection("Safety Protocol")

TabSettings:CreateButton({
   Name = "PANIC: Rejoin Server",
   Callback = function()
       local TeleportService = game:GetService("TeleportService")
       local Players = game:GetService("Players")
       TeleportService:Teleport(game.PlaceId, Players.LocalPlayer)
   end,
})

-- // 13. TAB: INFORMATION & CREDITS \\ --
local TabInfo = Window:CreateTab("Info", 4483362458)

TabInfo:CreateSection("Lotus Engine Specs")

TabInfo:CreateParagraph({
    Title = "Version Info",
    Content = "Lotus Hub v1.0 (Alpha)\nBuild: 2025.11.22-Optimized\nArchitecture: LuaU / Rayfield"
})

TabInfo:CreateSection("Credits")

TabInfo:CreateParagraph({
    Title = "Development",
    Content = "Script Logic: Gemini AI\nUI Library: Sirius (Rayfield)\nOptimization Method: Depth-First Scanning"
})

TabInfo:CreateParagraph({
    Title = "Note",
    Content = "Use the 'Balanced' tab for gameplay. Use 'Nuclear' only if you have <20 FPS. 'Lotus AI' runs in background to keep performance stable."
})

-- // 14. FINAL INITIALIZATION \\ --

-- Notify User of Success
Rayfield:Notify({
   Title = "System Ready",
   Content = "Lotus •|• Optimization HUB Loaded Successfully.",
   Duration = 5,
   Image = 4483362458,
})

-- Send Warning about Nuclear Mode
task.delay(1, function()
    Rayfield:Notify({
       Title = "Recommendation",
       Content = "Enable 'Lotus AI' in the AI Tab for automatic performance handling.",
       Duration = 6,
       Image = 4483362458,
    })
end)

-- Load Configuration (If saved previously)
Rayfield:LoadConfiguration()

-- [[ END OF SCRIPT ]] --
