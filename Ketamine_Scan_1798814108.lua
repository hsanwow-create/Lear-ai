local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v4 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_5 = require(v4:WaitForChild("Config"))
local v_u_6 = require(v4:WaitForChild("Economy"))
local v_u_7 = require(v4:WaitForChild("Icons"))
local v8 = require(v4:WaitForChild("Offers"))
local v_u_9 = require(v4:WaitForChild("Ui"))
local v_u_10 = require(script.Parent:WaitForChild("CloneBody"))
local v_u_11 = require(script.Parent:WaitForChild("CloneView"))
local v_u_12 = require(script.Parent:WaitForChild("Effects"))
local v_u_13 = require(script.Parent:WaitForChild("CloneThin"))
local v_u_14 = require(script.Parent:WaitForChild("World"))
local v_u_15 = {}
local v_u_16 = v8.byId.Clones2
local function v_u_37(p17) -- name: newWords
    -- upvalues: (copy) v_u_11, (copy) v_u_9, (copy) v_u_7
    local v18 = v_u_11.board("Words", 1, 1, 6.2, 150)
    v18.Size = UDim2.new(7, 0, 2.52, 37.800000000000004)
    local v19 = 0
    local v20 = v_u_9.WHITE
    v19 = v19 + 1.7
    local v21 = v_u_11.text(v18, (v19 - 1.7) / 4.2, 0.4047619047619047, v20, 0.09)
    local v22 = Instance.new("UIScale")
    local v23 = Vector2.new(0.5, 0.5)
    local v24 = UDim2.fromScale(0.5, 0.20238095238095236)
    v21.AnchorPoint = v23
    v21.Position = v24
    v22.Parent = v21
    local v25 = Instance.new("Frame")
    local v26 = Instance.new("Frame")
    local v27 = Vector2.new(0.5, 0)
    local v28 = UDim2.fromScale(0.5, v19 / 4.2)
    local v29 = UDim2.fromScale(0.71, 0.09523809523809523)
    v25.AnchorPoint = v27
    v25.Position = v28
    v25.Size = v29
    v25.BackgroundColor3 = v_u_9.INK
    v26.BorderSizePixel = 0
    local v30 = v19
    for _, v31 in { v25, v26 } do
        local v32 = Instance.new("UICorner")
        v32.CornerRadius = UDim.new(0.5, 0)
        v32.Parent = v31
    end
    v_u_9.outline(v25, 2)
    v26.Parent = v25
    v25.Parent = v18
    v_u_7.label("brain", {
        ["AnchorPoint"] = nil,
        ["Position"] = nil,
        ["Size"] = nil,
        ["SizeConstraint"] = nil,
        ["ZIndex"] = 2,
        ["Parent"] = nil,
        ["AnchorPoint"] = Vector2.new(0.5, 0.5),
        ["Position"] = UDim2.fromScale(0.13, (v30 + 0.2) / 4.2),
        ["Size"] = UDim2.fromScale(0.22619047619047616, 0.22619047619047616),
        ["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
        ["Parent"] = v18
    })
    v19 = v30 + 0.5
    local v33 = v_u_9.WHITE
    v19 = v19 + 1.1
    local v34 = v_u_11.text(v18, (v19 - 1.1) / 4.2, 0.2619047619047619, v33, 0.09)
    v34.RichText = true
    local v35 = v_u_9.CASH
    v19 = v19 + 0.9
    local v36 = v_u_11.text(v18, (v19 - 0.9) / 4.2, 0.21428571428571427, v35, 0.09)
    v18.Parent = p17
    return {
        ["gui"] = v18,
        ["share"] = v21,
        ["bump"] = v22,
        ["lit"] = v26,
        ["name"] = v34,
        ["cash"] = v36
    }
end
local function v_u_44(p38) -- name: newSum
    -- upvalues: (copy) v_u_11, (copy) v_u_9
    local v39 = Instance.new("SurfaceGui")
    local v40 = Enum.NormalId.Top
    v39.Name = "Sum"
    v39.Face = v40
    v39.MaxDistance = 150
    v39.LightInfluence = 0
    v39.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    v39.PixelsPerStud = 30
    local v41 = v_u_11.text(v39, 0, 1, v_u_9.WHITE, 0.1)
    local v42 = Vector2.new(0.5, 0.5)
    local v43 = UDim2.fromScale(0.5, 0.5)
    v41.AnchorPoint = v42
    v41.Position = v43
    v41.Rotation = -90
    v41.Size = UDim2.fromOffset(25.8 * p38.Size.X, 21 * p38.Size.Z)
    v39.Parent = p38
    return v41
end
local function v_u_55(p45, p46) -- name: newLock
    -- upvalues: (copy) v_u_9
    local v47 = Instance.new("Model")
    v47.Name = "Lock"
    for _, v48 in {
        {
            0,
            1.2,
            0,
            3,
            2.4,
            1.2,
            Color3.fromRGB(255, 200, 24)
        },
        {
            -0.9,
            2.9,
            0,
            0.5,
            1,
            0.5,
            Color3.fromRGB(176, 180, 204)
        },
        {
            0.9,
            2.9,
            0,
            0.5,
            1,
            0.5,
            Color3.fromRGB(176, 180, 204)
        },
        {
            0,
            3.6,
            0,
            2.3,
            0.5,
            0.5,
            Color3.fromRGB(176, 180, 204)
        },
        {
            0,
            1.45,
            -0.58,
            0.62,
            0.62,
            0.1,
            v_u_9.INK
        },
        {
            0,
            0.95,
            -0.58,
            0.3,
            0.6,
            0.1,
            v_u_9.INK
        }
    } do
        local v49 = Instance.new("Part")
        v49.Anchored = true
        v49.CanCollide = false
        v49.CanTouch = false
        v49.CanQuery = false
        v49.CastShadow = false
        local v50 = v48[4]
        local v51 = v48[5]
        local v52 = v48[6]
        local v53 = Vector3.new(v50, v51, v52) * p46
        local v54 = v48[7]
        v49.Size = v53
        v49.Color = v54
        v49.CFrame = p45.CFrame * CFrame.new(0, p45.Size.Y / 2 + 0.2, 0) * CFrame.new(v48[1] * p46, v48[2] * p46, v48[3] * p46)
        v49.Material = Enum.Material.SmoothPlastic
        if v48[4] == 3 then
            v49.Material = Enum.Material.Plastic
            v49.MaterialVariant = "ObbyStuds"
        end
        v49.Parent = v47
    end
    v47.Parent = p45
    return v47
end
local function v_u_64(p_u_56, p_u_57) -- name: tapped
    -- upvalues: (copy) v_u_9
    local v_u_58 = 0
    local v_u_59 = Vector3.new(0, 0, 0)
    p_u_56.InputBegan:Connect(function(p60)
        -- upvalues: (ref) v_u_58, (ref) v_u_59
        local v61 = os.clock()
        local v62 = p60.Position
        v_u_58 = v61
        v_u_59 = v62
    end)
    p_u_56.InputEnded:Connect(function(p63)
        -- upvalues: (copy) p_u_56, (ref) v_u_58, (ref) v_u_59, (ref) v_u_9, (copy) p_u_57
        if not p_u_56.Active and (p63.UserInputState == Enum.UserInputState.End and (os.clock() - v_u_58 < 0.5 and (p63.Position - v_u_59).Magnitude < 10)) then
            v_u_9.sound("press")
            p_u_57()
        end
    end)
end
local v_u_65 = {}
function v_u_15.hang(p66, p67, p68, p69, p70, p71, p72) -- name: hang
    -- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_64, (copy) v_u_65
    local v73 = v_u_9.make("BillboardGui", {
        ["Name"] = nil,
        ["Adornee"] = nil,
        ["StudsOffsetWorldSpace"] = nil,
        ["LightInfluence"] = 0,
        ["Active"] = true,
        ["AlwaysOnTop"] = true,
        ["ResetOnSpawn"] = false,
        ["Enabled"] = false,
        ["ZIndexBehavior"] = nil,
        ["Name"] = p66,
        ["Adornee"] = p67,
        ["StudsOffsetWorldSpace"] = p68,
        ["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
    }, v_u_9.home or v_u_1.LocalPlayer:WaitForChild("PlayerGui"))
    local v74 = v_u_9.box(v73, "Root", 0, 0, p69, p70)
    local v75 = v_u_9.button(v74, "Main", 0, 10, p69, 112, "orange", "", p71, {
        ["size"] = 58,
        ["radius"] = nil,
        ["lip"] = nil,
        ["radius"] = p72 and 26 or nil,
        ["lip"] = p72 and 10 or nil
    })
    v75.area.Selectable = false
    v_u_64(v75.area, p71)
    local v76 = {
        ["gui"] = nil,
        ["root"] = nil,
        ["scale"] = nil,
        ["w"] = nil,
        ["h"] = nil,
        ["k"] = 0,
        ["at"] = nil,
        ["look"] = nil,
        ["main"] = nil,
        ["small"] = nil,
        ["press"] = nil,
        ["used"] = false,
        ["gui"] = v73,
        ["root"] = v74,
        ["scale"] = v_u_9.scaleOf(v74),
        ["w"] = p69,
        ["h"] = p70,
        ["at"] = p67.CFrame * p68,
        ["look"] = p67.CFrame.LookVector,
        ["main"] = v75,
        ["small"] = v_u_9.text(v75.design, "Small", "", 0, p72 and 58 or 64, p69 - 74, 42, 38, v_u_9.CYAN),
        ["press"] = p71
    }
    local v77 = v_u_65
    table.insert(v77, v76)
    return v76
end
local function v_u_85(p78, p_u_79) -- name: newButton
    -- upvalues: (copy) v_u_15, (copy) v_u_9, (copy) v_u_64
    local v80 = v_u_15.hang("Stand" .. p78.n, p78.part, Vector3.new(0, 0, -3.4), 310, 264, function()
        -- upvalues: (copy) p_u_79
        p_u_79(false)
    end, true)
    v80.main.label.Size = UDim2.fromOffset(236, 62)
    v80.up = v_u_9.icon(v80.main.design, "Up", "up", 2, 12, 74)
    v80.max = v_u_9.button(v80.root, "Max", 80, 132, 150, 68, "orange", "MAX", function()
        -- upvalues: (copy) p_u_79
        p_u_79(true)
    end, {
        ["size"] = 44,
        ["radius"] = 20,
        ["lip"] = 8
    })
    v80.max.label.TextColor3 = v_u_9.CYAN
    local v81 = v80.max.area
    local v82 = v80.max.area
    local v83 = UDim2.fromOffset(155, 198)
    local v84 = UDim2.fromOffset(190, 132)
    v81.Position = v83
    v82.Size = v84
    v80.max.design.Position = UDim2.new(0.5, 0, 0, 34)
    v80.max.area.Selectable = false
    v_u_64(v80.max.area, function()
        -- upvalues: (copy) p_u_79
        p_u_79(true)
    end)
    return v80
end
function v_u_15.start(p_u_86) -- name: start
    -- upvalues: (copy) v_u_55, (copy) v_u_9, (copy) v_u_6, (copy) v_u_5, (copy) v_u_85, (copy) v_u_16, (copy) v_u_3, (copy) v_u_65, (copy) v_u_10, (copy) v_u_14, (copy) v_u_12, (copy) v_u_37, (copy) v_u_44, (copy) v_u_11, (copy) v_u_13, (copy) v_u_2
    local v_u_87 = {}
    local v_u_88 = {}
    local v_u_89 = false
    local function v_u_100(p90, p91) -- name: press
        -- upvalues: (copy) p_u_86, (ref) v_u_89, (ref) v_u_9, (ref) v_u_6, (ref) v_u_5
        local v92 = p_u_86.state
        if v_u_89 or not v92 then
            return
        elseif p90.open and p90.kind == "" then
            local v93 = v92.clones[#v92.clones]
            local v94
            if v93 == nil then
                v94 = false
            else
                v94 = not v93.stand
            end
            if v94 then
                v_u_9.show("Clones")
            else
                p_u_86.note("Buy one at the AI SHOP!", "good")
            end
        elseif p90.open or p90.n <= 6 then
            local v95
            if p90.open then
                v95 = v_u_6.levelPrice(p90.level, v_u_5.KIND[p90.kind].pay)
            else
                v95 = v92.prices.slot
            end
            if v95 and v92.cash >= v95 then
                v_u_89 = true
                if p90.open then
                    p_u_86.ask("level", p90.n, p91)
                elseif p_u_86.ask("slot") then
                    v_u_9.sound("buy")
                    task.wait(0.4)
                end
                v_u_89 = false
            else
                local v96 = p_u_86.note
                local v97
                if v95 then
                    local v98 = v_u_9.cash
                    local v99 = v95 - v92.cash
                    v97 = ("You need %* more!"):format((v98((math.ceil(v99)))))
                else
                    v97 = "All stands are open!"
                end
                v96(v97)
            end
        else
            v_u_9.show("Shop")
            return
        end
    end
    local function v_u_123() -- name: paintMine
        -- upvalues: (copy) p_u_86, (copy) v_u_87, (ref) v_u_85, (copy) v_u_100, (ref) v_u_5, (ref) v_u_6, (ref) v_u_16, (ref) v_u_55, (ref) v_u_9
        local v101 = p_u_86.state
        if v101 then
            local v102 = false
            for _, v_u_103 in v_u_87 do
                if v_u_103.plot ~= p_u_86.plot then
                    continue
                end
                local v104 = v_u_103.button
                if not v104 then
                    v104 = v_u_85(v_u_103, function(p105)
                        -- upvalues: (ref) v_u_100, (copy) v_u_103
                        v_u_100(v_u_103, p105)
                    end)
                    v_u_103.button = v104
                end
                local v106 = ""
                local v107 = "green"
                local v108 = nil
                local v109 = 0
                local v110
                if v_u_103.kind == "" or not v_u_5.KIND[v_u_103.kind].ofBest then
                    if v_u_103.kind == "" then
                        if v_u_103.open then
                            v106 = "EMPTY"
                            local v111 = v101.clones[#v101.clones]
                            local v112
                            if v111 == nil then
                                v112 = false
                            else
                                v112 = not v111.stand
                            end
                            if v112 then
                                v110 = "Equip an AI"
                            else
                                v110 = "Buy an AI"
                            end
                        elseif v_u_103.n > 6 then
                            v109 = 0.9
                            v106 = v_u_16.asset == 0 and "SOON" or "GET IT"
                            v110 = "+2 AIs"
                            if v_u_16.asset == 0 then
                                v107 = "grey"
                            else
                                v107 = "gold"
                            end
                        else
                            v109 = v102 and 0.75 or 1.25
                            if v102 then
                                v108 = nil
                            else
                                v108 = v101.prices.slot
                            end
                            v110 = "Open"
                            v102 = true
                        end
                    else
                        v108 = v_u_6.levelPrice(v_u_103.level, v_u_5.KIND[v_u_103.kind].pay)
                        v110 = ("Level %* > %*"):format(v_u_103.level, v_u_103.level + 1)
                        v107 = "orange"
                    end
                else
                    v110 = ""
                    v108 = nil
                end
                if v_u_103.locked ~= v109 then
                    v_u_103.locked = v109
                    if v_u_103.lock then
                        v_u_103.lock:Destroy()
                    end
                    local v113
                    if v109 > 0 then
                        v113 = v_u_55(v_u_103.part, v109)
                    else
                        v113 = nil
                    end
                    v_u_103.lock = v113
                end
                if v108 then
                    v106 = v_u_9.cash(v108)
                    if v101.cash < v108 then
                        v107 = "grey"
                    end
                end
                v104.used = v106 ~= ""
                v104.main.say(v106)
                v104.main.paint(v107)
                v_u_9.say(v104.small, v110)
                v104.max.paint(v107)
                local v114 = v104.up
                local v115 = v104.max.area
                local v116 = v_u_103.kind ~= ""
                local v117 = v_u_103.kind ~= ""
                v114.Visible = v116
                v115.Visible = v117
                local v118 = v_u_103.kind == "" and 37 or 62
                local v119 = v104.main.label
                local v120 = v104.small
                local v121 = UDim2.fromOffset(v118, 2)
                local v122 = UDim2.fromOffset(v118, 58)
                v119.Position = v121
                v120.Position = v122
            end
        end
    end
    local v_u_124 = nil
    local v_u_125 = {
        ["area"] = nil,
        ["design"] = nil,
        ["design"] = Instance.new("Frame")
    }
    v_u_9.key(v_u_125, Enum.KeyCode.ButtonL2, function()
        -- upvalues: (ref) v_u_124
        v_u_124.press()
    end)
    local v_u_126 = v_u_125.design:FindFirstChild("Key")
    local v_u_127 = 0
    local function v_u_159(p128) -- name: aim
        -- upvalues: (copy) p_u_86, (ref) v_u_9, (ref) v_u_127, (ref) v_u_3, (ref) v_u_65, (ref) v_u_124, (copy) v_u_125, (copy) v_u_126
        if p_u_86.mode ~= "play" or v_u_9.opened then
            v_u_127 = os.clock() + 0.4
        end
        local v129 = v_u_127 <= os.clock()
        local v130 = p128.CFrame
        local v131 = p128.ViewportSize.Y / 2
        local v132 = p128.FieldOfView
        local v133 = math.rad(v132) / 2
        local v134 = v131 / math.tan(v133)
        local v135 = v_u_3.PreferredInput == Enum.PreferredInput.Touch
        local v136 = p128.Focus.Position
        local v137 = v136 + v130.LookVector * 0.5
        local v138 = (1 / 0)
        local v139 = nil
        for _, v140 in v_u_65 do
            local v141 = -v130:PointToObjectSpace(v140.at).Z
            local v142 = (v136 - v140.at).Magnitude
            local v143 = v129 and v140.used
            if v143 then
                if v141 > 2 and v141 < 90 then
                    v143 = not v140.look or (v130.Position - v140.at):Dot(v140.look) > 0
                else
                    v143 = false
                end
            end
            if v140.gui.Enabled ~= v143 then
                v140.gui.Enabled = v143
            end
            local v144 = not v135 or v142 < 25
            if v140.main.area.Active ~= v144 then
                v140.main.area.Active = v144
                if v140.max then
                    v140.max.area.Active = v144
                end
            end
            local v145 = (v137 - v140.at).Magnitude
            if v143 and v142 < 10 then
                if v145 < v138 then
                    v139 = v140
                else
                    v145 = v138
                end
            else
                v145 = v138
            end
            local v146 = v134 / v141
            local v147 = 5 * v146 + 24
            local v148 = 8 * v146
            local v149 = math.min(v147, v148, 310) / 310
            if v143 then
                local v150 = v149 / v140.k - 1
                if math.abs(v150) > 0.03 then
                    local v151 = v140.scale
                    local v152 = v140.gui
                    local v153 = UDim2.fromOffset(v140.w * v149, v140.h * v149)
                    v140.k = v149
                    v151.Scale = v149
                    v152.Size = v153
                    v138 = v145
                else
                    v138 = v145
                end
            else
                v138 = v145
            end
        end
        if v139 ~= v_u_124 then
            v_u_124 = v139
            local v154 = not v139 and {} or v139.main
            local v155 = v_u_125
            local v156 = v_u_126
            local v157 = v154.area
            local v158 = v154.design
            v155.area = v157
            v156.Parent = v158
        end
    end
    local function v_u_171(p160, p161) -- name: write
        -- upvalues: (ref) v_u_14, (ref) v_u_9
        local v162 = p160.words
        local v163 = Color3.fromRGB(v_u_14.shade(p161))
        p160.shown = p161
        local v164 = v162.share
        local v165 = v162.share
        v164.Text = p161 >= 1 and "LEARNED IT!" or v_u_9.percent(p161)
        v165.TextColor3 = v163
        local v166 = v162.lit
        local v167 = v162.lit
        local v168 = v162.lit
        local v169 = p161 > 0
        local v170 = UDim2.fromScale(math.max(p161, 0.08), 1)
        v166.Visible = v169
        v167.Size = v170
        v168.BackgroundColor3 = v163
    end
    local function v_u_177(p172, p173) -- name: learn
        -- upvalues: (copy) v_u_88, (copy) v_u_171
        local v174 = p172.part:GetAttribute("Learned") or 0
        local v175 = math.clamp(v174, 0, 1)
        if p172.learned < v175 and (p172.learned >= 0 and (p172.drawn and v_u_88[p172.yard] <= p173)) then
            p172.from = p172.shown
            p172.since = p173
        elseif v175 ~= p172.learned then
            local v176 = p172.words.bump
            p172.since = 0
            v176.Scale = 1
            v_u_171(p172, v175)
        end
        p172.learned = v175
    end
    local function v_u_188(p178, p179) -- name: count
        -- upvalues: (copy) v_u_171, (ref) v_u_12
        local v180 = (p179 - p178.since) / 0.6
        local v181 = math.min(v180, 1)
        local v182 = v_u_171
        local v183
        if v181 < 1 then
            v183 = p178.from + (p178.learned - p178.from) * v181
        else
            v183 = p178.learned
        end
        v182(p178, v183)
        local v184 = p178.words.bump
        local v185 = 3.141592653589793 * v181
        v184.Scale = math.sin(v185) * 0.3 + 1
        if v181 == 1 then
            p178.since = 0
            if p178.learned >= 1 then
                local v186 = v_u_12.learned
                local v187 = p178.part
                v186((v187.CFrame * CFrame.new(0, v187.Size.Y / 2, 0)).Position)
                p178.glad = p179 + 1.8
            end
        end
    end
    local function v_u_215(p189) -- name: paint
        -- upvalues: (copy) v_u_88, (ref) v_u_10, (ref) v_u_12, (ref) v_u_37, (ref) v_u_44, (ref) v_u_9, (copy) v_u_177, (ref) v_u_11, (ref) v_u_5, (ref) v_u_6, (copy) p_u_86, (copy) v_u_123
        p189.due = 0
        local v190 = (p189.yard:GetAttribute("Owner") or 0) ~= 0
        if v190 then
            v190 = p189.part:GetAttribute("Open") == true
        end
        local v191 = v190 and (p189.part:GetAttribute("Clone") or "") or ""
        local v192 = p189.part:GetAttribute("Id") or 0
        local v193 = p189.part:GetAttribute("Level") or 1
        local v194 = v190 and (p189.part:GetAttribute("Money") or 0) or 0
        local v195
        if v191 == p189.kind then
            v195 = v192 == p189.id
        else
            v195 = false
        end
        if v190 and v_u_88[p189.yard] == (1 / 0) then
            v_u_88[p189.yard] = os.clock() + 2
        end
        if v191 ~= p189.kind and p189.body then
            v_u_10.destroy(p189.body)
            p189.body = nil
        end
        if not v195 then
            p189.arrives = v191 ~= ""
            p189.learned = -1
            p189.since = 0
            p189.glad = 0
        end
        if os.clock() < v_u_88[p189.yard] then
            p189.arrives = false
        elseif v190 and not p189.open then
            local v196 = v_u_12.open
            local v197 = p189.part
            v196((v197.CFrame * CFrame.new(0, v197.Size.Y / 2, 0)).Position)
        elseif v191 ~= "" and (v195 and p189.level < v193) then
            local v198 = v_u_12.level
            local v199 = p189.part
            v198((v199.CFrame * CFrame.new(0, v199.Size.Y / 2, 0)).Position)
            local v200
            if os.clock() > p189.glad then
                v200 = os.clock() + 1.8
            else
                v200 = p189.glad
            end
            p189.glad = v200
        end
        p189.open = v190
        p189.kind = v191
        p189.id = v192
        p189.level = v193
        if (v191 ~= "" or v194 >= 1) and not p189.words then
            local v201 = v_u_37(p189.part)
            local v202 = v_u_44(p189.pad)
            p189.words = v201
            p189.sum = v202
        end
        local v203 = p189.words
        if v203 then
            local v204 = v203.gui
            local v205 = p189.sum
            local v206 = v191 ~= ""
            local v207 = v191 ~= "" and true or v194 >= 1
            v204.Enabled = v206
            v205.Visible = v207
            p189.sum.Text = v_u_9.cash(v194)
            if v191 ~= "" then
                v_u_177(p189, os.clock())
                local v208 = p189.part:GetAttribute("Pay")
                v203.name.Text = ("<font color=\"#%*\">%*</font>"):format(v_u_11.COLORS[v191]:ToHex(), v191) .. (v_u_5.KIND[v191].ofBest and "" or (" Lv. %*"):format(v193))
                local v209 = v203.cash
                local v210
                if v208 then
                    local v211 = "x"
                    local v212
                    if v208 < 100 then
                        local v213 = v208 * 10
                        local v214 = math.round(v213) / 10
                        v212 = tostring(v214)
                    else
                        v212 = v_u_6.short(v208)
                    end
                    v210 = (v211 .. v212) .. " cash"
                else
                    v210 = ""
                end
                v209.Text = v210
            end
        end
        if p189.plot == p_u_86.plot then
            v_u_123()
        end
    end
    local function v_u_223(p216) -- name: choose
        -- upvalues: (copy) v_u_87, (copy) p_u_86, (ref) v_u_13, (ref) v_u_3, (ref) v_u_10
        local v217 = {}
        for v218, v219 in v_u_87 do
            v217[v218] = {
                ["distance"] = v219.kind == "" and (1 / 0) or (p216.CFrame.Position - v219.part.Position).Magnitude,
                ["mine"] = v219.plot == p_u_86.plot
            }
        end
        for v220, v221 in v_u_13.pick(v217, v_u_3.TouchEnabled and 10 or 16, 200) do
            local v222 = v_u_87[v220]
            v222.drawn = v221
            if not v222.body then
                continue
            end
            v_u_10.show(v222.body, v221)
        end
    end
    local function v_u_226(p224) -- name: embody
        -- upvalues: (ref) v_u_10
        local v225 = v_u_10.copy(p224.yard:GetAttribute("Owner"), p224.kind)
        if v225 then
            p224.body = v225
            v_u_10.place(v225, p224.part.CFrame * CFrame.new(0, p224.part.Size.Y / 2, 0))
            v_u_10.show(v225, true)
            p224.words.gui.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (p224.part.Size.Y / 2 + v225.height + 0.4)
        end
    end
    local v_u_227 = 0
    local v_u_228 = 0
    local function v240() -- name: step
        -- upvalues: (ref) v_u_227, (ref) v_u_228, (copy) v_u_223, (copy) v_u_159, (copy) v_u_87, (copy) v_u_215, (copy) v_u_188, (copy) v_u_226, (copy) p_u_86, (ref) v_u_9, (ref) v_u_12, (ref) v_u_11, (ref) v_u_10
        local v229 = workspace.CurrentCamera
        local v230 = os.clock()
        if v229 then
            v_u_227 = v_u_227 + 1
            if v_u_228 <= v230 then
                v_u_228 = v230 + 0.5
                v_u_223(v229)
            end
            v_u_159(v229)
            for _, v231 in v_u_87 do
                if v231.due > 0 and v231.due <= v230 then
                    v_u_215(v231)
                end
                if v231.since > 0 then
                    v_u_188(v231, v230)
                end
                if not v231.drawn then
                    continue
                end
                if v231.kind == "" then
                    continue
                end
                if not v231.body then
                    v_u_226(v231)
                end
                local v232 = v231.body
                if not v232 then
                    continue
                end
                if v231.arrives and (v231.plot ~= p_u_86.plot or not v_u_9.opened) then
                    v231.arrives = false
                    local v233 = v_u_12.arrive
                    local v234 = v231.part
                    local v235 = (v234.CFrame * CFrame.new(0, v234.Size.Y / 2, 0)).Position
                    local v236 = {}
                    local v237 = v_u_11.COLORS[v231.kind]
                    local v238 = v232.colors
                    __set_list(v236, 1, {v237, table.unpack(v238)})
                    v233(v235, v236)
                end
                local v239 = v230 < v231.glad and "Cheer" or ((v230 // 5 + v231.n * 3) % 7 == 0 and "IdleLookAround" or "IdleBreathe")
                if v232.clip ~= v239 then
                    v_u_10.play(v232, v239, {
                        ["from"] = v239 ~= "IdleBreathe" and 0 or v231.n * 0.37
                    })
                end
                if (v_u_227 + v231.n) % 2 ~= 0 then
                    continue
                end
                v_u_10.due[v232] = true
            end
        end
    end
    for v_u_241 = 1, v_u_5.PLOTS do
        task.spawn(function()
            -- upvalues: (copy) v_u_241, (copy) v_u_88, (copy) v_u_87, (copy) v_u_215, (ref) v_u_10
            local v_u_242 = workspace:WaitForChild("Plots"):WaitForChild("Plot" .. v_u_241)
            v_u_88[v_u_242] = (1 / 0)
            local v_u_243 = {}
            for v244 = 1, 8 do
                local v245 = v_u_242:WaitForChild("Stand" .. v244)
                local v_u_246 = {
                    ["plot"] = nil,
                    ["n"] = nil,
                    ["yard"] = nil,
                    ["part"] = nil,
                    ["pad"] = nil,
                    ["due"] = 0,
                    ["open"] = false,
                    ["kind"] = "",
                    ["id"] = 0,
                    ["level"] = 1,
                    ["learned"] = -1,
                    ["shown"] = 0,
                    ["from"] = 0,
                    ["since"] = 0,
                    ["words"] = nil,
                    ["sum"] = nil,
                    ["lock"] = nil,
                    ["locked"] = 0,
                    ["button"] = nil,
                    ["body"] = nil,
                    ["drawn"] = false,
                    ["arrives"] = false,
                    ["glad"] = 0,
                    ["plot"] = v_u_241,
                    ["n"] = v244,
                    ["yard"] = v_u_242,
                    ["part"] = v245,
                    ["pad"] = v_u_242:WaitForChild("Cash" .. v244)
                }
                table.insert(v_u_243, v_u_246)
                local v247 = v_u_87
                table.insert(v247, v_u_246)
                v245.AttributeChanged:Connect(function()
                    -- upvalues: (copy) v_u_246
                    local v248 = v_u_246
                    local v249
                    if v_u_246.due > 0 then
                        v249 = v_u_246.due
                    else
                        v249 = os.clock() + 0.1
                    end
                    v248.due = v249
                end)
            end
            local function v_u_253() -- name: everything
                -- upvalues: (copy) v_u_242, (copy) v_u_243, (ref) v_u_215
                local v250 = (v_u_242:GetAttribute("Owner") or 0) ~= 0
                for _, v251 in v_u_242:GetDescendants() do
                    if v251.Name ~= "Step" and not string.find(v251.Name, "^Stand%d$") then
                        continue
                    end
                    v251.LocalTransparencyModifier = v250 and 0 or 1
                    v251.CanCollide = v250
                end
                for _, v252 in v_u_243 do
                    v_u_215(v252)
                end
            end
            v_u_242:GetAttributeChangedSignal("Owner"):Connect(function()
                -- upvalues: (ref) v_u_88, (copy) v_u_242, (copy) v_u_243, (ref) v_u_10, (copy) v_u_253
                v_u_88[v_u_242] = (1 / 0)
                for _, v254 in v_u_243 do
                    if not v254.body then
                        continue
                    end
                    v_u_10.destroy(v254.body)
                    v254.body = nil
                end
                v_u_253()
            end)
            v_u_253()
        end)
    end
    p_u_86.changed:Connect(v_u_123)
    p_u_86.on("obby", v_u_123)
    p_u_86.on("collect", function(p255, p256)
        -- upvalues: (ref) v_u_14, (copy) p_u_86, (ref) v_u_12
        local v257 = v_u_14.part(p_u_86.plot, "Cash" .. p255)
        if v257 then
            v_u_12.collect((v257.CFrame * CFrame.new(0, v257.Size.Y / 2, 0)).Position, p256)
        end
    end)
    v_u_2.PreAnimation:Connect(v240)
end
return v_u_15
