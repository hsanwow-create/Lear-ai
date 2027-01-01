local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Obby")
require(v4:WaitForChild("Config"))
local v_u_5 = require(v4:WaitForChild("Economy"))
local v_u_6 = require(v4:WaitForChild("Sim"))
local v_u_7 = require(v4:WaitForChild("Ui"))
local v_u_8 = require(script.Parent:WaitForChild("World"))
local v9 = {}
local v_u_10 = v_u_5.FIRST_FINISH
local v_u_11 = {
    ["right"] = Vector2.new(1, 0),
    ["left"] = Vector2.new(-1, 0),
    ["down"] = Vector2.new(0, 1),
    ["up"] = Vector2.new(0, -1)
}
local function v_u_26(p12, p13, p14, p15, p16, p17, p18) -- name: chevron
    -- upvalues: (copy) v_u_7
    for _, v19 in { 55, -55 } do
        local v20 = (p15 - p16) / 2
        local v21 = v_u_7.box
        local v22 = math.rad(v19)
        local v23 = p13 - v20 * math.cos(v22)
        local v24 = math.rad(v19)
        local v25 = v21(p12, "Bar", v23, p14 - v20 * math.sin(v24), p15 + p17, p16 + p17, (p16 + p17) / 2, p18)
        v25.AnchorPoint = Vector2.new(0.5, 0.5)
        v25.Rotation = v19
    end
end
local function v_u_33(p27) -- name: drawArrow
    -- upvalues: (copy) v_u_7, (copy) v_u_26
    local v28 = v_u_7.box(p27, "Arrow", 0, 0, 140, 140)
    v28.AnchorPoint = Vector2.new(0.5, 0.5)
    v28.Visible = false
    local v29 = nil
    for v30, v31 in {
        { v_u_7.INK, 16 },
        { Color3.fromHex("8e9cc0"), 0 },
        { v_u_7.WHITE, 0 }
    } do
        v29 = v_u_7.box(v28, "Layer", 0, 0, 140, 140)
        v29.ZIndex = v30
        for _, v32 in { 22, 70 } do
            v_u_26(v29, 131.6 - v32, 70, 84, 28, v31[2], v31[1])
        end
    end
    return v28, v29
end
local function v_u_40(p34, p35, p36) -- name: covers
    -- upvalues: (copy) v_u_7
    for _, v37 in v_u_7.marks do
        if v37 == p34 or not v_u_7.isShown(v37) then
            continue
        end
        local v38 = v37.AbsolutePosition
        local v39 = v37.AbsoluteSize
        if p35.X + p36 <= v38.X or (p35.X - p36 >= v38.X + v39.X or (p35.Y + p36 <= v38.Y or p35.Y - p36 >= v38.Y + v39.Y)) then
            continue
        end
        return true
    end
    return false
end
local function v_u_51(p41, p42, p43, p44) -- name: hangs
    local v45 = workspace.CurrentCamera
    for _, v46 in p41:GetChildren() do
        if not v46:IsA("BillboardGui") or (not v46.Active or (not v46.Enabled or (not v46.Adornee or v46.Adornee == p44))) then
            continue
        end
        local v47 = v45:WorldToScreenPoint(v46.Adornee.CFrame * v46.StudsOffsetWorldSpace)
        local v48 = v46.Size
        if v47.Z <= 0 then
            continue
        end
        local v49 = v47.X - p42.X
        if math.abs(v49) >= v48.X.Offset / 2 + p43 then
            continue
        end
        local v50 = v47.Y - p42.Y
        if math.abs(v50) >= v48.Y.Offset / 2 + p43 then
            continue
        end
        return true
    end
    return false
end
local function v_u_58(p52, p53) -- name: inSight
    -- upvalues: (copy) v_u_7
    if not v_u_7.isShown(p52) then
        return false
    end
    local v54 = p52:FindFirstAncestorOfClass("ScrollingFrame")
    if not v54 then
        return true
    end
    local v55 = v54.AbsolutePosition
    local v56 = v54.AbsoluteSize
    local v57
    if p53.X >= v55.X and (p53.X <= v55.X + v56.X and p53.Y >= v55.Y) then
        v57 = p53.Y <= v55.Y + v56.Y
    else
        v57 = false
    end
    return v57
end
local function v_u_80(p59, p60, p61) -- name: locate
    -- upvalues: (copy) v_u_40
    local v62 = workspace.CurrentCamera
    local v63 = p59.Size
    local v64
    if p60 == nil then
        v64 = false
    else
        v64 = p60.Enabled
    end
    local v65 = p59.CFrame
    local v66
    if v64 then
        v66 = p60.StudsOffsetWorldSpace
    else
        local v67 = v63.Y / 2
        v66 = Vector3.new(0, v67, 0)
    end
    local v68 = v65 * v66
    local v69 = v62:WorldToScreenPoint(v68)
    local v70 = v62.CFrame:PointToObjectSpace(v68)
    local v71 = p61.AbsolutePosition
    local v72 = v71 + p61.AbsoluteSize
    if v70.Z > -1 or (v69.X < v71.X or (v69.Y < v71.Y or (v69.X > v72.X or (v69.Y > v72.Y or v_u_40(p59, Vector2.new(v69.X, v69.Y), 0))))) then
        return nil, Vector2.zero, false
    end
    if v64 then
        return Vector2.new(v69.X, v69.Y - p60.Size.Y.Offset / 4), Vector2.new(p60.Size.X.Offset, p60.Size.Y.Offset * 112 / 264), true
    end
    local v73 = v69
    for _, v74 in {
        Vector3.new(1, 0, 0),
        Vector3.new(-1, -0, -0),
        Vector3.new(0, 0, 1),
        Vector3.new(-0, -0, -1)
    } do
        local v75 = p59.CFrame
        local v76 = v74.X * v63.X / 2
        local v77 = v63.Y / 2
        local v78 = v74.Z * v63.Z / 2
        local v79 = v62:WorldToScreenPoint(v75 * Vector3.new(v76, v77, v78))
        v69 = v69:Min(v79)
        v73 = v73:Max(v79)
    end
    return Vector2.new(v69.X + v73.X, v69.Y + v73.Y) / 2, Vector2.new(v73.X - v69.X, v73.Y - v69.Y), false
end
local function v_u_115() -- name: newTrail
    -- upvalues: (copy) v_u_7, (copy) v_u_26
    local v81 = Instance.new("Folder")
    v81.Name = "GuideTrail"
    local v_u_82 = {}
    for v83 = 1, 16 do
        local v84 = Instance.new("Part")
        local v85 = Instance.new("SurfaceGui")
        v84.Name = "Arrow"
        v84.Anchored = true
        v84.Transparency = 1
        v84.Size = Vector3.new(3.4, 0.05, 3.4)
        v84.CanCollide = false
        v84.CanTouch = false
        v84.CanQuery = false
        v84.CastShadow = false
        local v86 = Enum.NormalId.Top
        v85.Name = "Picture"
        v85.Face = v86
        v85.LightInfluence = 0
        v85.Enabled = false
        local v87 = Enum.SurfaceGuiSizingMode.FixedSize
        local v88 = Vector2.new(200, 200)
        v85.SizingMode = v87
        v85.CanvasSize = v88
        local v89 = v_u_7.box(v85, "Art", 100, 100, 200, 200)
        v89.AnchorPoint = Vector2.new(0.5, 0.5)
        v_u_26(v89, 140, 100, 124, 40, 16, v_u_7.INK)
        v_u_26(v89, 140, 100, 124, 40, 0, v_u_7.WHITE)
        v85.Parent = v84
        v84.Parent = v81
        v_u_82[v83] = {
            ["part"] = v84,
            ["gui"] = v85,
            ["scale"] = v_u_7.scaleOf(v89)
        }
    end
    local v_u_90 = Instance.new("Attachment")
    local v_u_91 = Instance.new("Attachment")
    local v_u_92 = Instance.new("Beam")
    v_u_92.Name = "Band"
    v_u_92.Attachment0 = v_u_90
    v_u_92.Attachment1 = v_u_91
    v_u_92.Width0 = 4.2
    v_u_92.Width1 = 4.2
    v_u_92.FaceCamera = false
    v_u_92.LightInfluence = 0
    v_u_92.Enabled = false
    v_u_92.Segments = 12
    v_u_92.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.1, 0.4),
        NumberSequenceKeypoint.new(0.9, 0.4),
        NumberSequenceKeypoint.new(1, 1)
    })
    local v93 = workspace.Terrain
    local v94 = workspace.Terrain
    local v95 = workspace
    v_u_90.Parent = v93
    v_u_91.Parent = v94
    v_u_92.Parent = v81
    v81.Parent = v95
    return function(p96, p97)
        -- upvalues: (copy) v_u_92, (copy) v_u_82, (copy) v_u_90, (copy) v_u_91
        local v98 = workspace.CurrentCamera.Focus.Position
        local v99 = 0
        local v100 = not p96 and Vector3.new(0, 0, 0) or (p96 - v98) * Vector3.new(1, 0, 1)
        local v101 = v100.Magnitude - 4
        v_u_92.Enabled = v101 > 1
        if v101 > 1 then
            local v102 = v100.Unit
            local v103 = v98.X
            local v104 = p97 + 1.05
            local v105 = v98.Z
            local v106 = Vector3.new(v103, v104, v105)
            for v107 = os.clock() * 9 % 4.5, math.min(v101, 67.5), 4.5 do
                v99 = v99 + 1
                local v108 = v_u_82[v99]
                v108.part.CFrame = CFrame.lookAlong(v106 + v102 * v107, v102)
                local v109 = v108.scale
                local v110 = v108.gui
                local v111 = v107 - 1.5
                local v112 = v101 - v107
                local v113 = math.min(v111, v112) / 1.2
                v109.Scale = math.clamp(v113, 0, 1)
                v110.Enabled = true
            end
            v_u_90.CFrame = CFrame.fromMatrix(v106 - Vector3.new(0, 0.12, 0), v102, v102:Cross(Vector3.new(0, 1, 0)))
            v_u_91.CFrame = v_u_90.CFrame + v102 * v101
        end
        for v114 = v99 + 1, 16 do
            v_u_82[v114].gui.Enabled = false
        end
    end
end
local function v_u_148(p116) -- name: newLight
    -- upvalues: (copy) v_u_7
    local v_u_117 = Instance.new("ScreenGui")
    local v118 = Enum.ZIndexBehavior.Sibling
    v_u_117.Name = "ObbyLight"
    v_u_117.ResetOnSpawn = false
    v_u_117.DisplayOrder = 14
    v_u_117.ZIndexBehavior = v118
    v_u_117.ScreenInsets = Enum.ScreenInsets.None
    local v_u_119 = v_u_7.box(v_u_117, "Hole", 0, 0, 0, 0)
    v_u_119.Visible = false
    local v_u_120 = v_u_7.make("UICorner", {}, v_u_119)
    local v_u_121 = v_u_7.make("UIStroke", {
        ["ApplyStrokeMode"] = nil,
        ["Color"] = nil,
        ["Transparency"] = 1,
        ["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border,
        ["Color"] = Color3.new()
    }, v_u_119)
    v_u_117.Parent = p116
    local v_u_122 = nil
    local v_u_123 = 0
    local v_u_124 = 0
    local v_u_125 = 0
    return function(p126, p127, p128, p129, p130)
        -- upvalues: (ref) v_u_122, (ref) v_u_123, (ref) v_u_124, (ref) v_u_125, (copy) v_u_119, (copy) v_u_117, (copy) v_u_120, (copy) v_u_121
        if p127 and p127 ~= v_u_122 then
            v_u_122 = p127
            v_u_123 = 0
            v_u_124 = 0
        end
        v_u_123 = v_u_123 + (not p127 and 0 or p126)
        local v131
        if p127 == nil then
            v131 = false
        else
            v131 = v_u_123 < 12
        end
        local v132 = v_u_125
        local v133
        if v131 then
            v133 = p126 / 0.35
        else
            v133 = -p126 / 0.2
        end
        local v134 = v132 + v133
        v_u_125 = math.clamp(v134, 0, 1)
        local v135
        if v131 then
            local v136 = v_u_124 + p126 / 0.35
            v135 = math.min(v136, 1)
        else
            v135 = v_u_124
        end
        v_u_124 = v135
        v_u_119.Visible = v_u_125 > 0
        if p128 and p127 then
            local v137 = (1 - v_u_124) ^ 3 * 140 + 8
            local v138 = p128 - p129 / 2 - v_u_117.AbsolutePosition
            local v139 = v_u_117.AbsoluteSize
            local v140 = v_u_119
            local v141 = v_u_119
            local v142 = UDim2.fromOffset(v138.X - v137, v138.Y - v137)
            local v143 = UDim2.fromOffset(p129.X + v137 * 2, p129.Y + v137 * 2)
            v140.Position = v142
            v141.Size = v143
            local v144 = v_u_120
            local v145 = v_u_121
            local v146 = UDim.new(0, p130 + v137)
            local v147 = v139.X + v139.Y
            v144.CornerRadius = v146
            v145.Thickness = v147
        end
        v_u_121.Transparency = 1 - v_u_125 * 0.6
    end
end
local function v_u_151(p149) -- name: empty
    local v150 = p149.open
    if v150 then
        v150 = p149.id == 0
    end
    return v150
end
local function v_u_157(p152) -- name: pads
    local v153 = 0
    local v154 = 1
    for v155, v156 in p152.stands do
        v153 = v153 + v156.money
        if v156.money <= p152.stands[v154].money then
            continue
        end
        v154 = v155
    end
    return v153, "Cash" .. v154
end
local v_u_167 = {
    {
        ["what"] = "a second stand",
        ["words"] = "Open a second stand!",
        ["at"] = "Stand2",
        ["price"] = nil,
        ["done"] = nil,
        ["price"] = function(p158) -- name: price
            return p158.prices.slot
        end,
        ["done"] = function(p159) -- name: done
            local v160 = 0
            for _, v161 in p159.stands do
                v160 = v160 + (v161.open and 1 or 0)
            end
            return v160 >= 2
        end
    },
    {
        ["what"] = "a second AI",
        ["words"] = "Buy an AI at the stall!",
        ["at"] = "CloneSpot",
        ["menu"] = "Buy",
        ["price"] = nil,
        ["done"] = nil,
        ["price"] = function(p162) -- name: price
            -- upvalues: (copy) v_u_151, (copy) v_u_5
            local v163 = 0
            for _, v164 in p162.stands do
                local v165 = v164.open
                if v165 then
                    v165 = v164.id == 0
                end
                v163 = v163 + (v165 and 1 or 0)
            end
            if v163 > 0 then
                return v_u_5.CLONES[1].price
            else
                return nil
            end
        end,
        ["done"] = function(p166) -- name: done
            return #p166.clones >= 2
        end
    }
}
function v9.straight(p168) -- name: straight
    -- upvalues: (copy) v_u_167, (copy) v_u_10
    local v169 = v_u_167[p168.step - v_u_10.step + 1]
    local v170
    if v169 == nil or (p168.step >= 6 or #p168.ids <= 0) then
        v170 = false
    else
        v170 = p168.cash >= (v169.price(p168) or (1 / 0))
    end
    return v170
end
local function v_u_182(p171, p172, p173, p174) -- name: lesson
    -- upvalues: (copy) v_u_167, (copy) v_u_10, (copy) v_u_7, (copy) v_u_157
    local v175 = #p171.ids == 0 and 0 or p172
    if v175 == 0 then
        return p173 == "build" and "Tap a piece to place it!" or "Tap BUILD!", "Build"
    elseif v175 == 1 then
        if p173 == "watch" then
            return "Your AI learns from every fall!", nil
        else
            return p173 == "build" and "Now watch your AI try!" or "Tap WATCH: see your AI!", "Watch"
        end
    else
        if v175 == 2 then
            return "Run it yourself: they learn from you!", "Run"
        end
        if v175 == 3 then
            return "They get better every fall. Wait for a finish!", nil
        end
        local v176 = v_u_167[v175 - v_u_10.step + 1]
        local v177 = v176.price(p171)
        local v178 = ((not p174 or v175 ~= v_u_10.step) and "" or ("First finish: +%*!\n"):format((v_u_7.cash(v_u_10.cash)))) .. v176.words
        local v179 = v176.at
        local v180, v181 = v_u_157(p171)
        if v177 <= p171.cash then
            v181 = v179
        elseif v177 <= p171.cash + v180 then
            v178 = ("Step on the green pads: %* is waiting!"):format((v_u_7.cash(v180)))
        else
            v178 = nil
            v181 = nil
        end
        return v178 or ("Save up %* for %*!"):format(v_u_7.cash(v177), v176.what), v181
    end
end
function v9.over(p183) -- name: over
    return p183.step >= 6
end
local v_u_184 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.22, 0.52),
    NumberSequenceKeypoint.new(0.78, 0.52),
    NumberSequenceKeypoint.new(1, 1)
})
function v9.start(p_u_185) -- name: start
    -- upvalues: (copy) v_u_7, (copy) v_u_33, (copy) v_u_115, (copy) v_u_148, (copy) v_u_184, (copy) v_u_167, (copy) v_u_10, (copy) v_u_157, (copy) v_u_6, (copy) v_u_11, (copy) v_u_40, (copy) v_u_51, (copy) v_u_151, (copy) v_u_182, (copy) v_u_8, (copy) v_u_80, (copy) v_u_58, (copy) v_u_1, (copy) v_u_3
    local v_u_186, v187, v_u_188 = v_u_7.screen("Guide", 15)
    local v_u_189 = v_u_186.Parent.Parent
    local v_u_190, v_u_191 = v_u_33(v_u_186)
    local v_u_192 = v_u_115()
    local v_u_193 = v_u_148(v_u_189)
    local v_u_194 = v_u_7.box(v_u_186, "Words", 0, 0, 100, 80)
    v_u_194.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_194.Visible = false
    local v195 = v_u_7.box(v_u_194, "Strip", -60, 0, 0, 0, nil, Color3.new())
    v195.Size = UDim2.new(1, 120, 1, 0)
    local v196 = {
        ["Transparency"] = v_u_184
    }
    v_u_7.make("UIGradient", v196, v195)
    local v_u_197 = v_u_7.text(v_u_194, "Label", "", 0, 0, 100, 80, 48)
    local v_u_198 = 0
    local v_u_199 = 0
    local v_u_200 = nil
    local v_u_201 = 0
    local v_u_202 = nil
    v187(function(p203, p204)
        -- upvalues: (ref) v_u_198, (ref) v_u_199, (ref) v_u_200
        v_u_198 = p203
        v_u_199 = p204
        v_u_200 = nil
    end)
    local v_u_205 = 0
    local v_u_206 = 0
    local v_u_207 = false
    local v_u_208 = false
    local v_u_209 = false
    local v_u_210 = false
    local v_u_211 = 0
    p_u_185.on("result", function(_, p212)
        -- upvalues: (ref) v_u_205, (copy) p_u_185, (ref) v_u_208, (ref) v_u_211
        v_u_205 = v_u_205 + (p_u_185.mode == "watch" and 1 or 0)
        v_u_208 = v_u_208 or p212.done
        if p212.first then
            v_u_211 = os.clock() + 3
        end
    end)
    p_u_185.on("runEnd", function(p213)
        -- upvalues: (ref) v_u_207, (ref) v_u_210
        local v214 = v_u_210 or p213.done
        v_u_207 = true
        v_u_210 = v214
    end)
    p_u_185.modeChanged:Connect(function(_, p215)
        -- upvalues: (ref) v_u_205
        v_u_205 = p215 == "watch" and 4 or v_u_205
    end)
    local function v_u_222(p216, p217) -- name: done
        -- upvalues: (ref) v_u_205, (ref) v_u_207, (ref) v_u_206, (ref) v_u_208, (ref) v_u_167, (ref) v_u_10, (ref) v_u_157, (ref) v_u_6
        if p216 == 0 then
            return #p217.ids >= 1
        end
        if p216 == 1 then
            return v_u_205 >= 4 or v_u_207 or v_u_206 >= 15
        end
        if p216 == 2 then
            return v_u_207 or (p217.best ~= nil and true or v_u_206 >= 60)
        end
        if p216 == 3 then
            return v_u_208 or p217.finishes > 0
        end
        local v218 = v_u_167[p216 - v_u_10.step + 1]
        local v219 = (v218.price(p217) or (1 / 0)) - p217.cash - v_u_157(p217)
        local v220 = 3 + #p217.ids * v_u_6.SPAN / v_u_6.SPEED
        local v221 = v218.done(p217)
        if not v221 then
            if #p217.ids > 0 and p217.runPay > 0 then
                v221 = v219 / p217.runPay * v220 > 20
            else
                v221 = false
            end
        end
        return v221
    end
    local v_u_223 = nil
    local function v_u_226(p224) -- name: advance
        -- upvalues: (ref) v_u_223, (ref) v_u_209, (ref) v_u_10, (copy) p_u_185
        local v225 = v_u_209 or p224 + 1 == v_u_10.step
        v_u_223 = p224
        v_u_209 = v225
        if p_u_185.ask("step", p224 + 1) then
            if p224 + 1 == v_u_10.step and p_u_185.mode == "build" then
                p_u_185.setMode("play")
            end
        else
            task.wait(5)
            if v_u_223 == p224 then
                v_u_223 = nil
            end
        end
    end
    local function v_u_250(p227, p228, p229) -- name: say
        -- upvalues: (copy) v_u_194, (copy) p_u_185, (ref) v_u_200, (ref) v_u_201, (ref) v_u_7, (copy) v_u_197, (ref) v_u_199, (copy) v_u_188, (ref) v_u_198
        v_u_194.Visible = p227 ~= nil
        if p227 then
            local v230 = p_u_185.mode
            local v231 = math.max(20, p228)
            if p227 ~= v_u_200 or p229 - v231 ~= v_u_201 then
                local v232 = p229 - v231
                v_u_200 = p227
                v_u_201 = v232
                local v233 = string.find(p227, "\n") ~= nil
                local v234 = v_u_7.width(p227) * (v233 and 40 or 48) + 100
                local v235 = v_u_201
                local v236 = math.min(v234, v235)
                local v237 = v233 and 112 or 80
                local v238 = v_u_194
                local v239 = v_u_197
                local v240 = UDim2.fromOffset(v236, v237)
                local v241 = UDim2.fromOffset(v236, v237)
                v238.Size = v240
                v239.Size = v241
                v_u_197.Text = ""
                v_u_7.say(v_u_197, p227)
                v_u_7.bump(v_u_194, 1.12)
            end
            local v242 = v_u_194.Size.X.Offset / 2
            local v243
            if v230 == "watch" then
                v243 = 0.267 * (v_u_199 - v_u_188.Position.Y.Offset)
            else
                v243 = (v230 == "run" and 240 or 164) + v_u_194.Size.Y.Offset / 2
            end
            local v244 = v_u_194
            local v245 = UDim2.fromOffset
            local v246 = v231 + v242
            local v247 = v_u_198 / 2
            local v248 = p229 - v242
            local v249 = math.min(v247, v248)
            v244.Position = v245(math.max(v246, v249), v_u_188.Position.Y.Offset + v243)
        end
    end
    local function v_u_259(p251, p252, p253, p254) -- name: put
        -- upvalues: (copy) v_u_190, (copy) v_u_191, (ref) v_u_202, (ref) v_u_7
        local v255 = p253.Y
        local v256 = p253.X
        local v257 = math.atan2(v255, v256)
        v_u_190.Rotation = math.deg(v257)
        v_u_191.Position = UDim2.fromOffset(math.sin(v257) * -7, math.cos(v257) * -7)
        v_u_190.Position = UDim2.fromOffset(p252.X, p252.Y)
        v_u_190.Visible = true
        if v_u_202 ~= p251 then
            v_u_202 = p251
            local v258 = v_u_7.scaleOf(v_u_190)
            v258.Scale = p254 * 0.4
            v_u_7.tween(v258, 0.25, {
                ["Scale"] = p254
            }, Enum.EasingStyle.Back)
        end
    end
    local function v_u_287(p260, p261, p262) -- name: point
        -- upvalues: (ref) v_u_7, (copy) v_u_186, (copy) p_u_185, (ref) v_u_198, (ref) v_u_11, (copy) v_u_188, (ref) v_u_199, (ref) v_u_40, (ref) v_u_51, (copy) v_u_189, (copy) v_u_259, (copy) v_u_190, (ref) v_u_202
        local v263 = v_u_7.scaleOf(v_u_186).Scale
        local v264 = v_u_186.AbsolutePosition
        local v265 = (p261 - v264) / v263
        local v266 = v_u_7.opened and 0.7 or 1
        local v267 = p262 / v263
        local v268 = p260.Name
        local v269 = string.sub(v268, 1, 5) == "Stand"
        local v270 = p_u_185.mode == "build" and {
            "down",
            "left",
            "right",
            "up"
        } or (p260 == v_u_7.marks.Run and {
            "left",
            "up",
            "right",
            "down"
        } or (p_u_185.mode == "play" and (p260 == v_u_7.marks.Watch or p260 == v_u_7.marks.Build) and {
            "up",
            "left",
            "right",
            "down"
        } or (v_u_7.opened and v265.X < v_u_198 / 2 and {
            "right",
            "left",
            "down",
            "up"
        } or ((v_u_7.opened or v269) and {
            "left",
            "right",
            "down",
            "up"
        } or (v265.X < v_u_198 / 2 and {
            "left",
            "up",
            "down",
            "right"
        } or {
            "right",
            "down",
            "up",
            "left"
        })))))
        local v271 = v266 * 140 / 2 - 8
        local v272 = v267
        for _, v273 in v270 do
            local v274 = v_u_11[v273]
            local v275
            if v274.X == 0 then
                v275 = v272.Y
            else
                v275 = v272.X
            end
            local v276 = v275 / 2
            local v277 = v266 * 14
            local v278 = v265 - v274 * (v276 - math.min(v277, v276) + v266 * 73.6)
            if v271 > v278.X or (v278.Y < v271 + v_u_188.Position.Y.Offset or (v278.X > v_u_198 - v271 or v278.Y > v_u_199 - v271)) then
                continue
            end
            local v279 = v264 + v278 * v263
            local v280 = v271 * v263 * 0.9
            if not v_u_7.opened and (v_u_40(p260, v279, v280) or v269 and v_u_51(v_u_189, v279, v280, p260)) then
                continue
            end
            local v281 = v_u_259
            local v282 = os.clock() * 7
            local v283 = math.sin(v282) * 0.5 + 0.5
            local v284
            if v274.X == 0 then
                v284 = v272.Y
            else
                v284 = v272.X
            end
            local v285 = v284 / 2
            local v286 = v266 * 14
            v281(p260, v265 - v274 * (v285 - math.min(v286, v285) + v266 * (v283 * 12 + 61.599999999999994)), v274, v266)
            return
        end
        v_u_190.Visible = false
        v_u_202 = nil
    end
    local function v_u_317(p288) -- name: frame
        -- upvalues: (copy) p_u_185, (ref) v_u_223, (copy) v_u_222, (copy) v_u_226, (ref) v_u_206, (ref) v_u_167, (ref) v_u_10, (ref) v_u_151, (ref) v_u_210, (ref) v_u_182, (ref) v_u_209, (ref) v_u_7, (ref) v_u_211, (ref) v_u_8, (copy) v_u_186, (copy) v_u_192, (ref) v_u_80, (copy) v_u_189, (ref) v_u_58, (ref) v_u_198, (copy) v_u_250, (copy) v_u_287, (copy) v_u_190, (ref) v_u_202, (ref) v_u_1, (copy) v_u_193
        local v289 = p_u_185.state
        local v290 = p_u_185.mode == "build"
        local v291 = v289.step
        if v291 < 6 and (v_u_223 ~= v291 and v_u_222(v291, v289)) then
            task.spawn(v_u_226, v291)
        end
        while v291 < 6 and v_u_222(v291, v289) do
            v291 = v291 + 1
        end
        if v291 == 1 and p_u_185.mode == "play" or v291 == 2 and p_u_185.mode ~= "run" then
            v_u_206 = v_u_206 + p288
        end
        local v292
        if v291 < 6 then
            v292 = v_u_167[v291 - v_u_10.step + 1]
        else
            v292 = nil
        end
        local v293
        if #v289.ids > 0 then
            local v294 = 0
            v293 = false
            for _, v295 in v289.clones do
                v294 = v294 + (v295.stand == nil and 1 or 0)
            end
            if v294 > 0 then
                local v296 = 0
                for _, v297 in v289.stands do
                    local v298 = v297.open
                    if v298 then
                        v298 = v297.id == 0
                    end
                    v296 = v296 + (v298 and 1 or 0)
                end
                if v296 > 0 then
                    v293 = true
                else
                    v293 = false
                end
            end
        else
            v293 = false
        end
        local v299 = nil
        local v300
        if v291 >= 6 then
            v300 = nil
        elseif p_u_185.mode == "run" then
            if v289.best or v_u_210 then
                v300 = nil
            else
                v300 = "Jump over everything red and reach the FINISH!"
            end
        elseif v293 then
            v300 = "Equip an AI!"
            if v290 then
                v299 = "Done"
            elseif p_u_185.mode == "watch" then
                v299 = "Watch"
            else
                v299 = "Clones"
            end
        else
            v300, v299 = v_u_182(v289, v291, p_u_185.mode, v_u_209)
            if v290 then
                if v299 == "Build" then
                    v299 = "Piece"
                else
                    v299 = "Done"
                end
            elseif p_u_185.mode == "watch" then
                v299 = v299 and "Watch"
            end
        end
        if v290 and (p_u_185.slot and (v299 ~= "Piece" or p_u_185.swap)) then
            v299 = nil
            v300 = nil
        end
        if v_u_7.opened or (p_u_185.mode == "gift" or (v_u_7.isShown(v_u_7.marks.Result) or os.clock() < v_u_211)) then
            v300 = nil
        end
        if v_u_7.opened then
            if v292 and (not v293 and v289.cash >= (v292.price(v289) or (1 / 0))) then
                v299 = v292.menu
            else
                v299 = nil
            end
        elseif v_u_7.isShown(v_u_7.marks.Result) then
            v299 = nil
        end
        local v301 = not v299 or v_u_7.marks[v299]
        if not v301 then
            if p_u_185.away then
                v301 = v_u_7.marks.Home
            else
                v301 = nil
            end
        end
        local v302 = v299 and not v301
        if v302 then
            v302 = v_u_8.part(p_u_185.plot, v299)
        end
        local v303 = v_u_8.grid(p_u_185.plot)
        local v304 = v_u_7.scaleOf(v_u_186).Scale
        local v305 = v_u_192
        local v306
        if v302 and v303 then
            v306 = v302.Position
        else
            v306 = nil
        end
        v305(v306, not v303 and 0 or v303.Position.Y)
        local v307 = nil
        local v308 = Vector2.zero
        local v309 = v301 ~= nil
        if v302 then
            v307, v308, v309 = v_u_80(v302, v_u_189:FindFirstChild(v299), v_u_186)
        elseif v301 and v_u_58(v301, v301.AbsolutePosition + v301.AbsoluteSize / 2) then
            v307 = v301.AbsolutePosition + v301.AbsoluteSize / 2
            v308 = v301.AbsoluteSize
        end
        local v310 = 0
        local v311 = v_u_198 - 12
        if v307 and p_u_185.mode == "play" then
            local v312 = (v307.X - v_u_186.AbsolutePosition.X) / v304
            if v299 == "Watch" or v299 == "Build" then
                v310 = v312 + 75
            elseif v299 == "Run" and v_u_198 < v312 + v308.X / v304 / 2 + 12 - 14 + 131.6 - 8 then
                v311 = v312 - 75
            end
        end
        v_u_250(v300, v310, v311)
        if v307 then
            v_u_287(v301 or v302, v307, v308)
        else
            v_u_190.Visible = false
            v_u_202 = nil
        end
        local v313 = v_u_1.LocalPlayer.Character
        if v313 then
            v313 = v313:FindFirstChildOfClass("Humanoid")
        end
        local v314
        if v313 == nil then
            v314 = false
        else
            v314 = v313.MoveDirection.Magnitude > 0
        end
        local v315 = v_u_193
        local v316
        if v309 and (v307 and not v314) then
            v316 = v301 or v302
        else
            v316 = nil
        end
        v315(p288, v316, v307, v308, v_u_7.opened and 0 or 28 * v304)
    end
    local v_u_318 = nil
    local v_u_319 = 6
    local function v320() -- name: check
        -- upvalues: (copy) p_u_185, (ref) v_u_319, (ref) v_u_205, (ref) v_u_206, (ref) v_u_207, (ref) v_u_208, (ref) v_u_209, (ref) v_u_210, (ref) v_u_318, (ref) v_u_3, (copy) v_u_317
        if p_u_185.state then
            if p_u_185.state.step < v_u_319 then
                v_u_205 = 0
                v_u_206 = 0
                v_u_207 = false
                v_u_208 = false
                v_u_209 = false
                v_u_210 = false
            end
            v_u_319 = p_u_185.state.step
            v_u_318 = v_u_318 or v_u_3.RenderStepped:Connect(v_u_317)
        end
    end
    p_u_185.changed:Connect(v320)
    if p_u_185.state then
        if p_u_185.state.step < v_u_319 then
            v_u_205 = 0
            v_u_206 = 0
            v_u_207 = false
            v_u_208 = false
            v_u_209 = false
            v_u_210 = false
        end
        v_u_319 = p_u_185.state.step
        v_u_318 = v_u_318 or v_u_3.RenderStepped:Connect(v_u_317)
    end
end
return v9
