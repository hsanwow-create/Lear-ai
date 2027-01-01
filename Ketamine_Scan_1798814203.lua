local v_u_1 = game:GetService("GuiService")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("StarterGui")
local v5 = game:GetService("UserInputService")
local v_u_6 = v3:WaitForChild("LiveStatsAsk")
local v7 = v3:WaitForChild("LiveStatsTell")
local v_u_8 = workspace.CurrentCamera
while v_u_8.ViewportSize.X < 2 do
    task.wait()
end
local v9
if v_u_1:IsTenFootInterface() then
    v9 = "Console"
elseif v5.TouchEnabled and not v5.MouseEnabled then
    local v10 = v_u_8.ViewportSize.X
    local v11 = v_u_8.ViewportSize.Y
    v9 = math.min(v10, v11) >= 600 and "Tablet" or "Phone"
else
    v9 = "PC"
end
v7:FireServer(v9)
local v_u_12 = {
    "Phone",
    "Tablet",
    "PC",
    "Console",
    "Unknown"
}
local function v_u_22(p13, p14, p15, p16) -- name: total
    -- upvalues: (copy) v_u_12
    local v17 = {
        ["n"] = 0,
        ["s"] = 0,
        ["h"] = nil,
        ["h"] = {}
    }
    for _, v18 in v_u_12 do
        local v19
        if p16 and p16 ~= v18 then
            v19 = nil
        else
            v19 = p13[("%*|%*|%*"):format(p14, v18, p15)]
        end
        if not v19 then
            continue
        end
        v17.n = v17.n + v19.n
        v17.s = v17.s + v19.s
        for v20, v21 in v19.h do
            v17.h[v20] = (v17.h[v20] or 0) + v21
        end
    end
    return v17
end
local function v_u_32(p23) -- name: median
    local v24 = {}
    for v25, v26 in p23.h do
        local v27 = { tonumber(v25), v26 }
        table.insert(v24, v27)
    end
    table.sort(v24, function(p28, p29)
        return p28[1] < p29[1]
    end)
    local v30 = 0
    for _, v31 in v24 do
        if v30 + v31[2] >= p23.n / 2 then
            return 1.1 ^ (v31[1] + (p23.n / 2 - v30) / v31[2])
        end
        v30 = v30 + v31[2]
    end
    return nil
end
local function v_u_35(p33) -- name: clock
    if p33 then
        local v34 = math.round(p33)
        if v34 < 60 then
            return ("%*s"):format(v34)
        elseif v34 < 3600 then
            return string.format("%dm %02ds", v34 // 60, v34 % 60)
        else
            return string.format("%dh %02dm", v34 // 3600, v34 % 3600 // 60)
        end
    else
        return "-"
    end
end
local v_u_36 = Color3.new(1, 1, 1)
local v_u_37 = Color3.fromRGB(170, 174, 184)
local v_u_38 = Color3.fromRGB(47, 139, 240)
local v_u_39 = Color3.fromRGB(255, 104, 104)
local v_u_40 = Color3.fromRGB(255, 208, 100)
local v_u_41 = Color3.fromRGB(20, 22, 28)
local v_u_42 = Color3.fromRGB(52, 56, 68)
local v_u_43 = {
    { "PLAYERS", 565 },
    { "% OF 1", 640 },
    { "DROP", 700 },
    { "MEDIAN", 785 },
    { "AVG", 860 },
    { "PHONE", 932 },
    { "TABLET", 1000 },
    { "PC", 1064 },
    { "CONSOLE", 1138 }
}
local v_u_44 = {
    { "PLAYERS", 250 },
    { "NEW", 340 },
    { "VISITS", 440 },
    { "PLAYTIME EACH", 590 },
    { "AVG VISIT", 710 },
    { "MEDIAN VISIT", 850 },
    { "D1", 960 },
    { "D7", 1070 }
}
local v_u_45 = nil
local v_u_46 = true
local v_u_47 = 1
local v_u_48 = nil
local v_u_49 = 1
local v_u_50 = nil
local v_u_51 = false
local v_u_52 = nil
local function v_u_66(p53, p54, p55, p56, p57, p58, p59) -- name: text
    -- upvalues: (copy) v_u_36
    local v60 = {
        ["BackgroundTransparency"] = 1,
        ["Position"] = nil,
        ["Size"] = nil,
        ["Text"] = nil,
        ["TextColor3"] = nil,
        ["TextSize"] = 15,
        ["FontFace"] = nil,
        ["TextXAlignment"] = nil,
        ["TextTruncate"] = nil,
        ["Position"] = UDim2.fromOffset(p55, p56),
        ["Size"] = UDim2.fromOffset(p57, p58),
        ["Text"] = p54,
        ["TextColor3"] = v_u_36,
        ["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
        ["TextXAlignment"] = Enum.TextXAlignment.Left,
        ["TextTruncate"] = Enum.TextTruncate.AtEnd
    }
    local v61 = Instance.new("TextLabel")
    for v62, v63 in v60 do
        v61[v62] = v63
    end
    v61.Parent = p53
    for v64, v65 in p59 or {} do
        v61[v64] = v65
    end
    return v61
end
local function v_u_72(p67, p68, p69, p70, p71) -- name: cell
    -- upvalues: (copy) v_u_66
    v_u_66(p67, p68, p69 - 130, 0, 130, 34, {
        ["TextXAlignment"] = nil,
        ["TextColor3"] = nil,
        ["TextTransparency"] = nil,
        ["TextSize"] = 14,
        ["TextXAlignment"] = Enum.TextXAlignment.Right,
        ["TextColor3"] = p70,
        ["TextTransparency"] = p71 and 0.5 or 0
    })
end
local function v_u_78() -- name: load
    -- upvalues: (ref) v_u_51, (ref) v_u_47, (copy) v_u_6, (copy) v_u_78, (ref) v_u_50, (ref) v_u_52
    if not v_u_51 then
        v_u_51 = true
        local v73 = v_u_47
        local v74 = v_u_6.InvokeServer
        local v75 = v_u_6
        local v76, v77 = pcall(v74, v75, v73)
        v_u_51 = false
        if v73 ~= v_u_47 then
            return v_u_78()
        end
        v_u_50 = v76 and v77 and v77 or {
            ["funnels"] = nil,
            ["sums"] = nil,
            ["days"] = nil,
            ["funnels"] = not v_u_50 and {} or v_u_50.funnels
        }
        v_u_52()
    end
end
local function v_u_114(p79, p80, p81, p82, p83, p84, p_u_85, p86) -- name: tabs
    -- upvalues: (copy) v_u_42, (copy) v_u_38, (copy) v_u_36, (copy) v_u_37
    local v87 = {
        ["BackgroundColor3"] = nil,
        ["BackgroundTransparency"] = 0.4,
        ["BorderSizePixel"] = 0,
        ["Position"] = nil,
        ["Size"] = nil,
        ["CanvasSize"] = nil,
        ["AutomaticCanvasSize"] = nil,
        ["ScrollingDirection"] = nil,
        ["ScrollBarThickness"] = 3,
        ["BackgroundColor3"] = v_u_42,
        ["Position"] = UDim2.fromOffset(p80, p81),
        ["Size"] = UDim2.fromOffset(p82, 42),
        ["CanvasSize"] = UDim2.new(),
        ["AutomaticCanvasSize"] = Enum.AutomaticSize.X,
        ["ScrollingDirection"] = Enum.ScrollingDirection.X
    }
    local v88 = Instance.new("ScrollingFrame")
    for v89, v90 in v87 do
        v88[v89] = v90
    end
    v88.Parent = p79
    local v91 = {
        ["CornerRadius"] = UDim.new(0, 8)
    }
    local v92 = Instance.new("UICorner")
    for v93, v94 in v91 do
        v92[v93] = v94
    end
    v92.Parent = v88
    local v95 = {
        ["FillDirection"] = Enum.FillDirection.Horizontal,
        ["SortOrder"] = Enum.SortOrder.LayoutOrder
    }
    local v96 = Instance.new("UIListLayout")
    for v97, v98 in v95 do
        v96[v97] = v98
    end
    v96.Parent = v88
    for v_u_99, v100 in p83 do
        local v101 = {
            ["AutoButtonColor"] = true,
            ["AutomaticSize"] = nil,
            ["BackgroundColor3"] = nil,
            ["BackgroundTransparency"] = nil,
            ["BorderSizePixel"] = 0,
            ["FontFace"] = nil,
            ["LayoutOrder"] = nil,
            ["Size"] = nil,
            ["Text"] = nil,
            ["TextColor3"] = nil,
            ["TextSize"] = 14,
            ["AutomaticSize"] = Enum.AutomaticSize.X,
            ["BackgroundColor3"] = v_u_38,
            ["BackgroundTransparency"] = v_u_99 == p84 and 0 or 1,
            ["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
            ["LayoutOrder"] = v_u_99,
            ["Size"] = UDim2.fromOffset(0, 38),
            ["Text"] = v100
        }
        local v102
        if v_u_99 == p84 then
            v102 = v_u_36
        else
            v102 = v_u_37
        end
        v101.TextColor3 = v102
        local v103 = Instance.new("TextButton")
        for v104, v105 in v101 do
            v103[v104] = v105
        end
        v103.Parent = v88
        local v106 = {
            ["CornerRadius"] = UDim.new(0, 8)
        }
        local v107 = Instance.new("UICorner")
        for v108, v109 in v106 do
            v107[v108] = v109
        end
        v107.Parent = v103
        local v110 = {
            ["PaddingLeft"] = UDim.new(0, 14),
            ["PaddingRight"] = UDim.new(0, 14)
        }
        local v111 = Instance.new("UIPadding")
        for v112, v113 in v110 do
            v111[v112] = v113
        end
        v111.Parent = v103
        v103.Activated:Connect(function()
            -- upvalues: (copy) p_u_85, (copy) v_u_99
            p_u_85(v_u_99)
        end)
    end
    v88.CanvasPosition = Vector2.new(p86 or 0, 0)
    return v88
end
local v_u_115 = 0
local v_u_116 = 0
local function v_u_117() -- name: close
    -- upvalues: (ref) v_u_45, (copy) v_u_4, (ref) v_u_46
    if v_u_45 then
        v_u_45:Destroy()
        v_u_45 = nil
        v_u_4:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, v_u_46)
    end
end
v_u_52 = function() -- name: draw
    -- upvalues: (ref) v_u_45, (copy) v_u_8, (copy) v_u_1, (copy) v_u_41, (copy) v_u_42, (copy) v_u_36, (copy) v_u_117, (ref) v_u_50, (ref) v_u_49, (copy) v_u_114, (ref) v_u_116, (ref) v_u_52, (ref) v_u_115, (ref) v_u_47, (copy) v_u_78, (ref) v_u_48, (copy) v_u_12, (copy) v_u_66, (copy) v_u_37, (copy) v_u_44, (copy) v_u_43, (copy) v_u_22, (copy) v_u_35, (copy) v_u_32, (copy) v_u_72, (copy) v_u_38, (copy) v_u_39, (copy) v_u_40
    if v_u_45 then
        v_u_45:ClearAllChildren()
        local v118 = v_u_8.ViewportSize.Y - v_u_1:GetGuiInset().Y - 12
        local v119 = (v_u_8.ViewportSize.X - 16) / 1180
        local v120 = v118 / 380
        local v121 = math.min(v119, v120, 1.25)
        local v122 = v118 / v121
        local v123 = math.min(620, v122)
        local v124 = v_u_45
        local v125 = {
            ["Active"] = true,
            ["AnchorPoint"] = nil,
            ["BackgroundColor3"] = nil,
            ["BackgroundTransparency"] = 0.08,
            ["BorderSizePixel"] = 0,
            ["Position"] = nil,
            ["Size"] = nil,
            ["AnchorPoint"] = Vector2.new(0.5, 0.5),
            ["BackgroundColor3"] = v_u_41,
            ["Position"] = UDim2.fromScale(0.5, 0.5),
            ["Size"] = UDim2.fromOffset(1180, v123)
        }
        local v126 = Instance.new("Frame")
        for v127, v128 in v125 do
            v126[v127] = v128
        end
        v126.Parent = v124
        local v129 = {
            ["CornerRadius"] = UDim.new(0, 12)
        }
        local v130 = Instance.new("UICorner")
        for v131, v132 in v129 do
            v130[v131] = v132
        end
        v130.Parent = v126
        local v133 = Instance.new("UIScale")
        for v134, v135 in {
            ["Scale"] = v121
        } do
            v133[v134] = v135
        end
        v133.Parent = v126
        local v136 = {
            ["BackgroundColor3"] = nil,
            ["BorderSizePixel"] = 0,
            ["FontFace"] = nil,
            ["Position"] = nil,
            ["Size"] = nil,
            ["Text"] = "X",
            ["TextColor3"] = nil,
            ["TextSize"] = 18,
            ["BackgroundColor3"] = v_u_42,
            ["FontFace"] = Font.fromEnum(Enum.Font.GothamBold),
            ["Position"] = UDim2.fromOffset(1126, 12),
            ["Size"] = UDim2.fromOffset(42, 42),
            ["TextColor3"] = v_u_36
        }
        local v137 = Instance.new("TextButton")
        for v138, v139 in v136 do
            v137[v138] = v139
        end
        v137.Parent = v126
        local v140 = {
            ["CornerRadius"] = UDim.new(0, 8)
        }
        local v141 = Instance.new("UICorner")
        for v142, v143 in v140 do
            v141[v142] = v143
        end
        v141.Parent = v137
        v137.Activated:Connect(v_u_117)
        local v144 = not v_u_50 and {} or v_u_50.funnels
        local v145 = v_u_49
        local v146 = #v144 + 1
        v_u_49 = math.clamp(v145, 1, v146)
        local v147 = { "Overview" }
        for v148, v149 in v144 do
            v147[v148 + 1] = v149.name
        end
        local v_u_151 = v_u_114(v126, 12, 12, 1102, v147, v_u_49, function(p150)
            -- upvalues: (ref) v_u_49, (ref) v_u_116, (ref) v_u_52
            v_u_49 = p150
            v_u_116 = 0
            v_u_52()
        end, v_u_115)
        v_u_151:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            -- upvalues: (ref) v_u_115, (copy) v_u_151
            v_u_115 = v_u_151.CanvasPosition.X
        end)
        local v_u_152 = { 1, 7 }
        local v153 = {
            "ALL",
            "PHONE",
            "TABLET",
            "PC",
            "CONSOLE"
        }
        if v_u_49 > 1 then
            v_u_114(v126, 12, 62, 170, { "TODAY", "7 DAYS" }, table.find(v_u_152, v_u_47) or 1, function(p154)
                -- upvalues: (ref) v_u_47, (copy) v_u_152, (ref) v_u_52, (ref) v_u_78
                v_u_47 = v_u_152[p154]
                v_u_52()
                v_u_78()
            end)
        end
        v_u_114(v126, 194, 62, 410, v153, not v_u_48 and 1 or table.find(v_u_12, v_u_48) + 1, function(p155)
            -- upvalues: (ref) v_u_48, (ref) v_u_12, (ref) v_u_52
            local v156
            if p155 == 1 then
                v156 = nil
            else
                v156 = v_u_12[p155 - 1]
            end
            v_u_48 = v156
            v_u_52()
        end)
        v_u_66(v126, v_u_49 == 1 and "Everybody. D1, D7: new players back 1 or 7 days later. Faint: not over yet." or "New players only, by the day they first came. Time: total playtime.", 620, 62, 540, 42, {
            ["TextColor3"] = nil,
            ["TextSize"] = 13,
            ["TextColor3"] = v_u_37
        })
        local v157 = v144[v_u_49 - 1]
        local v158
        if v_u_50 then
            v158 = v_u_50.days
        else
            v158 = nil
        end
        local v159
        if v_u_50 then
            v159 = v_u_50.sums
        else
            v159 = nil
        end
        if v_u_50 then
            local v160
            if v_u_49 == 1 then
                v160 = not v158
            else
                v160 = not v159
            end
            if not v160 then
                local v161 = {
                    ["BackgroundTransparency"] = 1,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["Position"] = UDim2.fromOffset(12, 112),
                    ["Size"] = UDim2.fromOffset(1156, 34)
                }
                local v162 = Instance.new("Frame")
                for v163, v164 in v161 do
                    v162[v163] = v164
                end
                v162.Parent = v126
                v_u_66(v162, v_u_49 == 1 and "DAY" or "STEP", 12, 0, 100, 34, {
                    ["TextColor3"] = nil,
                    ["TextSize"] = 13,
                    ["TextColor3"] = v_u_37
                })
                local v165
                if v_u_49 == 1 then
                    v165 = v_u_44
                else
                    v165 = v_u_43
                end
                for _, v166 in v165 do
                    local v167 = v_u_37
                    v_u_66(v162, v166[1], v166[2] - 130, 0, 130, 34, {
                        ["TextXAlignment"] = nil,
                        ["TextColor3"] = nil,
                        ["TextTransparency"] = 0,
                        ["TextSize"] = 14,
                        ["TextXAlignment"] = Enum.TextXAlignment.Right,
                        ["TextColor3"] = v167
                    })
                end
                local v168 = {
                    ["BackgroundColor3"] = nil,
                    ["BorderSizePixel"] = 0,
                    ["Position"] = nil,
                    ["Size"] = nil,
                    ["BackgroundColor3"] = v_u_42,
                    ["Position"] = UDim2.new(0, 0, 1, -1),
                    ["Size"] = UDim2.new(1, 0, 0, 1)
                }
                local v169 = Instance.new("Frame")
                for v170, v171 in v168 do
                    v169[v170] = v171
                end
                v169.Parent = v162
                local v172 = {
                    ["AutomaticCanvasSize"] = nil,
                    ["BackgroundTransparency"] = 1,
                    ["BorderSizePixel"] = 0,
                    ["CanvasSize"] = nil,
                    ["Position"] = nil,
                    ["ScrollBarThickness"] = 4,
                    ["ScrollingDirection"] = nil,
                    ["Size"] = nil,
                    ["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
                    ["CanvasSize"] = UDim2.new(),
                    ["Position"] = UDim2.fromOffset(12, 148),
                    ["ScrollingDirection"] = Enum.ScrollingDirection.Y,
                    ["Size"] = UDim2.fromOffset(1156, v123 - 160)
                }
                local v_u_173 = Instance.new("ScrollingFrame")
                for v174, v175 in v172 do
                    v_u_173[v174] = v175
                end
                v_u_173.Parent = v126
                if v_u_49 == 1 then
                    for v176, v177 in v158 do
                        local v178 = {
                            ["BackgroundTransparency"] = 1,
                            ["Position"] = nil,
                            ["Size"] = nil,
                            ["Position"] = UDim2.fromOffset(0, (v176 - 1) * 34),
                            ["Size"] = UDim2.fromOffset(1150, 34)
                        }
                        local v179 = Instance.new("Frame")
                        for v180, v181 in v178 do
                            v179[v180] = v181
                        end
                        v179.Parent = v_u_173
                        local v182 = v_u_22(v177.sums, "@", "players", v_u_48).n
                        local v183 = v_u_22(v177.sums, "@", "new", v_u_48).n
                        local v184 = v_u_22(v177.sums, "@", "visit", v_u_48)
                        v_u_66(v179, v176 == 1 and "Today" or os.date("!%a %d %b", v177.day * 86400), 12, 0, 130, 34)
                        local v185 = {}
                        local v186 = tostring(v182)
                        local v187 = tostring(v183)
                        local v188 = v184.n
                        local v189 = tostring(v188)
                        local v190 = v_u_35
                        local v191
                        if v182 > 0 then
                            v191 = v_u_22(v177.sums, "@", "play", v_u_48).s / v182
                        else
                            v191 = nil
                        end
                        local v192 = v190(v191)
                        local v193 = v_u_35
                        local v194
                        if v184.n > 0 then
                            v194 = v184.s / v184.n
                        else
                            v194 = nil
                        end
                        local v195 = v193(v194)
                        local v196 = v_u_35((v_u_32(v184)))
                        local v197
                        if v183 > 0 and v176 > 1 then
                            local v198 = string.format
                            local v199 = "d" .. 1
                            v197 = v198("%.1f%%", v_u_22(v177.sums, "@", v199, v_u_48).n * 100 / v183)
                        else
                            v197 = "-"
                        end
                        local v200
                        if v183 > 0 and v176 > 7 then
                            local v201 = string.format
                            local v202 = "d" .. 7
                            v200 = v201("%.1f%%", v_u_22(v177.sums, "@", v202, v_u_48).n * 100 / v183)
                        else
                            v200 = "-"
                        end
                        __set_list(v185, 1, {v186, v187, v189, v192, v195, v196, v197, v200})
                        for v203, v204 in v185 do
                            local v205 = v_u_72
                            local v206 = v_u_44[v203][2]
                            local v207 = v_u_36
                            local v208
                            if v203 == 7 and v176 == 2 then
                                v208 = true
                            elseif v203 == 8 then
                                v208 = v176 == 8
                            else
                                v208 = false
                            end
                            v205(v179, v204, v206, v207, v208)
                        end
                    end
                    v_u_173.CanvasPosition = Vector2.new(0, v_u_116)
                    return
                else
                    local v209 = {}
                    local v210 = {}
                    local v211 = 0
                    local v212 = 0
                    for v213 in v157.steps do
                        v209[v213] = v_u_22(v159, v157.key, v213, v_u_48)
                        v210[v213] = v_u_32(v209[v213])
                        local v214 = (v213 <= 1 or not (v210[v213] and v210[v213 - 1])) and 0 or v210[v213] - v210[v213 - 1]
                        if v211 >= v214 then
                            continue
                        end
                        v212 = v213
                        v211 = v214
                    end
                    local v215 = v209[1].n
                    if v215 == 0 then
                        v_u_66(v_u_173, "No new players here yet. The numbers come about a minute after a step.", 12, 10, 900, 40, {
                            ["TextColor3"] = v_u_37
                        })
                    else
                        for v216, v217 in v157.steps do
                            local v218 = v209[v216]
                            local v219 = v216 <= 1 and 0 or v209[v216 - 1].n
                            local v220 = v219 <= 0 and 0 or 100 * (1 - v218.n / v219)
                            local v221 = {
                                ["BackgroundTransparency"] = 1,
                                ["Position"] = nil,
                                ["Size"] = nil,
                                ["Position"] = UDim2.fromOffset(0, (v216 - 1) * 34),
                                ["Size"] = UDim2.fromOffset(1150, 34)
                            }
                            local v222 = Instance.new("Frame")
                            for v223, v224 in v221 do
                                v222[v223] = v224
                            end
                            v222.Parent = v_u_173
                            v_u_66(v222, string.format("%02d %s", v216, v217), 12, 0, 220, 34)
                            local v225 = {
                                ["BackgroundColor3"] = nil,
                                ["BorderSizePixel"] = 0,
                                ["Position"] = nil,
                                ["Size"] = nil,
                                ["BackgroundColor3"] = v_u_42,
                                ["Position"] = UDim2.fromOffset(240, 8),
                                ["Size"] = UDim2.fromOffset(250, 18)
                            }
                            local v226 = Instance.new("Frame")
                            for v227, v228 in v225 do
                                v226[v227] = v228
                            end
                            v226.Parent = v222
                            local v229 = {
                                ["CornerRadius"] = UDim.new(0, 4)
                            }
                            local v230 = Instance.new("UICorner")
                            for v231, v232 in v229 do
                                v230[v231] = v232
                            end
                            v230.Parent = v226
                            if v218.n > 0 then
                                local v233 = {
                                    ["BackgroundColor3"] = nil,
                                    ["BorderSizePixel"] = 0,
                                    ["Size"] = nil,
                                    ["BackgroundColor3"] = v_u_38
                                }
                                local v234 = UDim2.fromScale
                                local v235 = v218.n / v215
                                v233.Size = v234(math.min(v235, 1), 1)
                                local v236 = Instance.new("Frame")
                                for v237, v238 in v233 do
                                    v236[v237] = v238
                                end
                                v236.Parent = v226
                                local v239 = {
                                    ["CornerRadius"] = UDim.new(0, 4)
                                }
                                local v240 = Instance.new("UICorner")
                                for v241, v242 in v239 do
                                    v240[v241] = v242
                                end
                                v240.Parent = v236
                            end
                            local v243 = v218.n < 5
                            local v244 = {}
                            local v245 = v218.n
                            local v246 = tostring(v245)
                            local v247 = string.format("%.1f%%", 100 * v218.n / v215)
                            local v248 = (v216 <= 1 or v219 <= 0) and "" or string.format("-%d%%", (math.round(v220)))
                            local v249 = v_u_35(v210[v216])
                            local v250 = v_u_35
                            local v251
                            if v218.n > 0 then
                                v251 = v218.s / v218.n
                            else
                                v251 = nil
                            end
                            __set_list(v244, 1, {v246, v247, v248, v249, v250(v251)})
                            for v252, v253 in v244 do
                                local v254
                                if v252 == 3 and v220 >= 20 then
                                    v254 = v_u_39
                                elseif v252 == 4 and v216 == v212 then
                                    v254 = v_u_40
                                elseif v252 == 3 or v252 == 5 then
                                    v254 = v_u_37
                                else
                                    v254 = v_u_36
                                end
                                local v255 = v_u_72
                                local v256 = v_u_43[v252][2]
                                local v257
                                if v252 >= 4 then
                                    v257 = v243
                                else
                                    v257 = false
                                end
                                v255(v222, v253, v256, v254, v257)
                            end
                            for v258 = 1, 4 do
                                local v259 = v_u_22(v159, v157.key, v216, v_u_12[v258])
                                v_u_72(v222, v_u_35((v_u_32(v259))), v_u_43[v258 + 5][2], v_u_37, v259.n < 5)
                            end
                        end
                        v_u_173.CanvasPosition = Vector2.new(0, v_u_116)
                        v_u_173:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                            -- upvalues: (ref) v_u_116, (copy) v_u_173
                            v_u_116 = v_u_173.CanvasPosition.Y
                        end)
                    end
                end
            end
        end
        v_u_66(v126, v_u_50 and "The numbers could not be read. It tries again in a minute." or "Loading...", 24, 160, 800, 40, {
            ["TextColor3"] = v_u_37
        })
    end
end
v_u_8:GetPropertyChangedSignal("ViewportSize"):Connect(function()
    -- upvalues: (ref) v_u_52
    v_u_52()
end)
v7.OnClientEvent:Connect(function()
    -- upvalues: (ref) v_u_45, (copy) v_u_117, (ref) v_u_46, (copy) v_u_4, (copy) v_u_2, (ref) v_u_52, (copy) v_u_78
    if v_u_45 then
        return v_u_117()
    end
    v_u_46 = v_u_4:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
    v_u_4:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
    local v260 = v_u_2.LocalPlayer:WaitForChild("PlayerGui")
    local v261 = {
        ["DisplayOrder"] = 1000,
        ["Name"] = "LiveStats",
        ["ResetOnSpawn"] = false,
        ["ZIndexBehavior"] = nil,
        ["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
    }
    local v262 = Instance.new("ScreenGui")
    for v263, v264 in v261 do
        v262[v263] = v264
    end
    v262.Parent = v260
    v_u_45 = v262
    v_u_52()
    while v_u_45 == v262 do
        v_u_78()
        task.wait(60)
    end
end)
