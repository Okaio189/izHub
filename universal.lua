local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local LP = Players.LocalPlayer

if not game:IsLoaded() then repeat task.wait(0.1) until game:IsLoaded() end

local T = {
    BG = Color3.fromRGB(10,10,10), BG2 = Color3.fromRGB(14,14,14),
    Side = Color3.fromRGB(7,7,7), Elem = Color3.fromRGB(18,18,18),
    Hover = Color3.fromRGB(26,26,26), Acc = Color3.fromRGB(235,235,235),
    Acc2 = Color3.fromRGB(140,140,140), Text = Color3.fromRGB(220,220,220),
    Sub = Color3.fromRGB(110,110,110), Stroke = Color3.fromRGB(32,32,32),
}

local F = {
    WalkSpeed = 16, JumpPower = 50, Gravity = 196.2, InfiniteJump = false,
    Noclip = false, ClickTP = false,
    Fly = false, FlySpeed = 60,
    Spectate = false, SpectateTarget = nil,
    Fullbright = false, NoFog = false, ESP = false,
    ESPDistance = true, ESPHealth = true, ESPName = true, ESPTracers = false, ESPTeamColor = false,
    TeamCheck = true,
    Aimbot = false, AimbotPart = "Head", AimbotFOVSize = 120, AimbotKey = Enum.UserInputType.MouseButton2,
    Triggerbot = false, TriggerKey = Enum.KeyCode.Q,
    AntiAFK = false, AntiFling = false, AntiVoid = false, AntiFall = false,
    AutoFixLag = false, LagLevel = "None",
    TrollTarget = nil, FollowPlayer = false
}

local Alive = true
local Connections = {}
local function track(c) table.insert(Connections, c); return c end

local function new(cls, props)
    local i = Instance.new(cls)
    for k, v in pairs(props) do if k ~= "Parent" then i[k] = v end end
    if props.Parent then i.Parent = props.Parent end
    return i
end
local function corner(p, r) return new("UICorner", {CornerRadius = UDim.new(0, r or 8), Parent = p}) end
local function stroke(p, c, t, tr)
    return new("UIStroke", {Color = c or T.Stroke, Thickness = t or 1,
        Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = p})
end
local function tween(i, info, props) 
    local ok, t = pcall(function() return TweenService:Create(i, info, props) end)
    if ok and t then t:Play(); return t end
end
local function getHum() local c = LP.Character; return c and c:FindFirstChildOfClass("Humanoid") end

local guiParent
if gethui then local ok, h = pcall(gethui); if ok and h then guiParent = h end end
if not guiParent then
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and cg then guiParent = cg else guiParent = LP:WaitForChild("PlayerGui") end
end
local existing = guiParent:FindFirstChild("izHub"); if existing then existing:Destroy() end
local ScreenGui = new("ScreenGui", {
    Name = "izHub", ResetOnSpawn = false, IgnoreGuiInset = true,
    DisplayOrder = 999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = guiParent,
})

-- FOV Ã‡emberi
local FovGui = new("ScreenGui", {
    Name = "izHubFovGui", ResetOnSpawn = false, IgnoreGuiInset = true,
    DisplayOrder = 998, Parent = guiParent,
})
local FovCircle = new("Frame", {
    Name = "FovCircle", Size = UDim2.new(0, F.AimbotFOVSize * 2, 0, F.AimbotFOVSize * 2),
    Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, Parent = FovGui,
})
corner(FovCircle, 999)
stroke(FovCircle, Color3.fromRGB(200, 210, 230), 1.5, 0.5)

-- Movement
local function setWalkSpeed(v)
    F.WalkSpeed = v
    local h = getHum(); if h then h.WalkSpeed = v end
end
local function setJumpPower(v)
    F.JumpPower = v
    local h = getHum()
    if h then h.UseJumpPower = true; h.JumpPower = v end
end
local function setGravity(v)
    F.Gravity = v
    workspace.Gravity = v
end
track(RunService.RenderStepped:Connect(function()
    if not Alive then return end
    local h = getHum(); if not h then return end
    if h.WalkSpeed ~= F.WalkSpeed then h.WalkSpeed = F.WalkSpeed end
    if not h.UseJumpPower then h.UseJumpPower = true end
    if h.JumpPower ~= F.JumpPower then h.JumpPower = F.JumpPower end
    if workspace.Gravity ~= F.Gravity then workspace.Gravity = F.Gravity end
end))

-- Infinite Jump
track(UIS.JumpRequest:Connect(function()
    if F.InfiniteJump and Alive then
        local h = getHum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

-- Noclip
local noclipConn, noclipOrig = nil, {}
local function setNoclip(v)
    F.Noclip = v
    if noclipConn then noclipConn:Disconnect(); noclipConn = nil end
    if v then
        noclipConn = RunService.Stepped:Connect(function()
            if not Alive then return end
            local char = LP.Character; if not char then return end
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then
                    if noclipOrig[p] == nil then noclipOrig[p] = p.CanCollide end
                    if p.CanCollide then p.CanCollide = false end
                end
            end
        end)
    else
        for p, orig in pairs(noclipOrig) do
            if p.Parent and p:IsA("BasePart") then p.CanCollide = orig end
        end
        noclipOrig = {}
    end
end

-- Click TP
local clickTPConn = nil
local function setClickTP(v)
    F.ClickTP = v
    if clickTPConn then clickTPConn:Disconnect(); clickTPConn = nil end
    if v then
        clickTPConn = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local char = LP.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            local ray = Camera:ScreenPointToRay(input.Position.X, input.Position.Y)
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = {char}
            local hit = workspace:Raycast(ray.Origin, ray.Direction * 3000, params)
            if hit then hrp.CFrame = CFrame.new(hit.Position + Vector3.new(0, 3, 0)) end
        end)
    end
end

-- Fly
local flyConn = nil
local originalC0s = {}
local function setFly(v)
    F.Fly = v
    if flyConn then flyConn:Disconnect(); flyConn = nil end
    local char = LP.Character
    if not char then return end
    local rS = char:FindFirstChild("RightShoulder") or char:FindFirstChild("Right Shoulder")
    local lS = char:FindFirstChild("LeftShoulder") or char:FindFirstChild("Left Shoulder")
    local rH = char:FindFirstChild("RightHip") or char:FindFirstChild("Right Hip")
    local lH = char:FindFirstChild("LeftHip") or char:FindFirstChild("Left Hip")
    
    if v then
        if not originalC0s[char] then
            originalC0s[char] = { rS = rS and rS.C0, lS = lS and lS.C0, rH = rH and rH.C0, lH = lH and lH.C0 }
        end
        if rS then tween(rS, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {C0 = CFrame.new(1, 0.5, 0) * CFrame.Angles(math.rad(-90), 0, 0)}) end
        if lS then tween(lS, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {C0 = CFrame.new(-1, 0.5, 0) * CFrame.Angles(math.rad(-90), 0, 0)}) end
        if rH then tween(rH, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {C0 = CFrame.new(1, -1, 0) * CFrame.Angles(math.rad(10), 0, 0)}) end
        if lH then tween(lH, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {C0 = CFrame.new(-1, -1, 0) * CFrame.Angles(math.rad(10), 0, 0)}) end
        
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.PlatformStand = true end
        
        flyConn = RunService.RenderStepped:Connect(function(dt)
            if not Alive then return end
            local char2 = LP.Character
            local hrp = char2 and char2:FindFirstChild("HumanoidRootPart")
            local hum2 = char2 and char2:FindFirstChildOfClass("Humanoid")
            if not hrp or not hum2 then return end
            hum2.PlatformStand = true
            
            local bv = hrp:FindFirstChild("FlyBV")
            if not bv then bv = new("BodyVelocity", {Name="FlyBV", MaxForce=Vector3.new(math.huge,math.huge,math.huge), Velocity=Vector3.zero, Parent=hrp}) end
            local bg = hrp:FindFirstChild("FlyBG")
            if not bg then bg = new("BodyGyro", {Name="FlyBG", MaxTorque=Vector3.new(math.huge,math.huge,math.huge), P=12000, D=800, Parent=hrp}) end
            
            local dir = Vector3.zero
            if Camera then
                if UIS:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
                if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
                if UIS:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
            end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
            
            local speed = F.FlySpeed
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then speed *= 2 end
            
            if dir.Magnitude > 0 then
                dir = dir.Unit
                local targetCF = CFrame.lookAt(hrp.Position, hrp.Position + dir, Vector3.yAxis)
                local tiltCF = targetCF * CFrame.Angles(math.rad(-30), 0, 0)
                bg.CFrame = bg.CFrame:Lerp(tiltCF, math.clamp(dt * 6, 0, 1))
            else
                local targetCF = CFrame.lookAt(hrp.Position, hrp.Position + Camera.CFrame.LookVector, Vector3.yAxis)
                bg.CFrame = bg.CFrame:Lerp(targetCF, math.clamp(dt * 6, 0, 1))
            end
            bv.Velocity = bv.Velocity:Lerp(dir * speed, math.clamp(dt * 10, 0, 1))
        end)
    else
        if originalC0s[char] then
            local orig = originalC0s[char]
            if rS and orig.rS then tween(rS, TweenInfo.new(0.3), {C0 = orig.rS}) end
            if lS and orig.lS then tween(lS, TweenInfo.new(0.3), {C0 = orig.lS}) end
            if rH and orig.rH then tween(rH, TweenInfo.new(0.3), {C0 = orig.rH}) end
            if lH and orig.lH then tween(lH, TweenInfo.new(0.3), {C0 = orig.lH}) end
            originalC0s[char] = nil
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local bv = hrp:FindFirstChild("FlyBV"); if bv then bv:Destroy() end
            local bg = hrp:FindFirstChild("FlyBG"); if bg then bg:Destroy() end
        end
        if hum then hum.PlatformStand = false end
    end
end

-- Fullbright & No Fog
local fbConn, fbOrig, fogOrig = nil, nil, nil
local function setFullbright(v)
    F.Fullbright = v
    if v then
        if not fbOrig then
            fbOrig = { ClockTime = Lighting.ClockTime, Brightness = Lighting.Brightness,
                Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
                GlobalShadows = Lighting.GlobalShadows, ExposureCompensation = Lighting.ExposureCompensation }
        end
        local function apply()
            Lighting.ClockTime = 14; Lighting.Brightness = 2
            Lighting.Ambient = Color3.fromRGB(140,140,140); Lighting.OutdoorAmbient = Color3.fromRGB(190,190,190)
            Lighting.GlobalShadows = false; Lighting.ExposureCompensation = 0.2
        end
        apply()
        if fbConn then fbConn:Disconnect() end
        fbConn = RunService.RenderStepped:Connect(apply)
    else
        if fbConn then fbConn:Disconnect(); fbConn = nil end
        if fbOrig then
            for k, v2 in pairs(fbOrig) do pcall(function() Lighting[k] = v2 end) end
            fbOrig = nil
        end
    end
end

local function setNoFog(v)
    F.NoFog = v
    if v then
        if not fogOrig then fogOrig = { FogEnd = Lighting.FogEnd, FogStart = Lighting.FogStart, FogColor = Lighting.FogColor } end
        Lighting.FogEnd = 100000; Lighting.FogStart = 0
    else
        if fogOrig then
            for k, v2 in pairs(fogOrig) do pcall(function() Lighting[k] = v2 end) end
            fogOrig = nil
        end
    end
end

-- Spectate
local spectateConn = nil
local function applySpectateTo(name)
    if not F.Spectate or not name then return end
    local plr = Players:FindFirstChild(name)
    if plr and plr.Character then
        local hum = plr.Character:FindFirstChildOfClass("Humanoid")
        if hum then Camera.CameraSubject = hum end
    end
end
local function setSpectate(v)
    F.Spectate = v
    if spectateConn then spectateConn:Disconnect(); spectateConn = nil end
    if v then
        applySpectateTo(F.SpectateTarget)
        spectateConn = RunService.RenderStepped:Connect(function()
            if not Alive or not F.Spectate then return end
            applySpectateTo(F.SpectateTarget)
        end)
    else
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then Camera.CameraSubject = hum end
    end
end

-- ESP & Tracers
local espConn = nil
local espCache = {}
local tracerGui = new("Frame", {Name = "Tracers", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ZIndex = 1, Parent = ScreenGui})
local tracerCache = {}

local function getTracerFor(plr)
    if not tracerCache[plr] then
        tracerCache[plr] = new("Frame", {
            Name = "Tracer", AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = T.Acc, BorderSizePixel = 0, Size = UDim2.new(0, 0, 0, 1),
            Visible = false, ZIndex = 1, Parent = tracerGui
        })
    end
    return tracerCache[plr]
end

local function destroyESPFor(plr)
    local d = espCache[plr]; if not d then return end
    if d.highlight and d.highlight.Parent then d.highlight:Destroy() end
    if d.billboard and d.billboard.Parent then d.billboard:Destroy() end
    if d.hbGui and d.hbGui.Parent then d.hbGui:Destroy() end
    if tracerCache[plr] then tracerCache[plr]:Destroy(); tracerCache[plr] = nil end
    espCache[plr] = nil
end

local function clearAllESP()
    for plr in pairs(espCache) do destroyESPFor(plr) end
    for plr, f in pairs(tracerCache) do f:Destroy(); tracerCache[plr] = nil end
end

local function createESPFor(plr, char)
    destroyESPFor(plr)
    local highlight = new("Highlight", {
        Name = "ESP_HL", FillColor = T.Acc, OutlineColor = Color3.fromRGB(60,60,60),
        FillTransparency = 0.7, OutlineTransparency = 0.1,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Adornee = char, Parent = char,
    })
    local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    if not head then 
        espCache[plr] = {highlight = highlight, character = char}
        return 
    end
    
    -- Ä°sim ve Mesafe (Kafada)
    local bb = new("BillboardGui", {
        Name = "ESP_BB", Size = UDim2.fromOffset(180, 50),
        StudsOffset = Vector3.new(0, 2.5, 0), AlwaysOnTop = true, Adornee = head, Parent = char,
    })
    local uiscale = new("UIScale", {Scale = 1, Parent = bb})
    
    local nameLabel = new("TextLabel", {
        Name = "Name", Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1,
        Text = plr.Name, TextColor3 = T.Text, TextStrokeColor3 = Color3.fromRGB(0,0,0),
        TextStrokeTransparency = 0.5, Font = Enum.Font.GothamBold, TextSize = 11, Parent = bb,
    })
    local distLabel = new("TextLabel", {
        Name = "Dist", Size = UDim2.new(1, 0, 0, 14), Position = UDim2.new(0, 0, 0, 16),
        BackgroundTransparency = 1, Text = "", TextColor3 = T.Sub,
        TextStrokeColor3 = Color3.fromRGB(0,0,0), TextStrokeTransparency = 0.5,
        Font = Enum.Font.Gotham, TextSize = 9, Parent = bb,
    })
    
    -- Health Bar (Sol Taraf, Dikey)
    local hbGui = new("BillboardGui", {
        Name = "ESP_HB", Size = UDim2.fromOffset(4, 30),
        StudsOffset = Vector3.new(-2.5, 0, 0), AlwaysOnTop = true, Adornee = head, Parent = char,
    })
    local hbBg = new("Frame", {
        Name = "HB_Bg", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(30,30,30),
        BackgroundTransparency = 0.3, BorderSizePixel = 0, Parent = hbGui,
    })
    corner(hbBg, 2)
    local hbFill = new("Frame", {
        Name = "HB_Fill", Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 1, 0),
        AnchorPoint = Vector2.new(0, 1), BackgroundColor3 = Color3.fromRGB(80, 200, 80), BorderSizePixel = 0, Parent = hbBg,
    })
    corner(hbFill, 2)
    
    getTracerFor(plr)
    
    espCache[plr] = {
        highlight = highlight, billboard = bb, uiscale = uiscale, nameLabel = nameLabel, distLabel = distLabel,
        hbGui = hbGui, hbFill = hbFill, character = char, head = head,
    }
end

local function setESP(v)
    F.ESP = v
    if espConn then espConn:Disconnect(); espConn = nil end
    if v then
        espConn = RunService.RenderStepped:Connect(function(dt)
            if not Alive then return end
            local myChar = LP.Character
            local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
            
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP then
                    local char = plr.Character
                    if not char then
                        if espCache[plr] then destroyESPFor(plr) end
                    else
                        local d = espCache[plr]
                        -- EÄŸer ESP yoksa, karakter deÄŸiÅŸtiyse VEYA billboard silindiyse (respawn) yeniden oluÅŸtur
                        if not d or d.character ~= char or not d.billboard.Parent or not d.highlight.Parent then
                            destroyESPFor(plr); createESPFor(plr, char); d = espCache[plr]
                        end
                        
                        if d and d.billboard then
                            d.nameLabel.Visible = F.ESPName
                            d.distLabel.Visible = F.ESPDistance
                            d.hbGui.Enabled = F.ESPHealth
                            
                            local hrp = char:FindFirstChild("HumanoidRootPart")
                            if myHRP and hrp then
                                local dist = (myHRP.Position - hrp.Position).Magnitude
                                d.distLabel.Text = string.format("%d studs", math.floor(dist))
                                if d.uiscale then d.uiscale.Scale = math.clamp(dist / 60, 0.6, 1.3) end
                            end
                            
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if hum and d.hbFill then
                                local frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                                d.hbFill.Size = UDim2.new(1, 0, frac, 0)
                                if frac > 0.5 then
                                    d.hbFill.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
                                elseif frac > 0.2 then
                                    d.hbFill.BackgroundColor3 = Color3.fromRGB(230, 180, 60)
                                else
                                    d.hbFill.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
                                end
                            end
                            
                            local hlColor = T.Acc
                            if F.ESPTeamColor and plr.Team then hlColor = plr.TeamColor.Color end
                            if hum and hum.Health <= 0 then hlColor = Color3.fromRGB(140, 60, 60) end
                            d.highlight.FillColor = hlColor
                            
                            local tracer = getTracerFor(plr)
                            if F.ESPTracers and Camera and hrp then
                                local screenPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                                if onScreen then
                                    local from = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                                    local to = Vector2.new(screenPos.X, screenPos.Y)
                                    local dist = (to - from).Magnitude
                                    local center = (from + to) / 2
                                    local angle = math.deg(math.atan2(to.Y - from.Y, to.X - from.X))
                                    
                                    tracer.AnchorPoint = Vector2.new(0.5, 0.5)
                                    tracer.Size = UDim2.new(0, dist, 0, 1)
                                    tracer.Position = UDim2.new(0, center.X, 0, center.Y)
                                    tracer.Rotation = angle
                                    tracer.BackgroundColor3 = F.ESPTeamColor and (plr.Team and plr.TeamColor.Color or T.Acc) or T.Acc
                                    tracer.Visible = true
                                else
                                    tracer.Visible = false
                                end
                            else
                                tracer.Visible = false
                            end
                        end
                    end
                end
            end
        end)
    else
        clearAllESP()
    end
end
track(Players.PlayerRemoving:Connect(function(plr) destroyESPFor(plr) end))

-- Combat (Aimbot)
local aimbotKeyDown = false
local triggerKeyDown = false
local lastTrigger = 0

track(UIS.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if F.AimbotKey and input.KeyCode == F.AimbotKey then aimbotKeyDown = true end
        if F.TriggerKey and input.KeyCode == F.TriggerKey then triggerKeyDown = true end
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
        if F.AimbotKey and input.UserInputType == F.AimbotKey then aimbotKeyDown = true end
        if F.TriggerKey and input.UserInputType == F.TriggerKey then triggerKeyDown = true end
    end
end))
track(UIS.InputEnded:Connect(function(input, gp)
    if input.UserInputType == Enum.UserInputType.Keyboard then
        if F.AimbotKey and input.KeyCode == F.AimbotKey then aimbotKeyDown = false end
        if F.TriggerKey and input.KeyCode == F.TriggerKey then triggerKeyDown = false end
    elseif input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 then
        if F.AimbotKey and input.UserInputType == F.AimbotKey then aimbotKeyDown = false end
        if F.TriggerKey and input.UserInputType == F.TriggerKey then triggerKeyDown = false end
    end
end))

local function getClosestTargetInFOV()
    local closest = nil
    local shortestDist = F.AimbotFOVSize
    local center = Camera.ViewportSize / 2
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                if not (F.TeamCheck and plr.Team == LP.Team and plr.Team ~= nil) then
                    local targetPart = plr.Character:FindFirstChild(F.AimbotPart)
                    if targetPart then
                        local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                        if onScreen then
                            local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                            if dist2D < shortestDist then
                                shortestDist = dist2D
                                closest = targetPart
                            end
                        end
                    end
                end
            end
        end
    end
    return closest
end

-- Misc
local originalLagProps = {}
local function setLagLevel(level)
    if level == "None" then
        for obj, props in pairs(originalLagProps) do
            if obj and obj.Parent then
                obj.Color = props.Color; obj.Material = props.Material
                obj.Transparency = props.Transparency; obj.LocalTransparencyModifier = props.LocalTransparencyModifier
            end
        end
        originalLagProps = {}
    else
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and not obj:IsA("Terrain") then
                if not originalLagProps[obj] then
                    originalLagProps[obj] = { Color = obj.Color, Material = obj.Material, Transparency = obj.Transparency, LocalTransparencyModifier = obj.LocalTransparencyModifier }
                end
                if level == "Low" then obj.Material = Enum.Material.Plastic
                elseif level == "Medium" then obj.Color = Color3.new(1, 1, 1); obj.Material = Enum.Material.SmoothPlastic
                elseif level == "High" then obj.Color = Color3.new(1, 1, 1); obj.Material = Enum.Material.Neon
                elseif level == "Max" then obj.Transparency = 1; obj.LocalTransparencyModifier = 1 end
            end
        end
    end
end

local function applyProtections()
    local char = LP.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if F.AntiFling and hrp then hrp.Velocity = Vector3.new(0, hrp.Velocity.Y, 0); hrp.RotVelocity = Vector3.new(0, 0, 0) end
    if F.AntiVoid and hrp then if hrp.Position.Y < -50 then hrp.CFrame = CFrame.new(0, 50, 0) end end
    if F.AntiFall and hum then
        hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
    end
end

track(RunService.RenderStepped:Connect(function(dt)
    if not Alive then return end
    applyProtections()
    
    if F.FollowPlayer and F.TrollTarget then
        local plr = Players:FindFirstChild(F.TrollTarget)
        if plr and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local myHRP = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if myHRP then myHRP.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3) end
        end
    end
    
    if F.Aimbot and aimbotKeyDown then
        local targetPart = getClosestTargetInFOV()
        if targetPart then
            Camera.CFrame = CFrame.lookAt(Camera.CFrame.Position, targetPart.Position)
        end
    end
    
    if F.Triggerbot and triggerKeyDown then
        if tick() - lastTrigger < 0.1 then return end
        local mousePos = UIS:GetMouseLocation()
        local ray = Camera:ViewportPointToRay(mousePos.X, mousePos.Y)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {LP.Character}
        local hit = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
        if hit and hit.Instance then
            local hitModel = hit.Instance:FindFirstAncestorOfClass("Model")
            if hitModel then
                local plr = Players:GetPlayerFromCharacter(hitModel)
                if plr and plr ~= LP then
                    if not (F.TeamCheck and plr.Team == LP.Team and plr.Team ~= nil) then
                        lastTrigger = tick()
                        pcall(function() game:GetService("VirtualUser"):ClickButton2(Vector2.new()) end)
                        pcall(function() mouse1click() end)
                    end
                end
            end
        end
    end
end))

-- Auto Fix Lag & Anti AFK
task.spawn(function()
    while Alive do
        task.wait(5)
        if F.AutoFixLag and F.LagLevel ~= "None" then pcall(setLagLevel, F.LagLevel) end
    end
end)
task.spawn(function()
    while Alive do
        task.wait(60)
        if F.AntiAFK then
            pcall(function()
                local VU = game:GetService("VirtualUser")
                VU:Button2Down(Vector2.new(0,0), Camera.CFrame)
                task.wait(1)
                VU:Button2Up(Vector2.new(0,0), Camera.CFrame)
            end)
        end
    end
end)

-- Helpers
local function getPlayerOptions()
    local opts = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP then table.insert(opts, {Name = p.Name, Value = p.Name}) end
    end
    return opts
end
local function teleportToPlayer(name)
    if not name then return end
    local plr = Players:FindFirstChild(name)
    if not plr then return end
    local char = LP.Character
    local myHRP = char and char:FindFirstChild("HumanoidRootPart")
    local tChar = plr.Character
    local tHRP = tChar and tChar:FindFirstChild("HumanoidRootPart")
    if myHRP and tHRP then
        myHRP.CFrame = tHRP.CFrame * CFrame.new(0, 0, 4)
        myHRP.AssemblyLinearVelocity = Vector3.zero
    end
end

-- Window
local Main = new("Frame", {
    Name = "Main", Size = UDim2.fromOffset(600, 430),
    Position = UDim2.new(0.5, -300, 0.5, -215),
    BackgroundColor3 = T.BG, BorderSizePixel = 0,
    ClipsDescendants = true, Parent = ScreenGui, ZIndex = 2,
})
corner(Main, 12); stroke(Main, T.Stroke, 1, 0)
local MainScale = new("UIScale", {Scale = 0.9, Parent = Main})

local TopBar = new("Frame", {
    Name = "TopBar", Size = UDim2.new(1, 0, 0, 46),
    BackgroundTransparency = 1, Parent = Main, ZIndex = 3,
})
local DragRegion = new("TextButton", {
    Name = "DragRegion", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
    Size = UDim2.new(1, -100, 1, 0), Parent = TopBar, ZIndex = 4,
})
new("TextLabel", {
    Text = "izHub", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = T.Text,
    BackgroundTransparency = 1, Position = UDim2.new(0, 20, 0, 8),
    Size = UDim2.new(0, 200, 0, 18), TextXAlignment = Enum.TextXAlignment.Left, Parent = TopBar, ZIndex = 3,
})
new("TextLabel", {
    Text = "UNIVERSAL", Font = Enum.Font.GothamMedium, TextSize = 9, TextColor3 = T.Sub,
    BackgroundTransparency = 1, Position = UDim2.new(0, 21, 0, 26),
    Size = UDim2.new(0, 200, 0, 12), TextXAlignment = Enum.TextXAlignment.Left, Parent = TopBar, ZIndex = 3,
})
new("Frame", {
    Size = UDim2.new(1, -24, 0, 1), Position = UDim2.new(0, 12, 1, -1),
    BackgroundColor3 = T.Stroke, BorderSizePixel = 0, Parent = TopBar, ZIndex = 3,
})

local MinBtn = new("TextButton", {
    Text = "-", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = T.Sub,
    BackgroundColor3 = T.Elem, BackgroundTransparency = 0.2, AutoButtonColor = false,
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -72, 0.5, -14), Parent = TopBar, ZIndex = 6,
})
corner(MinBtn, 7); stroke(MinBtn, T.Stroke, 1, 0)
MinBtn.MouseEnter:Connect(function() tween(MinBtn, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover, BackgroundTransparency = 0, TextColor3 = T.Text}) end)
MinBtn.MouseLeave:Connect(function() tween(MinBtn, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem, BackgroundTransparency = 0.2, TextColor3 = T.Sub}) end)

local CloseBtn = new("TextButton", {
    Text = "Ã—", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = T.Sub,
    BackgroundColor3 = T.Elem, BackgroundTransparency = 0.2, AutoButtonColor = false,
    Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, -38, 0.5, -14), Parent = TopBar, ZIndex = 6,
})
corner(CloseBtn, 7); stroke(CloseBtn, T.Stroke, 1, 0)
CloseBtn.MouseEnter:Connect(function() tween(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover, BackgroundTransparency = 0, TextColor3 = Color3.fromRGB(220, 100, 100)}) end)
CloseBtn.MouseLeave:Connect(function() tween(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem, BackgroundTransparency = 0.2, TextColor3 = T.Sub}) end)

local Body = new("Frame", {
    Name = "Body", Size = UDim2.new(1, 0, 1, -46), Position = UDim2.new(0, 0, 0, 46),
    BackgroundTransparency = 1, ClipsDescendants = true, Parent = Main, ZIndex = 2,
})
local Sidebar = new("Frame", {
    Name = "Sidebar", Size = UDim2.new(0, 140, 1, -16), Position = UDim2.new(0, 8, 0, 8),
    BackgroundColor3 = T.Side, BorderSizePixel = 0, Parent = Body, ZIndex = 2,
})
corner(Sidebar, 10); stroke(Sidebar, T.Stroke, 1, 0)
local TabList = new("Frame", {
    Name = "TabList", Size = UDim2.new(1, -16, 1, -16), Position = UDim2.new(0, 8, 0, 8),
    BackgroundTransparency = 1, Parent = Sidebar, ZIndex = 4,
})
new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = TabList})

local Content = new("Frame", {
    Name = "Content", Size = UDim2.new(1, -164, 1, -16), Position = UDim2.new(0, 156, 0, 8),
    BackgroundTransparency = 1, ClipsDescendants = true, Parent = Body, ZIndex = 2,
})
local ContentHeader = new("Frame", {
    Name = "ContentHeader", Size = UDim2.new(1, 0, 0, 46),
    BackgroundTransparency = 1, Parent = Content, ZIndex = 2,
})
local PageTitle = new("TextLabel", {
    Text = "Player", Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = T.Text,
    BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 2), Size = UDim2.new(1, 0, 0, 20),
    TextXAlignment = Enum.TextXAlignment.Left, Parent = ContentHeader, ZIndex = 2,
})
new("Frame", {
    Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 0, 36),
    BackgroundColor3 = T.Stroke, BorderSizePixel = 0, Parent = ContentHeader, ZIndex = 2,
})
local PageHolder = new("Frame", {
    Name = "PageHolder", Size = UDim2.new(1, 0, 1, -46), Position = UDim2.new(0, 0, 0, 46),
    BackgroundTransparency = 1, ClipsDescendants = true, Parent = Content, ZIndex = 2,
})

-- Components
local function createToggle(parent, name, default, callback, isSub)
    local height = isSub and 24 or 32
    local bgColor = isSub and T.BG2 or T.Elem
    local row = new("Frame", {
        Size = UDim2.new(1, isSub and -12 or 0, 0, height), 
        Position = UDim2.new(0, isSub and 12 or 0, 0, 0),
        BackgroundColor3 = bgColor, BorderSizePixel = 0, Parent = parent,
    })
    corner(row, 6)
    if not isSub then stroke(row, T.Stroke, 1, 0) end
    
    new("TextLabel", {
        Text = name, Font = Enum.Font.GothamMedium, TextSize = isSub and 10 or 12, TextColor3 = isSub and T.Sub or T.Text,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(1, -50, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left, Parent = row,
    })
    local btn = new("TextButton", {
        Text = "", AutoButtonColor = false, BackgroundColor3 = T.BG,
        Size = UDim2.fromOffset(isSub and 28 or 34, isSub and 16 or 18), 
        Position = UDim2.new(1, isSub and -34 or -42, 0.5, isSub and -8 or -9), Parent = row, ZIndex = 2,
    })
    corner(btn, 10); stroke(btn, T.Stroke, 1, 0)
    local knob = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(90,90,90), Size = UDim2.fromOffset(isSub and 12 or 14, isSub and 12 or 14),
        Position = UDim2.new(0, 2, 0.5, isSub and -6 or -7), Parent = btn, ZIndex = 3,
    })
    corner(knob, 7)
    
    local state = default
    local function apply(v, animate)
        state = v
        local bg = v and T.Acc or T.BG
        local kc = v and Color3.fromRGB(30,30,30) or Color3.fromRGB(90,90,90)
        local pos = v and UDim2.new(1, isSub and -14 or -16, 0.5, isSub and -6 or -7) or UDim2.new(0, 2, 0.5, isSub and -6 or -7)
        if animate then
            tween(btn, TweenInfo.new(0.2), {BackgroundColor3 = bg})
            tween(knob, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                {Position = pos, BackgroundColor3 = kc})
        else
            btn.BackgroundColor3 = bg; knob.Position = pos; knob.BackgroundColor3 = kc
        end
    end
    apply(default, false)
    btn.MouseButton1Click:Connect(function()
        local n = not state; apply(n, true)
        if callback then task.spawn(function() pcall(callback, n) end) end
    end)
    row.MouseEnter:Connect(function() tween(row, TweenInfo.new(0.15), {BackgroundColor3 = isSub and T.Hover or T.Hover}) end)
    row.MouseLeave:Connect(function() tween(row, TweenInfo.new(0.15), {BackgroundColor3 = bgColor}) end)
    return {
        set = function(v) apply(v, true); if callback then task.spawn(function() pcall(callback, v) end) end end,
        get = function() return state end, instance = row,
    }
end

local function createSlider(parent, name, mn, mx, default, callback, fmt)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 36), BackgroundColor3 = T.Elem,
        BorderSizePixel = 0, Parent = parent,
    })
    corner(row, 6); stroke(row, T.Stroke, 1, 0)
    new("TextLabel", {
        Text = name, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = T.Text,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(0.5, -12, 0, 36),
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center, Parent = row,
    })
    local chip = new("Frame", {
        Size = UDim2.fromOffset(42, 20), Position = UDim2.new(1, -52, 0.5, -10),
        BackgroundColor3 = T.BG2, BorderSizePixel = 0, Parent = row, ZIndex = 2,
    })
    corner(chip, 5)
    local valLabel = new("TextLabel", {
        Text = tostring(default), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.Acc,
        BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center, Parent = chip, ZIndex = 3,
    })
    local bar = new("Frame", {
        BackgroundColor3 = T.BG2, BorderSizePixel = 0,
        Size = UDim2.new(0.4, -30, 0, 4), Position = UDim2.new(0.5, 0, 0.5, -2),
        Parent = row, ZIndex = 2,
    })
    corner(bar, 2)
    local a0 = (default - mn) / (mx - mn)
    local fill = new("Frame", {
        BackgroundColor3 = T.Acc, BorderSizePixel = 0,
        Size = UDim2.new(a0, 0, 1, 0), Parent = bar, ZIndex = 2,
    })
    corner(fill, 2)
    local knob = new("Frame", {
        BackgroundColor3 = T.BG, Size = UDim2.fromOffset(11, 11),
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(a0, 0, 0.5, 0),
        Parent = bar, ZIndex = 3,
    })
    corner(knob, 6); stroke(knob, T.Acc, 2, 0)
    local hitbox = new("TextButton", {
        Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24),
        Position = UDim2.new(0, 0, 0.5, -12), Parent = bar, ZIndex = 4,
    })
    local value = default
    local function formatValue(v) return fmt and fmt(v) or tostring(math.floor(v + 0.5)) end
    local function update(v, fire)
        value = math.clamp(v, mn, mx)
        local a = (value - mn) / (mx - mn)
        fill.Size = UDim2.new(a, 0, 1, 0)
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        valLabel.Text = formatValue(value)
        if fire and callback then callback(value) end
    end
    update(default, false)
    local dragging = false
    local function applyInput(input)
        local pos, size = bar.AbsolutePosition, bar.AbsoluteSize
        if size.X <= 0 then return end
        local a = math.clamp((input.Position.X - pos.X) / size.X, 0, 1)
        update(mn + a * (mx - mn), true)
    end
    hitbox.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; applyInput(input)
        end
    end)
    track(UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then applyInput(input) end
    end))
    track(UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
    end))
    row.MouseEnter:Connect(function() tween(row, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover}) end)
    row.MouseLeave:Connect(function() tween(row, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem}) end)
    return {set = function(v) update(v, true) end, get = function() return value end, instance = row}
end

local function createButton(parent, name, callback)
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = T.Elem,
        Text = "", AutoButtonColor = false, Parent = parent,
    })
    corner(btn, 6); stroke(btn, T.Stroke, 1, 0)
    local label = new("TextLabel", {
        Text = name, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = T.Text,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0), Size = UDim2.new(1, -30, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left, Parent = btn,
    })
    btn.MouseEnter:Connect(function()
        tween(btn, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover})
        tween(label, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(255,255,255)})
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem})
        tween(label, TweenInfo.new(0.15), {TextColor3 = T.Text})
    end)
    btn.MouseButton1Click:Connect(function()
        if callback then task.spawn(function() pcall(callback) end) end
    end)
    return btn
end

local function formatKeyName(key)
    if not key then return "None" end
    if key == Enum.UserInputType.MouseButton1 then return "Left Click" end
    if key == Enum.UserInputType.MouseButton2 then return "Right Click" end
    return key.Name
end

local function createKeybind(parent, name, defaultKey, callback)
    local currentKey = defaultKey
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = T.Elem,
        Text = "", AutoButtonColor = false, Parent = parent,
    })
    corner(btn, 6); stroke(btn, T.Stroke, 1, 0)
    local label = new("TextLabel", {
        Text = name .. ": " .. formatKeyName(currentKey), Font = Enum.Font.GothamMedium, 
        TextSize = 12, TextColor3 = T.Text, BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0), 
        Size = UDim2.new(1, -30, 1, 0), TextXAlignment = Enum.TextXAlignment.Left, Parent = btn,
    })
    local listening = false
    btn.MouseButton1Click:Connect(function()
        if listening then return end
        listening = true
        label.Text = name .. ": Press key..."
        local conn
        conn = UIS.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.UserInputType == Enum.UserInputType.Keyboard 
               or input.UserInputType == Enum.UserInputType.MouseButton1 
               or input.UserInputType == Enum.UserInputType.MouseButton2 then
                
                local newKey
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    if input.KeyCode == Enum.KeyCode.Escape then
                        listening = false
                        label.Text = name .. ": " .. formatKeyName(currentKey)
                        conn:Disconnect()
                        return
                    end
                    newKey = input.KeyCode
                else
                    newKey = input.UserInputType
                end
                
                currentKey = newKey
                label.Text = name .. ": " .. formatKeyName(currentKey)
                listening = false
                conn:Disconnect()
                if callback then callback(currentKey) end
            end
        end)
    end)
    btn.MouseEnter:Connect(function() tween(btn, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover}) end)
    btn.MouseLeave:Connect(function() tween(btn, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem}) end)
    return btn
end

local openDropdowns = {}
local function closeOtherDropdowns(keep)
    for _, d in ipairs(openDropdowns) do if d ~= keep then d.close() end end
end

local function createDropdown(parent, name, options, default, callback)
    local HH, IH, IG, PAD = 32, 26, 3, 5
    local MAXH = IH * 5 + IG * 4
    local CW, CH = 150, 22
    local row = new("Frame", {
        Name = "DD_" .. tostring(name), Size = UDim2.new(1, 0, 0, HH),
        BackgroundColor3 = T.Elem, BorderSizePixel = 0, ClipsDescendants = true, Parent = parent,
    })
    corner(row, 6); stroke(row, T.Stroke, 1, 0)
    local head = new("TextButton", {
        Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, HH), Parent = row, ZIndex = 3,
    })
    new("TextLabel", {
        Text = name, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = T.Text,
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 0),
        Size = UDim2.new(1, -(CW + 22), 0, HH),
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
        Parent = head, ZIndex = 4,
    })
    local control = new("Frame", {
        BackgroundColor3 = T.BG2, BorderSizePixel = 0,
        Size = UDim2.fromOffset(CW, CH), Position = UDim2.new(1, -(CW + 5), 0.5, -(CH / 2)),
        Parent = head, ZIndex = 4,
    })
    corner(control, 5); stroke(control, T.Stroke, 1, 0)
    local valLabel = new("TextLabel", {
        Text = "", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = T.Sub,
        BackgroundTransparency = 1, Position = UDim2.new(0, 7, 0, 0), Size = UDim2.new(1, -28, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = control, ZIndex = 5,
    })
    local chevron = new("TextLabel", {
        Text = "â–¾", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = T.Sub,
        BackgroundTransparency = 1, Position = UDim2.new(1, -20, 0, 0), Size = UDim2.new(0, 16, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Center,
        Parent = control, ZIndex = 5,
    })
    local list = new("ScrollingFrame", {
        Size = UDim2.new(1, -(PAD * 2), 0, 0), Position = UDim2.new(0, PAD, 0, HH),
        BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true,
        ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 2,
        ScrollBarImageColor3 = T.Acc, ScrollBarImageTransparency = 0.4,
        CanvasSize = UDim2.new(0, 0, 0, 0), Parent = row, ZIndex = 3,
    })
    new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, IG), Parent = list})
    local normalized, optionButtons = {}, {}
    local currentValue, currentLabel = nil, ""
    local isOpen = false
    local api = {}
    local function normalize(src)
        local out = {}
        if type(src) ~= "table" then return out end
        for i, o in ipairs(src) do
            if type(o) == "table" then
                local text = o.Name or o.Label or o[1]
                local value = o.Value; if value == nil then value = o[2] end
                if value == nil then value = text end
                out[#out + 1] = {label = tostring(text), value = value, order = i}
            else
                out[#out + 1] = {label = tostring(o), value = o, order = i}
            end
        end
        return out
    end
    local function fullListHeight()
        local c = #normalized
        return c == 0 and IH or (c * IH + (c - 1) * IG)
    end
    local function listHeight()
        local full = fullListHeight()
        if #normalized == 0 then return IH end
        local page = row.Parent
        while page and not page:IsA("ScrollingFrame") do page = page.Parent end
        local maxH = MAXH
        if page then
            local pb = page.AbsolutePosition.Y + page.AbsoluteSize.Y
            local rt = row.AbsolutePosition.Y + HH
            local space = pb - rt - PAD
            local vis = math.max(1, math.floor((space + IG) / (IH + IG)))
            maxH = math.min(MAXH, vis * IH + (vis - 1) * IG)
        end
        return math.min(full, maxH)
    end
    local function setValue(value, labelText, fire)
        currentValue = value; currentLabel = labelText or tostring(value)
        valLabel.Text = currentLabel
        if fire and callback then task.spawn(function() pcall(callback, value, currentLabel) end) end
    end
    local function buildList()
        for _, b in ipairs(optionButtons) do b:Destroy() end
        optionButtons = {}
        for i, o in ipairs(normalized) do
            local b = new("TextButton", {
                Text = "", AutoButtonColor = false, BackgroundColor3 = T.Hover,
                BackgroundTransparency = 0.55, Size = UDim2.new(1, 0, 0, IH),
                LayoutOrder = i, Parent = list, ZIndex = 3,
            })
            corner(b, 5)
            local bl = new("TextLabel", {
                Text = o.label, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.Text,
                BackgroundTransparency = 1, Position = UDim2.new(0, 6, 0, 0),
                Size = UDim2.new(1, -12, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, Parent = b, ZIndex = 4,
            })
            b.MouseEnter:Connect(function()
                tween(b, TweenInfo.new(0.12), {BackgroundTransparency = 0.1, BackgroundColor3 = T.Elem})
                tween(bl, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255,255,255)})
            end)
            b.MouseLeave:Connect(function()
                tween(b, TweenInfo.new(0.12), {BackgroundTransparency = 0.55, BackgroundColor3 = T.Hover})
                tween(bl, TweenInfo.new(0.12), {TextColor3 = T.Text})
            end)
            b.MouseButton1Click:Connect(function()
                setValue(o.value, o.label, true); api.close()
            end)
            table.insert(optionButtons, b)
        end
        if #normalized == 0 then
            table.insert(optionButtons, new("TextLabel", {
                Text = "No options", Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = T.Sub,
                BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, IH),
                TextXAlignment = Enum.TextXAlignment.Center, Parent = list, ZIndex = 4,
            }))
        end
        list.CanvasSize = UDim2.new(0, 0, 0, fullListHeight())
    end
    local function applyOpen(open)
        if isOpen == open then return end
        isOpen = open
        if not row.Parent then return end
        local h = listHeight()
        if open then
            list.Visible = true
            list.Size = UDim2.new(1, -(PAD * 2), 0, 0)
            tween(list, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                {Size = UDim2.new(1, -(PAD * 2), 0, h)})
            tween(row, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                {Size = UDim2.new(1, 0, 0, HH + h + PAD)})
            chevron.Text = "â–´"
        else
            tween(list, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                {Size = UDim2.new(1, -(PAD * 2), 0, 0)})
            tween(row, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
                {Size = UDim2.new(1, 0, 0, HH)})
            chevron.Text = "â–¾"
        end
    end
    api.open = function() closeOtherDropdowns(api); applyOpen(true) end
    api.close = function() if not row.Parent then isOpen = false; return end; applyOpen(false) end
    api.get = function() return currentValue end
    api.getLabel = function() return currentLabel end
    api.set = function(v)
        for _, o in ipairs(normalized) do
            if o.value == v then setValue(o.value, o.label, true); return end
        end
    end
    api.setOptions = function(newOpts, keepSel)
        normalized = normalize(newOpts); buildList()
        local found = false
        if keepSel ~= false and currentValue ~= nil then
            for _, o in ipairs(normalized) do
                if o.value == currentValue then setValue(o.value, o.label, false); found = true; break end
            end
        end
        if not found then
            if normalized[1] then setValue(normalized[1].value, normalized[1].label, false)
            else setValue(nil, "None", false) end
        end
        if isOpen and row.Parent then
            local h = listHeight()
            row.Size = UDim2.new(1, 0, 0, HH + h + PAD)
            list.Size = UDim2.new(1, -(PAD * 2), 0, h)
        end
    end
    api.instance = row
    normalized = normalize(options); buildList()
    local initialFound = false
    if default ~= nil then
        for _, o in ipairs(normalized) do
            if o.value == default then setValue(o.value, o.label, false); initialFound = true; break end
        end
    end
    if not initialFound then
        if normalized[1] then setValue(normalized[1].value, normalized[1].label, false)
        else setValue(nil, "None", false) end
    end
    head.MouseButton1Click:Connect(function() if isOpen then api.close() else api.open() end end)
    head.MouseEnter:Connect(function()
        if isOpen then return end
        tween(row, TweenInfo.new(0.15), {BackgroundColor3 = T.Hover})
    end)
    head.MouseLeave:Connect(function()
        if isOpen then return end
        tween(row, TweenInfo.new(0.15), {BackgroundColor3 = T.Elem})
    end)
    track(UIS.InputBegan:Connect(function(input)
        if not isOpen then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
            and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local pos = input.Position
        local abs, size = row.AbsolutePosition, row.AbsoluteSize
        if pos.X < abs.X or pos.Y < abs.Y or pos.X > abs.X + size.X or pos.Y > abs.Y + size.Y then
            api.close()
        end
    end))
    table.insert(openDropdowns, api)
    return api
end

local function createHeader(parent, text)
    local frame = new("Frame", {
        Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Parent = parent,
    })
    new("TextLabel", {
        Text = string.upper(text), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.Sub,
        BackgroundTransparency = 1, Position = UDim2.new(0, 4, 0, 0), Size = UDim2.new(1, -8, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left, Parent = frame,
    })
    return frame
end

-- Tabs
local tabButtons, tabPages = {}, {}
local selectTab
local TabInfo = {
    Player = {Title = "Player"},
    Visual = {Title = "Visual"},
    Combat = {Title = "Combat"},
    Troll = {Title = "Troll"},
    Teleport = {Title = "Teleport"},
    Misc = {Title = "Misc"}
}
local function createTab(name)
    local btn = new("TextButton", {
        Name = name .. "Btn", Text = name, Font = Enum.Font.GothamMedium, TextSize = 13,
        TextColor3 = T.Sub, TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundColor3 = T.Elem, BackgroundTransparency = 1, AutoButtonColor = false,
        Size = UDim2.new(1, 0, 0, 34), Parent = TabList, ZIndex = 5,
    })
    corner(btn, 8)
    new("UIPadding", {PaddingLeft = UDim.new(0, 14), Parent = btn})
    local page = new("ScrollingFrame", {
        Name = name .. "Page", Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = T.Acc, ScrollBarImageTransparency = 0.5,
        CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, Parent = PageHolder, ZIndex = 2,
    })
    new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = page})
    new("UIPadding", {PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 8), Parent = page})
    tabButtons[name] = btn; tabPages[name] = page
    btn.MouseButton1Click:Connect(function() selectTab(name) end)
    btn.MouseEnter:Connect(function()
        if tabPages[name] and tabPages[name].Visible then return end
        tween(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.7, TextColor3 = T.Text})
    end)
    btn.MouseLeave:Connect(function()
        if tabPages[name] and tabPages[name].Visible then return end
        tween(btn, TweenInfo.new(0.15), {BackgroundTransparency = 1, TextColor3 = T.Sub})
    end)
    return page
end
selectTab = function(name)
    local tb, tp = tabButtons[name], tabPages[name]
    if not tb or not tp then return end
    for _, d in ipairs(openDropdowns) do d.close() end
    for n, p in pairs(tabPages) do
        if n == name then
            p.Visible = true; p.Position = UDim2.new(0, 8, 0, 0)
            tween(p, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
                {Position = UDim2.new(0, 0, 0, 0)})
        else p.Visible = false end
    end
    for n, b in pairs(tabButtons) do
        local active = (n == name)
        if active then b.BackgroundColor3 = T.Elem end
        tween(b, TweenInfo.new(0.18), {
            TextColor3 = active and T.Text or T.Sub,
            BackgroundTransparency = active and 0 or 1,
        })
    end
    local info = TabInfo[name] or {Title = name}
    PageTitle.Text = info.Title
end

-- Player Tab
local playerPage = createTab("Player")
createHeader(playerPage, "MOVEMENT").LayoutOrder = 1
local walkSlider = createSlider(playerPage, "Walk Speed", 16, 250, 16, setWalkSpeed)
walkSlider.instance.LayoutOrder = 2
local jumpSlider = createSlider(playerPage, "Jump Power", 50, 500, 50, setJumpPower)
jumpSlider.instance.LayoutOrder = 3
createSlider(playerPage, "Gravity", 0, 500, 196.2, setGravity).instance.LayoutOrder = 4
createToggle(playerPage, "Infinite Jump", false, function(v) F.InfiniteJump = v end).instance.LayoutOrder = 5
createToggle(playerPage, "Noclip", false, setNoclip).instance.LayoutOrder = 6
createHeader(playerPage, "UTILITY").LayoutOrder = 7
createToggle(playerPage, "Click TP", false, setClickTP).instance.LayoutOrder = 8
createHeader(playerPage, "FLIGHT").LayoutOrder = 9

local flyPanel = new("Frame", {
    Name = "FlyPanel", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
    ClipsDescendants = true, LayoutOrder = 11, Parent = playerPage,
})
new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4), Parent = flyPanel})
createSlider(flyPanel, "Fly Speed", 20, 300, 60, function(v) F.FlySpeed = v end).instance.LayoutOrder = 1

local flyToggle = createToggle(playerPage, "Fly (Superhero)", false, function(v)
    setFly(v)
    local h = v and 36 or 0 
    flyPanel.Size = UDim2.new(1, 0, 0, h)
end)
flyToggle.instance.LayoutOrder = 10

task.spawn(function()
    local char = LP.Character or LP.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid", 5)
    if hum then
        F.WalkSpeed = hum.WalkSpeed
        F.JumpPower = hum.JumpPower
        if walkSlider then walkSlider.set(F.WalkSpeed) end
        if jumpSlider then jumpSlider.set(F.JumpPower) end
    end
end)

-- Visual Tab
local visualPage = createTab("Visual")
createHeader(visualPage, "SPECTATE").LayoutOrder = 1
local spectateDropdown = createDropdown(visualPage, "Target", getPlayerOptions(), nil, function(name)
    F.SpectateTarget = name
    applySpectateTo(name)
end)
spectateDropdown.instance.LayoutOrder = 2
createToggle(visualPage, "Spectate Player", false, function(v)
    if v and not F.SpectateTarget and spectateDropdown.get() then
        F.SpectateTarget = spectateDropdown.get()
    end
    setSpectate(v)
end).instance.LayoutOrder = 3

createHeader(visualPage, "ESP").LayoutOrder = 4

local espPanel = new("Frame", {
    Name = "ESPPanel", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
    ClipsDescendants = true, LayoutOrder = 6, Parent = visualPage,
})
new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4), Parent = espPanel})
createToggle(espPanel, "Distance", true, function(v) F.ESPDistance = v end, true).instance.LayoutOrder = 1
createToggle(espPanel, "Health", true, function(v) F.ESPHealth = v end, true).instance.LayoutOrder = 2
createToggle(espPanel, "Name", true, function(v) F.ESPName = v end, true).instance.LayoutOrder = 3
createToggle(espPanel, "Tracers", false, function(v) F.ESPTracers = v end, true).instance.LayoutOrder = 4
createToggle(espPanel, "Team Color", false, function(v) F.ESPTeamColor = v end, true).instance.LayoutOrder = 5

local espToggle = createToggle(visualPage, "ESP", false, function(v)
    setESP(v)
    local h = v and (5 * 24 + 4 * 4) or 0
    espPanel.Size = UDim2.new(1, 0, 0, h)
end)
espToggle.instance.LayoutOrder = 5

-- Combat Tab
local combatPage = createTab("Combat")

createHeader(combatPage, "AIMBOT").LayoutOrder = 1
local aimbotPanel = new("Frame", {
    Name = "AimbotPanel", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
    ClipsDescendants = true, LayoutOrder = 3, Parent = combatPage,
})
new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = aimbotPanel})

createSlider(aimbotPanel, "FOV Size", 50, 400, F.AimbotFOVSize, function(v) 
    F.AimbotFOVSize = v 
    FovCircle.Size = UDim2.new(0, v * 2, 0, v * 2)
end).instance.LayoutOrder = 1

createToggle(aimbotPanel, "Show FOV Circle", false, function(v) 
    FovCircle.Visible = v 
end).instance.LayoutOrder = 2

createDropdown(aimbotPanel, "Target Part", {"Head", "HumanoidRootPart", "Torso", "UpperTorso", "LowerTorso"}, "Head", function(v) F.AimbotPart = v end).instance.LayoutOrder = 3

createKeybind(aimbotPanel, "Aimbot Key", Enum.UserInputType.MouseButton2, function(v) F.AimbotKey = v end).LayoutOrder = 4

createToggle(combatPage, "Enable Aimbot", false, function(v)
    F.Aimbot = v
    -- 2 slider, 1 toggle, 1 dropdown, 1 keybind, 5 padding = 4*36 + 32 + 6*5 = 144+32+30 = 206
    local h = v and 206 or 0
    aimbotPanel.Size = UDim2.new(1, 0, 0, h)
end).instance.LayoutOrder = 2

createHeader(combatPage, "TRIGGERBOT").LayoutOrder = 4
local triggerPanel = new("Frame", {
    Name = "TriggerPanel", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1,
    ClipsDescendants = true, LayoutOrder = 6, Parent = combatPage,
})
new("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = triggerPanel})
createKeybind(triggerPanel, "Trigger Key", Enum.KeyCode.Q, function(v) F.TriggerKey = v end).LayoutOrder = 1

createToggle(combatPage, "Enable Triggerbot", false, function(v)
    F.Triggerbot = v
    local h = v and 32 or 0
    triggerPanel.Size = UDim2.new(1, 0, 0, h)
end).instance.LayoutOrder = 5

createHeader(combatPage, "GENERAL").LayoutOrder = 7
createToggle(combatPage, "Team Check (ESP + Combat)", true, function(v) F.TeamCheck = v end).instance.LayoutOrder = 8

-- Troll Tab
local trollPage = createTab("Troll")
createHeader(trollPage, "FOLLOW TARGET").LayoutOrder = 1
local trollDropdown = createDropdown(trollPage, "Player", getPlayerOptions(), nil, function(name) 
    F.TrollTarget = name 
end)
trollDropdown.instance.LayoutOrder = 2
createToggle(trollPage, "Follow (TP Back)", false, function(v) F.FollowPlayer = v end).instance.LayoutOrder = 3

-- Teleport Tab
local tpPage = createTab("Teleport")
createHeader(tpPage, "PLAYERS").LayoutOrder = 1
local tpDropdown = createDropdown(tpPage, "Player", getPlayerOptions(), nil)
tpDropdown.instance.LayoutOrder = 2
createButton(tpPage, "Teleport to Player", function()
    local name = tpDropdown.get()
    if name then teleportToPlayer(name) end
end).LayoutOrder = 3
createButton(tpPage, "Refresh List", function()
    local opts = getPlayerOptions()
    tpDropdown.setOptions(opts)
    spectateDropdown.setOptions(opts)
    trollDropdown.setOptions(opts)
end).LayoutOrder = 4

track(Players.PlayerAdded:Connect(function()
    task.wait(0.2)
    local opts = getPlayerOptions()
    tpDropdown.setOptions(opts)
    spectateDropdown.setOptions(opts)
    trollDropdown.setOptions(opts)
end))
track(Players.PlayerRemoving:Connect(function()
    task.wait(0.2)
    local opts = getPlayerOptions()
    tpDropdown.setOptions(opts)
    spectateDropdown.setOptions(opts)
    trollDropdown.setOptions(opts)
end))

-- Misc Tab
local miscPage = createTab("Misc")
createHeader(miscPage, "WORLD").LayoutOrder = 1
createToggle(miscPage, "Fullbright", false, setFullbright).instance.LayoutOrder = 2
createToggle(miscPage, "No Fog", false, setNoFog).instance.LayoutOrder = 3

createHeader(miscPage, "PROTECTION").LayoutOrder = 4
createToggle(miscPage, "Anti AFK", false, function(v) F.AntiAFK = v end).instance.LayoutOrder = 5
createToggle(miscPage, "Anti Fling", false, function(v) F.AntiFling = v end).instance.LayoutOrder = 6
createToggle(miscPage, "Anti Void", false, function(v) F.AntiVoid = v end).instance.LayoutOrder = 7
createToggle(miscPage, "Anti Fall Damage", false, function(v) F.AntiFall = v end).instance.LayoutOrder = 8

createHeader(miscPage, "PERFORMANCE").LayoutOrder = 9

local lagRow = new("Frame", {
    Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, Parent = miscPage,
})
lagRow.LayoutOrder = 10
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), Parent = lagRow})
local lagOptions = {"None", "Low", "Medium", "High", "Max"}
local lagButtons = {}
for i, opt in ipairs(lagOptions) do
    local btn = new("TextButton", {
        Size = UDim2.new(0.2, -4, 1, 0), BackgroundColor3 = (i == 1) and T.Acc or T.Elem,
        Text = opt, Font = Enum.Font.GothamMedium, TextSize = 10,
        TextColor3 = (i == 1) and T.BG or T.Text, AutoButtonColor = false, Parent = lagRow,
    })
    corner(btn, 6); stroke(btn, T.Stroke, 1, 0)
    btn.MouseButton1Click:Connect(function()
        F.LagLevel = opt
        setLagLevel(opt)
        for j, b in ipairs(lagButtons) do
            if j == i then
                b.BackgroundColor3 = T.Acc
                b.TextColor3 = T.BG
            else
                b.BackgroundColor3 = T.Elem
                b.TextColor3 = T.Text
            end
        end
    end)
    table.insert(lagButtons, btn)
end

createToggle(miscPage, "Auto Fix Lag (5s)", false, function(v) F.AutoFixLag = v end).instance.LayoutOrder = 11

-- Open animation
Main.Position = UDim2.new(0.5, -300, 0.5, -195)
local openTween = tween(Main, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    {Position = UDim2.new(0.5, -300, 0.5, -215)})
tween(MainScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1})

-- Drag
do
    local dragging, dragStart, startPos = false, nil, nil
    DragRegion.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = Main.Position
            if openTween then openTween:Cancel() end
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    track(UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end))
end

-- Minimize
local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    local targetH = isMinimized and 46 or 430
    tween(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(600, targetH) })
    MinBtn.Text = isMinimized and "+" or "-"
end)

-- Hide / Show UI with Left Ctrl
local uiVisible = true
track(UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if UIS:GetFocusedTextBox() then return end

    if input.UserInputType == Enum.UserInputType.Keyboard
        and input.KeyCode == Enum.KeyCode.LeftControl then
        uiVisible = not uiVisible
        Main.Visible = uiVisible
    end
end))

-- Close
CloseBtn.MouseButton1Click:Connect(function()
    Alive = false
    pcall(function() if F.Fly then setFly(false) end end)
    pcall(function() if F.Noclip then setNoclip(false) end end)
    pcall(function() if F.ClickTP then setClickTP(false) end end)
    pcall(function() if F.Spectate then setSpectate(false) end end)
    pcall(function() if F.Fullbright then setFullbright(false) end end)
    pcall(function() if F.NoFog then setNoFog(false) end end)
    pcall(function() if F.ESP then setESP(false) end end)
    pcall(function() workspace.Gravity = 196.2 end)
    pcall(function() setLagLevel("None") end)
    for _, c in ipairs(Connections) do pcall(function() c:Disconnect() end) end
    Connections = {}
    if ScreenGui then ScreenGui:Destroy() end
    if FovGui then FovGui:Destroy() end
end)

task.spawn(function()
    task.wait(0.1)
    if Alive then selectTab("Player") end
end)
