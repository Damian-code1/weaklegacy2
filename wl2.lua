--[[
    WEAK LEGACY 2 · Speed + Noclip
    Glassmorphism UI + Snow + Samurai BG
    Executor: Potassium
]]

local plr = game:GetService("Players").LocalPlayer
local RS  = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TW  = game:GetService("TweenService")

-- ═══════ LOGIC ═══════
local cfg = { speed = false, noclip = false }
local VEL = 90
local orig = {}

local function aplicarNoclip(activar)
    local ch = plr.Character
    if not ch then return end
    if activar then
        for _, p in ipairs(ch:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                orig[p] = true
                p.CanCollide = false
            end
        end
    else
        for p in pairs(orig) do
            if p and p.Parent then p.CanCollide = true end
        end
        orig = {}
    end
end

RS.RenderStepped:Connect(function()
    local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if cfg.speed then
        hum.WalkSpeed = VEL
        if hum.UseJumpPower then hum.JumpPower = 120 else hum.JumpHeight = 40 end
    end
    if cfg.noclip then
        for _, p in ipairs(plr.Character:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then
                orig[p] = true
                p.CanCollide = false
            end
        end
    end
end)

plr.CharacterAdded:Connect(function()
    orig = {}
    task.wait(0.6)
    if cfg.noclip then aplicarNoclip(true) end
end)

-- ═══════ UI SETUP ═══════
local gui = Instance.new("ScreenGui")
gui.Name = "WL2_SpeedNoclip"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = plr:WaitForChild("PlayerGui")

-- main container
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 340, 0, 420)
main.Position = UDim2.new(0.5, -170, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
main.BackgroundTransparency = 0.15
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

-- stroke border glow
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Transparency = 0.82
stroke.Thickness = 1.2
stroke.Parent = main

-- ═══════ BACKGROUND IMAGE (samurai) ═══════
local bg = Instance.new("ImageLabel")
bg.Name = "BG"
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundTransparency = 1
bg.Image = "rbxassetid://108723741437498" -- replace with your uploaded samurai asset id
bg.ImageTransparency = 0.55
bg.ScaleType = Enum.ScaleType.Crop
bg.ZIndex = 0
bg.Parent = main

-- dark overlay for glassmorphism depth
local overlay = Instance.new("Frame")
overlay.Name = "Overlay"
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(6, 6, 10)
overlay.BackgroundTransparency = 0.35
overlay.BorderSizePixel = 0
overlay.ZIndex = 1
overlay.Parent = main

-- ═══════ SNOW PARTICLES ═══════
local snowContainer = Instance.new("Frame")
snowContainer.Name = "Snow"
snowContainer.Size = UDim2.new(1, 0, 1, 0)
snowContainer.BackgroundTransparency = 1
snowContainer.ClipsDescendants = true
snowContainer.ZIndex = 2
snowContainer.Parent = main

local MAX_FLAKES = 35
local flakes = {}

local function spawnFlake()
    if #flakes >= MAX_FLAKES then return end
    local f = Instance.new("Frame")
    local sz = math.random(2, 5)
    f.Size = UDim2.new(0, sz, 0, sz)
    local startX = math.random(0, 340)
    f.Position = UDim2.new(0, startX, 0, -sz)
    f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    f.BackgroundTransparency = math.random(40, 75) / 100
    f.BorderSizePixel = 0
    f.ZIndex = 2
    f.Parent = snowContainer
    Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)

    local dur = math.random(30, 70) / 10
    local drift = math.random(-30, 30)
    local tw = TW:Create(f, TweenInfo.new(dur, Enum.EasingStyle.Linear), {
        Position = UDim2.new(0, startX + drift, 1, 10)
    })
    tw:Play()
    table.insert(flakes, { obj = f, tween = tw })
    tw.Completed:Connect(function()
        f:Destroy()
        for i, v in ipairs(flakes) do
            if v.obj == f then table.remove(flakes, i) break end
        end
    end)
end

-- staggered snow spawn
task.spawn(function()
    while gui.Parent do
        spawnFlake()
        task.wait(math.random(8, 20) / 10)
    end
end)

-- ═══════ HEADER ═══════
local content = Instance.new("Frame")
content.Name = "Content"
content.Size = UDim2.new(1, 0, 1, 0)
content.BackgroundTransparency = 1
content.ZIndex = 3
content.Parent = main

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -24, 0, 36)
title.Position = UDim2.new(0, 12, 0, 14)
title.BackgroundTransparency = 1
title.Text = "WEAK LEGACY 2"
title.TextColor3 = Color3.fromRGB(240, 240, 245)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3
title.Parent = content

local subtitle = Instance.new("TextLabel")
subtitle.Name = "Sub"
subtitle.Size = UDim2.new(1, -24, 0, 18)
subtitle.Position = UDim2.new(0, 12, 0, 42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Speed & Noclip"
subtitle.TextColor3 = Color3.fromRGB(160, 160, 170)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 11
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.ZIndex = 3
subtitle.Parent = content

-- divider
local div = Instance.new("Frame")
div.Size = UDim2.new(1, -24, 0, 1)
div.Position = UDim2.new(0, 12, 0, 70)
div.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
div.BackgroundTransparency = 0.88
div.BorderSizePixel = 0
div.ZIndex = 3
div.Parent = content

-- ═══════ TOGGLE BUILDER ═══════
local function createToggle(name, desc, yPos, cfgKey, onDisable)
    -- card
    local card = Instance.new("Frame")
    card.Name = name
    card.Size = UDim2.new(1, -24, 0, 70)
    card.Position = UDim2.new(0, 12, 0, yPos)
    card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    card.BackgroundTransparency = 0.92
    card.BorderSizePixel = 0
    card.ZIndex = 3
    card.Parent = content
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = Color3.fromRGB(255, 255, 255)
    cardStroke.Transparency = 0.9
    cardStroke.Thickness = 1
    cardStroke.Parent = card

    -- label
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.65, -10, 0, 22)
    lbl.Position = UDim2.new(0, 14, 0, 14)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.fromRGB(235, 235, 240)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 4
    lbl.Parent = card

    -- description
    local dsc = Instance.new("TextLabel")
    dsc.Size = UDim2.new(0.65, -10, 0, 16)
    dsc.Position = UDim2.new(0, 14, 0, 38)
    dsc.BackgroundTransparency = 1
    dsc.Text = desc
    dsc.TextColor3 = Color3.fromRGB(130, 130, 140)
    dsc.Font = Enum.Font.Gotham
    dsc.TextSize = 10
    dsc.TextXAlignment = Enum.TextXAlignment.Left
    dsc.ZIndex = 4
    dsc.Parent = card

    -- toggle track
    local track = Instance.new("Frame")
    track.Name = "Track"
    track.Size = UDim2.new(0, 44, 0, 24)
    track.Position = UDim2.new(1, -58, 0.5, -12)
    track.BackgroundColor3 = Color3.fromRGB(50, 50, 58)
    track.BorderSizePixel = 0
    track.ZIndex = 4
    track.Parent = card
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    -- toggle knob
    local knob = Instance.new("Frame")
    knob.Name = "Knob"
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = UDim2.new(0, 3, 0.5, -9)
    knob.BackgroundColor3 = Color3.fromRGB(200, 200, 210)
    knob.BorderSizePixel = 0
    knob.ZIndex = 5
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    -- click area
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.ZIndex = 6
    btn.Parent = card

    local ON_TRACK  = Color3.fromRGB(45, 150, 85)
    local OFF_TRACK = Color3.fromRGB(50, 50, 58)
    local ON_KNOB   = Color3.fromRGB(255, 255, 255)
    local OFF_KNOB  = Color3.fromRGB(200, 200, 210)

    local tweenInfo = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    btn.MouseButton1Click:Connect(function()
        cfg[cfgKey] = not cfg[cfgKey]
        local on = cfg[cfgKey]

        TW:Create(track, tweenInfo, {
            BackgroundColor3 = on and ON_TRACK or OFF_TRACK
        }):Play()
        TW:Create(knob, tweenInfo, {
            Position = on and UDim2.new(0, 23, 0.5, -9) or UDim2.new(0, 3, 0.5, -9),
            BackgroundColor3 = on and ON_KNOB or OFF_KNOB
        }):Play()

        if not on and onDisable then onDisable() end
    end)
end

-- ═══════ TOGGLES ═══════
createToggle("Speed", "WalkSpeed " .. VEL .. " + boosted jump", 86, "speed", function()
    local h = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    if h then
        h.WalkSpeed = 16
        if h.UseJumpPower then h.JumpPower = 50 else h.JumpHeight = 7.2 end
    end
end)

createToggle("Noclip", "Phase through all parts", 170, "noclip", function()
    aplicarNoclip(false)
end)

-- ═══════ CLOSE BUTTON ═══════
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "Close"
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -38, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BackgroundTransparency = 0.92
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(180, 180, 190)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 5
closeBtn.Parent = content
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)

local minimized = false
closeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TW:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
        Size = minimized and UDim2.new(0, 340, 0, 66) or UDim2.new(0, 340, 0, 420)
    }):Play()
    closeBtn.Text = minimized and "+" or "×"
end)

-- ═══════ FOOTER ═══════
local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1, 0, 0, 20)
footer.Position = UDim2.new(0, 0, 1, -28)
footer.BackgroundTransparency = 1
footer.Text = "potassium · weak legacy 2"
footer.TextColor3 = Color3.fromRGB(90, 90, 100)
footer.Font = Enum.Font.Gotham
footer.TextSize = 9
footer.ZIndex = 3
footer.Parent = content
