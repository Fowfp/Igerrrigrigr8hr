-- game:GetService("Players").LocalPlayer.PlayerScripts.HalfPunchClient

local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = game:GetService("GuiService")
local v_u_4 = game:GetService("HapticService")
local v5 = game:GetService("RunService")
local v_u_6 = game:GetService("ReplicatedStorage")
local v_u_7 = game:GetService("CollectionService")
local v_u_8 = game:GetService("TweenService")
local v_u_9 = v_u_6:WaitForChild("HalfPunch")
local v_u_10 = require(v_u_9:WaitForChild("Config"))
local v_u_11 = require(v_u_9:WaitForChild("RagdollRig"))
local v_u_12 = require(v_u_9:WaitForChild("Controller"))
local v_u_13 = require(v_u_9:WaitForChild("TopBarLayout"))
local v_u_14 = v_u_9:WaitForChild("Remotes")
local v_u_15 = v_u_14:WaitForChild("BodyHit")
local v_u_16 = {}
for v17, v18 in ipairs(v_u_10.BoneBreakSounds) do
    local v19 = Instance.new("Sound")
    v19.Name = "HP_BoneBreak" .. v17
    v19.SoundId = "rbxassetid://" .. v18
    v19.Volume = 1.5
    v19.RollOffMinDistance = 10
    v19.RollOffMaxDistance = 120
    v19.Parent = game:GetService("SoundService")
    v_u_16[v17] = v19
end
local v_u_20 = Instance.new("Attachment")
v_u_20.Name = "HP_Dust"
v_u_20.Parent = workspace.Terrain
local function v26(p21, p22, p23, p24) -- name: makeDust
    -- upvalues: (copy) v_u_10, (copy) v_u_20
    local v25 = Instance.new("ParticleEmitter")
    v25.Name = p21
    v25.Texture = "rbxasset://textures/particles/smoke_main.dds"
    v25.Color = ColorSequence.new(v_u_10.DustColor)
    v25.LightEmission = 0
    v25.LightInfluence = 1
    v25.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p22 * 0.4), NumberSequenceKeypoint.new(1, p22) })
    v25.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1) })
    v25.Lifetime = NumberRange.new(p24 * 0.6, p24)
    v25.Speed = NumberRange.new(p23 * 0.4, p23)
    v25.SpreadAngle = Vector2.new(70, 70)
    v25.EmissionDirection = Enum.NormalId.Top
    v25.Acceleration = Vector3.new(0, 0.8, 0)
    v25.Drag = 4
    v25.Rotation = NumberRange.new(0, 360)
    v25.RotSpeed = NumberRange.new(-40, 40)
    v25.Rate = 0
    v25.Enabled = false
    v25.Parent = v_u_20
    return v25
end
local v_u_27 = {
    ["Step"] = v26("Step", 0.9, 2.5, 0.7),
    ["Fall"] = v26("Fall", 2.4, 5, 1.2),
    ["Hit"] = v26("Hit", 1.5, 4, 1)
}
local function v34(p28, p29) -- name: makeSounds
    local v30 = {}
    for v31, v32 in ipairs(p28) do
        local v33 = Instance.new("Sound")
        v33.Name = p29 .. v31
        v33.SoundId = "rbxassetid://" .. v32
        v33.RollOffMinDistance = 8
        v33.RollOffMaxDistance = 80
        v33.Parent = game:GetService("SoundService")
        v30[v31] = v33
    end
    return v30
end
local v_u_35 = v34(v_u_10.HitSounds, "HP_Hit")
local v_u_36 = v34(v_u_10.FallSounds, "HP_Fall")
local v_u_37 = v34(v_u_10.FootstepSounds, "HP_Step")
local v_u_38 = v34(v_u_10.BloodHitSounds, "HP_BloodHit")
local v_u_39 = v34(v_u_10.BloodDripSounds, "HP_Drip")
local function v_u_50(p40, p41) -- name: playStep
    -- upvalues: (copy) v_u_37, (copy) v_u_10, (copy) v_u_20, (copy) v_u_27
    if typeof(p40) == "Instance" and (p40:IsDescendantOf(workspace) and (typeof(p41) == "number" and #v_u_37 ~= 0)) then
        local v_u_42 = v_u_37[math.random(1, #v_u_37)]:Clone()
        local v43 = v_u_10.FootstepVolume
        local v44 = 0.5 + 0.4 * p41
        v_u_42.Volume = v43 * math.clamp(v44, 0.4, 1)
        v_u_42.PlaybackSpeed = 0.9 + math.random() * 0.2
        v_u_42.Parent = p40
        v_u_42:Play()
        task.delay(2, function()
            -- upvalues: (copy) v_u_42
            v_u_42:Destroy()
        end)
        local v45 = p40.Position
        local v46 = p40.Size.Y * 0.5
        local v47 = v45 - Vector3.new(0, v46, 0)
        local v48 = v_u_10.StepDust[1] + v_u_10.StepDust[2] * p41
        local v49 = math.floor(v48)
        v_u_20.WorldPosition = v47
        v_u_27.Step:Emit(v49)
    end
end
v_u_14:WaitForChild("Footstep").OnClientEvent:Connect(v_u_50)
task.spawn(function()
    -- upvalues: (copy) v_u_16, (copy) v_u_35, (copy) v_u_36, (copy) v_u_37, (copy) v_u_38, (copy) v_u_39
    local function v57()
        -- upvalues: (ref) v_u_16, (ref) v_u_35, (ref) v_u_36, (ref) v_u_37, (ref) v_u_38, (ref) v_u_39
        local v51 = table.clone(v_u_16)
        for _, v52 in ipairs(v_u_35) do
            table.insert(v51, v52)
        end
        for _, v53 in ipairs(v_u_36) do
            table.insert(v51, v53)
        end
        local v54 = { v_u_37, v_u_38, v_u_39 }
        for _, v55 in ipairs(v54) do
            for _, v56 in ipairs(v55) do
                table.insert(v51, v56)
            end
        end
        game:GetService("ContentProvider"):PreloadAsync(v51)
    end
    pcall(v57)
end)
v_u_14:WaitForChild("Impact").OnClientEvent:Connect(function(p58, p59, p60, p61, p62)
    -- upvalues: (copy) v_u_36, (copy) v_u_35, (copy) v_u_10, (copy) v_u_20, (copy) v_u_27
    local v63 = p61 == "Fall" and v_u_36 or v_u_35
    local v64 = v63[p60] or v63[1]
    if v64 and typeof(p59) == "number" then
        local v_u_65 = v64:Clone()
        v_u_65.Volume = v_u_10.ImpactVolumeMin + (v_u_10.ImpactVolumeMax - v_u_10.ImpactVolumeMin) * p59
        if typeof(p58) == "Instance" and p58:IsDescendantOf(workspace) then
            local v66 = typeof(p62) == "Vector3" and p62 and p62 or p58.Position
            local v67 = v66 - p58.Position
            if v67.Magnitude > 0.01 then
                v66 = v66 + v67.Unit * 0.25
            end
            if p61 == "Fall" then
                local v68 = v_u_10.FallDust[1] + v_u_10.FallDust[2] * p59
                local v69 = math.floor(v68)
                v_u_20.WorldPosition = v66
                v_u_27.Fall:Emit(v69)
            else
                local v70 = v_u_10.HitDust[1] + v_u_10.HitDust[2] * p59
                local v71 = math.floor(v70)
                v_u_20.WorldPosition = v66
                v_u_27.Hit:Emit(v71)
            end
        end
        v_u_65.PlaybackSpeed = 0.92 + math.random() * 0.16 - p59 * 0.08
        if typeof(p58) ~= "Instance" or not (p58:IsDescendantOf(workspace) and p58) then
            p58 = workspace
        end
        v_u_65.Parent = p58
        v_u_65:Play()
        task.delay(3, function()
            -- upvalues: (copy) v_u_65
            v_u_65:Destroy()
        end)
    end
end)
v_u_14:WaitForChild("BoneBreak").OnClientEvent:Connect(function(p72, p73)
    -- upvalues: (copy) v_u_16
    local v74 = v_u_16[p73] or v_u_16[1]
    if v74 then
        local v_u_75 = v74:Clone()
        v_u_75.PlaybackSpeed = 0.95 + math.random() * 0.15
        if typeof(p72) ~= "Instance" or not (p72:IsDescendantOf(workspace) and p72) then
            p72 = workspace
        end
        v_u_75.Parent = p72
        v_u_75:Play()
        task.delay(3, function()
            -- upvalues: (copy) v_u_75
            v_u_75:Destroy()
        end)
    end
end)
local v_u_76 = Instance.new("Folder")
v_u_76.Name = "HP_Blood"
v_u_76.Parent = workspace
local v_u_77 = {}
local v_u_78 = RaycastParams.new()
v_u_78.FilterType = Enum.RaycastFilterType.Exclude
local function v_u_83(p79, p80, p81) -- name: playBloodSound
    if #p79 ~= 0 then
        local v_u_82 = p79[math.random(1, #p79)]:Clone()
        v_u_82.Volume = p81
        v_u_82.PlaybackSpeed = 0.9 + math.random() * 0.25
        v_u_82.Parent = p80
        v_u_82:Play()
        task.delay(3, function()
            -- upvalues: (copy) v_u_82
            v_u_82:Destroy()
        end)
    end
end
local v_u_84 = 0
local function v_u_91(p_u_85, p86, p87) -- name: landDrop
    -- upvalues: (copy) v_u_10, (ref) v_u_84, (copy) v_u_83, (copy) v_u_39, (copy) v_u_8
    local v88 = p_u_85.Size.X * v_u_10.BloodPuddleScale
    p_u_85.Size = Vector3.new(v88, 0.03, v88)
    local v89 = p87:Cross(Vector3.new(0, 0, 1))
    if v89.Magnitude < 0.1 then
        v89 = p87:Cross(Vector3.new(1, 0, 0))
    end
    p_u_85.CFrame = CFrame.fromMatrix(p86 + p87 * 0.016, v89.Unit, p87) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0)
    local v90 = os.clock()
    if v90 - v_u_84 >= v_u_10.BloodDripInterval then
        v_u_84 = v90
        v_u_83(v_u_39, p_u_85, v_u_10.BloodDripVolume * (0.7 + math.random() * 0.40000000000000013))
    end
    task.delay(v_u_10.BloodPuddleTime, function()
        -- upvalues: (copy) p_u_85, (ref) v_u_8
        if p_u_85.Parent then
            v_u_8:Create(p_u_85, TweenInfo.new(1.5), {
                ["Transparency"] = 1
            }):Play()
            task.delay(1.6, p_u_85.Destroy, p_u_85)
        end
    end)
end
local v92 = v_u_9:WaitForChild("BloodPunchVFX"):GetChildren()
local v_u_93 = Instance.new("Attachment")
v_u_93.Name = "HP_BloodPunch"
v_u_93.Parent = workspace.Terrain
local v_u_94 = {}
local function v_u_121(p95, p96, p97, p98) -- name: spitBlood
    -- upvalues: (copy) v_u_10, (copy) v_u_77, (copy) v_u_76
    if not p95:IsDescendantOf(workspace) then
        return
    end
    local v99 = p95.CFrame
    local v100 = -p95.Size.Y * 0.2
    local v101 = -p95.Size.Z * 0.45
    local v102 = v99 * Vector3.new(0, v100, v101)
    local v103 = v_u_10.BloodDropSize
    local v104 = v_u_10.BloodSpeed
    for _ = 1, p97 do
        if #v_u_77 >= v_u_10.BloodMaxDrops then
            break
        end
        local v105 = Instance.new("Part")
        v105.Name = "Drop"
        local v106 = v103[1]
        local v107 = v103[2]
        v105.Size = Vector3.new(1, 1, 1) * (v106 + math.random() * (v107 - v106))
        v105.Color = v_u_10.BloodColors[math.random(1, #v_u_10.BloodColors)]
        v105.Material = Enum.Material.SmoothPlastic
        v105.Anchored = true
        v105.CanCollide = false
        v105.CanQuery = false
        v105.CanTouch = false
        v105.CastShadow = false
        v105.CFrame = CFrame.new(v102) * CFrame.Angles(0 + math.random() * 6.3, 0 + math.random() * 6.3, 0 + math.random() * 6.3)
        v105.Parent = v_u_76
        local v108 = -1 + math.random() * 2
        local v109 = -0.3 + math.random() * 1.3
        local v110 = -1 + math.random() * 2
        local v111 = Vector3.new(v108, v109, v110) * 0.55
        local v112 = (p96 * 0.8 + Vector3.new(0, 0.55, 0) + v111).Unit
        local v113 = v104[1]
        local v114 = v104[2]
        local v115 = v112 * (v113 + math.random() * (v114 - v113)) * p98 + p95.AssemblyLinearVelocity * 0.5
        local v116 = v_u_77
        local v117 = {
            ["part"] = nil,
            ["vel"] = nil,
            ["axis"] = nil,
            ["spin"] = nil,
            ["age"] = 0,
            ["part"] = v105,
            ["vel"] = v115
        }
        local v118 = -1 + math.random() * 2
        local v119 = -1 + math.random() * 2
        local v120 = -1 + math.random() * 2
        v117.axis = Vector3.new(v118, v119, v120).Unit
        v117.spin = 6 + math.random() * 8
        table.insert(v116, v117)
    end
end
for _, v122 in ipairs(v92) do
    local v123 = v122:Clone()
    v123.Enabled = false
    local v124 = {}
    for _, v125 in ipairs(v122.Transparency.Keypoints) do
        local v126 = NumberSequenceKeypoint.new
        local v127 = v125.Time
        local v128 = 1 - (1 - v125.Value) * 0.45
        table.insert(v124, v126(v127, v128))
    end
    v123.Transparency = NumberSequence.new(v124)
    v123.Parent = v_u_93
    table.insert(v_u_94, {
        ["emitter"] = v123,
        ["template"] = v122
    })
end
local function v_u_143(p129, p130) -- name: bloodPunch
    -- upvalues: (copy) v_u_93, (copy) v_u_94
    if p129:IsDescendantOf(workspace) then
        local v131 = p129.CFrame
        local v132 = -p129.Size.Y * 0.2
        local v133 = -p129.Size.Z * 0.45
        local v134 = v131 * Vector3.new(0, v132, v133)
        local v135 = p130:Cross(Vector3.new(0, 1, 0))
        if v135.Magnitude < 0.1 then
            v135 = p130:Cross(Vector3.new(1, 0, 0))
        end
        v_u_93.WorldCFrame = CFrame.fromMatrix(v134, v135.Unit, p130)
        local v136 = 0.3 * p129.Size.Y
        for _, v137 in ipairs(v_u_94) do
            local v138 = {}
            for _, v139 in ipairs(v137.template.Size.Keypoints) do
                local v140 = NumberSequenceKeypoint.new
                local v141 = v139.Time
                local v142 = v139.Value * v136
                table.insert(v138, v140(v141, v142))
            end
            v137.emitter.Size = NumberSequence.new(v138)
            v137.emitter.ZOffset = v137.template.ZOffset * v136
            v137.emitter:Emit(v137.template:GetAttribute("EmitCount") or 1)
        end
    end
end
v_u_14:WaitForChild("Blood").OnClientEvent:Connect(function(p144, p145, p146, p147)
    -- upvalues: (copy) v_u_1, (copy) v_u_143, (copy) v_u_83, (copy) v_u_38, (copy) v_u_10, (copy) v_u_121
    if typeof(p144) == "Instance" and (p144:IsA("BasePart") and typeof(p146) == "number") then
        if v_u_1.LocalPlayer:GetAttribute("Pref_Blood") == false then
            return
        else
            local v148 = typeof(p145) == "Vector3" and p145.Magnitude > 0.01 and p145.Unit or p144.CFrame.LookVector
            local v149 = math.floor(p146)
            local v150 = math.clamp(v149, 1, 60)
            v_u_143(p144, v148)
            if p144:IsDescendantOf(workspace) then
                v_u_83(v_u_38, p144, v_u_10.BloodHitVolume * (p147 and 1.3 or 1))
            end
            if p147 then
                local v151 = v150 * 0.6
                local v152 = math.ceil(v151)
                v_u_121(p144, v148, v152, 1.25)
                task.delay(0.25, v_u_121, p144, v148, v150 - v152, 0.7)
            else
                v_u_121(p144, v148, v150, 1)
            end
        end
    else
        return
    end
end)
v5.Heartbeat:Connect(function(p153)
    -- upvalues: (copy) v_u_77, (copy) v_u_7, (copy) v_u_11, (copy) v_u_76, (copy) v_u_78, (copy) v_u_10, (copy) v_u_91
    if #v_u_77 ~= 0 then
        local v154 = v_u_7:GetTagged(v_u_11.Tag)
        local v155 = v_u_76
        table.insert(v154, v155)
        v_u_78.FilterDescendantsInstances = v154
        local v156 = -workspace.Gravity * v_u_10.BloodGravityScale
        local v157 = Vector3.new(0, v156, 0)
        for v158 = #v_u_77, 1, -1 do
            local v159 = v_u_77[v158]
            local v160 = v159.part
            v159.age = v159.age + p153
            v159.vel = v159.vel + v157 * p153
            local v161 = v159.vel * p153
            local v162 = v160.Parent
            if v162 then
                v162 = workspace:Raycast(v160.Position, v161, v_u_78)
            end
            if v162 then
                table.remove(v_u_77, v158)
                v_u_91(v160, v162.Position, v162.Normal)
            elseif v160.Parent and v159.age <= 5 then
                v160.CFrame = (v160.CFrame + v161) * CFrame.fromAxisAngle(v159.axis, v159.spin * p153)
            else
                table.remove(v_u_77, v158)
                v160:Destroy()
            end
        end
    end
end)
local v_u_163 = Color3.fromRGB(255, 252, 245)
local v_u_164 = Instance.new("ColorCorrectionEffect")
v_u_164.Name = "HP_FlashGlow"
v_u_164.Enabled = false
v_u_164.Parent = game:GetService("Lighting")
local v_u_165 = Instance.new("BlurEffect")
v_u_165.Name = "HP_FlashBlur"
v_u_165.Size = 0
v_u_165.Enabled = false
v_u_165.Parent = game:GetService("Lighting")
local v_u_166 = nil
local v_u_167 = 0
local v_u_168 = 0
local v_u_169 = 0
local v_u_170 = 0
local function v191() -- name: stepFlash
    -- upvalues: (ref) v_u_166, (ref) v_u_167, (ref) v_u_168, (ref) v_u_169, (copy) v_u_164, (copy) v_u_163, (copy) v_u_165, (ref) v_u_170
    local v171 = workspace.CurrentCamera
    if v_u_166 then
        local v172 = v_u_166
        local v173 = os.clock() - v_u_167
        local v174 = v172.fadeIn
        local v175 = v172.fadeOut
        local v176
        if v173 < v174 then
            local v177 = v173 / v174
            v176 = 1 - (1 - v177) * (1 - v177)
        else
            local v178 = (v173 - v174) / v175
            local v179 = math.clamp(v178, 0, 1)
            v176 = 1 - v179 * v179 * (3 - v179 * 2)
        end
        v_u_168 = v176
        local v180 = v172.zoomIn
        local v181 = v172.zoomOut
        local v182
        if v173 < v180 then
            local v183 = v173 / v180
            v182 = 1 - (1 - v183) * (1 - v183)
        else
            local v184 = (v173 - v180) / v181
            local v185 = math.clamp(v184, 0, 1)
            v182 = 1 - v185 * v185 * (3 - v185 * 2)
        end
        if v173 < v172.zoomIn then
            local v186 = v_u_169
            v182 = math.max(v182, v186) or v182
        end
        v_u_169 = v182
        local v187 = v_u_168
        v_u_164.Brightness = v172.glow * v187
        v_u_164.Contrast = v187 * 0.05
        v_u_164.Saturation = v187 * -0.3
        v_u_164.TintColor = Color3.new(1, 1, 1):Lerp(v_u_163, v187)
        v_u_165.Size = v172.blur * v187
        if v171 then
            local v188 = v172.zoom * v_u_169
            v171.FieldOfView = v171.FieldOfView + (v_u_170 - v188)
            v_u_170 = v188
        end
        local v189 = v172.fadeIn + v172.fadeOut
        local v190 = v172.zoomIn + v172.zoomOut
        if math.max(v189, v190) <= v173 then
            v_u_166 = nil
            v_u_168 = 0
            v_u_169 = 0
            v_u_164.Enabled = false
            v_u_165.Enabled = false
            if v171 then
                v171.FieldOfView = v171.FieldOfView + v_u_170
            end
            v_u_170 = 0
        end
    end
end
v5:BindToRenderStep("HP_Flash", Enum.RenderPriority.Camera.Value + 2, v191)
v_u_14:WaitForChild("Flash").OnClientEvent:Connect(function(p192)
    -- upvalues: (copy) v_u_1, (copy) v_u_10, (ref) v_u_166, (ref) v_u_168, (ref) v_u_167, (copy) v_u_164, (copy) v_u_165
    if v_u_1.LocalPlayer:GetAttribute("Pref_Flash") ~= false then
        local v193 = p192 == "Kills" and v_u_10.KillFlash or v_u_10.KOFlash
        local v194
        if v_u_166 then
            local v195 = v_u_168
            v194 = v193.fadeIn * math.clamp(v195, 0, 0.99) or 0
        else
            v194 = 0
        end
        v_u_166 = v193
        v_u_167 = os.clock() - v194
        v_u_164.Enabled = true
        v_u_165.Enabled = true
    end
end)
local v196 = Instance.new("ScreenGui")
v196.Name = "HP_AdminGift"
v196.ResetOnSpawn = false
v196.IgnoreGuiInset = true
v196.DisplayOrder = 30
local v_u_197 = Instance.new("Frame")
v_u_197.AnchorPoint = Vector2.new(0.5, 0)
v_u_197.Position = UDim2.new(0.5, 0, 0, 110)
v_u_197.Size = UDim2.fromOffset(420, 0)
v_u_197.AutomaticSize = Enum.AutomaticSize.Y
v_u_197.BackgroundTransparency = 1
v_u_197.Parent = v196
local v198 = Instance.new("UIListLayout")
v198.HorizontalAlignment = Enum.HorizontalAlignment.Center
v198.Padding = UDim.new(0, 6)
v198.SortOrder = Enum.SortOrder.LayoutOrder
v198.Parent = v_u_197
v196.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
local v_u_199 = 0
task.spawn(function()
    require(script:WaitForChild("MessageSound"))
end)
v_u_14:WaitForChild("AdminGift").OnClientEvent:Connect(function(p200, p201, p202)
    -- upvalues: (ref) v_u_199, (copy) v_u_197, (copy) v_u_8
    if typeof(p200) == "string" and typeof(p201) == "string" then
        require(script:WaitForChild("MessageSound"))()
        v_u_199 = v_u_199 + 1
        local v_u_203 = Instance.new("TextLabel")
        v_u_203.LayoutOrder = v_u_199
        v_u_203.AutomaticSize = Enum.AutomaticSize.X
        v_u_203.Size = UDim2.fromOffset(0, 36)
        v_u_203.BackgroundColor3 = Color3.fromRGB(236, 214, 170)
        v_u_203.FontFace = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold)
        v_u_203.TextSize = 18
        v_u_203.TextColor3 = Color3.fromRGB(70, 38, 14)
        v_u_203.RichText = true
        v_u_203.Text = p200:gsub("[<>&]", "") .. " " .. (typeof(p202) == "string" and p202 and p202 or "gave you") .. " <font color=\"#961F16\">" .. p201:gsub("[<>&]", "") .. "</font>!"
        Instance.new("UICorner", v_u_203).CornerRadius = UDim.new(0, 8)
        local v204 = Instance.new("UIPadding")
        v204.PaddingLeft = UDim.new(0, 16)
        v204.PaddingRight = UDim.new(0, 16)
        v204.Parent = v_u_203
        local v_u_205 = Instance.new("UIStroke")
        v_u_205.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        v_u_205.Color = Color3.fromRGB(70, 38, 14)
        v_u_205.Thickness = 2
        v_u_205.Parent = v_u_203
        local v206 = Instance.new("UIScale")
        v206.Scale = 0.6
        v206.Parent = v_u_203
        v_u_203.Parent = v_u_197
        v_u_8:Create(v206, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            ["Scale"] = 1
        }):Play()
        task.delay(3.5, function()
            -- upvalues: (ref) v_u_8, (copy) v_u_203, (copy) v_u_205
            local v207 = TweenInfo.new(0.5)
            v_u_8:Create(v_u_203, v207, {
                ["BackgroundTransparency"] = 1,
                ["TextTransparency"] = 1
            }):Play()
            v_u_8:Create(v_u_205, v207, {
                ["Transparency"] = 1
            }):Play()
            task.delay(0.55, v_u_203.Destroy, v_u_203)
        end)
    end
end)
local v_u_208 = v_u_1.LocalPlayer
local v_u_209 = workspace.CurrentCamera
local v_u_210 = Enum.UserInputType.Gamepad1
local v_u_211 = nil
local v_u_212 = 0
local v_u_213 = -0.15
local v_u_214 = 9
local v_u_215 = Vector3.new(0, 0, 0)
local v_u_216 = 0
local v_u_217 = true
local v_u_218 = -10
local v_u_219 = nil
local v_u_220 = nil
local v_u_221 = 0
local v_u_222 = false
local v_u_223 = -10
local v_u_224 = 0
v_u_208:GetAttributeChangedSignal("HP_CarShake"):Connect(function()
    -- upvalues: (copy) v_u_208, (ref) v_u_224
    local v225 = v_u_208:GetAttribute("HP_CarShake")
    if typeof(v225) == "Vector2" then
        local v226 = v_u_224
        local v227 = v225.X
        v_u_224 = math.max(v226, v227)
    end
end)
local v_u_228 = false
local v_u_229 = {}
local v_u_230 = nil
local v_u_231 = 0
local v_u_232 = nil
local v_u_233 = 0
local function v_u_243(p234) -- name: sendHeldPose
    -- upvalues: (copy) v_u_11, (copy) v_u_14
    local v235 = {}
    local v236 = {}
    for v237, v238 in ipairs(v_u_11.HeldJoints) do
        local v239 = p234.drives[v238]
        v235[v237] = v239 and v239.att.CFrame.Rotation or CFrame.identity
        v236[v237] = v239 and v239.ao.MaxTorque or 0
    end
    local v240 = {}
    for _, v241 in ipairs({ "Left", "Right" }) do
        local v242 = p234.reach[v241]
        if not (v242 and (v242.ap and v242.target)) then
            continue
        end
        v240[v241] = {
            v242.target.CFrame.Position,
            v242.ap.MaxForce,
            v242.ap.MaxVelocity,
            v242.ap.Responsiveness
        }
    end
    v_u_14.HeldPose:FireServer(v235, v236, v240)
end
v_u_14:WaitForChild("HeldPose").OnClientEvent:Connect(function(p244, p245, p246, p247)
    -- upvalues: (copy) v_u_11
    v_u_11.applyHeldPose(p244, p245, p246, p247)
end)
local v_u_248 = v_u_14:WaitForChild("SlamHit")
local v_u_249 = {}
local v_u_250 = RaycastParams.new()
v_u_250.FilterType = Enum.RaycastFilterType.Exclude
v5.PreSimulation:Connect(function(p251)
    -- upvalues: (ref) v_u_211, (copy) v_u_249, (copy) v_u_10, (copy) v_u_250, (copy) v_u_208, (copy) v_u_11, (copy) v_u_248
    local v252 = os.clock()
    if v_u_211 and v_u_211.grab then
        for _, v253 in pairs(v_u_211.grab) do
            if v253.kind ~= "fighter" or not v253.model then
                continue
            end
            local v254 = v_u_249[v253.model]
            if not v254 then
                v254 = {
                    ["prevVel"] = {},
                    ["cooldown"] = {}
                }
            end
            v254.untilT = v252 + v_u_10.SlamWindow
            v_u_249[v253.model] = v254
        end
    end
    for v255, v256 in pairs(v_u_249) do
        if v256.untilT < v252 or not v255.Parent then
            v_u_249[v255] = nil
        else
            v_u_250.FilterDescendantsInstances = { v255, v_u_208.Character }
            for _, v257 in ipairs(v_u_11.BodyParts) do
                local v258 = v255:FindFirstChild(v257)
                if not (v258 and v258:IsA("BasePart")) then
                    continue
                end
                local v259 = v258.AssemblyLinearVelocity
                local v260 = v256.prevVel[v257]
                v256.prevVel[v257] = v259
                if not v260 or (v260.Magnitude <= 3 or (v256.cooldown[v257] or 0) >= v252) then
                    continue
                end
                local v261 = v260.Unit
                local v262 = (v260.Magnitude - v259:Dot(v261)) * v_u_10.CmPerStud * (v_u_10.BodyMassKg[v257] or 1)
                if v_u_10.BodyHitMinImpulse > v262 then
                    continue
                end
                local v263 = v258.Size.Magnitude * 0.5 + v260.Magnitude * p251 + 0.5
                local v264 = workspace:Raycast(v258.Position, v261 * v263, v_u_250)
                if not v264 or v_u_11.characterFromPart(v264.Instance) then
                    continue
                end
                v256.cooldown[v257] = v252 + v_u_10.BodyHitCooldown
                v_u_248:FireServer(v258, v262, v264.Position)
            end
        end
    end
end)
local v_u_265 = {}
local v_u_266 = 0
local v_u_267 = 0
local v_u_268 = 0
local v_u_269 = false
local v_u_270 = false
local v_u_271 = false
local v_u_272 = nil
local v_u_273 = false
local v_u_274 = false
local v_u_275 = 0
task.spawn(function()
    -- upvalues: (copy) v_u_208
    local v276 = v_u_208:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 10)
    if v276 then
        local v277 = require
        local v278, v279 = pcall(v277, v276)
        if v278 and v279 then
            v279:GetControls():Disable()
        end
    end
end)
local v_u_280 = Instance.new("ScreenGui")
v_u_280.Name = "HalfPunchHUD"
v_u_280.ResetOnSpawn = false
v_u_280.IgnoreGuiInset = true
v_u_280.Parent = v_u_208:WaitForChild("PlayerGui")
local v_u_281 = Instance.new("ScreenGui")
v_u_281.Name = "HalfPunchFX"
v_u_281.ResetOnSpawn = false
v_u_281.IgnoreGuiInset = true
v_u_281.ScreenInsets = Enum.ScreenInsets.None
v_u_281.DisplayOrder = -1
v_u_281.Parent = v_u_208.PlayerGui
local function v294(p282, p283, p284, p285) -- name: makeVignette
    -- upvalues: (copy) v_u_281
    local v286 = Instance.new("Frame")
    v286.Name = p282
    v286.Size = UDim2.fromScale(1, 1)
    v286.BackgroundTransparency = 1
    v286.ZIndex = p285
    v286.Parent = v_u_281
    local v_u_287 = {}
    for _, v288 in ipairs({
        { UDim2.fromScale(1, p284), UDim2.fromScale(0, 0), 90 },
        { UDim2.fromScale(1, p284), UDim2.fromScale(0, 1 - p284), -90 },
        { UDim2.fromScale(p284 * 0.6, 1), UDim2.fromScale(0, 0), 0 },
        { UDim2.fromScale(p284 * 0.6, 1), UDim2.fromScale(1 - p284 * 0.6, 0), 180 }
    }) do
        local v289 = Instance.new("Frame")
        v289.Size = v288[1]
        v289.Position = v288[2]
        v289.BackgroundColor3 = p283
        v289.BackgroundTransparency = 1
        v289.BorderSizePixel = 0
        v289.ZIndex = p285
        v289.Parent = v286
        local v290 = Instance.new("UIGradient")
        v290.Rotation = v288[3]
        v290.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.55), NumberSequenceKeypoint.new(1, 1) })
        v290.Parent = v289
        table.insert(v_u_287, v289)
    end
    return function(p291)
        -- upvalues: (copy) v_u_287
        local v292 = 1 - math.clamp(p291, 0, 1)
        for _, v293 in ipairs(v_u_287) do
            v293.BackgroundTransparency = v292
        end
    end
end
local v295 = Color3.fromRGB(60, 0, 0)
local v_u_296 = { v294("HPDmg1", v295, 0.22, 1), v294("HPDmg2", v295, 0.32, 1), (v294("HPDmg3", v295, 0.45, 1)) }
local v_u_297 = v294("Vignette", Color3.new(0, 0, 0), 0.32, 2)
local v_u_298 = v294("VignettePain", Color3.new(0, 0, 0), 0.5, 3)
local v_u_299 = Instance.new("Frame")
v_u_299.Name = "Black"
v_u_299.Size = UDim2.fromScale(1, 1)
v_u_299.BackgroundColor3 = Color3.new(0, 0, 0)
v_u_299.BackgroundTransparency = 1
v_u_299.BorderSizePixel = 0
v_u_299.ZIndex = 4
v_u_299.Parent = v_u_281
local v_u_300 = Instance.new("Frame")
v_u_300.Name = "Body"
v_u_300.Size = UDim2.fromOffset(60, 100)
v_u_300.Position = UDim2.new(0, 22, 1, -122)
v_u_300.BackgroundTransparency = 1
v_u_300.ZIndex = 5
v_u_300.Parent = v_u_280
local v_u_301 = {}
local function v310(p302, p303, p304, p305, p306, p307) -- name: dollPart
    -- upvalues: (copy) v_u_300, (copy) v_u_301
    local v308 = Instance.new("Frame")
    v308.Name = p302
    v308.Position = UDim2.fromOffset(p303, p304)
    v308.Size = UDim2.fromOffset(p305, p306)
    v308.BorderSizePixel = 0
    v308.ZIndex = 5
    v308.Parent = v_u_300
    Instance.new("UICorner", v308).CornerRadius = UDim.new(0, p307 or 3)
    local v309 = Instance.new("TextLabel")
    v309.Size = UDim2.fromScale(1, 1)
    v309.BackgroundTransparency = 1
    v309.Text = "X"
    v309.Font = Enum.Font.GothamBold
    v309.TextSize = 11
    v309.TextColor3 = Color3.new(1, 1, 1)
    v309.Visible = false
    v309.ZIndex = 6
    v309.Parent = v308
    v_u_301[p302] = v308
end
v310("Head", 22, 0, 16, 16, 8)
v310("Torso", 18, 18, 24, 32)
v310("LeftArm", 6, 18, 10, 34)
v310("RightArm", 44, 18, 10, 34)
v310("LeftLeg", 19, 52, 10, 46)
v310("RightLeg", 31, 52, 10, 46)
local v_u_311 = Instance.new("TextLabel")
v_u_311.Size = UDim2.fromOffset(160, 18)
v_u_311.Position = UDim2.new(0, 22, 1, -146)
v_u_311.BackgroundTransparency = 1
v_u_311.Font = Enum.Font.GothamBold
v_u_311.TextSize = 13
v_u_311.TextXAlignment = Enum.TextXAlignment.Left
v_u_311.TextColor3 = Color3.fromRGB(220, 170, 160)
v_u_311.TextStrokeTransparency = 0.4
v_u_311.Text = "HURT"
v_u_311.Visible = false
v_u_311.ZIndex = 5
v_u_311.Parent = v_u_280
local v_u_312 = Instance.new("TextLabel")
v_u_312.Size = UDim2.new(1, 0, 0, 50)
v_u_312.Position = UDim2.fromScale(0, 0.2)
v_u_312.BackgroundTransparency = 1
v_u_312.Font = Enum.Font.GothamBlack
v_u_312.TextSize = 36
v_u_312.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_312.TextStrokeTransparency = 0.3
v_u_312.Text = ""
v_u_312.ZIndex = 10
v_u_312.Parent = v_u_280
local v_u_313 = Instance.new("TextLabel")
v_u_313.Size = UDim2.new(1, 0, 0, 24)
v_u_313.Position = UDim2.new(0, 0, 0.2, 52)
v_u_313.BackgroundTransparency = 1
v_u_313.Font = Enum.Font.GothamBold
v_u_313.TextSize = 18
v_u_313.TextColor3 = Color3.fromRGB(220, 210, 195)
v_u_313.TextStrokeTransparency = 0.4
v_u_313.Text = ""
v_u_313.ZIndex = 10
v_u_313.Parent = v_u_280
local v_u_314 = Instance.new("TextLabel")
v_u_314.AnchorPoint = Vector2.new(1, 1)
v_u_314.Size = UDim2.fromOffset(300, 22)
v_u_314.Position = UDim2.new(1, -20, 1, -20)
v_u_314.TextXAlignment = Enum.TextXAlignment.Right
v_u_314.BackgroundTransparency = 1
v_u_314.Font = Enum.Font.GothamBold
v_u_314.TextSize = 18
v_u_314.TextColor3 = Color3.new(1, 1, 1)
v_u_314.TextStrokeTransparency = 0.4
v_u_314.Text = ""
v_u_314.ZIndex = 10
v_u_314.Parent = v_u_280
local v_u_315 = Instance.new("Frame")
v_u_315.Name = "GiveUp"
v_u_315.Size = UDim2.fromOffset(220, 8)
v_u_315.AnchorPoint = Vector2.new(0.5, 0)
v_u_315.Position = UDim2.new(0.5, 0, 0.62, 0)
v_u_315.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
v_u_315.BackgroundTransparency = 0.35
v_u_315.BorderSizePixel = 0
v_u_315.Visible = false
v_u_315.ZIndex = 10
v_u_315.Parent = v_u_280
Instance.new("UICorner", v_u_315).CornerRadius = UDim.new(1, 0)
local v_u_316 = Instance.new("Frame")
v_u_316.Size = UDim2.fromScale(0, 1)
v_u_316.BackgroundColor3 = Color3.fromRGB(190, 60, 50)
v_u_316.BorderSizePixel = 0
v_u_316.ZIndex = 11
v_u_316.Parent = v_u_315
Instance.new("UICorner", v_u_316).CornerRadius = UDim.new(1, 0)
local v317 = Instance.new("TextLabel")
v317.Size = UDim2.new(1, 0, 0, 20)
v317.Position = UDim2.fromOffset(0, -24)
v317.BackgroundTransparency = 1
v317.Font = Enum.Font.GothamBold
v317.TextSize = 16
v317.TextColor3 = Color3.fromRGB(235, 225, 210)
v317.TextStrokeTransparency = 0.4
v317.Text = "GIVING UP\226\128\166"
v317.ZIndex = 11
v317.Parent = v_u_315
local v_u_318 = Instance.new("Frame")
v_u_318.Size = UDim2.fromOffset(8, 8)
v_u_318.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_318.BackgroundColor3 = Color3.new(1, 1, 1)
v_u_318.BackgroundTransparency = 0.4
v_u_318.BorderSizePixel = 0
v_u_318.ZIndex = 10
v_u_318.Parent = v_u_280
local v_u_319 = Instance.new("Frame")
v_u_319.Size = UDim2.fromOffset(26, 26)
v_u_319.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_319.BackgroundTransparency = 1
v_u_319.Visible = false
v_u_319.ZIndex = 10
v_u_319.Parent = v_u_280
Instance.new("UICorner", v_u_319).CornerRadius = UDim.new(1, 0)
local v_u_320 = Instance.new("UIStroke")
v_u_320.Color = Color3.fromRGB(255, 245, 230)
v_u_320.Thickness = 3
v_u_320.Transparency = 0.1
local v321 = Instance.new("UIStroke")
v321.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v321.Color = Color3.new(0, 0, 0)
v321.Thickness = 5
v321.Transparency = 0.6
v321.Parent = Instance.new("Frame", v_u_319)
v321.Parent.Size = UDim2.fromScale(1, 1)
v321.Parent.BackgroundTransparency = 1
v321.Parent.ZIndex = 9
Instance.new("UICorner", v321.Parent).CornerRadius = UDim.new(1, 0)
v_u_320.Parent = v_u_319
Instance.new("UICorner", v_u_318).CornerRadius = UDim.new(1, 0)
local v_u_322 = Instance.new("TextLabel")
v_u_322.Size = UDim2.fromOffset(400, 312)
v_u_322.ZIndex = 10
v_u_322.Position = UDim2.new(1, -396, 0, 60)
v_u_322.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
v_u_322.BackgroundTransparency = 0.35
v_u_322.BorderSizePixel = 0
v_u_322.Font = Enum.Font.Gotham
v_u_322.TextSize = 13
v_u_322.TextColor3 = Color3.fromRGB(235, 230, 220)
v_u_322.TextXAlignment = Enum.TextXAlignment.Left
v_u_322.TextYAlignment = Enum.TextYAlignment.Top
local function v327(p_u_323) -- name: keyName
    -- upvalues: (copy) v_u_2
    local function v324()
        -- upvalues: (ref) v_u_2, (copy) p_u_323
        return v_u_2:GetStringForKeyCode(p_u_323)
    end
    local v325, v326 = pcall(v324)
    return v325 and (v326 and v326 ~= "") and string.upper(v326) or p_u_323.Name
end
local v328 = table.concat
local v329 = {}
local v_u_330 = Enum.KeyCode.Q
local v331, v332 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_330
    return v_u_2:GetStringForKeyCode(v_u_330)
end)
local v333 = v331 and (v332 and v332 ~= "") and string.upper(v332) or v_u_330.Name
local v_u_334 = Enum.KeyCode.E
local v335, v336 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_334
    return v_u_2:GetStringForKeyCode(v_u_334)
end)
local v337 = "  " .. v333 .. " / " .. (v335 and (v336 and v336 ~= "") and string.upper(v336) or v_u_334.Name) .. ": grab with left / right hand: players, objects, walls (press again to let go)"
local v_u_338 = Enum.KeyCode.X
local v339, v340 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_338
    return v_u_2:GetStringForKeyCode(v_u_338)
end)
local v341 = "  " .. (v339 and (v340 and v340 ~= "") and string.upper(v340) or v_u_338.Name) .. ": swap hands"
local v_u_342 = Enum.KeyCode.W
local v343, v344 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_342
    return v_u_2:GetStringForKeyCode(v_u_342)
end)
local v345 = v343 and (v344 and v344 ~= "") and string.upper(v344) or v_u_342.Name
local v_u_346 = Enum.KeyCode.A
local v347, v348 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_346
    return v_u_2:GetStringForKeyCode(v_u_346)
end)
local v349 = v347 and (v348 and v348 ~= "") and string.upper(v348) or v_u_346.Name
local v_u_350 = Enum.KeyCode.S
local v351, v352 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_350
    return v_u_2:GetStringForKeyCode(v_u_350)
end)
local v353 = v351 and (v352 and v352 ~= "") and string.upper(v352) or v_u_350.Name
local v_u_354 = Enum.KeyCode.D
local v355, v356 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_354
    return v_u_2:GetStringForKeyCode(v_u_354)
end)
__set_list(v329, 1, {"  HALF PUNCH \226\128\148 bare-knuckle fighting (Half Sword controls)", "", "  Mouse: turn / look", "  Left click (hold): raise right hand", "  Right click (hold): raise left hand", "  Hand raised: the mouse moves the arm, swing to punch", "  Double click: jab (straight punch)     Alt + mouse: controlled jab", "  Left + right click: high guard in front of the face", v337, "  The open hand reaches for what is in front of you (hold a click to place it yourself)", "  Hanging by one hand: open the other one to reach up and climb", "  Players and NPCs: one hand holds and drags them, both hands lift them (hold a click + mouse to move them)", "  On a wall: hold the click of a hanging arm and move the mouse down to pull yourself up", "  On a wall: Space jump off / climb over, Ctrl drop", v341, "  " .. v345 .. v349 .. v353 .. (v355 and (v356 and v356 ~= "") and string.upper(v356) or v_u_354.Name) .. ": move     Shift: run (on / off)     Ctrl: crouch"})
local v_u_357 = Enum.KeyCode.F
local v358, v359 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_357
    return v_u_2:GetStringForKeyCode(v_u_357)
end)
local v360 = "  Space: jump     " .. (v358 and (v359 and v359 ~= "") and string.upper(v359) or v_u_357.Name) .. ": kick"
local v_u_361 = Enum.KeyCode.W
local v362, v363 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_361
    return v_u_2:GetStringForKeyCode(v_u_361)
end)
local v364 = v362 and (v363 and v363 ~= "") and string.upper(v363) or v_u_361.Name
local v_u_365 = Enum.KeyCode.S
local v366, v367 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_365
    return v_u_2:GetStringForKeyCode(v_u_365)
end)
local v368 = v366 and (v367 and v367 ~= "") and string.upper(v367) or v_u_365.Name
local v_u_369 = Enum.KeyCode.A
local v370, v371 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_369
    return v_u_2:GetStringForKeyCode(v_u_369)
end)
local v372 = v370 and (v371 and v371 ~= "") and string.upper(v371) or v_u_369.Name
local v_u_373 = Enum.KeyCode.D
local v374, v375 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_373
    return v_u_2:GetStringForKeyCode(v_u_373)
end)
local v376 = "  In the air: " .. v364 .. "/" .. v368 .. " flip, " .. v372 .. "/" .. (v374 and (v375 and v375 ~= "") and string.upper(v375) or v_u_373.Name) .. " cartwheel"
local v_u_377 = Enum.KeyCode.V
local v378, v379 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_377
    return v_u_2:GetStringForKeyCode(v_u_377)
end)
local v380 = v378 and (v379 and v379 ~= "") and string.upper(v379) or v_u_377.Name
local v_u_381 = Enum.KeyCode.V
local v382, v383 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_381
    return v_u_2:GetStringForKeyCode(v_u_381)
end)
local v384 = "  " .. v380 .. ": free the mouse to click the menus at the top (" .. (v382 and (v383 and v383 ~= "") and string.upper(v383) or v_u_381.Name) .. " again to lock it)"
local v_u_385 = v_u_10.GiveUpKey
local v386, v387 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_385
    return v_u_2:GetStringForKeyCode(v_u_385)
end)
local v388 = v386 and (v387 and v387 ~= "") and string.upper(v387) or v_u_385.Name
local v_u_389 = v_u_10.GiveUpKey
local v390, v391 = pcall(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_389
    return v_u_2:GetStringForKeyCode(v_u_389)
end)
__set_list(v329, 17, {v360, v376, "  On the ground: hold a direction to get up", "  Hand raised: the camera locks onto a visible opponent within 25 studs", "  R: lock-on on / off     Mouse wheel: zoom (all the way in: first person)", v384, "  " .. v388 .. " (hold): give up     " .. (v390 and (v391 and v391 ~= "") and string.upper(v391) or v_u_389.Name) .. " when down: respawn", "  H: hide this help"})
local v_u_392 = v328(v329, "\n")
local v_u_393 = table.concat({
    "  HALF PUNCH \226\128\148 bare-knuckle fighting (controller)",
    "",
    "  Left stick: move     Right stick: turn / look",
    "  RT (hold): raise right hand     LT (hold): raise left hand",
    "  Hand raised: the right stick places the arm, flick it to punch",
    "  Double tap RT / LT: jab     Y + right stick: controlled jab",
    "  RT + LT: high guard in front of the face",
    "  LB / RB: grab with left / right hand (press again to let go)",
    "  Hanging by one hand: open the other one to reach up and climb",
    "  On a wall: hold the trigger of a hanging arm, right stick down to pull up",
    "  On a wall: A jump off / climb over, B drop",
    "  A: jump     B (hold): crouch     X: kick",
    "  L3: run (on / off)     R3: lock-on on / off",
    "  In the air: left stick up/down flip, left/right cartwheel",
    "  On the ground: hold a direction to get up",
    "  D-pad down (hold): give up     D-pad down when down: respawn",
    "  D-pad left / right: swap hands     D-pad up: hide this help",
    "  Touchpad / View: menus (D-pad to move, A open, B back)",
    "  In a menu: A select, B close, LB / RB move a slider"
}, "\n")
v_u_322.Parent = v_u_280
local function v396(p394) -- name: setInputMode
    -- upvalues: (ref) v_u_271, (ref) v_u_274, (copy) v_u_322, (copy) v_u_393, (copy) v_u_392
    if p394.Name:find("^Gamepad") then
        v_u_271 = true
    else
        if p394 ~= Enum.UserInputType.Keyboard and (p394 ~= Enum.UserInputType.Touch and not p394.Name:find("^Mouse")) then
            return
        end
        v_u_271 = false
    end
    local v395 = v_u_274
    v_u_274 = p394 == Enum.UserInputType.Touch
    if v_u_274 and not v395 then
        v_u_322.Visible = false
    end
    v_u_322.Text = v_u_271 and v_u_393 or v_u_392
end
v_u_322.Text = v_u_392
v396(v_u_2:GetLastInputType())
if v_u_2.TouchEnabled and not v_u_2.KeyboardEnabled then
    v396(Enum.UserInputType.Touch)
end
v_u_2.LastInputTypeChanged:Connect(v396)
v_u_3.AutoSelectGuiEnabled = false
Instance.new("UIPadding", v_u_322).PaddingTop = UDim.new(0, 8)
local v_u_397 = Instance.new("ScrollingFrame")
v_u_397.Name = "AdminPanel"
v_u_397.Size = UDim2.fromOffset(260, 664)
v_u_397.CanvasSize = UDim2.fromOffset(0, 664)
v_u_397.ScrollingDirection = Enum.ScrollingDirection.Y
v_u_397.ScrollBarThickness = 6
v_u_397.ScrollBarImageColor3 = Color3.fromRGB(235, 225, 210)
v_u_397.ScrollBarImageTransparency = 0.3
v_u_397.Selectable = false
local v_u_398 = Instance.new("UIScale")
v_u_398.Parent = v_u_397
v_u_397.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_397.Position = UDim2.fromScale(0.5, 0.5)
v_u_397.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
v_u_397.BackgroundTransparency = 0.15
v_u_397.BorderSizePixel = 0
v_u_397.Visible = false
v_u_397.ZIndex = 20
v_u_397.Parent = v_u_280
Instance.new("UICorner", v_u_397).CornerRadius = UDim.new(0, 8)
local v_u_399 = Instance.new("TextLabel")
v_u_399.Size = UDim2.new(1, 0, 0, 34)
v_u_399.BackgroundTransparency = 1
v_u_399.Font = Enum.Font.GothamBlack
v_u_399.TextSize = 18
v_u_399.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_399.Text = "ADMIN"
v_u_399.ZIndex = 21
v_u_399.Parent = v_u_397
local function v_u_406(p400, p401, p402, p403, p404) -- name: adminButton
    -- upvalues: (copy) v_u_397
    local v405 = Instance.new("TextButton")
    v405.Size = UDim2.fromOffset(p403, p404)
    v405.Position = UDim2.fromOffset(p401, p402)
    v405.BorderSizePixel = 0
    v405.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    v405.Font = Enum.Font.GothamBold
    v405.TextSize = 16
    v405.TextColor3 = Color3.new(1, 1, 1)
    v405.Text = p400
    v405.ZIndex = 21
    v405.Parent = v_u_397
    Instance.new("UICorner", v405).CornerRadius = UDim.new(0, 6)
    return v405
end
local v_u_407 = v_u_14:WaitForChild("Admin")
local v_u_408 = v_u_208
local v_u_409 = {
    ["onTarget"] = {}
}
local function v412(p410, p411) -- name: sendAdmin
    -- upvalues: (copy) v_u_407, (ref) v_u_408
    v_u_407:FireServer(p410, p411, v_u_408 == "All" and "All" or v_u_408.UserId)
end
local v_u_413 = v_u_406("<", 12, 40, 40, 36)
local v_u_414 = v_u_406(">", 208, 40, 40, 36)
local v_u_415 = Instance.new("TextLabel")
v_u_415.Size = UDim2.fromOffset(148, 36)
v_u_415.Position = UDim2.fromOffset(56, 40)
v_u_415.BackgroundTransparency = 1
v_u_415.Font = Enum.Font.GothamBold
v_u_415.TextSize = 15
v_u_415.TextTruncate = Enum.TextTruncate.AtEnd
v_u_415.TextColor3 = Color3.fromRGB(255, 220, 140)
v_u_415.ZIndex = 21
v_u_415.Parent = v_u_397
local function v_u_418() -- name: refreshTarget
    -- upvalues: (ref) v_u_408, (copy) v_u_208, (copy) v_u_415, (copy) v_u_1, (copy) v_u_409
    if v_u_408 ~= "All" and not v_u_408.Parent then
        v_u_408 = v_u_208
    end
    if v_u_408 == "All" then
        v_u_415.Text = "EVERYONE (" .. #v_u_1:GetPlayers() .. ")"
    else
        v_u_415.Text = v_u_408 == v_u_208 and v_u_208.DisplayName .. " (you)" or v_u_408.DisplayName
    end
    v_u_415.TextColor3 = v_u_408 == "All" and Color3.fromRGB(255, 140, 110) or Color3.fromRGB(255, 220, 140)
    for _, v416 in ipairs(v_u_409) do
        v416.clicked = 0
    end
    for _, v417 in ipairs(v_u_409.onTarget) do
        v417()
    end
end
local function v_u_423(p419) -- name: stepTarget
    -- upvalues: (copy) v_u_1, (ref) v_u_408, (copy) v_u_418
    local v420 = v_u_1:GetPlayers()
    table.sort(v420, function(p421, p422)
        return p421.DisplayName:lower() < p422.DisplayName:lower()
    end)
    table.insert(v420, 1, "All")
    v_u_408 = v420[((table.find(v420, v_u_408) or 1) - 1 + p419) % #v420 + 1]
    v_u_418()
end
v_u_413.Activated:Connect(function()
    -- upvalues: (copy) v_u_423
    v_u_423(-1)
end)
v_u_414.Activated:Connect(function()
    -- upvalues: (copy) v_u_423
    v_u_423(1)
end)
v_u_1.PlayerRemoving:Connect(function(p424)
    -- upvalues: (ref) v_u_408, (copy) v_u_208, (copy) v_u_418
    if p424 == v_u_408 then
        v_u_408 = v_u_208
        v_u_418()
    elseif v_u_408 == "All" then
        task.defer(v_u_418)
    end
end)
v_u_1.PlayerAdded:Connect(function()
    -- upvalues: (ref) v_u_408, (copy) v_u_418
    if v_u_408 == "All" then
        v_u_418()
    end
end)
v_u_418()
local function v432(p_u_425, p_u_426, p427, p428) -- name: adminToggle
    -- upvalues: (copy) v_u_406, (copy) v_u_407, (ref) v_u_408, (copy) v_u_409
    local v_u_429 = {
        ["attr"] = nil,
        ["value"] = false,
        ["clicked"] = 0,
        ["attr"] = p427
    }
    local v_u_430 = v_u_406("", 12, p428, 236, 40)
    v_u_429.button = v_u_430
    function v_u_429.refresh() -- name: refresh
        -- upvalues: (copy) v_u_430, (copy) p_u_425, (copy) v_u_429
        v_u_430.Text = p_u_425 .. (v_u_429.value and ": ON" or ": OFF")
        v_u_430.BackgroundColor3 = v_u_429.value and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
    end
    v_u_430.Activated:Connect(function()
        -- upvalues: (copy) v_u_429, (copy) p_u_426, (ref) v_u_407, (ref) v_u_408
        v_u_429.value = not v_u_429.value
        v_u_429.clicked = os.clock()
        v_u_429.refresh()
        v_u_407:FireServer(p_u_426, v_u_429.value, v_u_408 == "All" and "All" or v_u_408.UserId)
    end)
    v_u_429.refresh()
    local v431 = v_u_409
    table.insert(v431, v_u_429)
    return v_u_429
end
v432("Invincible", "God", "HP_God", 84)
v432("Infinite Stamina", "Stamina", "HP_InfiniteStamina", 132)
v432("Fly", "Fly", "HP_Fly", 180)
local v_u_433 = {
    ["attr"] = "HP_SpeedMult",
    ["value"] = 1,
    ["clicked"] = 0
}
local v434 = v_u_406("\226\136\146", 12, 228, 40, 40)
local v435 = v_u_406("+", 208, 228, 40, 40)
local v_u_436 = Instance.new("TextLabel")
v_u_436.Size = UDim2.fromOffset(148, 40)
v_u_436.Position = UDim2.fromOffset(56, 228)
v_u_436.BackgroundTransparency = 1
v_u_436.Font = Enum.Font.GothamBold
v_u_436.TextSize = 16
v_u_436.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_436.ZIndex = 21
v_u_436.Parent = v_u_397
function v_u_433.refresh() -- name: refresh
    -- upvalues: (copy) v_u_436, (copy) v_u_433
    v_u_436.Text = string.format("Speed \195\151%.1f", v_u_433.value)
end
v434.Activated:Connect(function()
    -- upvalues: (copy) v_u_433, (copy) v_u_407, (ref) v_u_408
    local v437 = v_u_433
    local v438 = v_u_433.value + -0.5
    v437.value = math.clamp(v438, 1, 5)
    v_u_433.clicked = os.clock()
    v_u_433.refresh()
    v_u_407:FireServer("Speed", v_u_433.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v435.Activated:Connect(function()
    -- upvalues: (copy) v_u_433, (copy) v_u_407, (ref) v_u_408
    local v439 = v_u_433
    local v440 = v_u_433.value + 0.5
    v439.value = math.clamp(v440, 1, 5)
    v_u_433.clicked = os.clock()
    v_u_433.refresh()
    v_u_407:FireServer("Speed", v_u_433.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v_u_433.refresh()
table.insert(v_u_409, v_u_433)
local v_u_441 = {
    ["attr"] = "HP_Knockback",
    ["value"] = 0,
    ["clicked"] = 0
}
local v442 = v_u_406("\226\136\146", 12, 276, 40, 40)
local v443 = v_u_406("+", 208, 276, 40, 40)
local v_u_444 = Instance.new("TextLabel")
v_u_444.Size = UDim2.fromOffset(148, 40)
v_u_444.Position = UDim2.fromOffset(56, 276)
v_u_444.BackgroundTransparency = 1
v_u_444.Font = Enum.Font.GothamBold
v_u_444.TextSize = 16
v_u_444.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_444.ZIndex = 21
v_u_444.Parent = v_u_397
function v_u_441.refresh() -- name: refresh
    -- upvalues: (copy) v_u_444, (copy) v_u_441
    v_u_444.Text = v_u_441.value > 0 and "Knockback " .. v_u_441.value or "Knockback: normal"
end
v442.Activated:Connect(function()
    -- upvalues: (copy) v_u_441, (copy) v_u_10, (copy) v_u_407, (ref) v_u_408
    local v445 = v_u_441
    local v446 = v_u_441.value + -10
    local v447 = v_u_10.KnockbackMax
    v445.value = math.clamp(v446, 0, v447)
    v_u_441.clicked = os.clock()
    v_u_441.refresh()
    v_u_407:FireServer("Knockback", v_u_441.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v443.Activated:Connect(function()
    -- upvalues: (copy) v_u_441, (copy) v_u_10, (copy) v_u_407, (ref) v_u_408
    local v448 = v_u_441
    local v449 = v_u_441.value + 10
    local v450 = v_u_10.KnockbackMax
    v448.value = math.clamp(v449, 0, v450)
    v_u_441.clicked = os.clock()
    v_u_441.refresh()
    v_u_407:FireServer("Knockback", v_u_441.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v_u_441.refresh()
table.insert(v_u_409, v_u_441)
local v_u_451 = {
    ["attr"] = "HP_GrabStrength",
    ["value"] = 0,
    ["clicked"] = 0
}
local v452 = v_u_406("\226\136\146", 12, 324, 40, 40)
local v453 = v_u_406("+", 208, 324, 40, 40)
local v_u_454 = Instance.new("TextLabel")
v_u_454.Size = UDim2.fromOffset(148, 40)
v_u_454.Position = UDim2.fromOffset(56, 324)
v_u_454.BackgroundTransparency = 1
v_u_454.Font = Enum.Font.GothamBold
v_u_454.TextSize = 16
v_u_454.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_454.ZIndex = 21
v_u_454.Parent = v_u_397
function v_u_451.refresh() -- name: refresh
    -- upvalues: (copy) v_u_454, (copy) v_u_451
    v_u_454.Text = v_u_451.value > 0 and "Grab Strength " .. v_u_451.value or "Grab Strength: normal"
end
v452.Activated:Connect(function()
    -- upvalues: (copy) v_u_451, (copy) v_u_10, (copy) v_u_407, (ref) v_u_408
    local v455 = v_u_451
    local v456 = v_u_451.value + -10
    local v457 = v_u_10.GrabStrengthMax
    v455.value = math.clamp(v456, 0, v457)
    v_u_451.clicked = os.clock()
    v_u_451.refresh()
    v_u_407:FireServer("GrabStrength", v_u_451.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v453.Activated:Connect(function()
    -- upvalues: (copy) v_u_451, (copy) v_u_10, (copy) v_u_407, (ref) v_u_408
    local v458 = v_u_451
    local v459 = v_u_451.value + 10
    local v460 = v_u_10.GrabStrengthMax
    v458.value = math.clamp(v459, 0, v460)
    v_u_451.clicked = os.clock()
    v_u_451.refresh()
    v_u_407:FireServer("GrabStrength", v_u_451.value, v_u_408 == "All" and "All" or v_u_408.UserId)
end)
v_u_451.refresh()
table.insert(v_u_409, v_u_451)
v432("No Grab Cooldown", "GrabCooldown", "HP_NoGrabCooldown", 372)
v432("No Grab Time Limit", "GrabLimit", "HP_NoGrabLimit", 420)
local v_u_461 = {
    ["attr"] = "HP_AdminSize",
    ["value"] = 1,
    ["default"] = 1,
    ["clicked"] = 0
}
local v462 = v_u_406("\226\136\146", 12, 468, 40, 40)
local v463 = v_u_406("+", 208, 468, 40, 40)
local v_u_464 = Instance.new("TextBox")
v_u_464.Name = "SizeBox"
v_u_464.Size = UDim2.fromOffset(148, 40)
v_u_464.Position = UDim2.fromOffset(56, 468)
v_u_464.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
v_u_464.BorderSizePixel = 0
v_u_464.ClearTextOnFocus = false
v_u_464.Font = Enum.Font.GothamBold
v_u_464.TextSize = 16
v_u_464.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_464.PlaceholderText = "size (ex: 25)"
v_u_464.TextTruncate = Enum.TextTruncate.AtEnd
v_u_464.ZIndex = 21
v_u_464.Parent = v_u_397
Instance.new("UICorner", v_u_464).CornerRadius = UDim.new(0, 6)
function v_u_461.refresh() -- name: refresh
    -- upvalues: (copy) v_u_464, (copy) v_u_461
    if not v_u_464:IsFocused() then
        local v465 = v_u_464
        local v466 = v_u_461.value
        v465.Text = "Size \195\151" .. string.format("%g", v466)
    end
end
local function v_u_472(p467) -- name: setSize
    -- upvalues: (copy) v_u_461, (copy) v_u_10, (copy) v_u_407, (ref) v_u_408
    if typeof(p467) == "number" and (p467 == p467 and p467 ~= (1 / 0)) then
        local v468 = v_u_461
        local v469 = v_u_10.AdminSizeMin
        local v470 = p467 * 100
        local v471 = math.round(v470) / 100
        v468.value = math.max(v469, v471)
        v_u_461.clicked = os.clock() + 3
        v_u_461.refresh()
        v_u_407:FireServer("Size", v_u_461.value, v_u_408 == "All" and "All" or v_u_408.UserId)
    else
        v_u_461.refresh()
    end
end
v462.Activated:Connect(function()
    -- upvalues: (copy) v_u_472, (copy) v_u_461
    local v473 = v_u_472
    local v474 = v_u_461.value
    local v475 = v_u_461.value - 1e-6
    v473(v474 - (v475 < 2 and 0.25 or (v475 < 10 and 1 or (v475 < 50 and 5 or (v475 < 200 and 25 or 100)))))
end)
v463.Activated:Connect(function()
    -- upvalues: (copy) v_u_472, (copy) v_u_461
    local v476 = v_u_472
    local v477 = v_u_461.value
    local v478 = v_u_461.value
    v476(v477 + (v478 < 2 and 0.25 or (v478 < 10 and 1 or (v478 < 50 and 5 or (v478 < 200 and 25 or 100)))))
end)
v_u_464.Focused:Connect(function()
    -- upvalues: (copy) v_u_464, (copy) v_u_461
    local v479 = v_u_464
    local v480 = v_u_461.value
    v479.Text = string.format("%g", v480)
end)
v_u_464.FocusLost:Connect(function()
    -- upvalues: (copy) v_u_464, (copy) v_u_461, (copy) v_u_472
    local v481 = v_u_464.Text:gsub(",", "."):gsub("[^%d%.]", "")
    local v482 = tonumber(v481)
    if v482 and v482 ~= v_u_461.value then
        v_u_472(v482)
    else
        v_u_461.refresh()
    end
end)
v_u_461.refresh()
table.insert(v_u_409, v_u_461)
local v_u_483 = {}
v_u_409.extra = v_u_483
local v484 = v432("Unbreakable", "Unbreakable", "HP_Unbreakable", 516).button
table.insert(v_u_483, v484)
local function v510(p_u_485, p486, p487, p488, p_u_489, p_u_490, p_u_491, p_u_492) -- name: stepRow
    -- upvalues: (copy) v_u_406, (copy) v_u_397, (copy) v_u_407, (ref) v_u_408, (copy) v_u_409, (copy) v_u_483
    local v_u_493 = {
        ["attr"] = nil,
        ["value"] = nil,
        ["default"] = nil,
        ["clicked"] = 0,
        ["attr"] = p486,
        ["value"] = p488,
        ["default"] = p488
    }
    local v494 = v_u_406("\226\136\146", 12, p487, 40, 40)
    local v495 = v_u_406("+", 208, p487, 40, 40)
    local v_u_496 = Instance.new("TextLabel")
    v_u_496.Size = UDim2.fromOffset(148, 40)
    v_u_496.Position = UDim2.fromOffset(56, p487)
    v_u_496.BackgroundTransparency = 1
    v_u_496.Font = Enum.Font.GothamBold
    v_u_496.TextSize = 16
    v_u_496.TextColor3 = Color3.fromRGB(235, 225, 210)
    v_u_496.ZIndex = 21
    v_u_496.Parent = v_u_397
    function v_u_493.refresh() -- name: refresh
        -- upvalues: (copy) v_u_496, (copy) p_u_492, (copy) v_u_493
        v_u_496.Text = p_u_492(v_u_493.value)
    end
    v494.Activated:Connect(function()
        -- upvalues: (copy) p_u_491, (copy) v_u_493, (copy) p_u_489, (copy) p_u_490, (copy) p_u_485, (ref) v_u_407, (ref) v_u_408
        local v497 = -p_u_491
        local v498 = v_u_493
        local v499 = v_u_493.value + v497
        local v500 = p_u_489
        local v501 = p_u_490
        v498.value = math.clamp(v499, v500, v501)
        v_u_493.clicked = os.clock()
        v_u_493.refresh()
        v_u_407:FireServer(p_u_485, v_u_493.value, v_u_408 == "All" and "All" or v_u_408.UserId)
    end)
    v495.Activated:Connect(function()
        -- upvalues: (copy) p_u_491, (copy) v_u_493, (copy) p_u_489, (copy) p_u_490, (copy) p_u_485, (ref) v_u_407, (ref) v_u_408
        local v502 = p_u_491
        local v503 = v_u_493
        local v504 = v_u_493.value + v502
        local v505 = p_u_489
        local v506 = p_u_490
        v503.value = math.clamp(v504, v505, v506)
        v_u_493.clicked = os.clock()
        v_u_493.refresh()
        v_u_407:FireServer(p_u_485, v_u_493.value, v_u_408 == "All" and "All" or v_u_408.UserId)
    end)
    v_u_493.refresh()
    local v507 = v_u_409
    table.insert(v507, v_u_493)
    for _, v508 in ipairs({ v494, v_u_496, v495 }) do
        local v509 = v_u_483
        table.insert(v509, v508)
    end
end
v510("Damage", "HP_AdminDamage", 564, 0, 0, v_u_10.AdminDamageMax, 10, function(p511)
    return p511 > 0 and "Damage " .. p511 or "Damage: normal"
end)
v510("JumpForce", "HP_JumpMult", 612, 1, 1, v_u_10.AdminJumpMax, 0.5, function(p512)
    return string.format("Jump Force \195\151%.1f", p512)
end)
local v_u_513 = v_u_224
local v_u_514 = v_u_211
local v_u_515 = v_u_408
local v_u_516 = {}
for v517, v_u_518 in ipairs({ "KO", "Kills" }) do
    local v519 = 516 + (v517 - 1) * 48
    local v520 = Instance.new("TextLabel")
    v520.Size = UDim2.fromOffset(60, 40)
    v520.Position = UDim2.fromOffset(12, v519)
    v520.BackgroundTransparency = 1
    v520.Font = Enum.Font.GothamBold
    v520.TextSize = 16
    v520.TextColor3 = Color3.fromRGB(235, 225, 210)
    v520.TextXAlignment = Enum.TextXAlignment.Left
    v520.Text = v_u_518
    v520.ZIndex = 21
    v520.Parent = v_u_397
    table.insert(v_u_516, v520)
    for v521, v_u_522 in ipairs({ 10, 100 }) do
        local v523 = v_u_406("+" .. v_u_522, 64 + (v521 - 1) * 94, v519, 86, 40)
        table.insert(v_u_516, v523)
        v523.BackgroundColor3 = Color3.fromRGB(60, 90, 150)
        v523.Activated:Connect(function()
            -- upvalues: (copy) v_u_518, (copy) v_u_522, (copy) v_u_407, (ref) v_u_515
            v_u_407:FireServer("Add" .. v_u_518, v_u_522, v_u_515 == "All" and "All" or v_u_515.UserId)
        end)
    end
end
local v524 = v_u_406("Max Upgrades", 12, 612, 236, 40)
table.insert(v_u_516, v524)
v524.BackgroundColor3 = Color3.fromRGB(150, 110, 30)
v524.Activated:Connect(function()
    -- upvalues: (copy) v_u_407, (ref) v_u_515
    v_u_407:FireServer("MaxUpgrades", nil, v_u_515 == "All" and "All" or v_u_515.UserId)
end)
local v525 = Instance.new("TextLabel")
v525.Size = UDim2.fromOffset(236, 36)
v525.Position = UDim2.fromOffset(272, 40)
v525.BackgroundTransparency = 1
v525.Font = Enum.Font.GothamBlack
v525.TextSize = 15
v525.TextColor3 = Color3.fromRGB(255, 220, 140)
v525.Text = "GIVE GAMEPASSES / PRODUCTS"
v525.ZIndex = 21
v525.Parent = v_u_397
table.insert(v_u_516, v525)
local function v535(p526, p527, p528, p529, p_u_530, p_u_531, p_u_532) -- name: giveButton
    -- upvalues: (copy) v_u_406, (copy) v_u_516, (copy) v_u_407, (ref) v_u_515
    local v_u_533 = v_u_406(p526, p527, p528, p529, 40)
    v_u_533.TextSize = 14
    v_u_533.BackgroundColor3 = p_u_530
    local v534 = v_u_516
    table.insert(v534, v_u_533)
    v_u_533.Activated:Connect(function()
        -- upvalues: (copy) p_u_531, (copy) p_u_532, (ref) v_u_407, (ref) v_u_515, (copy) v_u_533, (copy) p_u_530
        v_u_407:FireServer(p_u_531, p_u_532, v_u_515 == "All" and "All" or v_u_515.UserId)
        v_u_533.BackgroundColor3 = Color3.fromRGB(60, 140, 70)
        task.delay(0.35, function()
            -- upvalues: (ref) v_u_533, (ref) p_u_530
            v_u_533.BackgroundColor3 = p_u_530
        end)
    end)
    return v_u_533
end
local v536 = Color3.fromRGB(120, 70, 150)
local v537 = Color3.fromRGB(60, 90, 150)
v535("Aura Pass", 272, 84, 236, v536, "GivePass", "Aura")
v535("Kill / KO Sound Pass", 272, 132, 236, v536, "GivePass", "KillSound")
v535("Private Server Plus", 272, 180, 236, v536, "GivePass", "PrivatePlus")
local v538 = v_u_10.InvincibleDuration / 60
v535("Invincible " .. math.floor(v538) .. "m", 272, 228, 114, v537, "GiveInvincible")
local v539 = v_u_10.MonsterDuration / 60
v535("Monster " .. math.floor(v539) .. "m", 394, 228, 114, v537, "GiveMonster")
local v_u_540 = {}
for _, v541 in ipairs(v_u_10.UpgradeOrder) do
    if not v_u_10.Upgrades[v541] then
        continue
    end
    table.insert(v_u_540, v541)
end
for v542, v543 in ipairs(v_u_540) do
    local v544 = (v542 - 1) % 2
    local v545 = (v542 - 1) / 2
    local v546 = math.floor(v545)
    v535("+1 " .. (v_u_10.UpgradeLabels[v543] or v543), 272 + v544 * 122, 276 + v546 * 48, 114, v537, "GiveUpgrade", v543)
end
local v_u_547 = {
    {
        ["label"] = "1 hour",
        ["seconds"] = 3600
    },
    {
        ["label"] = "1 day",
        ["seconds"] = 86400
    },
    {
        ["label"] = "3 days",
        ["seconds"] = 259200
    },
    {
        ["label"] = "7 days",
        ["seconds"] = 604800
    },
    {
        ["label"] = "30 days",
        ["seconds"] = 2592000
    },
    {
        ["label"] = "Permanent",
        ["seconds"] = -1
    }
}
local v_u_548 = Color3.fromRGB(170, 35, 30)
local v_u_549 = Color3.fromRGB(70, 70, 70)
local v550 = #v_u_540 / 2
local v551 = 276 + math.ceil(v550) * 48 + 8
local v552 = Instance.new("TextLabel")
v552.Size = UDim2.fromOffset(236, 28)
v552.Position = UDim2.fromOffset(272, v551)
v552.BackgroundTransparency = 1
v552.Font = Enum.Font.GothamBlack
v552.TextSize = 15
v552.TextColor3 = Color3.fromRGB(255, 120, 100)
v552.Text = "BAN PLAYER"
v552.ZIndex = 21
v552.Parent = v_u_397
table.insert(v_u_516, v552)
local v_u_553 = 2
local v554 = v_u_406("<", 272, v551 + 32, 40, 40)
local v555 = v_u_406(">", 468, v551 + 32, 40, 40)
table.insert(v_u_516, v554)
table.insert(v_u_516, v555)
local v_u_556 = Instance.new("TextLabel")
v_u_556.Size = UDim2.fromOffset(148, 40)
v_u_556.Position = UDim2.fromOffset(316, v551 + 32)
v_u_556.BackgroundTransparency = 1
v_u_556.Font = Enum.Font.GothamBold
v_u_556.TextSize = 16
v_u_556.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_556.ZIndex = 21
v_u_556.Parent = v_u_397
table.insert(v_u_516, v_u_556)
local v_u_557 = v_u_406("", 272, v551 + 80, 236, 40)
v_u_557.TextSize = 14
v_u_557.TextTruncate = Enum.TextTruncate.AtEnd
table.insert(v_u_516, v_u_557)
local v_u_558 = Instance.new("TextLabel")
v_u_558.Size = UDim2.fromOffset(236, 20)
v_u_558.Position = UDim2.fromOffset(272, v551 + 124)
v_u_558.BackgroundTransparency = 1
v_u_558.Font = Enum.Font.GothamBold
v_u_558.TextSize = 13
v_u_558.TextTruncate = Enum.TextTruncate.AtEnd
v_u_558.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_558.Text = ""
v_u_558.ZIndex = 21
v_u_558.Parent = v_u_397
table.insert(v_u_516, v_u_558)
local v_u_559 = 0
local function v_u_561() -- name: refreshBan
    -- upvalues: (copy) v_u_556, (copy) v_u_547, (ref) v_u_553, (ref) v_u_515, (copy) v_u_208, (ref) v_u_559, (copy) v_u_557, (copy) v_u_549, (copy) v_u_548
    v_u_556.Text = v_u_547[v_u_553].label
    local v560
    if v_u_515 == "All" or v_u_515 == v_u_208 then
        v560 = false
    else
        v560 = v_u_515.Parent ~= nil
    end
    if v560 then
        if os.clock() - v_u_559 < 3 then
            v_u_557.Text = "CONFIRM BAN " .. v_u_515.DisplayName .. "?"
            v_u_557.BackgroundColor3 = Color3.fromRGB(220, 60, 40)
        else
            v_u_559 = 0
            v_u_557.Text = "BAN " .. v_u_515.DisplayName
            v_u_557.BackgroundColor3 = v_u_548
        end
    else
        v_u_559 = 0
        v_u_557.Text = "Pick a player with < >"
        v_u_557.BackgroundColor3 = v_u_549
        return
    end
end
v554.Activated:Connect(function()
    -- upvalues: (ref) v_u_553, (copy) v_u_547, (ref) v_u_559, (copy) v_u_561
    v_u_553 = (v_u_553 - 1 + -1) % #v_u_547 + 1
    v_u_559 = 0
    v_u_561()
end)
v555.Activated:Connect(function()
    -- upvalues: (ref) v_u_553, (copy) v_u_547, (ref) v_u_559, (copy) v_u_561
    v_u_553 = (v_u_553 - 1 + 1) % #v_u_547 + 1
    v_u_559 = 0
    v_u_561()
end)
v_u_557.Activated:Connect(function()
    -- upvalues: (ref) v_u_515, (copy) v_u_208, (ref) v_u_559, (copy) v_u_561, (copy) v_u_558, (copy) v_u_407, (copy) v_u_547, (ref) v_u_553
    local v562
    if v_u_515 == "All" or v_u_515 == v_u_208 then
        v562 = false
    else
        v562 = v_u_515.Parent ~= nil
    end
    if v562 then
        if os.clock() - v_u_559 >= 3 then
            v_u_559 = os.clock()
            v_u_561()
            local v_u_563 = v_u_559
            task.delay(3, function()
                -- upvalues: (ref) v_u_559, (copy) v_u_563, (ref) v_u_561
                if v_u_559 == v_u_563 then
                    v_u_561()
                end
            end)
        else
            v_u_559 = 0
            v_u_558.TextColor3 = Color3.fromRGB(235, 225, 210)
            v_u_558.Text = "Banning " .. v_u_515.DisplayName .. "..."
            v_u_407:FireServer("Ban", v_u_547[v_u_553].seconds, v_u_515.UserId)
            v_u_561()
        end
    else
        return
    end
end)
v_u_407.OnClientEvent:Connect(function(p564, p565, p566)
    -- upvalues: (copy) v_u_558
    if p564 == "BanResult" then
        v_u_558.TextColor3 = p565 and Color3.fromRGB(150, 220, 150) or Color3.fromRGB(255, 130, 110)
        v_u_558.Text = tostring(p566)
    end
end)
local v567 = v_u_409.onTarget
table.insert(v567, v_u_561)
v_u_561()
local v568 = v_u_406("+ Dummy", 12, 564, 114, 40)
v568.BackgroundColor3 = Color3.fromRGB(70, 120, 70)
v568.Activated:Connect(function()
    -- upvalues: (copy) v_u_409, (copy) v_u_407, (ref) v_u_515
    v_u_407:FireServer("SpawnDummy", v_u_409.bot, v_u_515 == "All" and "All" or v_u_515.UserId)
end)
local v569 = v_u_406("+ Fighter", 134, 564, 114, 40)
v569.BackgroundColor3 = Color3.fromRGB(140, 60, 60)
v569.Activated:Connect(function()
    -- upvalues: (copy) v_u_409, (copy) v_u_407, (ref) v_u_515
    v_u_407:FireServer("SpawnFighter", v_u_409.bot, v_u_515 == "All" and "All" or v_u_515.UserId)
end)
local v570 = v_u_406("Clear NPCs", 12, 612, 236, 40)
v570.Activated:Connect(function()
    -- upvalues: (copy) v_u_407, (ref) v_u_515
    v_u_407:FireServer("ClearNPCs", nil, v_u_515 == "All" and "All" or v_u_515.UserId)
end)
local v_u_571 = {
    ["size"] = 1,
    ["knockback"] = 0,
    ["speed"] = 1,
    ["god"] = false,
    ["unbreakable"] = false,
    ["distance"] = 5,
    ["body"] = "Base"
}
v_u_409.bot = v_u_571
local v_u_572 = {
    ["rows"] = {}
}
v_u_409.botUI = v_u_572
v_u_572.title = Instance.new("TextLabel")
v_u_572.title.Size = UDim2.fromOffset(236, 28)
v_u_572.title.BackgroundTransparency = 1
v_u_572.title.Font = Enum.Font.GothamBlack
v_u_572.title.TextSize = 15
v_u_572.title.TextColor3 = Color3.fromRGB(255, 220, 140)
v_u_572.title.Text = "BOT SETTINGS"
v_u_572.title.ZIndex = 21
v_u_572.title.Parent = v_u_397
local function v599(p_u_573, p_u_574, p_u_575, p_u_576, p_u_577) -- name: botRow
    -- upvalues: (copy) v_u_406, (copy) v_u_397, (copy) v_u_571, (copy) v_u_572
    local v578 = v_u_406("\226\136\146", 0, 0, 40, 40)
    local v579 = v_u_406("+", 0, 0, 40, 40)
    local v_u_580 = Instance.new("TextLabel")
    v_u_580.Size = UDim2.fromOffset(148, 40)
    v_u_580.BackgroundTransparency = 1
    v_u_580.Font = Enum.Font.GothamBold
    v_u_580.TextSize = 16
    v_u_580.TextColor3 = Color3.fromRGB(235, 225, 210)
    v_u_580.ZIndex = 21
    v_u_580.TextScaled = true
    Instance.new("UITextSizeConstraint", v_u_580).MaxTextSize = 16
    local v581 = Instance.new("UIPadding", v_u_580)
    local v582 = UDim.new(0, 4)
    local v583 = UDim.new(0, 4)
    v581.PaddingLeft = v582
    v581.PaddingRight = v583
    local v584 = UDim.new(0, 10)
    local v585 = UDim.new(0, 10)
    v581.PaddingTop = v584
    v581.PaddingBottom = v585
    v_u_580.Parent = v_u_397
    v578.Activated:Connect(function()
        -- upvalues: (ref) v_u_571, (copy) p_u_573, (copy) p_u_575, (copy) p_u_576, (copy) p_u_577, (copy) v_u_580, (copy) p_u_574
        local v586 = v_u_571
        local v587 = p_u_573
        local v588 = (v_u_571[p_u_573] - p_u_575(v_u_571[p_u_573] - 1e-6)) * 100
        local v589 = math.round(v588) / 100
        local v590 = p_u_576
        local v591 = p_u_577
        v586[v587] = math.clamp(v589, v590, v591)
        v_u_580.Text = p_u_574(v_u_571[p_u_573])
    end)
    v579.Activated:Connect(function()
        -- upvalues: (ref) v_u_571, (copy) p_u_573, (copy) p_u_575, (copy) p_u_576, (copy) p_u_577, (copy) v_u_580, (copy) p_u_574
        local v592 = v_u_571
        local v593 = p_u_573
        local v594 = (v_u_571[p_u_573] + p_u_575(v_u_571[p_u_573])) * 100
        local v595 = math.round(v594) / 100
        local v596 = p_u_576
        local v597 = p_u_577
        v592[v593] = math.clamp(v595, v596, v597)
        v_u_580.Text = p_u_574(v_u_571[p_u_573])
    end)
    v_u_580.Text = p_u_574(v_u_571[p_u_573])
    local v598 = v_u_572.rows
    table.insert(v598, { v578, v_u_580, v579 })
end
v599("size", function(p600)
    return string.format("Bot Size \195\151%g", p600)
end, function(p601)
    return p601 < 2 and 0.25 or (p601 < 10 and 1 or (p601 < 50 and 5 or 25))
end, v_u_10.AdminSizeMin, 100)
v599("knockback", function(p602)
    return p602 > 0 and "Bot Knockback " .. p602 or "Bot Knockback: normal"
end, function()
    return 10
end, 0, v_u_10.KnockbackMax)
v599("speed", function(p603)
    return string.format("Bot Speed \195\151%.1f", p603)
end, function()
    return 0.5
end, 1, 5)
v_u_572.god = v_u_406("", 0, 0, 236, 40)
v_u_572.god.Activated:Connect(function()
    -- upvalues: (copy) v_u_571, (copy) v_u_572
    v_u_571.god = not v_u_571.god
    v_u_572.god.Text = "Bot Invincible" .. (v_u_571.god and ": ON" or ": OFF")
    v_u_572.god.BackgroundColor3 = v_u_571.god and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
end);
(function() -- name: refreshGod
    -- upvalues: (copy) v_u_572, (copy) v_u_571
    v_u_572.god.Text = "Bot Invincible" .. (v_u_571.god and ": ON" or ": OFF")
    v_u_572.god.BackgroundColor3 = v_u_571.god and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
end)()
v_u_572.unbreakable = v_u_406("", 0, 0, 236, 40)
v_u_572.unbreakable.Activated:Connect(function()
    -- upvalues: (copy) v_u_571, (copy) v_u_572
    v_u_571.unbreakable = not v_u_571.unbreakable
    v_u_572.unbreakable.Text = "Bot Unbreakable" .. (v_u_571.unbreakable and ": ON" or ": OFF")
    v_u_572.unbreakable.BackgroundColor3 = v_u_571.unbreakable and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
end);
(function() -- name: refreshUnbreakable
    -- upvalues: (copy) v_u_572, (copy) v_u_571
    v_u_572.unbreakable.Text = "Bot Unbreakable" .. (v_u_571.unbreakable and ": ON" or ": OFF")
    v_u_572.unbreakable.BackgroundColor3 = v_u_571.unbreakable and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
end)()
local v604 = v_u_406("\226\136\146", 0, 0, 40, 40)
local v605 = v_u_406("+", 0, 0, 40, 40)
local v_u_606 = Instance.new("TextBox")
v_u_606.Size = UDim2.fromOffset(148, 40)
v_u_606.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
v_u_606.BorderSizePixel = 0
v_u_606.ClearTextOnFocus = false
v_u_606.Font = Enum.Font.GothamBold
v_u_606.TextSize = 16
v_u_606.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_606.PlaceholderText = "distance (ex: 30)"
v_u_606.TextTruncate = Enum.TextTruncate.AtEnd
v_u_606.ZIndex = 21
v_u_606.Parent = v_u_397
Instance.new("UICorner", v_u_606).CornerRadius = UDim.new(0, 6)
v604.Activated:Connect(function()
    -- upvalues: (copy) v_u_571, (copy) v_u_606
    local v607 = v_u_571.distance
    local v608 = v_u_571.distance - 1e-6
    local v609 = v607 - (v608 < 10 and 1 or (v608 < 50 and 5 or (v608 < 200 and 25 or 50)))
    if typeof(v609) == "number" and (v609 == v609 and v609 ~= (1 / 0)) then
        local v610 = v_u_571
        local v611 = math.round(v609)
        v610.distance = math.clamp(v611, 2, 500)
    end
    if not v_u_606:IsFocused() then
        v_u_606.Text = string.format("Distance %g", v_u_571.distance)
    end
end)
v605.Activated:Connect(function()
    -- upvalues: (copy) v_u_571, (copy) v_u_606
    local v612 = v_u_571.distance
    local v613 = v_u_571.distance
    local v614 = v612 + (v613 < 10 and 1 or (v613 < 50 and 5 or (v613 < 200 and 25 or 50)))
    if typeof(v614) == "number" and (v614 == v614 and v614 ~= (1 / 0)) then
        local v615 = v_u_571
        local v616 = math.round(v614)
        v615.distance = math.clamp(v616, 2, 500)
    end
    if not v_u_606:IsFocused() then
        v_u_606.Text = string.format("Distance %g", v_u_571.distance)
    end
end)
v_u_606.Focused:Connect(function()
    -- upvalues: (copy) v_u_606, (copy) v_u_571
    local v617 = v_u_606
    local v618 = v_u_571.distance
    v617.Text = tostring(v618)
end)
v_u_606.FocusLost:Connect(function()
    -- upvalues: (copy) v_u_606, (copy) v_u_571
    local v619 = v_u_606.Text:gsub(",", "."):gsub("[^%d%.]", "")
    local v620 = tonumber(v619)
    if typeof(v620) == "number" and (v620 == v620 and v620 ~= (1 / 0)) then
        local v621 = v_u_571
        local v622 = math.round(v620)
        v621.distance = math.clamp(v622, 2, 500)
    end
    if not v_u_606:IsFocused() then
        v_u_606.Text = string.format("Distance %g", v_u_571.distance)
    end
end);
(function() -- name: refreshDist
    -- upvalues: (copy) v_u_606, (copy) v_u_571
    if not v_u_606:IsFocused() then
        v_u_606.Text = string.format("Distance %g", v_u_571.distance)
    end
end)()
v_u_572.dist = { v604, v_u_606, v605 }
v_u_572.bodyTitle = Instance.new("TextLabel")
v_u_572.bodyTitle.Size = UDim2.fromOffset(236, 28)
v_u_572.bodyTitle.BackgroundTransparency = 1
v_u_572.bodyTitle.Font = Enum.Font.GothamBlack
v_u_572.bodyTitle.TextSize = 15
v_u_572.bodyTitle.TextColor3 = Color3.fromRGB(255, 220, 140)
v_u_572.bodyTitle.Text = "BOT BODY TYPE"
v_u_572.bodyTitle.ZIndex = 21
v_u_572.bodyTitle.Parent = v_u_397
v_u_572.bodyButtons = {}
local function v_u_625() -- name: refreshBody
    -- upvalues: (copy) v_u_572, (copy) v_u_571
    for v623, v624 in pairs(v_u_572.bodyButtons) do
        v624.BackgroundColor3 = v623 == v_u_571.body and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(60, 60, 60)
    end
end
for _, v_u_626 in ipairs(v_u_10.BodyTypes) do
    local v627 = v_u_406(v_u_626.label, 0, 0, 114, 40)
    v627.TextSize = 15
    v_u_572.bodyButtons[v_u_626.key] = v627
    v627.Activated:Connect(function()
        -- upvalues: (copy) v_u_571, (copy) v_u_626, (copy) v_u_625
        v_u_571.body = v_u_626.key
        v_u_625()
    end)
end
v_u_625()
local v_u_628 = v_u_406("", 0, 0, 236, 40)
v_u_409.moonButton = v_u_628
local function v630() -- name: refresh
    -- upvalues: (copy) v_u_628
    local v629 = workspace:GetAttribute("HP_MoonGravity") == true
    v_u_628.Text = "Moon Gravity" .. (v629 and ": ON" or ": OFF")
    v_u_628.BackgroundColor3 = v629 and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
end
v_u_628.Activated:Connect(function()
    -- upvalues: (copy) v_u_407, (ref) v_u_515
    v_u_407:FireServer("MoonGravity", workspace:GetAttribute("HP_MoonGravity") ~= true, v_u_515 == "All" and "All" or v_u_515.UserId)
end)
workspace:GetAttributeChangedSignal("HP_MoonGravity"):Connect(v630)
v630()
local v_u_631 = {}
v_u_409.mapUI = v_u_631
local v_u_632 = v_u_6:WaitForChild("MapVote")
v_u_631.title = Instance.new("TextLabel")
v_u_631.title.Size = UDim2.fromOffset(236, 28)
v_u_631.title.BackgroundTransparency = 1
v_u_631.title.Font = Enum.Font.GothamBlack
v_u_631.title.TextSize = 15
v_u_631.title.TextColor3 = Color3.fromRGB(255, 220, 140)
v_u_631.title.Text = "MAP"
v_u_631.title.ZIndex = 21
v_u_631.title.Parent = v_u_397
v_u_631.minus = v_u_406("\226\136\146", 0, 0, 40, 40)
v_u_631.plus = v_u_406("+", 0, 0, 40, 40)
v_u_631.box = Instance.new("TextBox")
v_u_631.box.Size = UDim2.fromOffset(148, 40)
v_u_631.box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
v_u_631.box.BorderSizePixel = 0
v_u_631.box.ClearTextOnFocus = false
v_u_631.box.Font = Enum.Font.GothamBold
v_u_631.box.TextSize = 16
v_u_631.box.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_631.box.PlaceholderText = "minutes (ex: 15)"
v_u_631.box.ZIndex = 21
v_u_631.box.Parent = v_u_397
Instance.new("UICorner", v_u_631.box).CornerRadius = UDim.new(0, 6)
v_u_631.minus.Activated:Connect(function()
    -- upvalues: (copy) v_u_632, (copy) v_u_407, (ref) v_u_515, (copy) v_u_631
    local v633 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
    local v634 = math.floor(v633)
    local v635 = math.max(1, v634)
    local v636 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
    local v637 = math.floor(v636)
    local v638 = v635 - (math.max(1, v637) - 1 < 10 and 1 or 5)
    if typeof(v638) == "number" and (v638 == v638 and v638 ~= (1 / 0)) then
        local v639 = math.round(v638)
        v_u_407:FireServer("MapTime", math.clamp(v639, 1, 120), v_u_515 == "All" and "All" or v_u_515.UserId)
    end
    if not v_u_631.box:IsFocused() then
        local v640 = v_u_631.box
        local v641 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
        local v642 = math.floor(v641)
        v640.Text = "Map Time: " .. math.max(1, v642) .. " min"
    end
end)
v_u_631.plus.Activated:Connect(function()
    -- upvalues: (copy) v_u_632, (copy) v_u_407, (ref) v_u_515, (copy) v_u_631
    local v643 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
    local v644 = math.floor(v643)
    local v645 = math.max(1, v644)
    local v646 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
    local v647 = math.floor(v646)
    local v648 = v645 + (math.max(1, v647) < 10 and 1 or 5)
    if typeof(v648) == "number" and (v648 == v648 and v648 ~= (1 / 0)) then
        local v649 = math.round(v648)
        v_u_407:FireServer("MapTime", math.clamp(v649, 1, 120), v_u_515 == "All" and "All" or v_u_515.UserId)
    end
    if not v_u_631.box:IsFocused() then
        local v650 = v_u_631.box
        local v651 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
        local v652 = math.floor(v651)
        v650.Text = "Map Time: " .. math.max(1, v652) .. " min"
    end
end)
v_u_631.box.Focused:Connect(function()
    -- upvalues: (copy) v_u_631, (copy) v_u_632
    local v653 = v_u_631.box
    local v654 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
    local v655 = math.floor(v654)
    local v656 = math.max(1, v655)
    v653.Text = tostring(v656)
end)
v_u_631.box.FocusLost:Connect(function()
    -- upvalues: (copy) v_u_631, (copy) v_u_407, (ref) v_u_515, (copy) v_u_632
    local v657 = v_u_631.box.Text:gsub(",", "."):gsub("[^%d%.]", "")
    local v658 = tonumber(v657)
    if typeof(v658) == "number" and (v658 == v658 and v658 ~= (1 / 0)) then
        local v659 = math.round(v658)
        v_u_407:FireServer("MapTime", math.clamp(v659, 1, 120), v_u_515 == "All" and "All" or v_u_515.UserId)
    end
    if not v_u_631.box:IsFocused() then
        local v660 = v_u_631.box
        local v661 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
        local v662 = math.floor(v661)
        v660.Text = "Map Time: " .. math.max(1, v662) .. " min"
    end
end)
v_u_631.maps = Instance.new("Frame")
v_u_631.maps.Name = "MapButtons"
v_u_631.maps.BackgroundTransparency = 1
v_u_631.maps.Size = UDim2.fromOffset(236, 0)
v_u_631.maps.ZIndex = 21
v_u_631.maps.Parent = v_u_397
v_u_631.buttons = {}
local function v_u_666() -- name: refreshMaps
    -- upvalues: (copy) v_u_632, (copy) v_u_631
    local v663 = v_u_632:GetAttribute("Carte")
    for v664, v665 in pairs(v_u_631.buttons) do
        v665.BackgroundColor3 = v664 == v663 and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(60, 60, 60)
    end
end
local function v_u_679() -- name: placeMaps
    -- upvalues: (copy) v_u_208, (copy) v_u_632, (copy) v_u_6, (copy) v_u_631, (copy) v_u_409
    local v667 = {}
    if v_u_208:GetAttribute("HP_Admin") ~= true then
        for v668 in string.gmatch(v_u_632:GetAttribute("Secretes") or "", "[^,]+") do
            v667[v668] = true
        end
    end
    local v669 = v_u_6:FindFirstChild("CourseKart")
    if v669 then
        v669 = v669:FindFirstChild("Access")
    end
    if v669 then
        local v670 = require(v669)
        for v671 in pairs(v670.Maps) do
            if v670.map(v_u_208, v671) then
                continue
            end
            v667[v671] = true
        end
    end
    local v672 = 0
    for v673 in string.gmatch(v_u_632:GetAttribute("CartesPanel") or (v_u_632:GetAttribute("Cartes") or ""), "[^,]+") do
        local v674 = v_u_631.buttons[v673]
        if not v674 then
            continue
        end
        v674.Visible = not v667[v673]
        if not v674.Visible then
            continue
        end
        v674.Position = UDim2.fromOffset(v672 % 2 * 122, v672 // 2 * 48)
        v672 = v672 + 1
    end
    local v675 = v_u_631.maps
    local v676 = UDim2.fromOffset
    local v677 = v672 / 2
    local v678 = math.ceil(v677) * 48 - 8
    v675.Size = v676(236, (math.max(0, v678)))
    if v_u_409.layout then
        v_u_409.layout()
    end
end
v_u_208:GetAttributeChangedSignal("HP_Admin"):Connect(v_u_679)
local function v_u_683() -- name: buildMaps
    -- upvalues: (copy) v_u_632, (copy) v_u_631, (copy) v_u_407, (ref) v_u_515, (copy) v_u_666, (copy) v_u_679
    local v680 = v_u_632:GetAttribute("CartesPanel") or v_u_632:GetAttribute("Cartes")
    if type(v680) == "string" and not next(v_u_631.buttons) then
        for v_u_681 in string.gmatch(v680, "[^,]+") do
            local v682 = Instance.new("TextButton")
            v682.Name = "Map_" .. v_u_681
            v682.Size = UDim2.fromOffset(114, 40)
            v682.BorderSizePixel = 0
            v682.Font = Enum.Font.GothamBold
            v682.TextSize = 15
            v682.TextColor3 = Color3.new(1, 1, 1)
            v682.Text = v_u_632:GetAttribute("Label_" .. v_u_681) or v_u_681
            v682.ZIndex = 21
            v682.Parent = v_u_631.maps
            Instance.new("UICorner", v682).CornerRadius = UDim.new(0, 6)
            v682.Activated:Connect(function()
                -- upvalues: (copy) v_u_681, (ref) v_u_407, (ref) v_u_515
                v_u_407:FireServer("SetMap", v_u_681, v_u_515 == "All" and "All" or v_u_515.UserId)
            end)
            v_u_631.buttons[v_u_681] = v682
        end
        v_u_666()
        v_u_679()
    end
end
function v_u_631.place() -- name: place
    -- upvalues: (copy) v_u_632, (copy) v_u_631
    local v684 = v_u_632:GetAttribute("VoteActif") ~= false
    local v685 = v_u_631.minus
    local v686 = v_u_631.box
    local v687 = v_u_631.plus
    v685.Visible = v684
    v686.Visible = v684
    v687.Visible = v684
    v_u_631.title.Position = UDim2.fromOffset(12, 48)
    v_u_631.minus.Position = UDim2.fromOffset(12, 80)
    v_u_631.box.Position = UDim2.fromOffset(56, 80)
    v_u_631.plus.Position = UDim2.fromOffset(208, 80)
    v_u_631.maps.Position = UDim2.fromOffset(12, v684 and 128 or 80)
end
v_u_632.AttributeChanged:Connect(function(p688)
    -- upvalues: (copy) v_u_683, (copy) v_u_679, (copy) v_u_409, (copy) v_u_631, (copy) v_u_666, (copy) v_u_632
    if p688 == "Cartes" or p688 == "CartesPanel" then
        v_u_683()
        return
    elseif p688 == "Secretes" then
        v_u_679()
    elseif p688 == "VoteActif" then
        if v_u_409.layout then
            v_u_631.place()
            v_u_409.layout()
            return
        end
    else
        if p688 == "Carte" then
            v_u_666()
            return
        end
        if p688 == "Duree" and not v_u_631.box:IsFocused() then
            local v689 = v_u_631.box
            local v690 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
            local v691 = math.floor(v690)
            v689.Text = "Map Time: " .. math.max(1, v691) .. " min"
        end
    end
end)
v_u_683();
(function() -- name: refreshTime
    -- upvalues: (copy) v_u_631, (copy) v_u_632
    if not v_u_631.box:IsFocused() then
        local v692 = v_u_631.box
        local v693 = (v_u_632:GetAttribute("Duree") or 600) / 60 + 0.5
        local v694 = math.floor(v693)
        v692.Text = "Map Time: " .. math.max(1, v694) .. " min"
    end
end)()
local v_u_695 = Color3.fromRGB(60, 60, 60)
local v_u_696 = Color3.fromRGB(60, 140, 70)
local v697 = #v_u_10.BodyTypes / 2
local _ = 32 + math.ceil(v697) * 48
local v_u_698 = Instance.new("TextLabel")
v_u_698.Size = UDim2.fromOffset(236, 28)
v_u_698.BackgroundTransparency = 1
v_u_698.Font = Enum.Font.GothamBlack
v_u_698.TextSize = 15
v_u_698.TextColor3 = Color3.fromRGB(255, 220, 140)
v_u_698.Text = "BODY TYPE"
v_u_698.ZIndex = 21
v_u_698.Parent = v_u_397
local v_u_701 = {
    ["attr"] = "HP_BodyType",
    ["value"] = "Base",
    ["default"] = "Base",
    ["clicked"] = 0,
    ["buttons"] = nil,
    ["buttons"] = {},
    ["refresh"] = function() -- name: refresh
        -- upvalues: (copy) v_u_701, (copy) v_u_696, (copy) v_u_695
        for v699, v700 in pairs(v_u_701.buttons) do
            v700.BackgroundColor3 = v699 == v_u_701.value and v_u_696 or v_u_695
        end
    end
}
for _, v_u_702 in ipairs(v_u_10.BodyTypes) do
    local v703 = v_u_406(v_u_702.label, 0, 0, 114, 40)
    v703.TextSize = 15
    v_u_701.buttons[v_u_702.key] = v703
    v703.Activated:Connect(function()
        -- upvalues: (copy) v_u_701, (copy) v_u_702, (copy) v_u_407, (ref) v_u_515
        v_u_701.value = v_u_702.key
        v_u_701.clicked = os.clock() + 2
        v_u_701.refresh()
        v_u_407:FireServer("BodyType", v_u_702.key, v_u_515 == "All" and "All" or v_u_515.UserId)
    end)
end
v_u_701.refresh()
table.insert(v_u_409, v_u_701)
local function v710(p704) -- name: layoutBody
    -- upvalues: (copy) v_u_698, (copy) v_u_10, (copy) v_u_701
    v_u_698.Position = UDim2.fromOffset(12, p704)
    for v705, v706 in ipairs(v_u_10.BodyTypes) do
        local v707 = (v705 - 1) % 2
        local v708 = (v705 - 1) / 2
        local v709 = math.floor(v708)
        v_u_701.buttons[v706.key].Position = UDim2.fromOffset(12 + v707 * 122, p704 + 32 + v709 * 48)
    end
end
local v_u_711 = Instance.new("TextLabel")
v_u_711.Size = UDim2.fromOffset(160, 18)
v_u_711.Position = UDim2.new(0, 22, 1, -166)
v_u_711.BackgroundTransparency = 1
v_u_711.Font = Enum.Font.GothamBold
v_u_711.TextSize = 13
v_u_711.TextXAlignment = Enum.TextXAlignment.Left
v_u_711.TextColor3 = Color3.fromRGB(150, 220, 150)
v_u_711.TextStrokeTransparency = 0.4
v_u_711.Text = "INVINCIBLE"
v_u_711.Visible = false
v_u_711.ZIndex = 5
v_u_711.Parent = v_u_280
local v_u_712 = {
    {
        ["key"] = "Red",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(255, 80, 70)
    },
    {
        ["key"] = "Gold",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(255, 200, 60)
    },
    {
        ["key"] = "Green",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(90, 220, 110)
    },
    {
        ["key"] = "Blue",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(80, 170, 255)
    },
    {
        ["key"] = "Purple",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(190, 110, 255)
    },
    {
        ["key"] = "White",
        ["color"] = nil,
        ["color"] = Color3.fromRGB(245, 245, 245)
    }
}
local v713 = #v_u_540 / 2
local v714 = 276 + math.ceil(v713) * 48 + 8 + 152
local v715 = Instance.new("TextLabel")
v715.Size = UDim2.fromOffset(236, 28)
v715.Position = UDim2.fromOffset(272, v714)
v715.BackgroundTransparency = 1
v715.Font = Enum.Font.GothamBlack
v715.TextSize = 15
v715.TextColor3 = Color3.fromRGB(255, 220, 140)
v715.Text = "GLOBAL MESSAGE (ALL SERVERS)"
v715.ZIndex = 21
v715.Parent = v_u_397
table.insert(v_u_516, v715)
local v_u_716 = Instance.new("TextBox")
v_u_716.Name = "GlobalMessageBox"
v_u_716.Size = UDim2.fromOffset(236, 84)
v_u_716.Position = UDim2.fromOffset(272, v714 + 32)
v_u_716.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
v_u_716.BorderSizePixel = 0
v_u_716.ClearTextOnFocus = false
v_u_716.MultiLine = true
v_u_716.TextWrapped = true
v_u_716.TextXAlignment = Enum.TextXAlignment.Left
v_u_716.TextYAlignment = Enum.TextYAlignment.Top
v_u_716.Font = Enum.Font.GothamBold
v_u_716.TextSize = 14
v_u_716.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_716.PlaceholderText = "Type a message for every server..."
v_u_716.Text = ""
v_u_716.ZIndex = 21
v_u_716.Parent = v_u_397
Instance.new("UICorner", v_u_716).CornerRadius = UDim.new(0, 6)
local v717 = Instance.new("UIPadding", v_u_716)
local v718 = UDim.new(0, 8)
local v719 = UDim.new(0, 8)
v717.PaddingLeft = v718
v717.PaddingRight = v719
local v720 = UDim.new(0, 6)
local v721 = UDim.new(0, 6)
v717.PaddingTop = v720
v717.PaddingBottom = v721
table.insert(v_u_516, v_u_716)
v_u_716:GetPropertyChangedSignal("Text"):Connect(function()
    -- upvalues: (copy) v_u_716
    if utf8.len(v_u_716.Text) and utf8.len(v_u_716.Text) > 200 then
        local v722 = v_u_716
        local v723 = v_u_716.Text
        local v724 = utf8.offset(v_u_716.Text, 201) - 1
        v722.Text = string.sub(v723, 1, v724)
    end
end)
local v_u_725 = false
local v_u_726 = v_u_406("", 272, v714 + 124, 236, 40)
v_u_726.TextSize = 14
table.insert(v_u_516, v_u_726)
local v_u_727 = 1
local v_u_728 = v_u_406("", 272, v714 + 172, 114, 40)
v_u_728.TextSize = 14
table.insert(v_u_516, v_u_728)
local v_u_729 = v_u_406("", 394, v714 + 172, 114, 40)
v_u_729.TextSize = 14
table.insert(v_u_516, v_u_729)
local v_u_730 = Instance.new("TextLabel")
v_u_730.Size = UDim2.fromOffset(236, 20)
v_u_730.Position = UDim2.fromOffset(272, v714 + 216)
v_u_730.BackgroundTransparency = 1
v_u_730.Font = Enum.Font.GothamBold
v_u_730.TextSize = 13
v_u_730.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_730.Text = ""
v_u_730.ZIndex = 21
v_u_730.Parent = v_u_397
table.insert(v_u_516, v_u_730)
local v_u_731 = 0
local function v_u_733() -- name: refresh
    -- upvalues: (copy) v_u_712, (ref) v_u_727, (copy) v_u_728, (copy) v_u_726, (ref) v_u_725, (ref) v_u_731, (copy) v_u_729
    local v732 = v_u_712[v_u_727]
    v_u_728.Text = "Color: " .. v732.key
    v_u_728.TextColor3 = v732.color
    v_u_726.Text = v_u_725 and "Test Mode (this server only): ON" or "Test Mode (this server only): OFF"
    v_u_726.BackgroundColor3 = v_u_725 and Color3.fromRGB(60, 140, 70) or Color3.fromRGB(110, 40, 35)
    if os.clock() - v_u_731 < 3 then
        v_u_729.Text = v_u_725 and "CONFIRM TEST?" or "CONFIRM ALL?"
        v_u_729.BackgroundColor3 = Color3.fromRGB(220, 60, 40)
    else
        v_u_731 = 0
        v_u_729.Text = v_u_725 and "SEND TEST" or "SEND ALL"
        v_u_729.BackgroundColor3 = v_u_725 and Color3.fromRGB(150, 110, 30) or Color3.fromRGB(60, 120, 60)
    end
end
v_u_728.Activated:Connect(function()
    -- upvalues: (ref) v_u_727, (copy) v_u_712, (copy) v_u_733
    v_u_727 = v_u_727 % #v_u_712 + 1
    v_u_733()
end)
v_u_726.Activated:Connect(function()
    -- upvalues: (ref) v_u_725, (ref) v_u_731, (copy) v_u_733
    v_u_725 = not v_u_725
    v_u_731 = 0
    v_u_733()
end)
v_u_729.Activated:Connect(function()
    -- upvalues: (copy) v_u_716, (copy) v_u_730, (ref) v_u_731, (copy) v_u_733, (copy) v_u_407, (copy) v_u_712, (ref) v_u_727, (ref) v_u_725
    if v_u_716.Text:match("^%s*$") then
        v_u_730.TextColor3 = Color3.fromRGB(255, 130, 110)
        v_u_730.Text = "Write a message first"
        return
    elseif os.clock() - v_u_731 >= 3 then
        v_u_731 = os.clock()
        v_u_733()
        local v_u_734 = v_u_731
        task.delay(3, function()
            -- upvalues: (ref) v_u_731, (copy) v_u_734, (ref) v_u_733
            if v_u_731 == v_u_734 then
                v_u_733()
            end
        end)
    else
        v_u_731 = 0
        v_u_730.TextColor3 = Color3.fromRGB(235, 225, 210)
        v_u_730.Text = "Sending..."
        v_u_407:FireServer("GlobalMessage", {
            ["text"] = v_u_716.Text,
            ["color"] = v_u_712[v_u_727].key,
            ["test"] = v_u_725
        })
        v_u_733()
    end
end)
v_u_407.OnClientEvent:Connect(function(p735, p736, p737)
    -- upvalues: (copy) v_u_730, (copy) v_u_716
    if p735 == "GlobalResult" then
        v_u_730.TextColor3 = p736 and Color3.fromRGB(150, 220, 150) or Color3.fromRGB(255, 130, 110)
        v_u_730.Text = tostring(p737)
        if p736 then
            v_u_716.Text = ""
        end
    end
end)
v_u_733()
local v_u_738 = v_u_6:FindFirstChild("CinematiqueToits")
local v739 = #v_u_540 / 2
local v740 = 276 + math.ceil(v739) * 48 + 8 + 152 + 248
local v741 = Instance.new("TextLabel")
v741.Size = UDim2.fromOffset(236, 28)
v741.Position = UDim2.fromOffset(272, v740)
v741.BackgroundTransparency = 1
v741.Font = Enum.Font.GothamBlack
v741.TextSize = 15
v741.TextColor3 = Color3.fromRGB(255, 220, 140)
v741.Text = "ROOFTOPS CINEMATIC"
v741.ZIndex = 21
v741.Parent = v_u_397
table.insert(v_u_516, v741)
local v_u_742 = {
    {
        ["bouton"] = nil,
        ["texte"] = "\226\150\182 THIS SERVER",
        ["couleur"] = nil,
        ["armed"] = 0,
        ["bouton"] = v_u_406("", 272, v740 + 32, 114, 40),
        ["couleur"] = Color3.fromRGB(150, 110, 30)
    },
    {
        ["bouton"] = nil,
        ["texte"] = "\226\150\182 ALL SERVERS",
        ["couleur"] = nil,
        ["armed"] = 0,
        ["value"] = "tous",
        ["bouton"] = v_u_406("", 394, v740 + 32, 114, 40),
        ["couleur"] = Color3.fromRGB(120, 50, 150)
    }
}
for _, v743 in ipairs(v_u_742) do
    v743.bouton.TextSize = 12
    local v744 = v743.bouton
    table.insert(v_u_516, v744)
end
local v_u_745 = Instance.new("TextLabel")
v_u_745.Size = UDim2.fromOffset(236, 20)
v_u_745.Position = UDim2.fromOffset(272, v740 + 76)
v_u_745.BackgroundTransparency = 1
v_u_745.Font = Enum.Font.GothamBold
v_u_745.TextSize = 13
v_u_745.TextColor3 = Color3.fromRGB(235, 225, 210)
v_u_745.Text = ""
v_u_745.ZIndex = 21
v_u_745.Parent = v_u_397
table.insert(v_u_516, v_u_745)
local function v_u_748() -- name: refresh
    -- upvalues: (copy) v_u_742, (copy) v_u_738
    for _, v746 in ipairs(v_u_742) do
        if v_u_738 then
            local v747
            if v_u_738 == nil then
                v747 = false
            else
                v747 = (v_u_738:GetAttribute("Etat") or "") ~= ""
            end
            if v747 then
                v746.armed = 0
                v746.bouton.Text = v_u_738 and "PLAYING..." or "UNAVAILABLE"
                v746.bouton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
            elseif os.clock() - v746.armed < 3 then
                v746.bouton.Text = "CONFIRM?"
                v746.bouton.BackgroundColor3 = Color3.fromRGB(220, 60, 40)
            else
                v746.armed = 0
                v746.bouton.Text = v746.texte
                v746.bouton.BackgroundColor3 = v746.couleur
            end
        else
            v746.armed = 0
            v746.bouton.Text = v_u_738 and "PLAYING..." or "UNAVAILABLE"
            v746.bouton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        end
    end
end
for _, v_u_749 in ipairs(v_u_742) do
    v_u_749.bouton.Activated:Connect(function()
        -- upvalues: (copy) v_u_738, (copy) v_u_749, (copy) v_u_742, (copy) v_u_748, (copy) v_u_745, (copy) v_u_407
        if v_u_738 then
            local v750
            if v_u_738 == nil then
                v750 = false
            else
                v750 = (v_u_738:GetAttribute("Etat") or "") ~= ""
            end
            if not v750 then
                if os.clock() - v_u_749.armed >= 3 then
                    for _, v751 in ipairs(v_u_742) do
                        v751.armed = 0
                    end
                    v_u_749.armed = os.clock()
                    v_u_748()
                    local v_u_752 = v_u_749.armed
                    task.delay(3, function()
                        -- upvalues: (ref) v_u_749, (copy) v_u_752, (ref) v_u_748
                        if v_u_749.armed == v_u_752 then
                            v_u_748()
                        end
                    end)
                else
                    v_u_749.armed = 0
                    v_u_745.TextColor3 = Color3.fromRGB(235, 225, 210)
                    v_u_745.Text = "Starting..."
                    v_u_407:FireServer("CinematiqueToits", v_u_749.value)
                    v_u_748()
                end
            end
        end
    end)
end
v_u_407.OnClientEvent:Connect(function(p753, p754, p755)
    -- upvalues: (copy) v_u_745
    if p753 == "CinematiqueResult" then
        v_u_745.TextColor3 = p754 and Color3.fromRGB(150, 220, 150) or Color3.fromRGB(255, 130, 110)
        v_u_745.Text = tostring(p755)
    end
end)
if v_u_738 then
    v_u_738:GetAttributeChangedSignal("Etat"):Connect(v_u_748)
end
v_u_748();
(function() -- name: buildX2
    -- upvalues: (copy) v_u_540, (copy) v_u_397, (copy) v_u_516, (copy) v_u_406, (copy) v_u_10, (copy) v_u_407
    local v_u_756 = Color3.fromRGB(170, 35, 30)
    local v_u_757 = Color3.fromRGB(60, 120, 60)
    local v_u_758 = Color3.fromRGB(70, 70, 70)
    local v759 = #v_u_540 / 2
    local v_u_760 = math.ceil(v759) * 48 + 276 + 8 + 152 + 248 + 104
    local function v770(p761, p762, p763, p764, p765, p766, p767) -- name: text
        -- upvalues: (copy) v_u_760, (ref) v_u_397, (ref) v_u_516
        local v768 = Instance.new(p761)
        v768.Size = UDim2.fromOffset(p764, p765)
        v768.Position = UDim2.fromOffset(272 + p762, v_u_760 + p763)
        v768.BackgroundTransparency = 1
        v768.Font = Enum.Font.GothamBold
        v768.TextSize = p766
        v768.TextColor3 = p767
        v768.Text = ""
        v768.ZIndex = 21
        v768.Parent = v_u_397
        local v769 = v_u_516
        table.insert(v769, v768)
        return v768
    end
    local v771 = v770("TextLabel", 0, 0, 236, 28, 15, Color3.fromRGB(255, 220, 140))
    v771.Font = Enum.Font.GothamBlack
    v771.Text = "COIN BOOST (ALL SERVERS)"
    local v_u_772 = {}
    local v773 = v_u_406("X2", 272, v_u_760 + 32, 114, 40)
    local v774 = v_u_516
    table.insert(v774, v773)
    v_u_772[2] = v773
    local v775 = v_u_406("X4", 394, v_u_760 + 32, 114, 40)
    local v776 = v_u_516
    table.insert(v776, v775)
    v_u_772[4] = v775
    local v777 = v_u_772[2]
    local v778 = v_u_772[4]
    v777.Name = "X2Pick2"
    v778.Name = "X2Pick4"
    local v779 = v_u_406("\226\136\146", 272, v_u_760 + 80, 40, 40)
    local v780 = v_u_516
    table.insert(v780, v779)
    local v781 = v_u_406("+", 468, v_u_760 + 80, 40, 40)
    local v782 = v_u_516
    table.insert(v782, v781)
    local v_u_783 = v770("TextBox", 44, 80, 148, 40, 16, Color3.fromRGB(235, 225, 210))
    v_u_783.Name = "X2DurationBox"
    v_u_783.BackgroundTransparency = 0
    v_u_783.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    v_u_783.BorderSizePixel = 0
    v_u_783.ClearTextOnFocus = false
    v_u_783.PlaceholderText = "ex: 45, 1h30, 2d"
    Instance.new("UICorner", v_u_783).CornerRadius = UDim.new(0, 6)
    local v_u_784 = v_u_406("", 272, v_u_760 + 128, 114, 40)
    local v785 = v_u_516
    table.insert(v785, v_u_784)
    local v_u_786 = v_u_406("", 394, v_u_760 + 128, 114, 40)
    local v787 = v_u_516
    table.insert(v787, v_u_786)
    v_u_784.Name = "X2Start"
    v_u_786.Name = "X2Stop"
    v_u_784.TextSize = 14
    v_u_786.TextSize = 14
    local v_u_788 = v770("TextLabel", 0, 172, 236, 20, 13, Color3.fromRGB(235, 225, 210))
    local v_u_789 = v770("TextLabel", 0, 192, 236, 20, 13, Color3.fromRGB(235, 225, 210))
    local v_u_790 = 60
    local v_u_791 = 2
    local v_u_792 = nil
    local v_u_793 = 0
    local v_u_794 = {
        ["d"] = 1440,
        ["j"] = 1440,
        ["h"] = 60,
        ["m"] = 1
    }
    local function v_u_803(p795) -- name: parse
        -- upvalues: (copy) v_u_794
        local v_u_796 = 0
        local v_u_797 = false
        local v800 = p795:lower():gsub(",", "."):gsub("(%d+%.?%d*)%s*([djhm])", function(p798, p799)
            -- upvalues: (ref) v_u_796, (ref) v_u_794, (ref) v_u_797
            v_u_796 = v_u_796 + tonumber(p798) * v_u_794[p799]
            v_u_797 = true
            return ""
        end)
        local v801 = tonumber(v800:match("%d+%.?%d*"))
        local v802
        if v_u_797 or v801 then
            v802 = v_u_796 + (v801 or 0) or nil
        else
            v802 = nil
        end
        return v802
    end
    local function v_u_812() -- name: refresh
        -- upvalues: (ref) v_u_792, (ref) v_u_793, (copy) v_u_772, (ref) v_u_791, (copy) v_u_784, (copy) v_u_757, (copy) v_u_786, (copy) v_u_756, (copy) v_u_758, (copy) v_u_788
        local v804 = (workspace:GetAttribute("HP_X2EventUntil") or 0) - workspace:GetServerTimeNow()
        local v805 = v804 > 0
        if v_u_792 and (os.clock() - v_u_793 >= 3 or v_u_792 == "stop" and not v805) then
            v_u_792 = nil
        end
        local v806 = workspace:GetAttribute("HP_X2EventMult") or 2
        for v807, v808 in pairs(v_u_772) do
            v808.BackgroundColor3 = v807 == v_u_791 and Color3.fromRGB(150, 110, 30) or Color3.fromRGB(60, 60, 60)
        end
        local v809 = not v805 and "START X" .. v_u_791 or (v806 == v_u_791 and "NEW TIMER" or "SWITCH TO X" .. v_u_791)
        local v810 = v_u_784
        if v_u_792 == "start" then
            v809 = "CONFIRM X" .. v_u_791 .. "?" or v809
        end
        v810.Text = v809
        v_u_784.BackgroundColor3 = v_u_792 == "start" and Color3.fromRGB(220, 60, 40) or v_u_757
        v_u_786.Text = v_u_792 == "stop" and "CONFIRM STOP?" or (v805 and ("STOP X" .. v806 or "STOP") or "STOP")
        v_u_786.BackgroundColor3 = v_u_792 == "stop" and Color3.fromRGB(220, 60, 40) or (v805 and v_u_756 or v_u_758)
        if v805 then
            local v811 = math.ceil(v804)
            v_u_788.Text = string.format("X%d ON: %d:%02d:%02d left", v806, v811 // 3600, v811 % 3600 // 60, v811 % 60)
        else
            v_u_788.Text = "OFF"
        end
        v_u_788.TextColor3 = v805 and Color3.fromRGB(150, 220, 150) or Color3.fromRGB(235, 225, 210)
    end
    v779.Activated:Connect(function()
        -- upvalues: (ref) v_u_790, (ref) v_u_10, (ref) v_u_792, (copy) v_u_783, (copy) v_u_812
        local v813 = v_u_790
        local v814 = v_u_790 - 1
        local v815 = v813 - (v814 < 10 and 1 or (v814 < 60 and 5 or (v814 < 360 and 30 or (v814 < 1440 and 60 or 1440))))
        if v815 then
            local v816 = math.round(v815)
            local v817 = v_u_10.X2EventMaxMinutes
            local v818 = math.clamp(v816, 1, v817)
            if v818 ~= v_u_790 then
                v_u_790 = v818
                v_u_792 = nil
            end
        end
        if not v_u_783:IsFocused() then
            local v819 = v_u_783
            local v820 = v_u_790
            local v821 = v820 // 1440
            local v822 = v820 % 1440 // 60
            local v823 = v820 % 60
            v819.Text = ((v821 > 0 and v821 .. "d " or "") .. (v822 > 0 and v822 .. "h " or "") .. (v823 > 0 and v823 .. "m" or "")):gsub("%s+$", "")
        end
        v_u_812()
    end)
    v781.Activated:Connect(function()
        -- upvalues: (ref) v_u_790, (ref) v_u_10, (ref) v_u_792, (copy) v_u_783, (copy) v_u_812
        local v824 = v_u_790
        local v825 = v_u_790 + (v824 < 10 and 1 or (v824 < 60 and 5 or (v824 < 360 and 30 or (v824 < 1440 and 60 or 1440))))
        if v825 then
            local v826 = math.round(v825)
            local v827 = v_u_10.X2EventMaxMinutes
            local v828 = math.clamp(v826, 1, v827)
            if v828 ~= v_u_790 then
                v_u_790 = v828
                v_u_792 = nil
            end
        end
        if not v_u_783:IsFocused() then
            local v829 = v_u_783
            local v830 = v_u_790
            local v831 = v830 // 1440
            local v832 = v830 % 1440 // 60
            local v833 = v830 % 60
            v829.Text = ((v831 > 0 and v831 .. "d " or "") .. (v832 > 0 and v832 .. "h " or "") .. (v833 > 0 and v833 .. "m" or "")):gsub("%s+$", "")
        end
        v_u_812()
    end)
    v_u_783.FocusLost:Connect(function()
        -- upvalues: (copy) v_u_803, (copy) v_u_783, (ref) v_u_10, (ref) v_u_790, (ref) v_u_792, (copy) v_u_812
        local v834 = v_u_803(v_u_783.Text)
        if v834 then
            local v835 = math.round(v834)
            local v836 = v_u_10.X2EventMaxMinutes
            local v837 = math.clamp(v835, 1, v836)
            if v837 ~= v_u_790 then
                v_u_790 = v837
                v_u_792 = nil
            end
        end
        if not v_u_783:IsFocused() then
            local v838 = v_u_783
            local v839 = v_u_790
            local v840 = v839 // 1440
            local v841 = v839 % 1440 // 60
            local v842 = v839 % 60
            v838.Text = ((v840 > 0 and v840 .. "d " or "") .. (v841 > 0 and v841 .. "h " or "") .. (v842 > 0 and v842 .. "m" or "")):gsub("%s+$", "")
        end
        v_u_812()
    end)
    local function v_u_846(p843, p844) -- name: press
        -- upvalues: (ref) v_u_792, (ref) v_u_793, (copy) v_u_812, (copy) v_u_789, (ref) v_u_407
        if v_u_792 == p843 and os.clock() - v_u_793 < 3 then
            v_u_792 = nil
            v_u_789.TextColor3 = Color3.fromRGB(235, 225, 210)
            v_u_789.Text = "Sending..."
            v_u_407:FireServer("X2Event", p844)
            v_u_812()
        else
            local v845 = os.clock()
            v_u_792 = p843
            v_u_793 = v845
            v_u_812()
        end
    end
    v_u_784.Activated:Connect(function()
        -- upvalues: (copy) v_u_846, (ref) v_u_791, (ref) v_u_790
        v_u_846("start", {
            ["mult"] = v_u_791,
            ["minutes"] = v_u_790
        })
    end)
    local v847 = v_u_790
    local v_u_848 = v_u_792
    local v_u_849 = v_u_791
    for v_u_850, v851 in pairs(v_u_772) do
        v851.Activated:Connect(function()
            -- upvalues: (ref) v_u_849, (copy) v_u_850, (ref) v_u_848, (copy) v_u_812
            if v_u_849 ~= v_u_850 then
                v_u_849 = v_u_850
                v_u_848 = nil
            end
            v_u_812()
        end)
    end
    v_u_786.Activated:Connect(function()
        -- upvalues: (copy) v_u_846
        if (workspace:GetAttribute("HP_X2EventUntil") or 0) - workspace:GetServerTimeNow() > 0 then
            v_u_846("stop", false)
        end
    end)
    v_u_407.OnClientEvent:Connect(function(p852, p853, p854)
        -- upvalues: (copy) v_u_789
        if p852 == "X2EventResult" then
            v_u_789.TextColor3 = p853 and Color3.fromRGB(150, 220, 150) or Color3.fromRGB(255, 130, 110)
            v_u_789.Text = tostring(p854)
        end
    end)
    workspace:GetAttributeChangedSignal("HP_X2EventUntil"):Connect(v_u_812)
    workspace:GetAttributeChangedSignal("HP_X2EventMult"):Connect(v_u_812)
    task.spawn(function()
        -- upvalues: (ref) v_u_397, (copy) v_u_812
        while true do
            if v_u_397.Visible then
                v_u_812()
            end
            task.wait(0.25)
        end
    end)
    if v847 then
        local v855 = math.round(v847)
        local v856 = v_u_10.X2EventMaxMinutes
        local v857 = math.clamp(v855, 1, v856)
        if v857 ~= v847 then
            v_u_790 = v857
            v_u_792 = nil
            v847 = v_u_790
        end
    end
    if not v_u_783:IsFocused() then
        local v858 = v847 // 1440
        local v859 = v847 % 1440 // 60
        local v860 = v847 % 60
        v_u_783.Text = ((v858 > 0 and v858 .. "d " or "") .. (v859 > 0 and v859 .. "h " or "") .. (v860 > 0 and v860 .. "m" or "")):gsub("%s+$", "")
    end
    v_u_812()
end)()
local v_u_861 = game:GetService("TweenService")
local v_u_862 = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold)
local v_u_863 = {
    ["Gold"] = Color3.fromRGB(255, 200, 60),
    ["Red"] = Color3.fromRGB(255, 80, 70),
    ["Green"] = Color3.fromRGB(90, 220, 110),
    ["Blue"] = Color3.fromRGB(80, 170, 255),
    ["Purple"] = Color3.fromRGB(190, 110, 255),
    ["White"] = Color3.fromRGB(245, 245, 245)
}
local v_u_864 = Instance.new("ScreenGui")
v_u_864.Name = "HP_GlobalMessage"
v_u_864.ResetOnSpawn = false
v_u_864.IgnoreGuiInset = true
v_u_864.DisplayOrder = 40
local v_u_865 = Instance.new("Frame")
v_u_865.AnchorPoint = Vector2.new(0.5, 0)
v_u_865.Position = UDim2.new(0.5, 0, 0, v_u_10.TopBar.y + v_u_10.TopBar.height + 40)
v_u_865.Size = UDim2.new(1, 0, 0, 0)
v_u_865.AutomaticSize = Enum.AutomaticSize.Y
v_u_865.BackgroundTransparency = 1
v_u_865.Parent = v_u_864
local v866 = Instance.new("UIListLayout")
v866.HorizontalAlignment = Enum.HorizontalAlignment.Center
v866.Padding = UDim.new(0, 6)
v866.SortOrder = Enum.SortOrder.LayoutOrder
v866.Parent = v_u_865
v_u_864.Parent = v_u_208:WaitForChild("PlayerGui")
local v_u_867 = 0
v_u_14:WaitForChild("GlobalMessage").OnClientEvent:Connect(function(p868, p869, p870, p871)
    -- upvalues: (copy) v_u_863, (ref) v_u_867, (copy) v_u_862, (copy) v_u_864, (copy) v_u_865, (copy) v_u_861
    if typeof(p868) == "string" and typeof(p869) == "string" then
        local v872 = v_u_863[p870] or v_u_863.Red
        v_u_867 = v_u_867 + 1
        require(script:WaitForChild("MessageSound"))()
        local function v874(p873) -- name: esc
            return p873:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub("\"", "&quot;"):gsub("\'", "&apos;")
        end
        local v875 = v872:ToHex()
        local v_u_876 = Instance.new("Frame")
        v_u_876.LayoutOrder = v_u_867
        v_u_876.Size = UDim2.new(1, 0, 0, 0)
        v_u_876.AutomaticSize = Enum.AutomaticSize.Y
        v_u_876.BackgroundColor3 = Color3.new(0, 0, 0)
        v_u_876.BackgroundTransparency = 1
        v_u_876.BorderSizePixel = 0
        local v877 = Instance.new("UIGradient")
        v877.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
        v877.Parent = v_u_876
        local v878 = Instance.new("UIPadding", v_u_876)
        local v879 = UDim.new(0, 6)
        local v880 = UDim.new(0, 8)
        v878.PaddingTop = v879
        v878.PaddingBottom = v880
        local v_u_881 = Instance.new("TextLabel")
        v_u_881.AnchorPoint = Vector2.new(0.5, 0)
        v_u_881.Position = UDim2.fromScale(0.5, 0)
        v_u_881.Size = UDim2.new(0.86, 0, 0, 0)
        v_u_881.AutomaticSize = Enum.AutomaticSize.Y
        v_u_881.BackgroundTransparency = 1
        v_u_881.FontFace = v_u_862
        v_u_881.TextSize = 34
        v_u_881.TextWrapped = true
        v_u_881.RichText = true
        v_u_881.TextColor3 = Color3.new(1, 1, 1)
        v_u_881.TextTransparency = 1
        v_u_881.Text = (p871 == true and "<font color=\"#FFD23C\">[TEST]</font> " or "") .. "<font color=\"#" .. v875 .. "\">" .. v874(p868) .. "</font> :  " .. v874(p869)
        v_u_881.Parent = v_u_876
        local v_u_882 = Instance.new("UIStroke")
        v_u_882.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        v_u_882.Color = Color3.new(0, 0, 0)
        v_u_882.Thickness = 2.5
        v_u_882.LineJoinMode = Enum.LineJoinMode.Round
        v_u_882.Transparency = 1
        v_u_882.Parent = v_u_881
        local v883 = Instance.new("UIScale")
        local v884 = v_u_864.AbsoluteSize.X / 1100
        v883.Scale = math.clamp(v884, 0.55, 1)
        v883.Parent = v_u_881
        v_u_876.Parent = v_u_865
        local v885 = TweenInfo.new(0.35)
        v_u_861:Create(v_u_876, v885, {
            ["BackgroundTransparency"] = 0.2
        }):Play()
        v_u_861:Create(v_u_881, v885, {
            ["TextTransparency"] = 0
        }):Play()
        v_u_861:Create(v_u_882, v885, {
            ["Transparency"] = 0
        }):Play()
        local v886 = #p869 / 20 + 6
        local v887 = math.clamp(v886, 6, 15)
        task.delay(v887, function()
            -- upvalues: (ref) v_u_861, (copy) v_u_876, (copy) v_u_881, (copy) v_u_882
            local v888 = TweenInfo.new(0.6)
            v_u_861:Create(v_u_876, v888, {
                ["BackgroundTransparency"] = 1
            }):Play()
            v_u_861:Create(v_u_881, v888, {
                ["TextTransparency"] = 1
            }):Play()
            v_u_861:Create(v_u_882, v888, {
                ["Transparency"] = 1
            }):Play()
            task.wait(0.6)
            v_u_876:Destroy()
        end)
    end
end)
local v_u_889 = {
    ["order"] = nil,
    ["frames"] = nil,
    ["buttons"] = nil,
    ["current"] = "Player",
    ["order"] = {
        "Player",
        "NPC",
        "Fun",
        "Environment",
        "Admin",
        "Global"
    },
    ["frames"] = {},
    ["buttons"] = {}
}
v_u_409.tabs = v_u_889
local v890 = v_u_397:GetChildren()
for _, v_u_891 in ipairs(v_u_889.order) do
    local v892 = Instance.new("Frame")
    v892.Name = "Tab_" .. v_u_891
    v892.BackgroundTransparency = 1
    v892.ZIndex = 21
    v892.Visible = false
    v892.Parent = v_u_397
    v_u_889.frames[v_u_891] = v892
    local v893 = v_u_406(v_u_891, 0, 40, 60, 32)
    v893.TextScaled = true
    Instance.new("UITextSizeConstraint", v893).MaxTextSize = 14
    local v894 = Instance.new("UIPadding", v893)
    local v895 = UDim.new(0, 4)
    local v896 = UDim.new(0, 4)
    v894.PaddingLeft = v895
    v894.PaddingRight = v896
    local v897 = UDim.new(0, 6)
    local v898 = UDim.new(0, 6)
    v894.PaddingTop = v897
    v894.PaddingBottom = v898
    v_u_889.buttons[v_u_891] = v893
    v893.Activated:Connect(function()
        -- upvalues: (copy) v_u_889, (copy) v_u_891, (copy) v_u_397, (copy) v_u_409
        v_u_889.current = v_u_891
        v_u_397.CanvasPosition = Vector2.zero
        v_u_409.layout()
    end)
end
local v899 = #v_u_540 / 2
local v900 = 276 + math.ceil(v899) * 48 + 8 + 152
local v901 = {}
for _, v902 in ipairs(v_u_516) do
    local v903 = v902.Position
    v901[v902] = v903.X.Offset >= 260 and v900 <= v903.Y.Offset and "Global" or "Admin"
end
local v904 = v_u_409.botUI
for _, v905 in ipairs({
    v568,
    v569,
    v570,
    v904.title,
    v904.god,
    v904.unbreakable,
    v904.bodyTitle
}) do
    v901[v905] = "NPC"
end
for _, v906 in ipairs(v904.rows) do
    for _, v907 in ipairs(v906) do
        v901[v907] = "NPC"
    end
end
for _, v908 in ipairs(v904.dist) do
    v901[v908] = "NPC"
end
for _, v909 in pairs(v904.bodyButtons) do
    v901[v909] = "NPC"
end
v901[v_u_409.moonButton] = "Environment"
for _, v910 in ipairs({
    v_u_409.mapUI.title,
    v_u_409.mapUI.minus,
    v_u_409.mapUI.box,
    v_u_409.mapUI.plus,
    v_u_409.mapUI.maps
}) do
    v901[v910] = "Environment"
end
for _, v911 in ipairs(v_u_409.extra) do
    v901[v911] = "Player"
end
v901[v_u_698] = "Player"
for _, v912 in pairs(v_u_701.buttons) do
    v901[v912] = "Player"
end
for _, v913 in ipairs(v890) do
    if not v913:IsA("GuiObject") or (v913 == v_u_399 or (v913 == v_u_413 or (v913 == v_u_414 or v913 == v_u_415))) then
        continue
    end
    local v914 = v901[v913]
    local v915 = v913.Position
    local v916 = not v914 and (v915.X.Offset < 260 and (v915.Y.Offset >= 80 and v915.Y.Offset <= 510)) and "Player" or v914
    if v916 == "Player" then
        v913.Position = UDim2.fromOffset(v915.X.Offset, v915.Y.Offset - 84)
    elseif v916 == "Global" then
        v913.Position = UDim2.fromOffset(v915.X.Offset - 260, v915.Y.Offset - v900)
    elseif v916 == "Admin" then
        if v915.X.Offset < 260 then
            v913.Position = UDim2.fromOffset(v915.X.Offset, v915.Y.Offset - 516)
        else
            v913.Position = UDim2.fromOffset(v915.X.Offset - 260, v915.Y.Offset - 40 + 152)
        end
    end
    if not v916 then
        continue
    end
    v913.Parent = v_u_889.frames[v916]
end
for _, v917 in ipairs(v_u_516) do
    if not (v917:IsA("TextLabel") or v917:IsA("TextButton")) or v917.TextScaled then
        continue
    end
    local v918 = v917.TextSize
    v917.TextScaled = true
    Instance.new("UITextSizeConstraint", v917).MaxTextSize = v918
    local v919 = Instance.new("UIPadding", v917)
    local v920 = UDim.new(0, 4)
    local v921 = UDim.new(0, 4)
    v919.PaddingLeft = v920
    v919.PaddingRight = v921
    local v922 = UDim.new(0, 4)
    local v923 = UDim.new(0, 4)
    v919.PaddingTop = v922
    v919.PaddingBottom = v923
end
local v924 = require(script:WaitForChild("TokenPanel"))
local v925 = {}
for _, v926 in ipairs(v_u_889.frames.Admin:GetChildren()) do
    if not v926:IsA("GuiObject") or v926.Position.Y.Offset < 152 then
        continue
    end
    table.insert(v925, v926)
end
local v927 = v924(v_u_889.frames.Admin, v_u_407, 152, false, v412)
for _, v928 in ipairs(v925) do
    v928.Position = v928.Position + UDim2.fromOffset(0, v927)
end
local v929 = 0
for _, v930 in ipairs(v_u_889.frames.Admin:GetChildren()) do
    if not v930:IsA("GuiObject") then
        continue
    end
    local v931 = v930.Position.Y.Offset + v930.Size.Y.Offset
    v929 = math.max(v929, v931)
end
require(script:WaitForChild("TitlePanel"))(v_u_889.frames.Admin, v929 + 12, v412)
v710(576)
v568.Position = UDim2.fromOffset(12, 0)
v569.Position = UDim2.fromOffset(134, 0)
v904.dist[1].Position = UDim2.fromOffset(12, 48)
v904.dist[2].Position = UDim2.fromOffset(56, 48)
v904.dist[3].Position = UDim2.fromOffset(208, 48)
v904.title.Position = UDim2.fromOffset(12, 96)
for v932, v933 in ipairs(v904.rows) do
    local v934 = 128 + (v932 - 1) * 48
    v933[1].Position = UDim2.fromOffset(12, v934)
    v933[2].Position = UDim2.fromOffset(56, v934)
    v933[3].Position = UDim2.fromOffset(208, v934)
end
v904.god.Position = UDim2.fromOffset(12, 128 + #v904.rows * 48)
v904.unbreakable.Position = UDim2.fromOffset(12, 128 + (#v904.rows + 1) * 48)
local v935 = 128 + (#v904.rows + 2) * 48
v904.bodyTitle.Position = UDim2.fromOffset(12, v935)
for v936, v937 in ipairs(v_u_10.BodyTypes) do
    local v938 = (v936 - 1) % 2
    local v939 = (v936 - 1) / 2
    local v940 = math.floor(v939)
    v904.bodyButtons[v937.key].Position = UDim2.fromOffset(12 + v938 * 122, v935 + 32 + v940 * 48)
end
local v941 = UDim2.fromOffset
local v942 = v935 + 32
local v943 = #v_u_10.BodyTypes / 2
v570.Position = v941(12, v942 + math.ceil(v943) * 48)
v_u_409.moonButton.Position = UDim2.fromOffset(12, 0)
v_u_409.mapUI.place()
require(script:WaitForChild("FunPanel"))(v_u_889.frames.Fun, v412, function(p944)
    -- upvalues: (copy) v_u_409
    local v945 = v_u_409
    table.insert(v945, p944)
end)
local v946 = 0
for _, v947 in ipairs(v_u_889.frames.Global:GetChildren()) do
    if not v947:IsA("GuiObject") then
        continue
    end
    local v948 = v947.Position.Y.Offset + v947.Size.Y.Offset
    v946 = math.max(v946, v948)
end
local v951 = v946 + (12 + require(script.TokenPanel)(v_u_889.frames.Global, v_u_407, v946 + 12, true, function(p949, p950)
    -- upvalues: (copy) v_u_407
    v_u_407:FireServer(p949, p950)
end))
local v952 = v951 + (12 + require(script:WaitForChild("GlobalEventsPanel"))(v_u_889.frames.Global, v_u_407, v951 + 12))
require(script:WaitForChild("GlobalPanel"))(v_u_889.frames.Global, v_u_407, v_u_397, v952 + 12, function()
    -- upvalues: (copy) v_u_409
    if v_u_409.layout then
        v_u_409.layout()
    end
end)
local function v_u_991() -- name: layoutAdmin
    -- upvalues: (copy) v_u_208, (copy) v_u_409, (copy) v_u_399, (copy) v_u_413, (copy) v_u_414, (copy) v_u_415, (copy) v_u_280, (copy) v_u_10, (copy) v_u_398, (copy) v_u_397
    local v953 = v_u_208:GetAttribute("HP_Admin") == true
    local v954 = v_u_409.tabs
    if (v954.current == "Admin" or v954.current == "Global") and not v953 then
        v954.current = "Player"
    end
    v_u_399.Text = v953 and "ADMIN" or "PRIVATE SERVER"
    local v955 = v953 and 36 or 0
    for v956, v957 in ipairs({
        {
            "Player",
            "NPC",
            "Fun",
            "Environment"
        },
        { "Admin", "Global" }
    }) do
        local v958 = 0
        for _, v959 in ipairs(v957) do
            v958 = v958 + (#v959 + 3)
        end
        local v960 = 236 - (#v957 - 1) * 4
        local v961 = 12
        for _, v962 in ipairs(v957) do
            local v963 = v954.buttons[v962]
            v963.Visible = v956 == 1 and true or v953
            local v964 = v960 * (#v962 + 3) / v958
            local v965 = math.floor(v964)
            v963.Size = UDim2.fromOffset(v965, 32)
            v963.Position = UDim2.fromOffset(v961, 40 + (v956 - 1) * 36)
            v961 = v961 + (v965 + 4)
            v963.BackgroundColor3 = v962 == v954.current and Color3.fromRGB(150, 110, 30) or Color3.fromRGB(60, 60, 60)
        end
    end
    local v966 = (v954.current == "Player" or v954.current == "Fun") and true or v954.current == "Admin"
    local v967 = v_u_414
    local v968 = v_u_415
    v_u_413.Visible = v966
    v967.Visible = v966
    v968.Visible = v966
    v_u_413.Position = UDim2.fromOffset(12, 80 + v955)
    v_u_415.Position = UDim2.fromOffset(56, 80 + v955)
    v_u_414.Position = UDim2.fromOffset(208, 80 + v955)
    local v969 = (v966 and 124 or 82) + v955
    local v970 = 0
    local v971 = 0
    for v972, v973 in pairs(v954.frames) do
        local v974 = 0
        for _, v975 in ipairs(v973:GetChildren()) do
            if not v975:IsA("GuiObject") then
                continue
            end
            local v976 = v975.Position.Y.Offset + v975.Size.Y.Offset
            v974 = math.max(v974, v976)
        end
        if v972 ~= "Admin" and v972 ~= "Global" then
            v970 = math.max(v970, v974)
        end
        if v972 == v954.current then
            v971 = v974
        end
        v973.Visible = v972 == v954.current
        v973.Position = UDim2.fromOffset(0, v969)
        v973.Size = UDim2.fromOffset(260, v974)
    end
    local v977 = 124 + v955 + v970 + 12
    local v978 = v969 + v971 + 12
    local v979 = math.max(v977, v978)
    local v980 = v_u_280.AbsoluteSize
    local v981 = v_u_10.TopBar.y + v_u_10.TopBar.height + 24
    local v982 = v980.X - 24
    local v983 = v980.Y - v981 - 12
    if v982 <= 0 or v983 <= 0 then
        v983 = v977
        v982 = 260
    end
    local v984 = v982 / 260
    local v985 = v983 / v977
    local v986 = math.min(v984, v985)
    local v987 = math.clamp(v986, 0.75, 1)
    v_u_398.Scale = v987
    local v988 = v983 / v987
    local v989 = math.floor(v988)
    local v990 = math.min(v977, v989)
    v_u_397.ScrollBarThickness = v990 < v979 and 6 or 0
    v_u_397.Size = UDim2.fromOffset(260, v990)
    v_u_397.CanvasSize = UDim2.fromOffset(0, v979)
    v_u_409.panelY = v981 + math.max(v983, 0) / 2
    v_u_397.Position = UDim2.new(v_u_397.Position.X.Scale, v_u_397.Position.X.Offset, 0, v_u_409.panelY)
end
v_u_409.layout = v_u_991
v_u_208:GetAttributeChangedSignal("HP_Admin"):Connect(v_u_991)
v_u_208:GetAttributeChangedSignal("HP_PrivateAdmin"):Connect(v_u_991)
v_u_280:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_991)
v_u_991()
local v_u_992 = v_u_10.TopBar
local v_u_993 = Instance.new("ScreenGui")
v_u_993.Name = "HP_PrivatePlus"
v_u_993.ResetOnSpawn = false
v_u_993.IgnoreGuiInset = true
v_u_993.DisplayOrder = 5
local v994 = v_u_992.height * 1.3194070080862534
local v_u_995 = math.round(v994)
local v_u_996 = Instance.new("ImageButton")
v_u_996.Name = "PlusButton"
v_u_996.Image = "rbxassetid://88510211248580"
v_u_996.BackgroundTransparency = 1
v_u_996.ScaleType = Enum.ScaleType.Fit
v_u_996.Size = UDim2.fromOffset(v_u_995, v_u_992.height)
v_u_996.Parent = v_u_993
v_u_13.place(v_u_996, v_u_992.x[1] - v_u_992.gap - v_u_995)
task.spawn(function()
    -- upvalues: (copy) v_u_996
    while v_u_996.Parent and not v_u_996.IsLoaded do
        task.wait(4)
        if v_u_996.IsLoaded then
            break
        end
        v_u_996.Image = ""
        task.wait()
        v_u_996.Image = "rbxassetid://88510211248580"
    end
end)
local v_u_997 = Instance.new("UIScale")
v_u_997.Parent = v_u_996
local v_u_998 = Instance.new("TextLabel")
v_u_998.BackgroundTransparency = 1
v_u_998.AnchorPoint = Vector2.new(0.5, 0)
v_u_998.Position = UDim2.new(0.5, 0, 1, 0)
v_u_998.Size = UDim2.fromOffset(60, 14)
v_u_998.FontFace = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold)
v_u_998.TextSize = 13
v_u_998.TextColor3 = Color3.fromRGB(255, 235, 190)
v_u_998.TextStrokeTransparency = 0.2
v_u_998.Text = "[P]"
v_u_998.Parent = v_u_996
v_u_993.Parent = v_u_208:WaitForChild("PlayerGui")
local v_u_999 = game:GetService("MarketplaceService")
local v_u_1000 = utf8.char(57346)
local v_u_1001 = Instance.new("TextButton")
v_u_1001.Name = "PreviewVeil"
v_u_1001.Text = ""
v_u_1001.AutoButtonColor = false
v_u_1001.BackgroundColor3 = Color3.new(0, 0, 0)
v_u_1001.BackgroundTransparency = 0.45
v_u_1001.BorderSizePixel = 0
v_u_1001.Size = UDim2.fromScale(1, 1)
v_u_1001.Selectable = false
v_u_1001.ZIndex = 40
v_u_1001.Visible = false
v_u_1001.Parent = v_u_397
local v_u_1002 = Instance.new("Frame")
v_u_1002.Name = "PreviewCard"
v_u_1002.AnchorPoint = Vector2.zero
v_u_1002.Size = UDim2.fromOffset(236, 196)
v_u_1002.BackgroundColor3 = Color3.fromRGB(32, 24, 18)
v_u_1002.ZIndex = 41
v_u_1002.Visible = false
v_u_1002.Parent = v_u_280
local v_u_1003 = Instance.new("UIScale")
v_u_1003.Parent = v_u_1002
Instance.new("UICorner", v_u_1002).CornerRadius = UDim.new(0, 10)
local v1004 = Instance.new("UIStroke")
v1004.Color = Color3.fromRGB(240, 190, 80)
v1004.Thickness = 2
v1004.Parent = v_u_1002
local function v1011(p1005, p1006, p1007, p1008, p1009) -- name: previewText
    -- upvalues: (copy) v_u_1002
    local v1010 = Instance.new("TextLabel")
    v1010.BackgroundTransparency = 1
    v1010.Position = UDim2.fromOffset(10, p1006)
    v1010.Size = UDim2.new(1, -20, 0, p1007)
    v1010.Font = Enum.Font.GothamBlack
    v1010.TextSize = p1008
    v1010.TextWrapped = true
    v1010.TextColor3 = p1009
    v1010.Text = p1005
    v1010.ZIndex = 42
    v1010.Parent = v_u_1002
    return v1010
end
v1011("PRIVATE SERVER PLUS", 10, 26, 17, Color3.fromRGB(240, 190, 80))
v1011("Preview: buy the pass to use this panel in your private server.", 38, 54, 13, Color3.fromRGB(235, 225, 210)).Font = Enum.Font.GothamBold
local v_u_1012 = Instance.new("TextButton")
v_u_1012.Name = "PriceButton"
v_u_1012.AutoButtonColor = true
v_u_1012.AnchorPoint = Vector2.new(0.5, 0)
v_u_1012.Position = UDim2.new(0.5, 0, 0, 98)
v_u_1012.Size = UDim2.new(1, -24, 0, 50)
v_u_1012.BackgroundColor3 = Color3.fromRGB(80, 170, 70)
v_u_1012.Font = Enum.Font.GothamBlack
v_u_1012.TextSize = 26
v_u_1012.TextColor3 = Color3.new(1, 1, 1)
v_u_1012.Text = v_u_1000 .. " ..."
v_u_1012.ZIndex = 42
v_u_1012.Parent = v_u_1002
Instance.new("UICorner", v_u_1012).CornerRadius = UDim.new(0, 8)
local v1013 = Instance.new("UIStroke")
v1013.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v1013.Color = Color3.fromRGB(30, 80, 25)
v1013.Thickness = 2
v1013.Parent = v_u_1012
local v1014 = Instance.new("TextButton")
v1014.AnchorPoint = Vector2.new(0.5, 0)
v1014.Position = UDim2.new(0.5, 0, 0, 156)
v1014.Size = UDim2.fromOffset(110, 30)
v1014.BackgroundColor3 = Color3.fromRGB(70, 60, 50)
v1014.Font = Enum.Font.GothamBold
v1014.TextSize = 14
v1014.TextColor3 = Color3.fromRGB(235, 225, 210)
v1014.Text = "CLOSE"
v1014.ZIndex = 42
v1014.Parent = v_u_1002
Instance.new("UICorner", v1014).CornerRadius = UDim.new(0, 6)
local v_u_1015 = nil
local function v_u_1020() -- name: loadPassPrice
    -- upvalues: (ref) v_u_1015, (copy) v_u_999, (copy) v_u_10, (copy) v_u_1012, (copy) v_u_1000
    if v_u_1015 then
        return
    else
        local function v1016()
            -- upvalues: (ref) v_u_999, (ref) v_u_10
            return v_u_999:GetProductInfo(v_u_10.PrivateServerPlusGamePass, Enum.InfoType.GamePass)
        end
        local v1017, v1018 = pcall(v1016)
        if v1017 and (v1018 and v1018.PriceInRobux) then
            v_u_1015 = v1018.PriceInRobux
            local v1019 = v_u_1015
            v_u_1012.Text = v_u_1000 .. " " .. tostring(v1019)
        else
            v_u_1012.Text = "BUY"
        end
    end
end
local function v_u_1030() -- name: layoutPreview
    -- upvalues: (copy) v_u_991, (copy) v_u_1001, (copy) v_u_397, (copy) v_u_1002, (copy) v_u_409, (copy) v_u_280, (copy) v_u_398, (copy) v_u_1003
    v_u_991()
    local v1021 = v_u_1001.Visible
    if v1021 then
        v1021 = v_u_397.Visible
    end
    v_u_1002.Visible = v1021
    if v1021 then
        local v1022 = v_u_280.AbsoluteSize
        local v1023 = v_u_397.Size.X.Offset
        local v1024 = v_u_397.Size.Y.Offset
        local v1025 = v1023 + 12 + 236
        local v1026 = v_u_398.Scale
        if v1022.X > 0 then
            local v1027 = (v1022.X - 24) / v1025
            v1026 = math.min(v1026, v1027)
        end
        local v1028 = math.max(v1026, 0.3)
        v_u_398.Scale = v1028
        v_u_1003.Scale = v1028
        local v1029 = -v1025 * v1028 / 2
        v_u_397.Position = UDim2.new(0.5, v1029 + v1023 * v1028 / 2, 0, v_u_409.panelY)
        v_u_1002.Position = UDim2.new(0.5, v1029 + (v1023 + 12) * v1028, 0, v_u_409.panelY - v1024 * v1028 / 2)
    else
        v_u_397.Position = UDim2.new(0.5, 0, 0, v_u_409.panelY)
    end
end
v_u_280:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    -- upvalues: (copy) v_u_1030
    task.defer(v_u_1030)
end)
v_u_1012.Activated:Connect(function()
    -- upvalues: (copy) v_u_999, (copy) v_u_208, (copy) v_u_10
    v_u_999:PromptGamePassPurchase(v_u_208, v_u_10.PrivateServerPlusGamePass)
end)
v1014.Activated:Connect(function() -- name: closePreview
    -- upvalues: (copy) v_u_1001, (copy) v_u_397, (copy) v_u_1030
    v_u_1001.Visible = false
    v_u_397.Visible = false
    v_u_1030()
end)
local function v1033() -- name: refreshPlus
    -- upvalues: (copy) v_u_9, (copy) v_u_208, (copy) v_u_993, (copy) v_u_13, (copy) v_u_996, (copy) v_u_992, (copy) v_u_995, (copy) v_u_998, (copy) v_u_1001, (copy) v_u_1030
    local v1031 = v_u_9:GetAttribute("HP_PrivateServer") == true
    local v1032
    if v1031 then
        v1032 = v_u_9:GetAttribute("HP_PrivateOwnerId") == v_u_208.UserId
    else
        v1032 = v1031
    end
    v_u_993.Enabled = v1032 or v_u_208:GetAttribute("HP_Admin") == true
    v_u_13.move(v_u_996, (v1031 and v_u_992.x[1] or v_u_992.gameModeX) - v_u_992.gap - v_u_995)
    v_u_998.Visible = false
    if (v_u_208:GetAttribute("HP_Admin") == true and true or v_u_208:GetAttribute("HP_PrivateAdmin") == true) and v_u_1001.Visible then
        v_u_1001.Visible = false
        v_u_1030()
    end
end
v_u_9:GetAttributeChangedSignal("HP_PrivateServer"):Connect(v1033)
v_u_9:GetAttributeChangedSignal("HP_PrivateOwnerId"):Connect(v1033)
v_u_208:GetAttributeChangedSignal("HP_Admin"):Connect(v1033)
v_u_208:GetAttributeChangedSignal("HP_PrivateAdmin"):Connect(v1033)
v1033()
v_u_996.Activated:Connect(function()
    -- upvalues: (copy) v_u_208, (copy) v_u_1001, (copy) v_u_397, (copy) v_u_1030, (copy) v_u_1020
    if v_u_208:GetAttribute("HP_Admin") == true and true or v_u_208:GetAttribute("HP_PrivateAdmin") == true then
        v_u_1001.Visible = false
        v_u_397.Visible = not v_u_397.Visible
        v_u_1030()
        return
    elseif v_u_397.Visible then
        v_u_1001.Visible = false
        v_u_397.Visible = false
        v_u_1030()
    else
        v_u_1001.Visible = true
        v_u_397.CanvasPosition = Vector2.zero
        v_u_397.Visible = true
        v_u_1030()
        task.spawn(v_u_1020)
    end
end)
v_u_996.MouseEnter:Connect(function()
    -- upvalues: (copy) v_u_8, (copy) v_u_997
    v_u_8:Create(v_u_997, TweenInfo.new(0.15), {
        ["Scale"] = 1.07
    }):Play()
end)
v_u_996.MouseLeave:Connect(function()
    -- upvalues: (copy) v_u_8, (copy) v_u_997
    v_u_8:Create(v_u_997, TweenInfo.new(0.15), {
        ["Scale"] = 1
    }):Play()
end)
local function v_u_1039(p1034) -- name: onHit
    -- upvalues: (copy) v_u_14, (copy) v_u_9, (ref) v_u_513
    v_u_14.Hit:FireServer(p1034.part, p1034.target, p1034.velocity)
    local v1035 = v_u_9:FindFirstChild("HP_PunchPredict")
    if v1035 then
        v1035:Fire(p1034)
    end
    local v1036 = v_u_513
    local v1037 = p1034.velocity.Magnitude / 120
    local v1038 = math.clamp(v1037, 0.05, 0.35)
    v_u_513 = math.max(v1036, v1038)
end
local function v1060(p1040) -- name: attach
    -- upvalues: (ref) v_u_514, (copy) v_u_208, (copy) v_u_1039, (copy) v_u_14, (ref) v_u_229, (copy) v_u_15, (copy) v_u_50, (copy) v_u_12, (ref) v_u_212, (ref) v_u_215, (ref) v_u_219, (ref) v_u_266, (ref) v_u_267, (ref) v_u_269, (ref) v_u_230, (ref) v_u_268, (ref) v_u_270
    if v_u_514 then
        v_u_514:destroy()
        v_u_514 = nil
    end
    while p1040.Parent and not p1040:GetAttribute("HP_Ready") do
        task.wait()
    end
    if not p1040.Parent or v_u_208.Character ~= p1040 then
        return
    end
    local v1056 = {
        ["onHit"] = nil,
        ["airControl"] = true,
        ["airSpinMult"] = nil,
        ["onGrab"] = nil,
        ["onRelease"] = nil,
        ["onBodyHit"] = nil,
        ["onFootstep"] = nil,
        ["onHit"] = v_u_1039,
        ["airSpinMult"] = function() -- name: airSpinMult
            -- upvalues: (ref) v_u_208
            local v1041 = v_u_208:GetAttribute("Pref_AirSpin")
            return type(v1041) == "number" and v1041 and v1041 or 1
        end,
        ["onGrab"] = function(p1042, p1043, p1044, p1045, p1046) -- name: onGrab
            -- upvalues: (ref) v_u_14
            v_u_14.Grab:FireServer(p1042, p1043, p1044, p1045, p1046)
        end,
        ["onRelease"] = function(p1047) -- name: onRelease
            -- upvalues: (ref) v_u_229, (ref) v_u_14
            v_u_229[p1047] = nil
            v_u_14.Grab:FireServer(p1047, nil)
        end,
        ["onBodyHit"] = function(p1048, p1049, p1050, p1051, p1052, p1053) -- name: onBodyHit
            -- upvalues: (ref) v_u_15
            v_u_15:FireServer(p1048, p1049, p1050, p1051, p1052, p1053)
        end,
        ["onFootstep"] = function(p1054, p1055) -- name: onFootstep
            -- upvalues: (ref) v_u_50, (ref) v_u_14
            v_u_50(p1054, p1055)
            v_u_14.Footstep:FireServer(p1054, p1055)
        end
    }
    local v1057 = nil
    local v1058 = nil
    for _ = 1, 20 do
        local v1059 = v_u_12.new
        v1057, v1058 = pcall(v1059, p1040, v1056)
        if v1057 or (not p1040.Parent or v_u_208.Character ~= p1040) then
            break
        end
        task.wait(0.5)
    end
    if v1057 then
        if v_u_208.Character == p1040 then
            v_u_514 = v1058
            v_u_212 = v_u_514.yaw
            v_u_215 = p1040.UpperTorso.Position
            v_u_219 = nil
            v_u_266 = 0
            v_u_267 = 0
            v_u_269 = false
            v_u_229 = {}
            v_u_230 = nil
            v_u_268 = 0
            v_u_270 = false
        else
            v1058:destroy()
        end
    else
        if p1040.Parent and v_u_208.Character == p1040 then
            warn("[HalfPunch] controller not created: " .. tostring(v1058))
        end
        return
    end
end
v_u_208.CharacterAdded:Connect(v1060)
if v_u_208.Character then
    task.spawn(v1060, v_u_208.Character)
end
v_u_14.Impulse.OnClientEvent:Connect(function(p1061, p1062, p1063, p1064, p1065, p1066, p1067)
    -- upvalues: (ref) v_u_514, (copy) v_u_11, (ref) v_u_513
    if v_u_514 and (typeof(p1062) == "Vector3" and (typeof(p1061) == "Instance" and (p1061:IsA("BasePart") and not p1061:IsDescendantOf(v_u_514.char)))) then
        if typeof(p1067) == "Vector3" then
            p1061:ApplyImpulseAtPosition(p1062, p1061.CFrame:PointToWorldSpace(p1067))
        else
            p1061:ApplyImpulse(p1062)
        end
        local v1068
        if typeof(p1066) == "Vector3" then
            v1068 = v_u_11.characterFromPart(p1061)
        else
            v1068 = false
        end
        if v1068 then
            for _, v1069 in ipairs(v_u_11.BodyParts) do
                local v1070 = v1068:FindFirstChild(v1069)
                if not v1070 then
                    continue
                end
                v1070.AssemblyLinearVelocity = v1070.AssemblyLinearVelocity + p1066
            end
        end
    elseif v_u_514 and typeof(p1062) == "Vector3" then
        v_u_514:receiveHit(p1061, p1062, typeof(p1063) == "number" and p1063 and p1063 or 0, p1065, typeof(p1066) == "Vector3" and p1066 and p1066 or nil, p1067)
        local v1071 = v_u_513 + (typeof(p1064) == "number" and p1064 and p1064 or 0.3)
        v_u_513 = math.clamp(v1071, 0, 1)
    end
end)
local v_u_1072 = RaycastParams.new()
v_u_1072.FilterType = Enum.RaycastFilterType.Exclude
local v_u_1080 = {
    ["dropAt"] = 0,
    ["lib"] = nil,
    ["lib"] = require(v_u_9:WaitForChild("Weapons")),
    ["twoHands"] = function(p1073) -- name: twoHands
        local v1074 = p1073 and (p1073.kind == "prop" and (p1073.model and p1073.model:GetAttribute("HP_Weapon")))
        if v1074 then
            v1074 = (p1073.model:GetAttribute("HP_WeaponHands") or 1) >= 2
        end
        return v1074
    end,
    ["pickup"] = function(p1075, p1076) -- name: pickup
        -- upvalues: (copy) v_u_1080, (ref) v_u_514, (ref) v_u_229
        local v1077 = p1075.PrimaryPart
        local v1078 = v_u_1080.lib.hands(p1075) >= 2 and { "Left", "Right" } or { p1076 }
        v_u_514.forceGrip = v_u_514.forceGrip or {}
        for _, v1079 in ipairs(v1078) do
            if v_u_514.grab[v1079] and v_u_514.grab[v1079].part ~= v1077 then
                v_u_514:_release(v1079)
            end
            v_u_229[v1079] = os.clock()
            v_u_514.forceGrip[v1079] = {
                ["part"] = v1077,
                ["t"] = os.clock()
            }
        end
    end
}
local function v_u_1085(p1081) -- name: toggleGrab
    -- upvalues: (ref) v_u_229, (copy) v_u_208, (ref) v_u_514, (copy) v_u_1080
    if v_u_229[p1081] == nil and v_u_208:GetAttribute("HP_GrabUnlocked") ~= true then
        v_u_208:SetAttribute("HP_GrabDenied", os.clock())
        return
    elseif v_u_229[p1081] == nil and (v_u_514 and v_u_1080.lib.nearest(v_u_514.char)) then
        v_u_1080.pickup(v_u_1080.lib.nearest(v_u_514.char), p1081)
    else
        local v1082 = v_u_229
        local v1083
        if v_u_229[p1081] == nil then
            v1083 = os.clock() or nil
        else
            v1083 = nil
        end
        v1082[p1081] = v1083
        if v_u_229[p1081] == nil and (v_u_514 and v_u_1080.twoHands(v_u_514.grab[p1081])) then
            local v1084 = v_u_229
            v_u_229.Left = nil
            v1084.Right = nil
            v_u_1080.dropAt = os.clock()
        end
    end
end
v_u_1080.event = Instance.new("BindableEvent")
v_u_1080.event.Name = "HP_WeaponPickup"
v_u_1080.event.Event:Connect(function(p1086)
    -- upvalues: (copy) v_u_1085
    if p1086 == "Left" or p1086 == "Right" then
        v_u_1085(p1086)
    end
end)
v_u_1080.event.Parent = script
local v_u_1087 = Enum.KeyCode.V
local v_u_1088 = false
local v_u_1089 = Instance.new("ScreenGui")
v_u_1089.Name = "HP_MouseKeyHint"
v_u_1089.ResetOnSpawn = false
v_u_1089.IgnoreGuiInset = true
v_u_1089.DisplayOrder = 5
v_u_1089.Parent = v_u_208:WaitForChild("PlayerGui")
local v_u_1090 = Instance.new("TextLabel")
v_u_1090.Name = "VHint"
v_u_1090.BackgroundTransparency = 1
v_u_1090.AnchorPoint = Vector2.new(0.5, 0)
v_u_1090.Size = UDim2.fromOffset(60, 14)
v_u_1090.FontFace = Font.new("rbxasset://fonts/families/Merriweather.json", Enum.FontWeight.Bold)
v_u_1090.TextSize = 13
v_u_1090.TextColor3 = Color3.fromRGB(255, 235, 190)
v_u_1090.TextStrokeTransparency = 0.2
v_u_1090.Text = "[" .. v327(v_u_1087) .. "]"
v_u_1090.Visible = false
v_u_1090.Parent = v_u_1089
local v_u_1091 = {
    { "GameModeUI", "OpenButton" },
    { "AuraUI", "OpenButton" },
    { "SettingsUI", "OpenButton" },
    { "UpgradeUI", "OpenButton" },
    { "ShopUI", "OpenButton" },
    { "HP_PrivatePlus", "PlusButton" }
}
local function v_u_1094(p1092) -- name: shownGui
    while p1092 and p1092:IsA("GuiObject") do
        if not p1092.Visible then
            return false
        end
        p1092 = p1092.Parent
    end
    local v1093 = p1092 ~= nil and p1092:IsA("ScreenGui")
    if v1093 then
        v1093 = p1092.Enabled
    end
    return v1093
end
local v_u_1095 = 0
v5.Heartbeat:Connect(function()
    -- upvalues: (ref) v_u_1095, (copy) v_u_1091, (copy) v_u_208, (copy) v_u_1094, (copy) v_u_1090, (ref) v_u_271, (ref) v_u_274, (copy) v_u_1089
    local v1096 = os.clock()
    if v1096 >= v_u_1095 then
        v_u_1095 = v1096 + 0.25
        local v1097 = (1 / 0)
        local v1098 = (-1 / 0)
        local v1099 = (-1 / 0)
        for _, v1100 in ipairs(v_u_1091) do
            local v1101 = v_u_208.PlayerGui:FindFirstChild(v1100[1])
            if v1101 then
                v1101 = v1101:FindFirstChild(v1100[2], true)
            end
            if not (v1101 and v_u_1094(v1101)) then
                continue
            end
            local v1102 = v1101.AbsolutePosition
            local v1103 = v1101.AbsoluteSize
            local v1104 = v1102.X
            v1097 = math.min(v1097, v1104)
            local v1105 = v1102.X + v1103.X
            v1098 = math.max(v1098, v1105)
            local v1106 = v1102.Y + v1103.Y
            v1099 = math.max(v1099, v1106)
        end
        local v1107 = v_u_1090
        local v1108 = v1097 < v1098 and not v_u_271
        if v1108 then
            v1108 = not v_u_274
        end
        v1107.Visible = v1108
        if v_u_1090.Visible then
            local v1109 = v_u_1089.AbsolutePosition
            local v1110 = v_u_1090
            local v1111 = UDim2.fromOffset
            local v1112 = (v1097 + v1098) / 2 - v1109.X
            local v1113 = math.round(v1112)
            local v1114 = v1099 - v1109.Y
            v1110.Position = v1111(v1113, (math.round(v1114)))
        end
    end
end)
v_u_2.InputBegan:Connect(function(p1115, p1116)
    -- upvalues: (copy) v_u_1087, (ref) v_u_1088, (ref) v_u_514, (ref) v_u_217, (ref) v_u_218, (ref) v_u_219, (copy) v_u_322, (ref) v_u_228, (ref) v_u_269, (copy) v_u_1085, (copy) v_u_10, (copy) v_u_14, (ref) v_u_272, (copy) v_u_265
    if p1116 then
        return
    elseif p1115.KeyCode == v_u_1087 then
        v_u_1088 = not v_u_1088
        return
    elseif v_u_1088 and (p1115.UserInputType == Enum.UserInputType.MouseButton1 or p1115.UserInputType == Enum.UserInputType.MouseButton2) then
        return
    elseif (p1115.KeyCode == Enum.KeyCode.R or p1115.KeyCode == Enum.KeyCode.ButtonR3) and (v_u_514 and v_u_514.char:GetAttribute("HP_Pistol") == true) then
        return
    elseif p1115.KeyCode == Enum.KeyCode.R or p1115.KeyCode == Enum.KeyCode.ButtonR3 then
        v_u_217 = not v_u_217
        v_u_218 = os.clock()
        v_u_219 = nil
        return
    elseif p1115.KeyCode == Enum.KeyCode.H or p1115.KeyCode == Enum.KeyCode.DPadUp then
        v_u_322.Visible = not v_u_322.Visible
        return
    elseif p1115.KeyCode == Enum.KeyCode.X or (p1115.KeyCode == Enum.KeyCode.DPadLeft or p1115.KeyCode == Enum.KeyCode.DPadRight) then
        v_u_228 = not v_u_228
        return
    elseif p1115.KeyCode == Enum.KeyCode.LeftShift or (p1115.KeyCode == Enum.KeyCode.RightShift or p1115.KeyCode == Enum.KeyCode.ButtonL3) then
        v_u_269 = not v_u_269
        return
    elseif p1115.KeyCode == Enum.KeyCode.Q or (p1115.KeyCode == Enum.KeyCode.E or (p1115.KeyCode == Enum.KeyCode.ButtonL1 or p1115.KeyCode == Enum.KeyCode.ButtonR1)) then
        v_u_1085((p1115.KeyCode == Enum.KeyCode.Q or p1115.KeyCode == Enum.KeyCode.ButtonL1) and "Left" or "Right")
        return
    elseif (p1115.KeyCode == v_u_10.GiveUpKey or p1115.KeyCode == Enum.KeyCode.DPadDown) and (v_u_514 and v_u_514.char:GetAttribute("HP_Respawning")) then
        v_u_14.GiveUp:FireServer()
        return
    elseif p1115.KeyCode == Enum.KeyCode.DPadDown then
        v_u_272 = os.clock()
    elseif p1115.UserInputType == Enum.UserInputType.MouseButton1 or (p1115.UserInputType == Enum.UserInputType.MouseButton2 or (p1115.KeyCode == Enum.KeyCode.ButtonR2 or p1115.KeyCode == Enum.KeyCode.ButtonL2)) then
        local v1117 = (p1115.UserInputType == Enum.UserInputType.MouseButton1 and true or p1115.KeyCode == Enum.KeyCode.ButtonR2) == v_u_228 and "Left" or "Right"
        local v1118 = os.clock()
        if v_u_265[v1117] and (v1118 - v_u_265[v1117] < 0.3 and v_u_514) then
            v_u_514.input["thrust" .. v1117] = true
            v_u_265[v1117] = nil
            return
        end
        v_u_265[v1117] = v1118
    end
end)
v_u_2.InputEnded:Connect(function(p1119)
    -- upvalues: (ref) v_u_272
    if p1119.KeyCode == Enum.KeyCode.DPadDown then
        v_u_272 = nil
    end
end)
local function v_u_1120() -- name: menuOpen
    -- upvalues: (copy) v_u_397, (copy) v_u_208
    return v_u_397.Visible or ((v_u_208:GetAttribute("HP_MenuOpen") == true or (v_u_208:GetAttribute("HP_SettingsOpen") == true or (v_u_208:GetAttribute("HP_AuraOpen") == true or (v_u_208:GetAttribute("HP_GameModeOpen") == true or (v_u_208:GetAttribute("HP_ShopOpen") == true or v_u_208:GetAttribute("HP_VoteOpen") == true))))) and true or v_u_208:GetAttribute("HP_TutorialOpen") == true)
end
local v_u_1121 = false
v_u_2.InputBegan:Connect(function(p1122)
    -- upvalues: (copy) v_u_1120, (ref) v_u_273, (copy) v_u_208, (copy) v_u_3
    if not v_u_1120() then
        if p1122.KeyCode == Enum.KeyCode.ButtonSelect then
            v_u_273 = not v_u_273
        else
            if p1122.KeyCode ~= Enum.KeyCode.ButtonB or not v_u_273 then
                return
            end
            v_u_273 = false
        end
        task.defer(function()
            -- upvalues: (ref) v_u_208, (ref) v_u_3, (ref) v_u_273
            local v1123 = v_u_208.PlayerGui:FindFirstChild("UpgradeUI")
            v_u_3.SelectedObject = v_u_273 and (v1123 and v1123:FindFirstChild("OpenButton")) or nil
        end)
    end
end)
v_u_3:GetPropertyChangedSignal("SelectedObject"):Connect(function()
    -- upvalues: (copy) v_u_3, (ref) v_u_273
    if not v_u_3.SelectedObject then
        v_u_273 = false
    end
end)
local v_u_1124 = Color3.fromRGB(235, 230, 220)
local v_u_1125 = {}
local v_u_1126 = {}
local v_u_1127 = Vector2.zero
local v_u_1128 = Vector2.zero
local v_u_1129 = nil
local v_u_1130 = nil
local v_u_1131 = Vector2.zero
local v_u_1132 = Vector2.zero
local v1133 = Instance.new("ScreenGui")
v1133.Name = "HalfPunchTouch"
v1133.ResetOnSpawn = false
v1133.IgnoreGuiInset = true
v1133.Parent = v_u_208:WaitForChild("PlayerGui")
local v_u_1134 = Instance.new("Frame")
v_u_1134.BackgroundTransparency = 1
v_u_1134.Size = UDim2.fromScale(1, 1)
v_u_1134.Visible = false
v_u_1134.Parent = v1133
local v_u_1135 = {}
local function v_u_1147() -- name: fitTouchLayout
    -- upvalues: (copy) v_u_280, (copy) v_u_3, (copy) v_u_1135
    local v1136 = v_u_280.AbsoluteSize
    local v1137 = v1136.X
    local v1138 = v1136.Y
    local v1139 = math.min(v1137, v1138) / 420
    local v1140 = math.clamp(v1139, 0.75, 1.3)
    local v1141 = v_u_3.TopbarInset.Max.Y
    local v1142 = v_u_3:GetGuiInset().Y
    local v1143 = math.max(v1141, v1142)
    for _, v1144 in ipairs(v_u_1135) do
        if v1144.top then
            v1144.button.Position = UDim2.new(1, (v1144.x - 10) * v1140, 0, v1143 + v1144.y * v1140)
        else
            v1144.button.Position = UDim2.new(1, (v1144.x - 10) * v1140, 1, (v1144.y - 10) * v1140)
        end
        v1144.button.Size = UDim2.fromOffset((v1144.width or v1144.size) * v1140, v1144.size * v1140)
        local v1145 = v1144.button
        local v1146 = v1144.size * v1140 * v1144.textScale
        v1145.TextSize = math.floor(v1146)
    end
end
v_u_280:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_1147)
v_u_3:GetPropertyChangedSignal("TopbarInset"):Connect(v_u_1147)
local function v1157(p1148, p1149, p1150, p1151, p1152) -- name: touchButton
    -- upvalues: (copy) v_u_1135, (copy) v_u_1124, (copy) v_u_1134
    local v1153 = Instance.new("TextButton")
    v1153.AnchorPoint = Vector2.new(0.5, 0.5)
    local v1154 = {
        ["button"] = v1153,
        ["size"] = p1149,
        ["x"] = p1150,
        ["y"] = p1151,
        ["textScale"] = p1152 or 0.28
    }
    local v1155 = v_u_1135
    table.insert(v1155, v1154)
    v1153.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    v1153.BackgroundTransparency = 0.55
    v1153.AutoButtonColor = false
    v1153.Selectable = false
    v1153.Text = p1148
    v1153.Name = "HP_Touch_" .. p1148:gsub("%W", "")
    v1153.Font = Enum.Font.GothamBold
    v1153.TextColor3 = v_u_1124
    v1153.TextTransparency = 0.15
    v1153.Parent = v_u_1134
    Instance.new("UICorner", v1153).CornerRadius = UDim.new(1, 0)
    local v1156 = Instance.new("UIStroke")
    v1156.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v1156.Color = v_u_1124
    v1156.Thickness = 2
    v1156.Transparency = 0.6
    v1156.Parent = v1153
    return v1153, v1156, v1154
end
local function v_u_1160(p1158) -- name: freshTouch
    -- upvalues: (copy) v_u_1126, (ref) v_u_1129, (ref) v_u_1130, (copy) v_u_1125
    if p1158.UserInputType ~= Enum.UserInputType.Touch or p1158.UserInputState ~= Enum.UserInputState.Begin then
        return false
    end
    if v_u_1126[p1158] or (p1158 == v_u_1129 or p1158 == v_u_1130) then
        return false
    end
    for _, v1159 in pairs(v_u_1125) do
        if v1159 ~= p1158 then
            continue
        end
        return false
    end
    return true
end
local v_u_1161 = {}
local function v1166(p_u_1162, p1163, p1164) -- name: holdButton
    -- upvalues: (copy) v_u_1161, (copy) v_u_1125, (copy) v_u_1160
    v_u_1161[p_u_1162] = {
        ["button"] = p1163,
        ["stroke"] = p1164
    }
    p1163.InputBegan:Connect(function(p1165)
        -- upvalues: (ref) v_u_1125, (copy) p_u_1162, (ref) v_u_1160
        if not v_u_1125[p_u_1162] and v_u_1160(p1165) then
            v_u_1125[p_u_1162] = p1165
        end
    end)
end
v1166("Jump", v1157("JUMP", 70, -50, -50, 0.24))
local v_u_1167 = v_u_1130
local v_u_1168 = v_u_1088
local v_u_1169 = v_u_1129
local v_u_1170 = {}
for _, v1171 in ipairs({
    {
        "Both",
        "L+R",
        60,
        -122,
        -122
    },
    {
        "Right",
        "R",
        60,
        -40,
        -145
    },
    {
        "Left",
        "L",
        60,
        -145,
        -40
    }
}) do
    local v_u_1172 = v1171[1]
    local v1173, v1174 = v1157(v1171[2], v1171[3], v1171[4], v1171[5])
    v_u_1170[v_u_1172] = {
        ["button"] = v1173,
        ["stroke"] = v1174
    }
    v1173.InputBegan:Connect(function(p1175)
        -- upvalues: (copy) v_u_1125, (copy) v_u_1172, (copy) v_u_1160, (copy) v_u_1126, (copy) v_u_265, (ref) v_u_514
        if v_u_1125[v_u_1172] or not v_u_1160(p1175) then
            return
        else
            v_u_1125[v_u_1172] = p1175
            v_u_1126[p1175] = Vector2.new(p1175.Position.X, p1175.Position.Y)
            if v_u_1172 == "Both" then
                local v1176 = os.clock()
                if v_u_265.Left and (v1176 - v_u_265.Left < 0.3 and v_u_514) then
                    v_u_514.input.thrustLeft = true
                    v_u_265.Left = nil
                else
                    v_u_265.Left = v1176
                end
                local v1177 = os.clock()
                if v_u_265.Right and (v1177 - v_u_265.Right < 0.3 and v_u_514) then
                    v_u_514.input.thrustRight = true
                    v_u_265.Right = nil
                else
                    v_u_265.Right = v1177
                end
            else
                local v1178 = v_u_1172
                local v1179 = os.clock()
                if v_u_265[v1178] and (v1179 - v_u_265[v1178] < 0.3 and v_u_514) then
                    v_u_514.input["thrust" .. v1178] = true
                    v_u_265[v1178] = nil
                else
                    v_u_265[v1178] = v1179
                end
            end
        end
    end)
end
local v_u_1180 = {}
local v_u_1181 = {}
for _, v1182 in ipairs({
    {
        "Right",
        "GRAB\nR",
        -40,
        -222
    },
    {
        "Left",
        "GRAB\nL",
        -222,
        -40
    }
}) do
    local v_u_1183 = v1182[1]
    local v1184, v1185 = v1157(v1182[2], 46, v1182[3], v1182[4], 0.22)
    v_u_1180[v_u_1183] = v1185
    v_u_1181[v_u_1183] = {
        ["button"] = v1184,
        ["text"] = v1182[2]
    }
    v1184.Activated:Connect(function()
        -- upvalues: (copy) v_u_1085, (copy) v_u_1183
        v_u_1085(v_u_1183)
    end)
end
v1166("Kick", v1157("KICK", 46, -40, -278, 0.24))
local v_u_1186, v1187, v1188 = v1157("GIVE UP", 30, -38, 20, 0.36)
v1188.width = 86
v1188.top = true
v_u_1186.UICorner.CornerRadius = UDim.new(0.5, 0)
v1187.Color = Color3.fromRGB(190, 60, 50)
v1166("GiveUp", v_u_1186, v1187)
local v_u_1189, v_u_1190, v1191 = v1157("SPRINT", 30, -38, 56, 0.36)
v1191.width = 86
v1191.top = true
v_u_1189.UICorner.CornerRadius = UDim.new(0.5, 0)
v_u_1189.Activated:Connect(function()
    -- upvalues: (ref) v_u_269
    v_u_269 = not v_u_269
end)
v_u_1186.InputBegan:Connect(function(p1192)
    -- upvalues: (copy) v_u_1125, (copy) v_u_1160, (ref) v_u_514, (copy) v_u_14
    if (v_u_1125.GiveUp == p1192 or v_u_1160(p1192)) and (v_u_514 and v_u_514.char:GetAttribute("HP_Respawning")) then
        v_u_14.GiveUp:FireServer()
    end
end)
v_u_1147()
local v_u_1193 = Instance.new("Frame")
v_u_1193.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_1193.Size = UDim2.fromOffset(110, 110)
v_u_1193.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
v_u_1193.BackgroundTransparency = 0.75
v_u_1193.Visible = false
v_u_1193.Parent = v_u_1134
Instance.new("UICorner", v_u_1193).CornerRadius = UDim.new(1, 0)
local v1194 = Instance.new("UIStroke")
v1194.Color = v_u_1124
v1194.Transparency = 0.7
v1194.Thickness = 2
v1194.Parent = v_u_1193
local v_u_1195 = Instance.new("Frame")
v_u_1195.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_1195.Position = UDim2.fromScale(0.5, 0.5)
v_u_1195.Size = UDim2.fromOffset(44, 44)
v_u_1195.BackgroundColor3 = v_u_1124
v_u_1195.BackgroundTransparency = 0.6
v_u_1195.Parent = v_u_1193
Instance.new("UICorner", v_u_1195).CornerRadius = UDim.new(1, 0)
v_u_2.TouchStarted:Connect(function(p1196, p1197)
    -- upvalues: (ref) v_u_274, (copy) v_u_280, (ref) v_u_1169, (ref) v_u_1131, (copy) v_u_1193, (copy) v_u_3, (copy) v_u_1195, (ref) v_u_1167, (copy) v_u_1126
    if not p1197 and v_u_274 then
        local v1198 = Vector2.new(p1196.Position.X, p1196.Position.Y)
        if v1198.X < v_u_280.AbsoluteSize.X * 0.5 then
            if v_u_1169 then
                return
            end
            v_u_1169 = p1196
            v_u_1131 = v1198
            v_u_1193.Position = UDim2.fromOffset(v1198.X, v1198.Y + v_u_3:GetGuiInset().Y)
            v_u_1195.Position = UDim2.fromScale(0.5, 0.5)
            v_u_1193.Visible = true
        else
            if v_u_1167 then
                return
            end
            v_u_1167 = p1196
        end
        v_u_1126[p1196] = v1198
    end
end)
v_u_2.TouchMoved:Connect(function(p1199)
    -- upvalues: (copy) v_u_1126, (ref) v_u_1169, (ref) v_u_1131, (ref) v_u_1132, (copy) v_u_1195, (ref) v_u_1167, (ref) v_u_1128, (ref) v_u_1127
    local v1200 = v_u_1126[p1199]
    if v1200 then
        local v1201 = Vector2.new(p1199.Position.X, p1199.Position.Y)
        v_u_1126[p1199] = v1201
        if p1199 == v_u_1169 then
            local v1202 = v1201 - v_u_1131
            if v1202.Magnitude > 55 then
                v1202 = v1202.Unit * 55
            end
            v_u_1132 = v1202 / 55
            v_u_1195.Position = UDim2.new(0.5, v1202.X, 0.5, v1202.Y)
            return
        elseif p1199 == v_u_1167 then
            v_u_1128 = v_u_1128 + (v1201 - v1200)
        else
            v_u_1127 = v_u_1127 + (v1201 - v1200)
        end
    else
        return
    end
end)
v_u_2.TouchEnded:Connect(function(p1203)
    -- upvalues: (copy) v_u_1126, (ref) v_u_1169, (ref) v_u_1132, (copy) v_u_1193, (ref) v_u_1167, (copy) v_u_1125
    v_u_1126[p1203] = nil
    if p1203 == v_u_1169 then
        v_u_1169 = nil
        v_u_1132 = Vector2.zero
        v_u_1193.Visible = false
    elseif p1203 == v_u_1167 then
        v_u_1167 = nil
    end
    for v1204, v1205 in pairs(v_u_1125) do
        if v1205 ~= p1203 then
            continue
        end
        v_u_1125[v1204] = nil
    end
end)
local function v_u_1223(p1206) -- name: updateTouchUI
    -- upvalues: (ref) v_u_274, (copy) v_u_208, (ref) v_u_1132, (copy) v_u_1125, (copy) v_u_1134, (copy) v_u_1147, (copy) v_u_1170, (copy) v_u_1161, (copy) v_u_1186, (ref) v_u_514, (copy) v_u_1180, (ref) v_u_229, (copy) v_u_1124, (ref) v_u_231, (copy) v_u_1181, (ref) v_u_232, (copy) v_u_1190, (ref) v_u_269, (copy) v_u_1189
    local v1207 = v_u_274 and not p1206
    if v1207 then
        v1207 = v_u_208:GetAttribute("HP_KartTouch") ~= true
    end
    local v1208
    if v1207 then
        local v1209 = v_u_1132.X
        local v1210 = v_u_1132.Y
        local v1211 = v_u_1125.Jump and 1 or 0
        v1208 = Vector3.new(v1209, v1210, v1211) or Vector3.new(0, 0, 0)
    else
        v1208 = Vector3.new(0, 0, 0)
    end
    if v_u_208:GetAttribute("HP_TouchDrive") ~= v1208 then
        v_u_208:SetAttribute("HP_TouchDrive", v1208)
    end
    local v1212
    if v1207 then
        v1212 = v_u_1125.Right ~= nil and true or v_u_1125.Both ~= nil
    else
        v1212 = v1207
    end
    if v_u_208:GetAttribute("HP_TouchArmRight") ~= v1212 then
        v_u_208:SetAttribute("HP_TouchArmRight", v1212)
    end
    if v1207 ~= v_u_1134.Visible then
        v_u_1134.Visible = v1207
        if v1207 then
            v_u_1147()
        end
    end
    if v1207 then
        local v1213 = { v_u_1170, v_u_1161 }
        for _, v1214 in ipairs(v1213) do
            for v1215, v1216 in pairs(v1214) do
                local v1217 = v_u_1125[v1215] ~= nil
                v1216.button.BackgroundTransparency = v1217 and 0.3 or 0.55
                v1216.stroke.Transparency = v1217 and 0.15 or 0.6
            end
        end
        v_u_1186.Text = v_u_514 and v_u_514.char:GetAttribute("HP_Respawning") and "RESPAWN" or "GIVE UP"
        v_u_1161.Jump.button.Text = v_u_514 and v_u_514.char:GetAttribute("HP_Driving") == true and "BRAKE" or "JUMP"
        for v1218, v1219 in pairs(v_u_1180) do
            local v1220 = v_u_229[v1218] ~= nil
            v1219.Color = v1220 and Color3.fromRGB(255, 205, 90) or v_u_1124
            v1219.Transparency = v1220 and 0.1 or 0.6
        end
        local v1221 = v_u_231 - os.clock()
        for _, v1222 in pairs(v_u_1181) do
            v1222.button.Text = v_u_232 or (v1221 > 0 and string.format("%.1f", v1221) or v1222.text)
            v1222.button.TextColor3 = (v_u_232 or v1221 > 0) and Color3.new(1, 1, 1) or v_u_1124
        end
        v_u_1190.Color = v_u_269 and Color3.fromRGB(255, 205, 90) or v_u_1124
        v_u_1190.Transparency = v_u_269 and 0.1 or 0.6
        v_u_1189.BackgroundTransparency = v_u_269 and 0.3 or 0.55
    end
end
v_u_2.InputChanged:Connect(function(p1224, p1225)
    -- upvalues: (copy) v_u_208, (ref) v_u_214
    if p1224.UserInputType == Enum.UserInputType.MouseWheel and not p1225 then
        local v1226 = p1224.Position.Z
        if v_u_208:GetAttribute("HP_FirstPerson") == true then
            if v1226 < 0 then
                v_u_208:SetAttribute("HP_FirstPerson", false)
                v_u_214 = 3.5
                return
            end
        else
            if v1226 > 0 and v_u_214 <= 3.501 then
                v_u_208:SetAttribute("HP_FirstPerson", true)
                return
            end
            local v1227 = v_u_214 - v1226 * 1.2
            v_u_214 = math.clamp(v1227, 3.5, 18)
        end
    end
end)
local function v_u_1229(...) -- name: keyDown
    -- upvalues: (copy) v_u_2
    if v_u_2:GetFocusedTextBox() then
        return false
    end
    for _, v1228 in ipairs({ ... }) do
        if not v_u_2:IsKeyDown(v1228) then
            continue
        end
        return true
    end
    return false
end
local function v_u_1231(...) -- name: padDown
    -- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_210
    if v_u_3.SelectedObject then
        return false
    end
    for _, v1230 in ipairs({ ... }) do
        if not v_u_2:IsGamepadButtonDown(v_u_210, v1230) then
            continue
        end
        return true
    end
    return false
end
local function v_u_1245() -- name: padAxes
    -- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_210
    local v1232 = Vector2.zero
    local v1233 = Vector2.zero
    local v1234 = 0
    local v1235 = 0
    if v_u_3.SelectedObject or not v_u_2:GetGamepadConnected(v_u_210) then
        return v1232, v1233, v1234, v1235
    end
    for _, v1236 in ipairs(v_u_2:GetGamepadState(v_u_210)) do
        if v1236.KeyCode == Enum.KeyCode.Thumbstick1 then
            local v1237 = Vector2.new(v1236.Position.X, v1236.Position.Y)
            local v1238 = v1237.Magnitude
            if v1238 < 0.15 then
                v1232 = Vector2.zero
            else
                local v1239 = v1237.Unit
                local v1240 = (v1238 - 0.15) / 0.85
                v1232 = v1239 * math.min(1, v1240)
            end
        elseif v1236.KeyCode == Enum.KeyCode.Thumbstick2 then
            local v1241 = Vector2.new(v1236.Position.X, v1236.Position.Y)
            local v1242 = v1241.Magnitude
            if v1242 < 0.15 then
                v1233 = Vector2.zero
            else
                local v1243 = v1241.Unit
                local v1244 = (v1242 - 0.15) / 0.85
                v1233 = v1243 * math.min(1, v1244)
            end
        elseif v1236.KeyCode == Enum.KeyCode.ButtonL2 then
            v1234 = v1236.Position.Z
        else
            if v1236.KeyCode ~= Enum.KeyCode.ButtonR2 then
                continue
            end
            v1235 = v1236.Position.Z
        end
    end
    return v1232, v1233, v1234, v1235
end
local function v_u_1262() -- name: frontOpponent
    -- upvalues: (ref) v_u_514, (copy) v_u_209, (copy) v_u_7, (copy) v_u_11, (copy) v_u_1072
    if not v_u_514 then
        return nil
    end
    local v1246 = v_u_514.parts.UpperTorso.Position
    local v1247 = v_u_209.CFrame.LookVector
    local v1248 = v1247.X
    local v1249 = v1247.Z
    local v1250 = Vector3.new(v1248, 0, v1249).Unit
    local v1251 = 0.35
    local v1252 = nil
    for _, v1253 in ipairs(v_u_7:GetTagged(v_u_11.Tag)) do
        if v1253 == v_u_514.char then
            continue
        end
        local v1254 = v1253:FindFirstChildOfClass("Humanoid")
        if v1254 then
            v1254 = v1254.Health > 0
        end
        if not v1254 or (not v1253:FindFirstChild("UpperTorso") or (v_u_514.climbing[v1253] or 0) > os.clock()) then
            continue
        end
        local v1255 = v1253.UpperTorso.Position - v1246
        local v1256 = v1255.X
        local v1257 = v1255.Z
        local v1258 = Vector3.new(v1256, 0, v1257)
        if v1255.Magnitude >= 25 or v1258.Magnitude <= 0.1 then
            continue
        end
        local v1259 = v1258.Unit:Dot(v1250)
        if v1251 >= v1259 then
            continue
        end
        local v1260 = v_u_514.parts.Head.Position
        local v1261 = v1253.UpperTorso.Position
        v_u_1072.FilterDescendantsInstances = v_u_7:GetTagged(v_u_11.Tag)
        if workspace:Raycast(v1260, v1261 - v1260, v_u_1072) ~= nil then
            continue
        end
        v1252 = v1253
        v1251 = v1259
    end
    return v1252
end
local v_u_1263 = RaycastParams.new()
v_u_1263.FilterType = Enum.RaycastFilterType.Exclude
v5:BindToRenderStep("HalfPunch", Enum.RenderPriority.Camera.Value + 1, function(p1264)
    -- upvalues: (ref) v_u_514, (copy) v_u_318, (copy) v_u_319, (copy) v_u_312, (copy) v_u_313, (copy) v_u_314, (copy) v_u_315, (ref) v_u_275, (copy) v_u_4, (copy) v_u_210, (copy) v_u_1120, (ref) v_u_1121, (ref) v_u_1168, (copy) v_u_208, (copy) v_u_2, (copy) v_u_209, (copy) v_u_1223, (ref) v_u_274, (copy) v_u_1245, (ref) v_u_1128, (ref) v_u_1127, (ref) v_u_228, (copy) v_u_1125, (copy) v_u_1080, (copy) v_u_1229, (copy) v_u_1231, (ref) v_u_217, (ref) v_u_219, (copy) v_u_1072, (copy) v_u_7, (copy) v_u_11, (ref) v_u_220, (ref) v_u_221, (ref) v_u_1262, (ref) v_u_271, (copy) v_u_10, (ref) v_u_212, (ref) v_u_213, (ref) v_u_222, (ref) v_u_223, (copy) v_u_320, (ref) v_u_216, (ref) v_u_1132, (ref) v_u_269, (ref) v_u_231, (ref) v_u_230, (ref) v_u_229, (ref) v_u_233, (copy) v_u_243, (ref) v_u_232, (ref) v_u_215, (ref) v_u_214, (copy) v_u_1263, (ref) v_u_513, (ref) v_u_266, (ref) v_u_267, (copy) v_u_297, (copy) v_u_298, (copy) v_u_296, (copy) v_u_299, (copy) v_u_301, (copy) v_u_311, (copy) v_u_711, (ref) v_u_515, (copy) v_u_409, (ref) v_u_272, (ref) v_u_270, (ref) v_u_268, (copy) v_u_14, (copy) v_u_316, (ref) v_u_218
    if not v_u_514 or v_u_514.destroyed then
        v_u_318.Visible = false
        v_u_319.Visible = false
        v_u_312.Text = ""
        v_u_313.Text = ""
        v_u_314.Text = ""
        v_u_315.Visible = false
        local v1265 = 0 - v_u_275
        if math.abs(v1265) >= 0.02 or v_u_275 > 0 then
            v_u_275 = 0
            local v_u_1266 = 0
            local function v1267()
                -- upvalues: (ref) v_u_4, (ref) v_u_210, (copy) v_u_1266
                v_u_4:SetMotor(v_u_210, Enum.VibrationMotor.Large, v_u_1266)
                v_u_4:SetMotor(v_u_210, Enum.VibrationMotor.Small, v_u_1266 * 0.6)
            end
            pcall(v1267)
        end
    end
    local v1268 = v_u_514.input
    local v1269 = v_u_514.char
    local v1270 = v_u_1120()
    if v_u_1121 and not v1270 then
        v_u_1168 = false
    end
    v_u_1121 = v1270
    local v1271 = v1270 or v_u_1168
    v_u_2.MouseBehavior = (v1271 or v_u_208:GetAttribute("HP_KartTouch") == true) and Enum.MouseBehavior.Default or Enum.MouseBehavior.LockCenter
    v_u_2.MouseIconEnabled = v1271
    v_u_209.CameraType = Enum.CameraType.Scriptable
    v_u_1223(v1271)
    local v1272 = not v1271
    if v1272 then
        v1272 = not v_u_274
    end
    local v1273 = v1272 and v_u_2:GetMouseDelta() or Vector2.zero
    local v1274 = Vector2.zero
    local v1275 = Vector2.zero
    local v1276, v1277
    if v1271 then
        v1276 = 0
        v1277 = 0
    else
        v1274, v1275, v1276, v1277 = v_u_1245()
    end
    local v1278 = v_u_1128 * 2.2
    if v1271 then
        v1278 = Vector2.zero
    else
        v1273 = v1273 + v_u_1127 * 2.4
    end
    local v1279 = Vector2.zero
    local v1280 = Vector2.zero
    v_u_1127 = v1279
    v_u_1128 = v1280
    local v1281 = not v1271
    if v1281 then
        v1281 = v1272 and v_u_2:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) or v1277 > 0.3
    end
    local v1282 = not v1271
    if v1282 then
        v1282 = v1272 and v_u_2:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) or v1276 > 0.3
    end
    if not v_u_228 then
        local v1283 = v1281
        v1281 = v1282
        v1282 = v1283
    end
    if not v1271 then
        v1282 = v1282 or (v_u_1125.Right ~= nil and true or v_u_1125.Both ~= nil)
        v1281 = v1281 or (v_u_1125.Left ~= nil and true or v_u_1125.Both ~= nil)
    end
    local v1284 = v_u_514.grab.Left
    local v1285 = v_u_514.grab.Right
    if v1284 and (v1285 and (v1284.model == v1285.model and v_u_1080.twoHands(v1284))) then
        v1282 = v1282 or v1281
        v1281 = v1282
    end
    local v1286
    if v1269:GetAttribute("HP_Driving") == true then
        v1286 = v1269:FindFirstChild("HP_DrivingCar")
    else
        v1286 = false
    end
    if v1286 then
        v1286 = v1286.Value
    end
    local v1287
    if v1286 then
        v1287 = v1286.PrimaryPart
    else
        v1287 = v1286
    end
    if v1287 then
        v1282 = false
        v1281 = false
    end
    local v1288 = v1282 or v1281
    local v1289 = v_u_1229(Enum.KeyCode.LeftAlt, Enum.KeyCode.RightAlt) or v_u_1231(Enum.KeyCode.ButtonY)
    local v1290 = os.clock()
    local v1291 = v_u_217
    if v1291 then
        if v1288 then
            v1291 = v_u_514.state == "standing"
        else
            v1291 = v1288
        end
    end
    if v_u_219 then
        local v1292 = v_u_219.Parent
        if v1292 then
            v1292 = v_u_219:FindFirstChild("UpperTorso")
        end
        if v1291 and v1292 then
            local v1293 = v_u_219:FindFirstChildOfClass("Humanoid")
            if v1293 then
                v1293 = v1293.Health > 0
            end
            if v1293 and ((v1292.Position - v_u_514.parts.UpperTorso.Position).Magnitude <= 32 and v1290 >= (v_u_514.climbing[v_u_219] or 0)) then
                local v1294 = v_u_219
                local v1295 = v_u_514.parts.Head.Position
                local v1296 = v1294.UpperTorso.Position
                v_u_1072.FilterDescendantsInstances = v_u_7:GetTagged(v_u_11.Tag)
                if workspace:Raycast(v1295, v1296 - v1295, v_u_1072) == nil then
                    v_u_220 = nil
                else
                    v_u_220 = v_u_220 or v1290
                    if v1290 - v_u_220 > 1 then
                        v_u_219 = nil
                    end
                end
            else
                v_u_219 = nil
            end
        else
            v_u_219 = nil
        end
    end
    if not v_u_219 and (v1291 and v1290 - v_u_221 > 0.1) then
        v_u_221 = v1290
        v_u_219 = v_u_1262()
        v_u_220 = nil
    end
    local v1297 = v_u_219
    v1268.aimTarget = nil
    if v1288 and v_u_271 then
        local v1298 = v1289 and v_u_514.aimVec.Y / v_u_10.AimRadius or v1275.Y
        v1268.aimTarget = Vector2.new(v1275.X, v1298) * v_u_10.AimRadius
        v1268.aimDelta = v1268.aimDelta + v1275 * 500 * p1264
        if v1289 then
            v1268.thrustDelta = v1268.thrustDelta + v1275.Y * 600 * p1264
        end
        local v1299 = v1275.X
        if math.abs(v1299) > 0.85 and not v1297 then
            v_u_212 = v_u_212 - v1275.X * 650 * p1264 * 0.0045 * 0
        end
    elseif not v1288 then
        v1273 = v1273 + Vector2.new(v1275.X, -v1275.Y) * v1275.Magnitude * 650 * p1264
    end
    if not v1297 then
        v_u_212 = v_u_212 - v1278.X * 0.0045
    end
    local v1300 = v_u_213 - v1278.Y * 0.004
    v_u_213 = math.clamp(v1300, -1.1, 0.6)
    if v_u_222 and not v1288 then
        v_u_223 = v1290
    end
    v_u_222 = v1288
    if v1288 then
        local v1301 = v1289 and 0 or -v1273.Y
        v1268.aimDelta = v1268.aimDelta + Vector2.new(v1273.X, v1301) * 1
        if v1289 then
            v1268.thrustDelta = v1268.thrustDelta + -v1273.Y
        end
        local v1302 = v_u_514.aimVec.X
        if math.abs(v1302) > v_u_10.AimRadius * 0.85 and (v1273.X * v1302 > 0 and not v1297) then
            v_u_212 = v_u_212 - v1273.X * 0.0045 * 0
        end
    else
        local v1303 = (v1290 - v_u_223) / 0.4
        local v1304 = math.clamp(v1303, 0, 1)
        local v1305 = v1304 * 0.85 * v1304 * (3 - v1304 * 2) + 0.15
        if not v1297 then
            v_u_212 = v_u_212 - v1273.X * 0.0045 * v1305
        end
        local v1306 = v_u_213 - v1273.Y * 0.004 * v1305
        v_u_213 = math.clamp(v1306, -1.1, 0.6)
    end
    v_u_319.Visible = false
    if v1297 then
        local v1307 = v1297.UpperTorso.Position + Vector3.new(0, 0.5, 0)
        local v1308 = v1307 - v_u_514.parts.Head.Position
        local v1309 = v1308.X
        local v1310 = v1308.Z
        local v1311 = Vector3.new(v1309, 0, v1310).Magnitude
        if v1311 > 0.1 then
            local v1312 = (v1311 * v_u_10.CmPerStud - 10) / 90
            local v1313 = 1.5 * (0.1 + 3.9 * math.clamp(v1312, 0, 1)) * 2
            local v1314 = v_u_212
            local v1315 = -v1308.X
            local v1316 = -v1308.Z
            local v1317 = math.atan2(v1315, v1316)
            local v1318 = p1264 * v1313
            local v1319 = math.min(1, v1318)
            v_u_212 = v1314 + ((v1317 - v1314 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v1319
            local v1320 = v1308.Y
            local v1321 = math.max(v1311, 4)
            local v1322 = math.atan2(v1320, v1321) - 0.15
            local v1323 = math.clamp(v1322, -0.6, 0.35)
            local v1324 = v_u_213
            local v1325 = v1323 - v_u_213
            local v1326 = p1264 * 1.5 * 2
            v_u_213 = v1324 + v1325 * math.min(1, v1326)
        end
        local v1327, v1328 = v_u_209:WorldToViewportPoint(v1307)
        v_u_319.Visible = v1328
        v_u_319.Position = UDim2.fromOffset(v1327.X, v1327.Y)
        v_u_320.Transparency = v_u_219 and 0 or 0.25
    end
    if v1287 then
        if v1273.Magnitude > 0.5 or v1278.Magnitude > 0.5 then
            v_u_216 = v1290
        end
        local v1329 = v1287.CFrame.LookVector
        if v1290 - v_u_216 > 1.2 then
            local v1330 = v1329.X
            local v1331 = v1329.Z
            if Vector3.new(v1330, 0, v1331).Magnitude > 0.2 and v1287.AssemblyLinearVelocity.Magnitude > 3 then
                local v1332 = v_u_212
                local v1333 = -v1329.X
                local v1334 = -v1329.Z
                local v1335 = math.atan2(v1333, v1334)
                local v1336 = p1264 * 2.5
                local v1337 = math.min(1, v1336)
                v_u_212 = v1332 + ((v1335 - v1332 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v1337
            end
        end
    end
    local v1338 = CFrame.Angles(0, v_u_212, 0)
    local v1339 = 0
    local v1340 = 0
    if v_u_1229(Enum.KeyCode.W, Enum.KeyCode.Up) then
        v1339 = v1339 + 1
    end
    if v_u_1229(Enum.KeyCode.S, Enum.KeyCode.Down) then
        v1339 = v1339 - 1
    end
    if v_u_1229(Enum.KeyCode.D, Enum.KeyCode.Right) then
        v1340 = v1340 + 1
    end
    if v_u_1229(Enum.KeyCode.A, Enum.KeyCode.Left) then
        v1340 = v1340 - 1
    end
    local v1341 = v1339 + v1274.Y
    local v1342 = v1340 + v1274.X
    if not v1271 and v_u_1132.Magnitude > 0.2 then
        v1341 = v1341 - v_u_1132.Y
        v1342 = v1342 + v_u_1132.X
    end
    local v1343 = v1338.LookVector * v1341 + v1338.RightVector * v1342
    v1268.move = v1343.Magnitude > 0 and v1343.Unit or Vector3.new(0, 0, 0)
    v1268.yaw = v_u_212
    v1268.guardLeft = v1281
    v1268.guardRight = v1282
    v1268.thrustMode = v1289
    v1268.sprint = v_u_269
    v1268.crouch = v_u_1229(Enum.KeyCode.LeftControl) or v_u_1231(Enum.KeyCode.ButtonB)
    local v1344
    if v_u_1229(Enum.KeyCode.Space) or v_u_1231(Enum.KeyCode.ButtonA) then
        v1344 = v_u_208:GetAttribute("HP_NoJump") ~= true
    else
        v1344 = not v1271
        if v1344 then
            if v_u_1125.Jump == nil then
                v1344 = false
            else
                v1344 = v_u_208:GetAttribute("HP_NoJump") ~= true
            end
        end
    end
    v1268.jump = v1344
    local v1345 = not (v_u_1229(Enum.KeyCode.F) or (v_u_1231(Enum.KeyCode.ButtonX) or v1271))
    if v1345 then
        v1345 = v_u_1125.Kick ~= nil
    end
    v1268.kick = v1345
    if v_u_208:GetAttribute("HP_TutorialStep") then
        v_u_208:SetAttribute("HP_TutInput", (v1281 and 1 or 0) + (v1282 and 2 or 0) + (v1268.kick and 4 or 0))
    end
    local v1346 = v_u_514.char:GetAttribute("HP_NoGrabCooldown") == true
    local v1347 = v_u_514.char:GetAttribute("HP_NoGrabLimit") == true
    if v1346 then
        v_u_231 = 0
    end
    local v1348 = false
    for _, v1349 in ipairs({ "Left", "Right" }) do
        local v1350 = v_u_514.grab[v1349]
        if not v1350 or v1350.kind ~= "fighter" then
            continue
        end
        v1348 = true
    end
    if v1348 then
        v_u_230 = v_u_230 or v1290
        if not v1347 and v1290 - v_u_230 >= v_u_10.GrabFighterMaxTime then
            for _, v1351 in ipairs({ "Left", "Right" }) do
                local v1352 = v_u_514.grab[v1351]
                if not v1352 or v1352.kind ~= "fighter" then
                    continue
                end
                v_u_229[v1351] = nil
            end
        end
    elseif v_u_230 then
        v_u_230 = nil
        if not v1346 then
            v_u_231 = v1290 + (v_u_514.char:GetAttribute("HP_UpgradeGrabCooldown") or v_u_10.GrabFighterCooldown)
        end
    end
    local v1353 = v_u_231 - v1290
    v1268.noFighterGrab = v1353 > 0
    local v1354 = (v_u_514.char:GetAttribute("HP_HeldHands") or 0) > 0
    local v1355 = v1346 and 0 or (v_u_514.char:GetAttribute("HP_GrabBlockedUntil") or 0) - workspace:GetServerTimeNow()
    if v1354 and v1290 - v_u_233 >= 1 / v_u_10.GrabHeldPoseRate then
        v_u_233 = v1290
        v_u_243(v_u_514)
    end
    if v1354 or v1355 > 0 then
        v_u_229.Left = nil
        v_u_229.Right = nil
        v_u_232 = v1354 and "HELD" or string.format("%.1f", v1355)
    else
        v_u_232 = nil
    end
    if v1354 then
        v_u_314.Text = v_u_274 and "" or "GRABBED - CAN\'T GRAB"
    elseif v1355 > 0 then
        v_u_314.Text = v_u_274 and "" or string.format("CAN\'T GRAB  %.1f s", v1355)
    else
        v_u_314.Text = v1353 > 0 and not v_u_274 and (string.format("GRAB COOLDOWN  %.1f s", v1353) or "") or ""
    end
    if v1290 - v_u_1080.dropAt > 0.5 then
        for _, v1356 in ipairs({ "Left", "Right" }) do
            local v1357 = v_u_514.grab[v1356]
            local v1358 = v1356 == "Left" and "Right" or "Left"
            if not v_u_1080.twoHands(v1357) or (not v_u_229[v1356] or (v_u_514.grab[v1358] or v_u_229[v1358])) then
                continue
            end
            v_u_229[v1358] = v1290
            v_u_514.forceGrip = v_u_514.forceGrip or {}
            v_u_514.forceGrip[v1358] = {
                ["part"] = v1357.part,
                ["t"] = v1290
            }
        end
    end
    for _, v1359 in ipairs({ "Left", "Right" }) do
        if v_u_514.arm[v1359].reachGoal then
            v_u_229[v1359] = v_u_229[v1359] and v1290
        else
            if not v_u_229[v1359] or (v_u_514.grab[v1359] or v1290 - v_u_229[v1359] <= v_u_10.GrabOpenTime) then
                continue
            end
            v_u_229[v1359] = nil
        end
    end
    v1268.grabLeft = v_u_229.Left ~= nil
    v1268.grabRight = v_u_229.Right ~= nil
    local v1360 = v_u_514.state == "dead" and v_u_514.parts.Head or v_u_514.parts.UpperTorso
    local v1361 = v1269:GetAttribute("HP_AdminSize") or 1
    local v1362 = math.max(v1361, 0.1)
    local v1363 = v1360.Position
    local v1364 = v1362 * 1.1
    local v1365 = v1363 + Vector3.new(0, v1364, 0)
    local v1366 = p1264 * 12
    local v1367 = math.min(1, v1366)
    local v1368, v1369, v1370, v1371
    if v1287 then
        local v1372 = v1287.Position + Vector3.new(0, 3.2, 0)
        local v1373, v1374, v1375, v1376
        if v_u_514.carCamY then
            local v1377 = v_u_514.carCamY
            local v1378 = v1372.Y - v_u_514.carCamY
            local v1379 = -p1264 * 10
            v1373 = v1377 + v1378 * (1 - math.exp(v1379))
            if v1373 then
                v1374 = v1372.Y - v1373
                if math.abs(v1374) > 6 then
                    v1373 = v1372.Y
                end
                v_u_514.carCamY = v1373
                v1375 = v1372.X
                v1376 = v1372.Z
                v1365 = Vector3.new(v1375, v1373, v1376)
                v1367 = 1
                v_u_215 = v_u_215:Lerp(v1365, v1367)
                v1368 = v1338 * CFrame.Angles(v_u_213, 0, 0)
                if v1287 then
                    v1369 = v_u_214 + 9
                    v1370 = Vector3.new(0, 1.6, v1369)
                    if not v1370 then
                        v1371 = v_u_214
                        v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
                    end
                else
                    v1371 = v_u_214
                    v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
                end
            else
                v1373 = v1372.Y
                v1374 = v1372.Y - v1373
                if math.abs(v1374) > 6 then
                    v1373 = v1372.Y
                end
                v_u_514.carCamY = v1373
                v1375 = v1372.X
                v1376 = v1372.Z
                v1365 = Vector3.new(v1375, v1373, v1376)
                v1367 = 1
                v_u_215 = v_u_215:Lerp(v1365, v1367)
                v1368 = v1338 * CFrame.Angles(v_u_213, 0, 0)
                if v1287 then
                    v1369 = v_u_214 + 9
                    v1370 = Vector3.new(0, 1.6, v1369)
                    if not v1370 then
                        v1371 = v_u_214
                        v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
                    end
                else
                    v1371 = v_u_214
                    v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
                end
            end
        else
            v1373 = v1372.Y
            v1374 = v1372.Y - v1373
            if math.abs(v1374) > 6 then
                v1373 = v1372.Y
            end
            v_u_514.carCamY = v1373
            v1375 = v1372.X
            v1376 = v1372.Z
            v1365 = Vector3.new(v1375, v1373, v1376)
            v1367 = 1
            v_u_215 = v_u_215:Lerp(v1365, v1367)
            v1368 = v1338 * CFrame.Angles(v_u_213, 0, 0)
            if v1287 then
                v1369 = v_u_214 + 9
                v1370 = Vector3.new(0, 1.6, v1369)
                if not v1370 then
                    v1371 = v_u_214
                    v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
                end
            else
                v1371 = v_u_214
                v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
            end
        end
    else
        v_u_514.carCamY = nil
        v_u_215 = v_u_215:Lerp(v1365, v1367)
        v1368 = v1338 * CFrame.Angles(v_u_213, 0, 0)
        if v1287 then
            v1369 = v_u_214 + 9
            v1370 = Vector3.new(0, 1.6, v1369)
            if not v1370 then
                v1371 = v_u_214
                v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
            end
        else
            v1371 = v_u_214
            v1370 = Vector3.new(1.3, 0.8, v1371) * v1362
        end
    end
    local v1380 = v1368:VectorToWorldSpace(v1370)
    local v1381 = { v1269 }
    if v1287 then
        table.insert(v1381, v1286)
    end
    v_u_1263.FilterDescendantsInstances = v1381
    local v1382 = workspace:Raycast(v_u_215, v1380, v_u_1263)
    for _ = 1, 8 do
        if not v1382 then
            break
        end
        local v1383 = v1382.Instance:FindFirstAncestorOfClass("Model")
        local v1384 = v_u_11.characterFromPart(v1382.Instance)
        while not v1384 and v1383 do
            if v1383:FindFirstChildOfClass("Humanoid") then
                v1384 = v1383
            end
            v1383 = v1383:FindFirstAncestorOfClass("Model")
        end
        local v1385
        if v1384 then
            v1385 = v1384
        else
            v1385 = v1382.Instance:FindFirstAncestorOfClass("Model")
            if v1385 then
                if not v1385:GetAttribute("HP_Weapon") then
                    v1385 = v1384
                end
            else
                v1385 = v1384
            end
        end
        if not v1385 then
            break
        end
        table.insert(v1381, v1385)
        v_u_1263.FilterDescendantsInstances = v1381
        v1382 = workspace:Raycast(v_u_215, v1380, v_u_1263)
    end
    if v1382 then
        local v1386 = v1380.Unit
        local v1387 = math.min(v1362, 1) * 0.5
        local v1388 = (v1382.Position - v_u_215).Magnitude - 0.4
        v1380 = v1386 * math.max(v1387, v1388)
    end
    local v1389 = v_u_513 - p1264 * 2
    v_u_513 = math.max(0, v1389)
    local v_u_1390 = v_u_271 and v_u_513 * 0.8 or 0
    local v1391 = v_u_1390 - v_u_275
    if math.abs(v1391) >= 0.02 or v_u_1390 == 0 and v_u_275 > 0 then
        v_u_275 = v_u_1390
        local function v1392()
            -- upvalues: (ref) v_u_4, (ref) v_u_210, (copy) v_u_1390
            v_u_4:SetMotor(v_u_210, Enum.VibrationMotor.Large, v_u_1390)
            v_u_4:SetMotor(v_u_210, Enum.VibrationMotor.Small, v_u_1390 * 0.6)
        end
        pcall(v1392)
    end
    local v1393 = CFrame.Angles((math.random() - 0.5) * v_u_513 * 0.06, (math.random() - 0.5) * v_u_513 * 0.06, 0)
    local v1394 = v_u_208:GetAttribute("HP_FirstPerson") == true
    if v1394 and v1287 then
        local v1395 = v_u_514.parts.Head
        local v1396 = v1287.CFrame
        local v1397 = v1395.CFrame
        local v1398 = v1395.Size.Y * 0.15
        local v1399 = -v1395.Size.Z * 0.35
        local v1400 = v1396:PointToObjectSpace(v1397:PointToWorldSpace((Vector3.new(0, v1398, v1399))))
        if not v_u_514.carEye or (v_u_514.carEye - v1400).Magnitude > 4 then
            local v1401 = v_u_514
            v_u_514.carEye = v1400
            v1401.carEyeRest = v1400
        end
        local v1402 = v_u_514
        local v1403 = v_u_514.carEyeRest
        local v1404 = -p1264 * 0.5
        v1402.carEyeRest = v1403:Lerp(v1400, 1 - math.exp(v1404))
        local v1405 = v_u_514.carEye
        local v1406 = -p1264 * 5
        local v1407 = v1405:Lerp(v1400, 1 - math.exp(v1406))
        local v1408 = v1407 - v_u_514.carEyeRest
        if v1408.Magnitude > 0.6 then
            v1407 = v_u_514.carEyeRest + v1408.Unit * 0.6
        end
        v_u_514.carEye = v1407
        v_u_514.carCam = nil
        local v1409 = v_u_514
        v_u_514.fpEye = nil
        v1409.fpBlend = nil
        v_u_209.CFrame = CFrame.new(v1396:PointToWorldSpace(v1407)) * v1368 * v1393
    elseif v1394 then
        local v1410 = v_u_514
        local v1411 = v_u_514
        v_u_514.carCam = nil
        v1410.carEye = nil
        v1411.carEyeRest = nil
        local v1412 = v_u_514.parts.Head
        local v1413 = v_u_514.state ~= "standing" and true or v1269:GetAttribute("Unconscious") == true
        local v1414 = v_u_514
        local v1415 = v_u_514.fpBlend or 0.1
        local v1416 = (v1413 and 0.85 or 0.1) - (v_u_514.fpBlend or 0.1)
        local v1417 = p1264 * 4
        v1414.fpBlend = v1415 + v1416 * math.min(1, v1417)
        local v1418 = v1412.CFrame
        local v1419 = v1412.Size.Y * 0.15
        local v1420 = -v1412.Size.Z * 0.35
        local v1421 = v1418:PointToWorldSpace((Vector3.new(0, v1419, v1420)))
        local v1422
        if v_u_514.fpEye then
            v1422 = v_u_514.fpEye + v1412.AssemblyLinearVelocity * p1264 or v1421
        else
            v1422 = v1421
        end
        local v1423 = p1264 * 22
        local v1424 = v1422:Lerp(v1421, (math.min(1, v1423))) - v1421
        if v1424.Magnitude > v1362 * 0.25 then
            v1424 = v1424.Unit * 0.25 * v1362
        end
        v_u_514.fpEye = v1421 + v1424
        v_u_209.CFrame = CFrame.new(v_u_514.fpEye) * v1368:Lerp(v1412.CFrame.Rotation, v_u_514.fpBlend) * v1393
    else
        local v1425 = v_u_514
        v_u_514.fpEye = nil
        v1425.fpBlend = nil
        local v1426 = v_u_514
        local v1427 = v_u_514
        v_u_514.carCam = nil
        v1426.carEye = nil
        v1427.carEyeRest = nil
        v_u_209.CFrame = CFrame.new(v_u_215 + v1380) * v1368 * v1393
    end
    if v1394 or v_u_514.fpHidden then
        v_u_514.fpHidden = v1394
        local v1428 = v_u_514.parts.Head
        v1428.LocalTransparencyModifier = v1394 and 1 or 0
        for _, v1429 in ipairs(v1269:GetChildren()) do
            local v1430 = v1429:IsA("Accessory")
            if v1430 then
                v1430 = v1429:FindFirstChild("Handle")
            end
            local v1431
            if v1430 then
                v1431 = v1430:FindFirstChildOfClass("Attachment")
            else
                v1431 = v1430
            end
            if not (v1431 and v1428:FindFirstChild(v1431.Name)) then
                continue
            end
            v1430.LocalTransparencyModifier = v1394 and 1 or 0
        end
    end
    local v1432 = v_u_514.hum
    local v1433 = v_u_514:getStatus()
    local v1434 = v1432.Health
    local v1435 = v1433.consciousness
    local v1436 = v_u_266 + p1264 / 2.5
    v_u_266 = math.min(1, v1436)
    v_u_267 = v1433.state == "dead" and (v_u_267 + p1264 or 0) or 0
    local v1437 = v_u_297
    local v1438 = (v1433.stamina - 75) / -75
    local v1439 = 1 + -0.875 * math.clamp(v1438, 0, 1)
    local v1440 = v1435 * 0.01
    v1437(1 - math.clamp(v1439, 0, v1440))
    v_u_298(v1269:GetAttribute("DamageTaken") or 0)
    local v1441 = v_u_296[1]
    local v1442 = (v1434 - 100) / -100
    v1441(0 + 0.5 * math.clamp(v1442, 0, 1))
    local v1443 = v_u_296[2]
    local v1444 = (v1434 - 50) / -50
    v1443(0 + 0.5 * math.clamp(v1444, 0, 1))
    local v1445 = v_u_296[3]
    local v1446 = (v1434 - 25) / -25
    v1445(0 + 0.5 * math.clamp(v1446, 0, 1))
    local v1447 = v_u_266
    local v1448 = (v1435 - 10) / -10
    local v1449 = 0 + 0.75 * math.clamp(v1448, 0, 1)
    local v1450 = (v1447 - 0) / 0.5
    local v1451 = math.clamp(v1450, 0, 1)
    local v1452 = 1 + (v1449 - 1) * v1451
    local v1453 = v_u_299
    local v1454 = (v_u_267 - 0) / 3
    local v1455 = 0 + 0.85 * math.clamp(v1454, 0, 1)
    v1453.BackgroundTransparency = 1 - math.max(v1452, v1455)
    for v1456, v1457 in pairs(v_u_301) do
        local v1458, v1459
        if v1456 == "Head" then
            v1458 = v1269:GetAttribute("HeadHealth") or 100
            v1459 = v1269:GetAttribute("NeckBroken")
        elseif v1456 == "Torso" then
            v1459 = v1269:GetAttribute("Broken_Upper")
            v1458 = v1434
        else
            v1458 = v1269:GetAttribute("Health_" .. v1456) or 100
            v1459 = v1269:GetAttribute("Broken_" .. v1456)
        end
        local v1460
        if v1459 then
            v1460 = 1
        else
            local v1461 = (v1458 - 100) / -100
            v1460 = 0 + 1 * math.clamp(v1461, 0, 1)
        end
        v1457.BackgroundColor3 = Color3.fromRGB(230, 225, 215):Lerp(Color3.fromRGB(170, 20, 20), v1460)
        v1457.BackgroundTransparency = v1459 and 0.05 or 0.6 - 0.35 * v1460
        v1457:FindFirstChildOfClass("TextLabel").Visible = v1459 == true
    end
    local v1462 = v_u_311
    local v1463
    if v1434 <= 50 and v1434 >= 10 then
        v1463 = v1433.state ~= "dead"
    else
        v1463 = false
    end
    v1462.Visible = v1463
    v_u_711.Visible = v1269:GetAttribute("HP_God") == true
    local v1464
    if v_u_515 == "All" then
        v1464 = false
    else
        v1464 = v_u_515.Character
    end
    for _, v1465 in ipairs(v_u_515 == "All" and {} or (v_u_409 or {})) do
        local v1466
        if v1464 then
            v1466 = v1464:GetAttribute(v1465.attr)
        else
            v1466 = v1464
        end
        if v1466 == nil and v1465.default ~= nil then
            v1466 = v1465.default
        elseif v1466 == nil then
            v1466 = v1465.attr == "HP_SpeedMult" and 1 or ((v1465.attr == "HP_Knockback" or v1465.attr == "HP_GrabStrength") and 0 or false)
        end
        if v1465.value == v1466 or os.clock() - v1465.clicked <= 1 then
            continue
        end
        v1465.value = v1466
        v1465.refresh()
    end
    local v1467 = v1269:GetAttribute("HP_Respawning") == true
    local v1468 = v_u_272 ~= nil and true or v_u_1125.GiveUp ~= nil
    local v1469 = v_u_1229(v_u_10.GiveUpKey)
    if v1469 then
        v1469 = v_u_208:GetAttribute("HP_PickupKey") ~= true
    end
    if v1467 or (v_u_270 or not (v1469 or v1468)) then
        v_u_268 = 0
    else
        v_u_268 = v_u_268 + p1264
        if v_u_268 >= v_u_10.GiveUpHoldTime then
            v_u_270 = true
            v_u_14.GiveUp:FireServer()
        end
    end
    v_u_315.Visible = v_u_268 > 0.1
    local v1470 = v_u_316
    local v1471 = UDim2.fromScale
    local v1472 = v_u_268 / v_u_10.GiveUpHoldTime
    v1470.Size = v1471(math.clamp(v1472, 0, 1), 1)
    if v1467 then
        local v1473 = (v1269:GetAttribute("HP_RespawnTime") or 0) - workspace:GetServerTimeNow()
        local v1474 = math.max(0, v1473)
        local v1475 = v_u_313
        local v1476 = string.format
        local v1477 = "Respawning in %d s \226\128\148 %s: now"
        local v1478 = math.ceil(v1474)
        local v1479
        if v_u_271 then
            v1479 = "D-pad down"
        elseif v_u_274 then
            v1479 = "RESPAWN"
        else
            local v_u_1480 = v_u_10.GiveUpKey
            local function v1481()
                -- upvalues: (ref) v_u_2, (copy) v_u_1480
                return v_u_2:GetStringForKeyCode(v_u_1480)
            end
            local v1482, v1483 = pcall(v1481)
            v1479 = v1482 and (v1483 and v1483 ~= "") and string.upper(v1483) or v_u_1480.Name
        end
        v1475.Text = v1476(v1477, v1478, v1479)
    else
        v_u_313.Text = ""
    end
    if v1433.state == "dead" then
        v_u_312.Text = "DEAD"
    elseif v1433.unconscious then
        v_u_312.Text = "UNCONSCIOUS"
    elseif v1433.state == "fallen" and not v1433.airborne then
        v_u_312.Text = v1433.getUp > 0.05 and "Getting up\226\128\166" or "DOWN \226\128\148 hold a direction"
    else
        v_u_312.Text = os.clock() - v_u_218 < 1.5 and ("Lock-on: " .. (v_u_217 and "ON" or "OFF") or "") or ""
    end
    local v1484, v1485 = v_u_209:WorldToViewportPoint(v_u_514.aimWorld)
    local v1486 = v_u_318
    if v1485 then
        v1485 = v1433.state == "standing"
    end
    v1486.Visible = v1485
    v_u_318.Visible = v_u_318.Visible and v1288
    v_u_318.BackgroundTransparency = 0.2
    v_u_318.Position = UDim2.fromOffset(v1484.X, v1484.Y)
end)