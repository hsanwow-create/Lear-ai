local v_u_1 = {}
local v_u_2 = 125
local v_u_3 = 260
local v_u_4 = 450
local v_u_5 = {
    0,
    -1.5707963267948966,
    3.141592653589793,
    1.5707963267948966
}
local v_u_6 = { 255, 50, 50 }
local v_u_7 = { 255, 215, 40 }
local v_u_8 = { 50, 225, 80 }
local v_u_9 = {}
local v_u_10 = {}
function v_u_1.diff(p11, p12) -- name: diff
    local v13 = #p11
    local v14 = #p12
    local v15 = math.min(v13, v14)
    local v16 = 0
    local v17 = 0
    local v18 = {
        ["keep"] = {},
        ["move"] = {},
        ["build"] = {},
        ["remove"] = {}
    }
    while v16 < v15 and p11[v16 + 1].id == p12[v16 + 1].id do
        v16 = v16 + 1
    end
    while v17 < v15 - v16 and p11[#p11 - v17].id == p12[#p12 - v17].id do
        v17 = v17 + 1
    end
    for v19, v20 in p12 do
        local v21
        if v19 <= v16 then
            v21 = v19
        elseif #p12 - v17 < v19 then
            v21 = v19 + #p11 - #p12
        else
            v21 = nil
        end
        if v21 then
            local v22 = p11[v21]
            local v23
            if v21 == v19 and (v22.x == v20.x and (v22.y == v20.y and v22.z == v20.z)) then
                v23 = v22.dir == v20.dir
            else
                v23 = false
            end
            local v24
            if v23 then
                v24 = v18.keep
            else
                v24 = v18.move
            end
            v24[v19] = v21
        else
            local v25 = v18.build
            table.insert(v25, v19)
        end
    end
    for v26 = v16 + 1, #p11 - v17 do
        local v27 = v18.remove
        table.insert(v27, v26)
    end
    return v18
end
function v_u_1.due(p28, p29, p30, p31, p32) -- name: due
    -- upvalues: (ref) v_u_4, (ref) v_u_3
    local v33 = not (p30 or p32)
    if v33 then
        if p31 <= v_u_4 then
            v33 = (p28 + p29) % (p31 <= v_u_3 and 2 or 4) == 0
        else
            v33 = false
        end
    end
    return v33
end
function v_u_1.shade(p34) -- name: shade
    -- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_8
    local v35 = v_u_6
    local v36 = v_u_7
    local v37 = p34 * 2
    if p34 > 0.5 then
        v35 = v_u_7
        v36 = v_u_8
        v37 = p34 * 2 - 1
    end
    return v35[1] + (v36[1] - v35[1]) * v37, v35[2] + (v36[2] - v35[2]) * v37, v35[3] + (v36[3] - v35[3]) * v37
end
function v_u_1.part(p38, p39) -- name: part
    local v40 = workspace:FindFirstChild("Plots")
    if v40 then
        v40 = v40:FindFirstChild("Plot" .. p38)
    end
    local v41
    if v40 then
        v41 = v40:FindFirstChild("Looks")
    else
        v41 = v40
    end
    local v42 = v40 and v40:FindFirstChild(p39)
    if v42 then
        v41 = v42
    elseif v41 then
        v41 = v41:FindFirstChild(p39)
    end
    return v41
end
function v_u_1.grid(p43) -- name: grid
    -- upvalues: (copy) v_u_10, (copy) v_u_1
    if not v_u_10[p43] then
        local v44 = v_u_1.part(p43, "Grid")
        if not v44 then
            return nil
        end
        v_u_10[p43] = v44.CFrame
    end
    return v_u_10[p43]
end
function v_u_1.course(p45) -- name: course
    -- upvalues: (copy) v_u_9
    local v46 = v_u_9[p45]
    if v46 then
        v46 = v46.course
    end
    return v46
end
function v_u_1.spot(p47, p48) -- name: spot
    -- upvalues: (copy) v_u_9, (copy) v_u_1, (copy) v_u_5
    local v49 = v_u_9[p47]
    if v49 then
        v49 = v49.course.spots[p48]
    end
    if v49 and v_u_1.grid(p47) then
        return v_u_1.grid(p47) * CFrame.new(v49.x, v49.y, v49.z) * CFrame.Angles(0, v_u_5[v49.dir], 0)
    else
        return nil
    end
end
function v_u_1.model(p50, p51) -- name: model
    -- upvalues: (copy) v_u_9
    local v52 = v_u_9[p50]
    if v52 then
        if v52.slots[p51] then
            return v52.slots[p51].model
        elseif p51 == #v52.slots + 1 then
            return v52.finish
        else
            return nil
        end
    else
        return nil
    end
end
function v_u_1.start(p_u_53) -- name: start
    -- upvalues: (ref) v_u_2, (ref) v_u_3, (ref) v_u_4, (copy) v_u_9, (copy) v_u_1, (copy) v_u_5
    local v_u_54 = game:GetService("Players")
    local v55 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
    local v_u_56 = require(v55:WaitForChild("Builder"))
    local v_u_57 = require(v55:WaitForChild("Config"))
    local v_u_58 = require(v55:WaitForChild("Course"))
    local v_u_59 = require(v55:WaitForChild("Icons"))
    local v_u_60 = require(v55:WaitForChild("Pieces"))
    local v_u_61 = require(v55:WaitForChild("Sim"))
    local v_u_62 = (v_u_58.WIDE - 1) * v_u_61.SPAN
    local v_u_63 = (v_u_58.DEEP - 1) * v_u_61.SPAN
    local v_u_64 = v_u_61.SPAN / 40
    local v65 = v_u_62 ^ 2 + v_u_63 ^ 2
    v_u_2 = math.sqrt(v65) * 0.55
    local v66 = v_u_2 + 135 * v_u_64
    local v67 = v_u_2 + 325 * v_u_64
    v_u_3 = v66
    v_u_4 = v67
    local v_u_68 = v_u_57.COLORS
    local v_u_69 = Instance.new("Folder")
    v_u_69.Name = "Obbies"
    v_u_69.Parent = workspace
    local v_u_70 = {}
    local function v_u_75(p71, p72, ...) -- name: try
        -- upvalues: (copy) v_u_70
        local v73, v74 = pcall(p72, ...)
        if not (v73 or v_u_70[p71]) then
            v_u_70[p71] = true
            warn((("[Obby] World, %*: %*"):format(p71, v74)))
        end
        return v73, v74
    end
    local v_u_76 = nil
    task.spawn(function()
        -- upvalues: (copy) v_u_75, (ref) v_u_76
        local v77 = script.Parent:WaitForChild("Effects", 10)
        local v78, v79 = v_u_75("Effects", require, v77)
        if not v78 then
            v79 = nil
        end
        v_u_76 = v79
    end)
    local function v_u_104(p80, p81, p82) -- name: say
        if not p80 then
            return nil
        end
        local v83 = "Words" .. (not p81 and "" or p81.Name)
        local v84 = p80:FindFirstChild(v83)
        if not v84 then
            v84 = Instance.new(p81 and "SurfaceGui" or "BillboardGui")
            v84.Name = v83
            v84.LightInfluence = 0
            if p81 then
                local v85 = Enum.SurfaceGuiSizingMode.PixelsPerStud
                v84.Face = p81
                v84.SizingMode = v85
            end
            v84.Parent = p80
        end
        local v86 = ""
        local v87 = 0
        for _, v88 in p82 do
            v86 = v86 .. v88.text .. "\n"
            v87 = v87 + (v88.high or 1)
        end
        if v84:GetAttribute("Said") == v86 then
            return v84
        end
        v84:SetAttribute("Said", v86)
        if p81 then
            local v89 = v87 * 100 / p80.Size.Y
            v84.PixelsPerStud = math.min(40, v89)
        else
            v84.Size = UDim2.new(16, 48, v87 * 2, v87 * 6)
        end
        local v90 = 0
        for v91, v92 in p82 do
            local v93 = v84:FindFirstChild("Line" .. v91)
            if not v93 then
                v93 = Instance.new("TextLabel")
                local v94 = "Line" .. v91
                local v95 = Enum.Font.FredokaOne
                v93.Name = v94
                v93.BackgroundTransparency = 1
                v93.Font = v95
                v93.TextScaled = true
                local v96 = Instance.new("UIStroke")
                v96.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
                v96.Thickness = 0.1
                local v97 = Enum.LineJoinMode.Round
                local v98 = Color3.new(0, 0, 0)
                v96.LineJoinMode = v97
                v96.Color = v98
                v96.Parent = v93
                v93.Parent = v84
            end
            local v99 = (v92.high or 1) / v87
            local v100 = v92.text
            local v101 = v92.color
            v93.Text = v100
            v93.TextColor3 = v101
            local v102 = UDim2.fromScale(0.04, v90 + v99 * 0.08)
            local v103 = UDim2.fromScale(0.92, v99 * 0.84)
            v93.Position = v102
            v93.Size = v103
            v90 = v90 + v99
        end
        return v84
    end
    local function v_u_112(p105, p106, p107) -- name: picture
        -- upvalues: (copy) v_u_59
        local v108 = p105:FindFirstChild("Picture")
        if p106 and not v108 then
            v108 = v_u_59.label(p106, {
                ["Name"] = "Picture",
                ["Size"] = nil,
                ["SizeConstraint"] = nil,
                ["Parent"] = nil,
                ["Size"] = UDim2.fromScale(1, 1),
                ["SizeConstraint"] = Enum.SizeConstraint.RelativeYY,
                ["Parent"] = p105
            })
        end
        if v108 then
            local v109 = p106 ~= nil
            local v110 = Vector2.new(p107, 0)
            local v111 = UDim2.fromScale(p107, 0)
            v108.Visible = v109
            v108.AnchorPoint = v110
            v108.Position = v111
        end
    end
    local v_u_113 = {}
    local function v_u_133(p114) -- name: paint
        -- upvalues: (ref) v_u_9, (copy) p_u_53, (ref) v_u_1, (copy) v_u_54, (copy) v_u_113, (copy) v_u_68, (copy) v_u_104
        local v115 = workspace:FindFirstChild("Plots")
        if v115 then
            v115 = v115:FindFirstChild("Plot" .. p114)
        end
        local v116 = v_u_9[p114]
        local v117
        if p114 == p_u_53.plot then
            v117 = p_u_53.state
        else
            v117 = nil
        end
        if v115 then
            local v_u_118 = v115:GetAttribute("Owner") or (not v116 and 0 or v116.course.owner)
            local v119 = v_u_1.part(p114, "Sign")
            local v120 = {}
            local v121
            if v_u_118 == 0 then
                v121 = "EMPTY"
            else
                local v122 = "%*\'s Obby"
                local v123 = v_u_54:GetPlayerByUserId(v_u_118)
                local v124
                if v123 then
                    v124 = v123.DisplayName
                else
                    if not v_u_113[v_u_118] then
                        v_u_113[v_u_118] = "Somebody"
                        task.spawn(function()
                            -- upvalues: (ref) v_u_54, (copy) v_u_118, (ref) v_u_113
                            local v125 = v_u_54.GetNameFromUserIdAsync
                            local v126 = v_u_54
                            local v127 = v_u_118
                            local v128, v129 = pcall(v125, v126, v127)
                            local v130 = v_u_113
                            local v131 = v_u_118
                            if not v128 then
                                v129 = v_u_113[v_u_118]
                            end
                            v130[v131] = v129
                        end)
                    end
                    v124 = v_u_113[v_u_118]
                end
                v121 = v122:format(v124)
            end
            v120.text = v121
            v120.color = v_u_68.white
            v_u_104(v119, Enum.NormalId.Front, { v120 })
            local v132 = not v117 and "" or ("%* %*, %* %*"):format(v117.tries, v117.tries == 1 and "try" or "tries", v117.finishes, v117.finishes == 1 and "finish" or "finishes")
            v_u_104(v119, Enum.NormalId.Back, { v120, v117 and {
                    ["text"] = nil,
                    ["color"] = nil,
                    ["high"] = 0.6,
                    ["text"] = v132,
                    ["color"] = v_u_68.yellow
                } or nil })
        end
    end
    local function v_u_162() -- name: mastery
        -- upvalues: (copy) p_u_53, (ref) v_u_9, (ref) v_u_1, (copy) v_u_61, (copy) v_u_64, (copy) v_u_58, (copy) v_u_104, (copy) v_u_112
        local v134 = p_u_53.state
        local v135 = v_u_9[p_u_53.plot]
        if v134 and (v135 and v134.version == v135.course.version) then
            for v136, v137 in v135.slots do
                local v138 = v134.mastery[v136] or 0
                local v139 = math.clamp(v138, 0, 1) * 100
                local v140 = math.round(v139)
                if not v137.model or v137.percent == v140 then
                    continue
                end
                v137.percent = v140
                local v141 = Color3.fromRGB(v_u_1.shade(v140 / 100))
                local v142 = v_u_61.PLATFORM + 1
                local v143 = v137.model:FindFirstChild("Mastery")
                if not v143 then
                    local v144 = v137.model
                    local v145 = Vector3.new(v142, 0.4, v142)
                    local v146 = v137.model:GetPivot() * CFrame.new(0, -1.15, 0)
                    v143 = Instance.new("Part")
                    local v147 = Enum.Material.SmoothPlastic
                    v143.Name = "Mastery"
                    v143.Size = v145
                    v143.CFrame = v146
                    v143.Color = v141
                    v143.Material = v147
                    v143.Anchored = true
                    v143.CanCollide = false
                    v143.CanQuery = false
                    v143.CanTouch = false
                    v143.CastShadow = false
                    v143.Parent = v144
                end
                v143.Color = v141
                local v148 = 0.7 * v_u_64
                local v149
                if v137.dir == 4 then
                    v149 = true
                elseif v137.dir == 2 or v136 <= 1 then
                    v149 = false
                else
                    v149 = v135.slots[v136 - 1].dir == 4
                end
                local v150, _, v151 = v_u_58.unplace(v137, v137.x + (v149 and -0.54 or 0.54) * v_u_61.PLATFORM, v137.y, v137.z + 0.75 * v_u_61.PLATFORM)
                local v152 = v_u_104
                local v153 = -v151
                local v154 = v143:FindFirstChild("Point") or Instance.new("Attachment")
                local v155 = Vector3.new(v150, 1.15, v153)
                v154.Name = "Point"
                v154.Position = v155
                v154.Parent = v143
                local v156 = v152(v154, nil, {
                    {
                        ["text"] = v140 == 100 and "" or v140 .. "%",
                        ["color"] = v141,
                        ["high"] = v148
                    }
                })
                v_u_112(v156, v140 == 100 and "check" or nil, v149 and 1 or 0)
                local v157 = 120 * v_u_64
                local v158 = p_u_53.mode ~= "run"
                local v159 = Vector2.new(v149 and -0.5 or 0.5, -0.35)
                v156.MaxDistance = v157
                v156.Enabled = v158
                v156.SizeOffset = v159
                local v160 = v156:FindFirstChild("Line1")
                local v161
                if v149 then
                    v161 = Enum.TextXAlignment.Right
                else
                    v161 = Enum.TextXAlignment.Left
                end
                v160.TextXAlignment = v161
                v137.words = v156
            end
        end
    end
    local v_u_163 = {}
    local function v_u_208(p164, p165) -- name: update
        -- upvalues: (ref) v_u_9, (copy) v_u_163, (copy) v_u_60, (copy) v_u_70, (copy) v_u_58, (ref) v_u_3, (ref) v_u_1, (ref) v_u_5, (ref) v_u_76, (copy) v_u_75, (copy) v_u_62, (copy) v_u_63, (ref) v_u_2, (copy) v_u_162
        local v166 = v_u_9[p164]
        local v167 = not v166 and {} or v166.slots
        if p165.owner == 0 then
            for _, v168 in v167 do
                v_u_163[v168] = nil
                if not v168.model then
                    continue
                end
                v168.model:Destroy()
            end
            if v166 and v166.pad then
                v166.pad:Destroy()
            end
            if v166 and v166.finish then
                v166.finish:Destroy()
            end
            v_u_9[p164] = nil
        else
            local v169 = {}
            local v170 = {}
            for v171, v172 in p165.ids do
                local v173 = v_u_60.byId[v172]
                if not v173 then
                    if v_u_70[v172] then
                        v173 = {
                            ["id"] = nil,
                            ["rise"] = 0,
                            ["parts"] = nil,
                            ["route"] = nil,
                            ["id"] = v172,
                            ["parts"] = {},
                            ["route"] = {}
                        }
                    else
                        v_u_70[v172] = true
                        warn((("[Obby] World, %*: no such piece, only its platform is drawn"):format(v172)))
                        v173 = {
                            ["id"] = nil,
                            ["rise"] = 0,
                            ["parts"] = nil,
                            ["route"] = nil,
                            ["id"] = v172,
                            ["parts"] = {},
                            ["route"] = {}
                        }
                    end
                end
                local v174 = v173.rise
                v169[v171] = v173
                v170[v171] = v174
            end
            local v175 = v_u_58.spots(p165.dirs, v170)
            local v176
            if v166 == nil or v166.course.owner ~= p165.owner then
                v176 = false
            else
                v176 = v166.away <= v_u_3
            end
            local v177 = {}
            for v178, v179 in v169 do
                local v180 = v175[v178]
                v177[v178] = {
                    ["id"] = v179.id,
                    ["x"] = v180.x,
                    ["y"] = v180.y,
                    ["z"] = v180.z,
                    ["dir"] = v180.dir,
                    ["piece"] = v179,
                    ["fresh"] = v176
                }
            end
            local v181 = v_u_1.diff(v167, v177)
            if v176 then
                if #v181.build == 0 then
                    for _, v182 in v181.remove do
                        local v183 = v167[v182]
                        local v184 = v_u_1.grid(p164) * CFrame.new(v183.x, v183.y, v183.z) * CFrame.Angles(0, v_u_5[v183.dir], 0)
                        if not v_u_76 then
                            continue
                        end
                        v_u_75("Effects.sell", v_u_76.sell, v184)
                    end
                end
                for v185, v186 in v177 do
                    if v181.move[v185] ~= v185 or v167[v185].dir == v186.dir then
                        continue
                    end
                    local v187 = v_u_1.grid(p164) * CFrame.new(v186.x, v186.y, v186.z) * CFrame.Angles(0, v_u_5[v186.dir], 0)
                    if v_u_76 then
                        v_u_75("Effects.turn", v_u_76.turn, v187)
                    end
                end
            end
            for _, v188 in v181.remove do
                local v189 = v167[v188]
                v_u_163[v189] = nil
                if not v189.model then
                    continue
                end
                v189.model:Destroy()
            end
            for v190, v191 in v177 do
                local v192 = v181.keep[v190] or v181.move[v190]
                if not v192 then
                    continue
                end
                local v193 = v167[v192]
                local v194 = v191.x
                local v195 = v191.y
                local v196 = v191.z
                local v197 = v191.dir
                v193.x = v194
                v193.y = v195
                v193.z = v196
                v193.dir = v197
                v177[v190] = v193
                if not (v193.model and v181.move[v190]) then
                    continue
                end
                v193.model:SetAttribute("Slot", v190)
                v193.model:PivotTo(v_u_1.grid(p164) * CFrame.new(v193.x, v193.y, v193.z) * CFrame.Angles(0, v_u_5[v193.dir], 0))
                v193.percent = nil
            end
            local v198 = v175[#v175].y
            local v199 = v175[1].y
            local v200 = v166 or {
                ["away"] = (1 / 0)
            }
            v200.course = {
                ["version"] = p165.version,
                ["owner"] = p165.owner,
                ["pieces"] = v169,
                ["spots"] = v175
            }
            v200.slots = v177
            v200.todo = true
            local v201 = v_u_62 / 2
            local v202 = (v198 + v199) / 2
            local v203 = v_u_63 / 2
            local v204 = Vector3.new(v201, v202, v203)
            local v205 = v_u_2
            local v206 = v198 - v199
            local v207 = v205 + math.abs(v206) / 2
            v200.mid = v204
            v200.reach = v207
            v_u_9[p164] = v200
            v_u_162()
        end
    end
    local function v_u_223(p209, p210, p211) -- name: raise
        -- upvalues: (copy) v_u_56, (ref) v_u_1, (ref) v_u_5, (copy) v_u_54, (copy) v_u_61, (copy) v_u_64, (copy) v_u_69, (copy) v_u_163, (ref) v_u_76, (copy) v_u_75
        local v212 = v_u_56.build(p211.piece, {
            ["noExit"] = true
        })
        local v213 = v_u_1.grid(p209) * CFrame.new(p211.x, p211.y, p211.z) * CFrame.Angles(0, v_u_5[p211.dir], 0)
        local v214 = p211.fresh
        local v215 = v_u_54.LocalPlayer.Character
        if v215 then
            v215 = v215.PrimaryPart
        end
        if v214 and v215 then
            local v216 = v213:PointToObjectSpace(v215.Position)
            local v217 = v216.X
            if math.abs(v217) > v_u_61.SPAN / 2 - 5 then
                v214 = true
            else
                local v218 = v216.Z + v_u_61.SPAN / 2
                if math.abs(v218) > v_u_61.SPAN / 2 + 6 then
                    v214 = true
                else
                    local v219 = v216.Y
                    v214 = math.abs(v219) > 30 * v_u_64
                end
            end
        end
        v212:SetAttribute("Plot", p209)
        v212:SetAttribute("Slot", p210)
        local v220
        if v214 then
            local v221 = 3 * v_u_64
            v220 = v213 + Vector3.new(0, v221, 0)
        else
            v220 = v213
        end
        v212:PivotTo(v220)
        p211.moves = v_u_56.moves(p211.piece)
        if p211.moves then
            v_u_56.move(v212, p211.piece, workspace:GetServerTimeNow())
        end
        v212.Parent = v_u_69
        p211.model = v212
        if v214 then
            local v222 = v_u_163
            p211.drop = os.clock()
            v222[p211] = p209
        elseif p211.fresh and v_u_76 then
            v_u_75("Effects.place", v_u_76.place, v213)
        end
    end
    local function v_u_241(p224, p225, p226, p227) -- name: chequer
        -- upvalues: (copy) v_u_68
        for v228 = 0, p225 - 1 do
            local v229 = {}
            for v230 = 0, p226 - 1 do
                local v231
                if (v230 + v228) % 2 == 0 then
                    v231 = v_u_68.white
                else
                    v231 = p227
                end
                local v232 = ColorSequenceKeypoint.new
                local v233 = v230 / p226 + (v230 > 0 and 0.001 or 0)
                table.insert(v229, v232(v233, v231))
                local v234 = ColorSequenceKeypoint.new
                local v235 = (v230 + 1) / p226
                table.insert(v229, v234(v235, v231))
            end
            local v236 = Instance.new("Frame")
            local v237 = Instance.new("UIGradient")
            local v238 = UDim2.fromScale(0, v228 / p225)
            local v239 = UDim2.fromScale(1, 1 / p225)
            v236.Position = v238
            v236.Size = v239
            local v240 = Color3.new(1, 1, 1)
            v236.BorderSizePixel = 0
            v236.BackgroundColor3 = v240
            v236.ZIndex = 0
            v237.Color = ColorSequence.new(v229)
            v237.Parent = v236
            v236.Parent = p224
        end
    end
    local function v_u_283(p242, p243) -- name: ends
        -- upvalues: (copy) v_u_61, (copy) v_u_69, (copy) v_u_68, (ref) v_u_1, (ref) v_u_5, (copy) v_u_56, (copy) v_u_241, (copy) v_u_104
        local v244 = p243.course.spots
        local v245 = #v244 == 1
        local v246 = v_u_61.PLATFORM / 2
        local v247 = p243.pad
        if not v247 then
            local v248 = v_u_69
            local v249 = v246 * 2 - 4
            local v250 = v246 * 2 - 4
            local v251 = Vector3.new(v249, 0.1, v250)
            local v252 = CFrame.identity
            local v253 = v_u_68.green
            v247 = Instance.new("Part")
            local v254 = Enum.Material.SmoothPlastic
            v247.Name = "StartPad"
            v247.Size = v251
            v247.CFrame = v252
            v247.Color = v253
            v247.Material = v254
            v247.Anchored = true
            v247.CanCollide = false
            v247.CanQuery = false
            v247.CanTouch = false
            v247.CastShadow = false
            v247.Parent = v248
        end
        local v255 = v244[1]
        local v256 = v_u_1.grid(p242) * CFrame.new(v255.x, v255.y, v255.z) * CFrame.Angles(0, v_u_5[v255.dir], 0) * CFrame.new(0, 0.05, 0)
        p243.pad = v247
        v247.CFrame = v256
        if p243.finish and p243.empty ~= v245 then
            p243.finish:Destroy()
            p243.finish = nil
        end
        if not p243.finish then
            local v257 = v_u_56.build({
                ["id"] = nil,
                ["rise"] = 0,
                ["parts"] = nil,
                ["route"] = nil,
                ["id"] = v245 and "Start" or "Finish",
                ["parts"] = {},
                ["route"] = {}
            }, {
                ["noExit"] = true
            })
            if not v245 then
                local v258 = v246 * 2 - 4
                local v259 = v246 * 2 - 4
                local v260 = Vector3.new(v258, 0.1, v259)
                local v261 = CFrame.new(0, 0.05, 0)
                local v262 = v_u_68.white
                local v263 = Instance.new("Part")
                local v264 = Enum.Material.SmoothPlastic
                v263.Name = "Pad"
                v263.Size = v260
                v263.CFrame = v261
                v263.Color = v262
                v263.Material = v264
                v263.Anchored = true
                v263.CanCollide = false
                v263.CanQuery = false
                v263.CanTouch = false
                v263.CastShadow = false
                v263.Parent = v257
                v_u_241(v_u_104(v263, Enum.NormalId.Top, {
                    {
                        ["text"] = "",
                        ["color"] = nil,
                        ["color"] = v_u_68.white
                    }
                }), 6, 6, v_u_68.black)
                local v265 = CFrame.new(-v246 - 0.8, 4.5, 0.5 - v246)
                local v266 = v_u_68.white
                local v267 = Instance.new("Part")
                local v268 = Enum.Material.SmoothPlastic
                v267.Name = "Post"
                v267.Size = Vector3.new(1, 11, 1)
                v267.CFrame = v265
                v267.Color = v266
                v267.Material = v268
                v267.Anchored = true
                v267.CanCollide = false
                v267.CanQuery = false
                v267.CanTouch = false
                v267.CastShadow = false
                v267.Parent = v257
                local v269 = CFrame.new(v246 + 0.8, 4.5, 0.5 - v246)
                local v270 = v_u_68.white
                local v271 = Instance.new("Part")
                local v272 = Enum.Material.SmoothPlastic
                v271.Name = "Post"
                v271.Size = Vector3.new(1, 11, 1)
                v271.CFrame = v269
                v271.Color = v270
                v271.Material = v272
                v271.Anchored = true
                v271.CanCollide = false
                v271.CanQuery = false
                v271.CanTouch = false
                v271.CastShadow = false
                v271.Parent = v257
                local v273 = (v246 * 2 + 2.6) / 5
                local v274 = v273 * 5
                local v275 = Vector3.new(v274, v273, 1)
                local v276 = CFrame.new(0, 10 + v273 / 2, 0.5 - v246)
                local v277 = v_u_68.white
                local v278 = Instance.new("Part")
                local v279 = Enum.Material.SmoothPlastic
                v278.Name = "Beam"
                v278.Size = v275
                v278.CFrame = v276
                v278.Color = v277
                v278.Material = v279
                v278.Anchored = true
                v278.CanCollide = false
                v278.CanQuery = false
                v278.CanTouch = false
                v278.CastShadow = false
                v278.Parent = v257
                for _, v280 in { Enum.NormalId.Front, Enum.NormalId.Back } do
                    v_u_241(v_u_104(v278, v280, {
                        {
                            ["text"] = "FINISH",
                            ["color"] = nil,
                            ["color"] = v_u_68.white
                        }
                    }), 2, 10, v_u_68.grey)
                end
            end
            v257:SetAttribute("Plot", p242)
            v257.Parent = v_u_69
            p243.finish = v257
            p243.empty = v245
        end
        local v281 = p243.finish
        local v282 = v244[#v244]
        v281:PivotTo(v_u_1.grid(p242) * CFrame.new(v282.x, v282.y, v282.z) * CFrame.Angles(0, v_u_5[v282.dir], 0))
    end
    local function v_u_290() -- name: build
        -- upvalues: (ref) v_u_9, (ref) v_u_1, (copy) v_u_75, (copy) v_u_223, (copy) p_u_53, (copy) v_u_162, (copy) v_u_283
        local v284 = nil
        local v285 = 0
        for v286, v287 in v_u_9 do
            if not v287.todo or (not v_u_1.grid(v286) or v284 and v287.away >= v284.away) then
                continue
            end
            v285 = v286
            v284 = v287
        end
        if not v284 then
            return false
        end
        for v288, v289 in v284.slots do
            if v289.model or v289.tried then
                continue
            end
            v289.tried = true
            v_u_75(v289.id, v_u_223, v285, v288, v289)
            if v285 == p_u_53.plot then
                v_u_162()
            end
            return true
        end
        v284.todo = false
        v_u_75("finish", v_u_283, v285, v284)
        return true
    end
    local v_u_291 = {}
    local v_u_292 = {}
    local function v_u_316(p293, p294) -- name: arches
        -- upvalues: (copy) v_u_57, (ref) v_u_1, (copy) v_u_291, (copy) v_u_292
        for v295 = 1, v_u_57.PLOTS do
            local v296 = v_u_1.grid(v295)
            local v297 = v_u_291[v295]
            if v296 and v297 then
                local v298 = v296:PointToObjectSpace(p293.CFrame.Position) - v297
                local v299 = v296:PointToObjectSpace(p293.Focus.Position) - v297
                local v300
                if v298.Z * v299.Z < 0 then
                    local v301 = v298.X + (v299.X - v298.X) * v298.Z / (v298.Z - v299.Z)
                    local v302 = math.abs(v301)
                    local v303 = v298.Z
                    v300 = v302 < math.abs(v303) + 25
                else
                    v300 = false
                end
                local v304 = v_u_292[v295] or 0
                local v305
                if v300 then
                    v305 = p294
                else
                    v305 = -p294
                end
                local v306 = v304 + v305 * 7
                local v307 = math.clamp(v306, 0, 1)
                local v308
                if v307 == v304 then
                    v308 = nil
                else
                    v308 = v_u_1.part(v295, "Sign")
                end
                if not v308 then
                    continue
                end
                v_u_292[v295] = v307
                local v309 = v308.Parent:FindFirstChild("Looks")
                for _, v310 in v309 and { v308, unpack(v309:GetChildren()) } or { v308 } do
                    if v310 ~= v308 and not string.find(v310.Name, "^Arch") then
                        continue
                    end
                    v310.LocalTransparencyModifier = v307
                end
                for _, v311 in { "WordsFront", "WordsBack" } do
                    local v312 = v308:FindFirstChild(v311)
                    if not v312 then
                        continue
                    end
                    v312.Enabled = v307 < 0.5
                end
            else
                local v313 = v_u_1.part(v295, "Sign")
                local v314 = v_u_291
                local v315
                if v296 and v313 then
                    v315 = v296:PointToObjectSpace(v313.Position)
                else
                    v315 = nil
                end
                v314[v295] = v315
            end
        end
    end
    local function v_u_326() -- name: vips
        -- upvalues: (copy) v_u_54, (copy) v_u_104, (copy) v_u_112
        for _, v317 in v_u_54:GetPlayers() do
            local v318
            if v317:GetAttribute("VIP") and v317.Character then
                v318 = v317.Character:FindFirstChild("Head")
            else
                v318 = nil
            end
            if not v318 then
                continue
            end
            local v319 = v_u_104(v318, nil, {
                {
                    ["text"] = "VIP",
                    ["color"] = nil,
                    ["color"] = Color3.fromRGB(255, 214, 64)
                }
            })
            local v320 = UDim2.fromOffset(74, 26)
            local v321 = Vector2.new(0, 1.3)
            v319.Size = v320
            v319.SizeOffset = v321
            v319.StudsOffsetWorldSpace = Vector3.new(0, 1.5, 0)
            v319.MaxDistance = 100
            v_u_112(v319, "crown", 0)
            local v322 = v319:FindFirstChild("Line1")
            local v323 = v319:FindFirstChild("Line1")
            local v324 = UDim2.new(0, 28, 0.08, 0)
            local v325 = UDim2.new(1, -30, 0.84, 0)
            v322.Position = v324
            v323.Size = v325
        end
    end
    local v_u_327 = 0
    game:GetService("RunService").PreAnimation:Connect(function(p328)
        -- upvalues: (ref) v_u_327, (copy) v_u_54, (copy) v_u_163, (ref) v_u_1, (ref) v_u_5, (copy) v_u_64, (ref) v_u_76, (copy) v_u_75, (ref) v_u_9, (copy) p_u_53, (copy) v_u_62, (copy) v_u_63, (copy) v_u_56, (copy) v_u_316, (copy) v_u_290
        local v329 = workspace.CurrentCamera
        if v329 then
            v_u_327 = v_u_327 + 1
            local v330 = v_u_54.LocalPlayer.Character
            if v330 then
                v330 = v330.PrimaryPart
            end
            local v331 = workspace:GetServerTimeNow()
            local v332 = os.clock()
            for v333, v334 in v_u_163 do
                local v335 = (v332 - v333.drop) / 0.18
                local v336 = math.min(v335, 1) - 1
                local v337 = v_u_1.grid(v334) * CFrame.new(v333.x, v333.y, v333.z) * CFrame.Angles(0, v_u_5[v333.dir], 0)
                local v338 = v333.model
                local v339 = 3 * v_u_64 * (v336 ^ 3 * 2 + v336 ^ 2)
                v338:PivotTo(v337 - Vector3.new(0, v339, 0))
                if v336 ~= 0 then
                    continue
                end
                v_u_163[v333] = nil
                if not v_u_76 then
                    continue
                end
                v_u_75("Effects.place", v_u_76.place, v337)
            end
            for v340, v341 in v_u_9 do
                local v342 = v_u_1.grid(v340)
                if not v342 then
                    continue
                end
                local v343 = v342 * v341.mid - v329.CFrame.Position
                local v344 = v340 == p_u_53.plot
                v341.away = v344 and 0 or v343.Magnitude
                if v330 and not v344 then
                    local v345 = v342:PointToObjectSpace(v330.Position)
                    local v346 = v345.X - v_u_62 / 2
                    if math.abs(v346) < v_u_62 / 2 + 20 then
                        local v347 = v345.Z - v_u_63 / 2
                        v344 = math.abs(v347) < v_u_63 / 2 + 20
                    else
                        v344 = false
                    end
                end
                if not v_u_1.due(v_u_327, v340, v344, v341.away, v343:Dot(v329.CFrame.LookVector) < -v341.reach) then
                    continue
                end
                for _, v348 in v341.slots do
                    if not (v348.moves and v348.model) then
                        continue
                    end
                    v348.moves = v_u_75(v348.id, v_u_56.move, v348.model, v348.piece, v331)
                end
            end
            v_u_75("arches", v_u_316, v329, p328)
            local v349 = os.clock()
            while v_u_290() and os.clock() - v349 < 0.002 do

            end
        end
    end)
    p_u_53.on("obby", function(p350, p351) -- name: heard
        -- upvalues: (copy) v_u_75, (copy) v_u_208, (copy) v_u_133
        v_u_75("obby", v_u_208, p350, p351)
        v_u_75("signs", v_u_133, p350)
    end)
    for v352, v353 in p_u_53.obbies do
        v_u_75("obby", v_u_208, v352, v353)
        v_u_75("signs", v_u_133, v352)
    end
    p_u_53.changed:Connect(function()
        -- upvalues: (copy) v_u_75, (copy) v_u_162, (copy) v_u_133, (copy) p_u_53
        v_u_75("mastery", v_u_162)
        v_u_75("signs", v_u_133, p_u_53.plot)
    end)
    p_u_53.modeChanged:Connect(function(p354)
        -- upvalues: (ref) v_u_9, (copy) p_u_53
        for _, v355 in not v_u_9[p_u_53.plot] and {} or v_u_9[p_u_53.plot].slots do
            if not v355.words then
                continue
            end
            v355.words.Enabled = p354 ~= "run"
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_57, (copy) v_u_75, (copy) v_u_133, (copy) v_u_326
        while true do
            for v356 = 1, v_u_57.PLOTS do
                v_u_75("signs", v_u_133, v356)
            end
            v_u_75("vips", v_u_326)
            task.wait(1)
        end
    end)
end
return v_u_1
