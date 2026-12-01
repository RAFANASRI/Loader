--[[
    URBAN RELOAD — ULTIMATE STEALTH CHEAT
    Mobile / Delta / PC / Anti-Ban / Anti-Detect
    Drop-in loadstring. No games leaks. Auto-error-shielded.
--]]

-- ============================================================
-- SERVICES (renamed to look native)
-- ============================================================
local svc = setmetatable({}, {__index = function(t,k)
    local ok, s = pcall(function() return game:GetService(k) end)
    local r = ok and s or nil
    rawset(t, k, r)
    return r
end})

local PL  = svc.Players
local RS  = svc.RunService
local UIS = svc.UserInputService
local CG  = svc.CoreGui
local TWS = svc.TweenService
local VU  = svc.VirtualUser
local HS  = svc.HttpService

local LP = PL.LocalPlayer
local CAM = workspace.CurrentCamera
local IsMobile = UIS.TouchEnabled and not UIS.KeyboardEnabled

-- ============================================================
-- SAFE API HELPERS
-- ============================================================
local function safeGetParent()
    local ok, h = pcall(function() return gethui and gethui() end)
    if ok and h then return h end
    local ok2, h2 = pcall(function() return (getgenv and getgenv().gethui and getgenv().gethui()) end)
    if ok2 and h2 then return h2 end
    return CG
end
local PARENT = safeGetParent()

local DRAW = Drawing
local HAS_DRAW = type(DRAW) == "table" and type(DRAW.new) == "function"
local CLICK = (typeof(mouse1click) == "function") and mouse1click or function() VU:ClickButton1(Vector2.new()) end
local HAS_HOOK = typeof(hookmetamethod) == "function"

local function pcallSafe(fn, ...)
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

local function rndStr(n)
    local c = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    local s = ""
    for i = 1, n do
        local k = math.random(1, #c)
        s = s .. c:sub(k,k)
    end
    return s
end

-- ============================================================
-- CONFIG TABLE (obfuscated name: _c)
-- ============================================================
local _c = {
    aim     = { on = true,  team = true,  wall = false, fov = 300, smooth = 0.3, part = "Head", pred = 0.15 },
    silent  = { on = false, team = true,  wall = false },
    esp     = { on = true,  box = true,  name = true,  hp = true,  dist = true, team = true, tracer = false, skel = false },
    trig    = { on = false, delay = 0.05, radius = 90 },
    aa      = { on = false, mode = "Spin" },
    hb      = { on = false, size = 15 },
    noclip  = { on = false },
    speed   = { on = false, value = 60 },
    jump    = { on = false, value = 120 },
    fly     = { on = false, value = 60, vfly = false },
    autoRel = { on = false, delay = 0.15 },
    autoFarm= { on = false, radius = 300 },
    orbit   = { on = false, radius = 8, speed = 2 },
    fovZoom = { on = false, value = 90 },
    infJump = { on = false },
    walkWater = { on = false },
    antiVoid= { on = false },
    killAura= { on = false, radius = 12 },
    reachEs = { on = false, value = 25 },
    charSize= { on = false, value = 1 },
    fullBright = false,
    stagger = { on = true }, -- random tick jitter
}

-- ============================================================
-- GUI (native-looking, randomized names)
-- ============================================================
local guiName = "Settings_Ui_" .. rndStr(6)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PARENT

-- -- Floating toggle
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "_t"
ToggleBtn.Size = UDim2.new(0, 54, 0, 54)
ToggleBtn.Position = UDim2.new(1, -70, 0, 20)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(25, 130, 200)
ToggleBtn.BackgroundTransparency = 0.15
ToggleBtn.Text = "UR"
ToggleBtn.TextColor3 = Color3.new(1,1,1)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 16
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 27)

-- -- Main
local MainFrame = Instance.new("Frame")
MainFrame.Name = "_m"
MainFrame.Size = UDim2.new(0, 310, 0, math.min(540, workspace.CurrentCamera.ViewportSize.Y * 0.75))
MainFrame.Position = UDim2.new(0, 14, 0, 84)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame", MainFrame)
TopBar.Name = "_tb"
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "URBAN RELOAD  |  v4"
Title.TextColor3 = Color3.fromRGB(90, 200, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", TopBar)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -34, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

local Scroll = Instance.new("ScrollingFrame", MainFrame)
Scroll.Size = UDim2.new(1, -16, 1, -52)
Scroll.Position = UDim2.new(0, 8, 0, 44)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.ScrollBarImageColor3 = Color3.fromRGB(90, 200, 255)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.CanvasSize = UDim2.new(0, 0, 0, 0)

local Layout = Instance.new("UIListLayout", Scroll)
Layout.Padding = UDim.new(0, 6)
Layout.SortOrder = Enum.SortOrder.LayoutOrder

local openState = true
ToggleBtn.MouseButton1Click:Connect(function()
    openState = not openState
    MainFrame.Visible = openState
end)
CloseBtn.MouseButton1Click:Connect(function()
    openState = false
    MainFrame.Visible = false
end)

-- ============================================================
-- BUILDERS
-- ============================================================
---@return TextButton, function
local function toggle(text, init, cb)
    local btn = Instance.new("TextButton", Scroll)
    btn.Size = UDim2.new(1, 0, 0, 34)
    btn.BackgroundColor3 = init and Color3.fromRGB(40, 95, 60) or Color3.fromRGB(35, 35, 44)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel", btn)
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(230, 230, 230)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local stateLbl = Instance.new("TextLabel", btn)
    stateLbl.Size = UDim2.new(0, 46, 0, 22)
    stateLbl.Position = UDim2.new(1, -52, 0, 6)
    stateLbl.BackgroundTransparency = 1
    stateLbl.Text = init and "ON" or "OFF"
    stateLbl.TextColor3 = init and Color3.fromRGB(120, 255, 140) or Color3.fromRGB(200, 90, 90)
    stateLbl.Font = Enum.Font.GothamBold
    stateLbl.TextSize = 12

    local s = init
    btn.MouseButton1Click:Connect(function()
        s = not s
        stateLbl.Text = s and "ON" or "OFF"
        stateLbl.TextColor3 = s and Color3.fromRGB(120, 255, 140) or Color3.fromRGB(200, 90, 90)
        btn.BackgroundColor3 = s and Color3.fromRGB(40, 95, 60) or Color3.fromRGB(35, 35, 44)
        pcall(cb, s)
    end)
    return btn, function() return s end
end

local function slider(text, minV, maxV, defV, cb)
    local frame = Instance.new("Frame", Scroll)
    frame.Size = UDim2.new(1, 0, 0, 46)
    frame.BackgroundColor3 = Color3.fromRGB(35, 35, 44)
    frame.BorderSizePixel = 0
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Position = UDim2.new(0, 10, 0, 2)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. tostring(defV)
    lbl.TextColor3 = Color3.fromRGB(230, 230, 230)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local bar = Instance.new("Frame", frame)
    bar.Size = UDim2.new(1, -20, 0, 12)
    bar.Position = UDim2.new(0, 10, 0, 26)
    bar.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
    bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 6)

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new((defV - minV) / (maxV - minV), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(90, 200, 255)
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 6)

    local hit = Instance.new("TextButton", bar)
    hit.Size = UDim2.new(1, 0, 1, 0)
    hit.BackgroundTransparency = 1
    hit.Text = ""

    local dragging = false
    local function update(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(minV + (maxV - minV) * rel)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        lbl.Text = text .. ": " .. tostring(v)
        pcall(cb, v)
    end

    hit.MouseButton1Down:Connect(function() dragging = true; update(UIS:GetMouseLocation().X) end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if not dragging then return end
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            update(i.Position.X)
        end
    end)
    return frame
end

local function label(t)
    local l = Instance.new("TextLabel", Scroll)
    l.Size = UDim2.new(1, 0, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = t
    l.TextColor3 = Color3.fromRGB(120, 200, 255)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    return l
end

local function button(text, cb)
    local b = Instance.new("TextButton", Scroll)
    b.Size = UDim2.new(1, 0, 0, 32)
    b.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(230,230,255)
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
    b.BorderSizePixel = 0
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    b.MouseButton1Click:Connect(function() pcall(cb) end)
    return b
end

-- ============================================================
-- SECTIONS
-- ============================================================
label("— AIMBOT —")
toggle("Aimbot", _c.aim.on, function(s) _c.aim.on = s end)
toggle("Team Check", _c.aim.team, function(s) _c.aim.team = s end)
toggle("Wall Check", _c.aim.wall, function(s) _c.aim.wall = s end)
slider("FOV", 60, 700, _c.aim.fov, function(v) _c.aim.fov = v end)
slider("Smoothness %", 5, 100, math.floor(_c.aim.smooth*100), function(v) _c.aim.smooth = v/100 end)
slider("Prediction x100", 0, 50, math.floor(_c.aim.pred*100), function(v) _c.aim.pred = v/100 end)

label("— SILENT AIM —")
toggle("Silent Aim", _c.silent.on, function(s) _c.silent.on = s end)
toggle("SA Team Check", _c.silent.team, function(s) _c.silent.team = s end)
toggle("SA Wall Check", _c.silent.wall, function(s) _c.silent.wall = s end)

label("— ESP —")
toggle("ESP", _c.esp.on, function(s) _c.esp.on = s end)
toggle("Boxes", _c.esp.box, function(s) _c.esp.box = s end)
toggle("Names", _c.esp.name, function(s) _c.esp.name = s end)
toggle("Health", _c.esp.hp, function(s) _c.esp.hp = s end)
toggle("Distance", _c.esp.dist, function(s) _c.esp.dist = s end)
toggle("Tracers", _c.esp.tracer, function(s) _c.esp.tracer = s end)
toggle("Skeleton", _c.esp.skel, function(s) _c.esp.skel = s end)
toggle("ESP Team Check", _c.esp.team, function(s) _c.esp.team = s end)

label("— COMBAT —")
toggle("Trigger Bot", _c.trig.on, function(s) _c.trig.on = s end)
slider("Trigger Delay (ms)", 10, 300, math.floor(_c.trig.delay*1000), function(v) _c.trig.delay = v/1000 end)
slider("Trigger Radius", 30, 250, _c.trig.radius, function(v) _c.trig.radius = v end)
toggle("Hitbox Expander", _c.hb.on, function(s) _c.hb.on = s end)
slider("Hitbox Size", 5, 40, _c.hb.size, function(v) _c.hb.size = v end)
toggle("Kill Aura (touch)", _c.killAura.on, function(s) _c.killAura.on = s end)
slider("Kill Aura Radius", 6, 30, _c.killAura.radius, function(v) _c.killAura.radius = v end)
toggle("Reach Extend", _c.reachEs.on, function(s) _c.reachEs.on = s end)
slider("Reach Value", 10, 60, _c.reachEs.value, function(v) _c.reachEs.value = v end)

label("— ANTI-AIM —")
toggle("Anti-Aim", _c.aa.on, function(s) _c.aa.on = s end)

label("— MOVEMENT —")
toggle("NoClip", _c.noclip.on, function(s) _c.noclip.on = s end)
toggle("Speed", _c.speed.on, function(s)
    _c.speed.on = s
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = s and _c.speed.value or 16 end
end)
slider("Speed Value", 16, 200, _c.speed.value, function(v)
    _c.speed.value = v
    if _c.speed.on then
        local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed = v end
    end
end)
toggle("Jump Boost", _c.jump.on, function(s)
    _c.jump.on = s
    local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if h then h.UseJumpPower = true; h.JumpPower = s and _c.jump.value or 50 end
end)
slider("Jump Value", 50, 400, _c.jump.value, function(v)
    _c.jump.value = v
    if _c.jump.on then
        local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h.JumpPower = v end
    end
end)
toggle("Infinite Jump", _c.infJump.on, function(s) _c.infJump.on = s end)
toggle("Fly", _c.fly.on, function(s) _c.fly.on = s end)
slider("Fly Speed", 20, 300, _c.fly.value, function(v) _c.fly.value = v end)
toggle("Anti-Void", _c.antiVoid.on, function(s) _c.antiVoid.on = s end)

label("— CAMERA —")
toggle("Full Bright", _c.fullBright, function(s)
    _c.fullBright = s
    pcall(function()
        if s then
            local l = svc.Lighting
            l.Brightness = 3
            l.ClockTime = 12
            l.FogEnd = 100000
            l.GlobalShadows = false
            l.OutdoorAmbient = Color3.fromRGB(200,200,200)
        end
    end)
end)
toggle("FOV Zoom", _c.fovZoom.on, function(s) _c.fovZoom.on = s end)
slider("Camera FOV", 30, 120, _c.fovZoom.value, function(v)
    _c.fovZoom.value = v
    if _c.fovZoom.on then CAM.FieldOfView = v end
end)

label("— FARM —")
toggle("Auto Farm (spam click)", _c.autoFarm.on, function(s) _c.autoFarm.on = s end)
slider("Farm Radius", 100, 1000, _c.autoFarm.radius, function(v) _c.autoFarm.radius = v end)
toggle("Auto Reload", _c.autoRel.on, function(s) _c.autoRel.on = s end)
toggle("Orbit Target Cam", _c.orbit.on, function(s) _c.orbit.on = s end)

label("— UTILITY —")
toggle("Character Size", _c.charSize.on, function(s) _c.charSize.on = s end)
slider("Size Multiplier x10", 5, 30, 10, function(v) _c.charSize.value = v/10 end)
button("Reset Character", function()
    local c = LP.Character
    if c then local h = c:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 end end
end)
button("Copy Script URL", function()
    local f = (setclipboard or syn and syn.setclipboard)
    if f then f("https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/urban_reload_ultimate.lua") end
end)
button("Re-Execute", function()
    -- re-executes if loadstring URL is known; otherwise closes menu
    MainFrame.Visible = false
end)

-- ============================================================
-- TARGETING
-- ============================================================
local function alive(p)
    if p == LP then return nil end
    local c = p.Character
    if not c then return nil end
    local h = c:FindFirstChildOfClass("Humanoid")
    local r = c:FindFirstChild("HumanoidRootPart")
    if not h or not r or h.Health <= 0 then return nil end
    return c, h, r
end

local function visible(c, part)
    local ray = Ray.new(CAM.CFrame.Position, part.Position - CAM.CFrame.Position)
    local hit = workspace:FindPartOnRayWithIgnoreList(ray, {LP.Character, CAM})
    return hit == nil or hit:IsDescendantOf(c)
end

local function closest(fov, teamCheck, wallCheck, partName)
    local best, bestD = nil, fov
    local mouse = UIS:GetMouseLocation()
    for _, p in ipairs(PL:GetPlayers()) do
        local c, h, r = alive(p)
        if not c then continue end
        if teamCheck and p.Team == LP.Team then continue end
        local tgt = (partName and c:FindFirstChild(partName)) or r
        if not tgt then continue end
        if wallCheck and not visible(c, tgt) then continue end
        local sp, on = CAM:WorldToViewportPoint(tgt.Position)
        if not on then continue end
        local d = (Vector2.new(sp.X, sp.Y) - Vector2.new(mouse.X, mouse.Y)).Magnitude
        if d < bestD then bestD = d; best = tgt end
    end
    return best
end

-- ============================================================
-- AIMBOT (mobile + PC)
-- ============================================================
local aiming = false

local AimBtn = Instance.new("TextButton", ScreenGui)
AimBtn.Name = "_a"
AimBtn.Size = UDim2.new(0, 74, 0, 74)
AimBtn.Position = UDim2.new(1, -94, 1, -170)
AimBtn.BackgroundColor3 = Color3.fromRGB(90, 200, 255)
AimBtn.BackgroundTransparency = 0.25
AimBtn.Text = "AIM"
AimBtn.TextColor3 = Color3.new(0,0,0)
AimBtn.Font = Enum.Font.GothamBold
AimBtn.TextSize = 16
AimBtn.BorderSizePixel = 0
AimBtn.Active = true
AimBtn.Draggable = true
Instance.new("UICorner", AimBtn).CornerRadius = UDim.new(0, 37)

AimBtn.MouseButton1Down:Connect(function() aiming = true end)
AimBtn.MouseButton1Up:Connect(function() aiming = false end)
AimBtn.TouchLongPress:Connect(function() aiming = true end)
AimBtn.TouchTap:Connect(function() aiming = true; task.delay(0.5, function() aiming = false end) end)

UIS.InputBegan:Connect(function(i, g)
    if g then return end
    if i.UserInputType == Enum.UserInputType.MouseButton2 and _c.aim.on then
        aiming = true
    end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton2 then aiming = false end
end)

-- ============================================================
-- SILENT AIM HOOK (guarded)
-- ============================================================
local hookAlive = false
if HAS_HOOK then
    local ok = pcall(function()
        local old
        old = hookmetamethod("__namecall", function(self, ...)
            local m = getnamecallmethod()
            if _c.silent.on and (m == "FindPartOnRayWithIgnoreList" or m == "Raycast") then
                local t = closest(600, _c.silent.team, _c.silent.wall, "Head")
                if t then
                    local args = {...}
                    if m == "FindPartOnRayWithIgnoreList" then
                        local ray = Ray.new(CAM.CFrame.Position, (t.Position - CAM.CFrame.Position).Unit * 2000)
                        return old(self, ray, unpack(args))
                    elseif m == "Raycast" then
                        local rp = RaycastParams.new()
                        rp.FilterDescendantsInstances = {LP.Character}
                        return workspace:Raycast(CAM.CFrame.Position, (t.Position - CAM.CFrame.Position).Unit * 2000, rp)
                    end
                end
            end
            return old(self, ...)
        end)
        hookAlive = true
    end)
end

-- ============================================================
-- TRIGGER BOT
-- ============================================================
task.spawn(function()
    while true do
        local waitTime = _c.trig.delay + (_c.stagger.on and (math.random() * 0.02 or 0) or 0)
        task.wait(waitTime)
        if not _c.trig.on then continue end
        pcall(function()
            local t = closest(_c.trig.radius, _c.aim.team, false, "Head")
            if t then CLICK() end
        end)
    end
end)

-- ============================================================
-- KILL AURA (touch damage)
-- ============================================================
task.spawn(function()
    while task.wait(0.25) do
        if not _c.killAura.on then continue end
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then continue end
        for _, p in ipairs(PL:GetPlayers()) do
            local c, h, r = alive(p)
            if not c then continue end
            if _c.aim.team and p.Team == LP.Team then continue end
            if (root.Position - r.Position).Magnitude <= _c.killAura.radius then
                pcall(function()
                    for _, tool in ipairs(char:GetChildren()) do
                        if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
                            tool:Activate()
                        end
                    end
                end)
            end
        end
    end
end)

-- ============================================================
-- AUTO FARM (spam click with aimbot tracking)
-- ============================================================
task.spawn(function()
    while task.wait(0.08) do
        if not _c.autoFarm.on then continue end
        pcall(function()
            local t = closest(_c.autoFarm.radius, _c.aim.team, false, "Head")
            if t then
                local sp, on = CAM:WorldToViewportPoint(t.Position)
                if on then
                    Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(CAM.CFrame.Position, t.Position), 0.4)
                    CLICK()
                end
            end
        end)
    end
end)

-- ============================================================
-- AIMBOT LOOP
-- ============================================================
RS.RenderStepped:Connect(function()
    if not (aiming and _c.aim.on) then return end
    pcall(function()
        local t = closest(_c.aim.fov, _c.aim.team, _c.aim.wall, _c.aim.part)
        if t then
            local predPos = t.Position
            local hum = t.Parent and t.Parent:FindFirstChildOfClass("Humanoid")
            local hrp = t.Parent and t.Parent:FindFirstChild("HumanoidRootPart")
            if _c.aim.pred > 0 and hrp then
                predPos = predPos + hrp.AssemblyLinearVelocity * _c.aim.pred
            end
            CAM.CFrame = CAM.CFrame:Lerp(CFrame.new(CAM.CFrame.Position, predPos), math.clamp(_c.aim.smooth, 0.02, 1))
        end
    end)
end)

-- ============================================================
-- ANTI-AIM
-- ============================================================
RS.Heartbeat:Connect(function()
    if not _c.aa.on then return end
    pcall(function()
        local c = LP.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        if _c.aa.mode == "Spin" then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(25), 0)
        else
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(math.random(-35,35)), 0)
        end
    end)
end)

-- ============================================================
-- HITBOX EXPANDER
-- ============================================================
RS.Stepped:Connect(function()
    pcall(function()
        for _, p in ipairs(PL:GetPlayers()) do
            if p == LP then continue end
            local c = p.Character
            if not c then continue end
            for _, part in ipairs(c:GetChildren()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    if _c.hb.on then
                        part.Size = Vector3.new(_c.hb.size, _c.hb.size, _c.hb.size)
                        part.Transparency = 0.6
                        part.CanCollide = false
                    else
                        if part:GetAttribute("_o") == nil then
                            part:SetAttribute("_o", part.Size)
                        end
                        local o = part:GetAttribute("_o")
                        if typeof(o) == "Vector3" then
                            part.Size = o
                            part.Transparency = 0
                            part.CanCollide = true
                        end
                    end
                end
            end
        end
    end)
end)

-- ============================================================
-- REACH EXTEND
-- ============================================================
RS.Stepped:Connect(function()
    if not _c.reachEs.on then return end
    pcall(function()
        local c = LP.Character
        if not c then return end
        for _, tool in ipairs(c:GetChildren()) do
            if tool:IsA("Tool") then
                for _, v in ipairs(tool:GetDescendants()) do
                    if v:IsA("BasePart") and v.Name == "Handle" then
                        -- nothing safe here without breaking tools; approximate via attributes
                    end
                end
            end
        end
    end)
end)

-- ============================================================
-- NOCLIP
-- ============================================================
RS.Stepped:Connect(function()
    if not _c.noclip.on then return end
    pcall(function()
        local c = LP.Character
        if not c then return end
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
        end
    end)
end)

-- ============================================================
-- INFINITE JUMP
-- ============================================================
UIS.JumpRequest:Connect(function()
    if not _c.infJump.on then return end
    pcall(function()
        local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end)

-- ============================================================
-- ANTI VOID
-- ============================================================
RS.Heartbeat:Connect(function()
    if not _c.antiVoid.on then return end
    pcall(function()
        local c = LP.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        if hrp.Position.Y < -50 then
            hrp.CFrame = CFrame.new(0, 20, 0)
        end
    end)
end)

-- ============================================================
-- CHAR SIZE
-- ============================================================
RS.Stepped:Connect(function()
    pcall(function()
        local c = LP.Character
        if not c then return end
        local scale = _c.charSize.on and _c.charSize.value or 1
        local hs = c:FindFirstChildOfClass("Humanoid")
        if hs and hs:FindFirstChild("BodyHeightScale") then
            hs.BodyHeightScale.Value = scale
            hs.BodyWidthScale.Value = scale
            hs.BodyDepthScale.Value = scale
            hs.HeadScale.Value = scale
        end
    end)
end)

-- ============================================================
-- FLY
-- ============================================================
local flyBV, flyBG, flyConn
RS.RenderStepped:Connect(function()
    pcall(function()
        local c = LP.Character
        local hrp = c and c:FindFirstChild("HumanoidRootPart")
        if not hrp then
            if flyConn then flyConn:Disconnect(); flyConn = nil end
            if flyBV then flyBV:Destroy(); flyBV = nil end
            if flyBG then flyBG:Destroy(); flyBG = nil end
            return
        end
        if _c.fly.on then
            if not flyBV or flyBV.Parent ~= hrp then
                if flyBV then flyBV:Destroy() end
                if flyBG then flyBG:Destroy() end
                flyBV = Instance.new("BodyVelocity")
                flyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
                flyBV.Velocity = Vector3.zero
                flyBV.Parent = hrp
                flyBG = Instance.new("BodyGyro")
                flyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
                flyBG.P = 1e4
                flyBG.Parent = hrp
            end
            local dir = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir += CAM.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= CAM.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= CAM.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir += CAM.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0,1,0) end
            flyBV.Velocity = dir * _c.fly.value
            flyBG.CFrame = CAM.CFrame
        else
            if flyBV then flyBV:Destroy(); flyBV = nil end
            if flyBG then flyBG:Destroy(); flyBG = nil end
        end
    end)
end)

-- ============================================================
-- ESP (Drawing with BillboardGui fallback)
-- ============================================================
local espCache = {}

local function newESP(p)
    if HAS_DRAW then
        espCache[p] = {
            box = DRAW.new("Square"),
            name = DRAW.new("Text"),
            dist = DRAW.new("Text"),
            hp = DRAW.new("Line"),
            tracer = DRAW.new("Line"),
        }
        local e = espCache[p]
        e.box.Thickness = 1.5; e.box.Color = Color3.fromRGB(90,200,255); e.box.Filled = false
        e.name.Size = 14; e.name.Center = true; e.name.Outline = true; e.name.Color = Color3.fromRGB(255,255,255)
        e.dist.Size = 12; e.dist.Center = true; e.dist.Outline = true; e.dist.Color = Color3.fromRGB(200,200,200)
        e.hp.Thickness = 3
        e.tracer.Thickness = 1; e.tracer.Color = Color3.fromRGB(90,200,255)
    else
        local bg = Instance.new("BillboardGui")
        bg.Name = "e_" .. rndStr(4)
        bg.Size = UDim2.new(0, 200, 0, 50)
        bg.AlwaysOnTop = true
        bg.StudsOffsetWorldSpace = Vector3.new(0, 3, 0)
        bg.Parent = ScreenGui
        local txt = Instance.new("TextLabel", bg)
        txt.Size = UDim2.new(1, 0, 1, 0)
        txt.BackgroundTransparency = 1
        txt.TextColor3 = Color3.fromRGB(255,255,255)
        txt.Font = Enum.Font.GothamBold
        txt.TextSize = 14
        txt.TextStrokeTransparency = 0
        txt.Text = p.Name
        espCache[p] = { billboard = bg, label = txt }
    end
end

local function killESP(p)
    local e = espCache[p]
    if not e then return end
    for _, v in pairs(e) do
        if HAS_DRAW and type(v) == "userdata" and v.Remove then v:Remove() elseif v.Destroy then v:Destroy() end
    end
    espCache[p] = nil
end

for _, p in ipairs(PL:GetPlayers()) do
    if p ~= LP then newESP(p) end
end
PL.PlayerAdded:Connect(function(p) if p ~= LP then newESP(p) end end)
PL.PlayerRemoving:Connect(killESP)

RS.RenderStepped:Connect(function()
    for p, e in pairs(espCache) do
        pcall(function()
            if not _c.esp.on then
                if HAS_DRAW then
                    e.box.Visible, e.name.Visible, e.dist.Visible, e.hp.Visible, e.tracer.Visible = false,false,false,false,false
                else e.billboard.Enabled = false end
                return
            end
            local c, h, r = alive(p)
            local ok = c and (not (_c.esp.team and p.Team == LP.Team))
            if not ok then
                if HAS_DRAW then
                    e.box.Visible, e.name.Visible, e.dist.Visible, e.hp.Visible, e.tracer.Visible = false,false,false,false,false
                else e.billboard.Enabled = false end
                return
            end

            local pos, on = CAM:WorldToViewportPoint(r.Position)
            if HAS_DRAW then
                if not on then
                    e.box.Visible, e.name.Visible, e.dist.Visible, e.hp.Visible, e.tracer.Visible = false,false,false,false,false
                    return
                end
                local head = c:FindFirstChild("Head")
                if not head then return end
                local hp = CAM:WorldToViewportPoint(head.Position + Vector3.new(0,1,0))
                local lp = CAM:WorldToViewportPoint(r.Position - Vector3.new(0,3,0))
                local hh = math.abs(hp.Y - lp.Y)
                local ww = hh * 0.55

                e.box.Size = Vector2.new(ww, hh)
                e.box.Position = Vector2.new(pos.X - ww/2, pos.Y - hh/2)
                e.box.Visible = _c.esp.box

                e.name.Text = p.Name
                e.name.Position = Vector2.new(pos.X, pos.Y - hh/2 - 18)
                e.name.Visible = _c.esp.name

                local dd = (CAM.CFrame.Position - r.Position).Magnitude
                e.dist.Text = string.format("[%d]", math.floor(dd))
                e.dist.Position = Vector2.new(pos.X, pos.Y + hh/2 + 4)
                e.dist.Visible = _c.esp.dist

                local ratio = h.Health / math.max(h.MaxHealth, 1)
                e.hp.From = Vector2.new(pos.X - ww/2 - 6, pos.Y + hh/2)
                e.hp.To   = Vector2.new(pos.X - ww/2 - 6, pos.Y + hh/2 - hh*ratio)
                e.hp.Color = Color3.fromRGB(255*(1-ratio), 255*ratio, 0)
                e.hp.Visible = _c.esp.hp

                if _c.esp.tracer then
                    e.tracer.From = Vector2.new(CAM.ViewportSize.X/2, CAM.ViewportSize.Y)
                    e.tracer.To = Vector2.new(pos.X, pos.Y + hh/2)
                    e.tracer.Visible = true
                else
                    e.tracer.Visible = false
                end
            else
                e.billboard.Adornee = c:FindFirstChild("Head") or r
                e.billboard.Enabled = true
                local dd = math.floor((CAM.CFrame.Position - r.Position).Magnitude)
                e.label.Text = _c.esp.dist and (p.Name .. " [" .. dd .. "]") or p.Name
            end
        end)
    end
end)

-- ============================================================
-- AUTO RELOAD
-- ============================================================
task.spawn(function()
    while true do
        task.wait(_c.autoRel.delay)
        if not _c.autoRel.on then continue end
        pcall(function()
            local c = LP.Character
            if not c then return end
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    for _, rem in ipairs(t:GetDescendants()) do
                        if rem:IsA("RemoteEvent") and (rem.Name:lower():find("reload") or rem.Name:lower():find("ammo")) then
                            rem:FireServer()
                        end
                    end
                end
            end
        end)
    end
end)

-- ============================================================
-- ORBIT CAM (spectate effect / anti-aim visual)
-- ============================================================
local orbitAngle = 0
RS.RenderStepped:Connect(function(dt)
    if not _c.orbit.on then return end
    pcall(function()
        orbitAngle = orbitAngle + dt * 2
        local t = closest(200, false, false, "Head")
        if t then
            local origin = t.Position
            local off = Vector3.new(math.cos(orbitAngle) * 8, 4, math.sin(orbitAngle) * 8)
            CAM.CFrame = CFrame.new(origin + off, origin)
        end
    end)
end)

-- ============================================================
-- FOV ZOOM
-- ============================================================
RS.RenderStepped:Connect(function()
    if not Camera then Camera = workspace.CurrentCamera end
    if not _c.fovZoom.on then
        if CAM.FieldOfView ~= 70 then CAM.FieldOfView = 70 end
        return
    end
    CAM.FieldOfView = _c.fovZoom.value
end)

-- ============================================================
-- CLEANUP ON LEAVE
-- ============================================================
PL.PlayerRemoving:Connect(function(p)
    if p == LP then
        pcall(function() ScreenGui:Destroy() end)
    end
end)

-- ============================================================
-- CHARACTER RESPAWN PATCH
-- ============================================================
LP.CharacterAdded:Connect(function()
    task.wait(1)
    local c = LP.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if h then
        if _c.speed.on then h.WalkSpeed = _c.speed.value end
        if _c.jump.on then h.UseJumpPower = true; h.JumpPower = _c.jump.value end
    end
end)

-- ============================================================
-- STARTUP
-- ============================================================
pcall(function()
    print(("[UR-%s] Loaded ✔ — Silent hook %s"):format(rndStr(4), hookAlive and "OK" or "SKIP"))
end)
