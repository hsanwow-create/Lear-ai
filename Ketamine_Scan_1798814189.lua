local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_2 = require(v1:WaitForChild("Config"))
local v_u_3 = require(v1:WaitForChild("Ui"))
local v_u_4 = require(script.Parent:WaitForChild("ClonePicture"))
local v_u_5 = {
    ["W"] = 740,
    ["H"] = 894,
    ["LOW"] = 140,
    ["HIGH"] = 190,
    ["MIDDLE"] = 152
}
local v_u_6 = v_u_5.LOW + 16
local v_u_7 = {
    ["Normal"] = Color3.fromRGB(255, 255, 255),
    ["Golden"] = Color3.fromRGB(255, 214, 64),
    ["Diamond"] = Color3.fromRGB(120, 232, 255),
    ["Rainbow"] = Color3.fromRGB(255, 120, 220),
    ["Galaxy"] = Color3.fromRGB(186, 120, 255),
    ["Christmas"] = Color3.fromRGB(255, 96, 88),
    ["Slime"] = Color3.fromRGB(150, 235, 60),
    ["Lava"] = Color3.fromRGB(255, 130, 40),
    ["Thunder"] = Color3.fromRGB(80, 140, 255),
    ["Shadow"] = Color3.fromRGB(170, 172, 190),
    ["Glitch"] = Color3.fromRGB(255, 50, 150),
    ["Hacker"] = Color3.fromRGB(60, 255, 100)
}
function v_u_5.short(p8, p9) -- name: short
    -- upvalues: (copy) v_u_3
    local v10 = p9 - p8.cash
    if #p8.ids == 0 then
        return "Build your obby first!"
    elseif v10 > 0 then
        return ("You need %* more!"):format((v_u_3.cash((math.ceil(v10)))))
    else
        return nil
    end
end
local v_u_11 = false
local v_u_12 = 0
function v_u_5.calm() -- name: calm
    -- upvalues: (ref) v_u_12, (ref) v_u_11
    local v13 = os.clock() - v_u_12
    v_u_12 = os.clock()
    local v14 = not v_u_11
    if v14 then
        v14 = v13 >= 0.4
    end
    return v14
end
function v_u_5.ask(p15, ...) -- name: ask
    -- upvalues: (ref) v_u_11
    if v_u_11 then
        return false, nil
    end
    v_u_11 = true
    local v16, v17 = p15.ask(...)
    v_u_11 = false
    return v16, v17
end
function v_u_5.button(p18, p19, p20, p21, p22, p23, p24) -- name: button
    -- upvalues: (copy) v_u_3
    local v25 = p19 == "Buy" and true or p19 == "Robux"
    local v26
    if v25 then
        v26 = v_u_3.raised
    else
        v26 = v_u_3.push
    end
    local v27 = v26(p18, p19, p21, 0, p22, 72, p23, "", p24, 52)
    local v28 = v27.area
    local v29 = v27.area
    local v30 = UDim2.new(0, p21 + p22 / 2, 0.5, 0)
    local v31 = UDim2.new(0, p22, 1, -8)
    v28.Position = v30
    v29.Size = v31
    v27.design.Position = UDim2.new(0.5, 0, 0.5, 27)
    local v32 = v27.label
    local v33 = v27.label
    local v34 = UDim2.fromOffset(3, 0)
    local v35 = UDim2.fromOffset(p22 - 6, v25 and 66 or 72)
    v32.Position = v34
    v33.Size = v35
    if not p20 then
        return v27, nil
    end
    local v36 = v_u_3.text(p18, p20, "", p21 - 8, 0, p22 + 16, 46, 38)
    v36.Position = UDim2.new(0, p21 - 8, 0.5, -59)
    return v27, v36
end
function v_u_5.new(p_u_37, p38, p_u_39, p40, p41, p_u_42, p_u_43, p44) -- name: new
    -- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_4, (copy) v_u_7, (copy) v_u_5
    local v_u_45 = 690 + (p44 or 0)
    local v46 = 470 + (p44 or 0)
    local v_u_47 = v_u_3.list(p38, "Rows", 12, p40, v_u_45 + 30, 0)
    v_u_47.Size = UDim2.new(0, v_u_45 + 30, 1, -p40)
    local v_u_48 = v_u_3.box(p38, "More", 12, 0, v_u_45 + 16, 80, nil, Color3.new())
    v_u_3.place(v_u_48, 0, 1, 12, 0)
    v_u_3.make("UIGradient", {
        ["Rotation"] = 90,
        ["Transparency"] = nil,
        ["Transparency"] = NumberSequence.new(1, 0.4)
    }, v_u_48)
    local v_u_49 = v_u_3.lines(p38, "Nobody", "", 60, p40 + 30, 620, 300, 52)
    local v_u_50 = {}
    local v_u_51 = {}
    local v_u_52 = {}
    local v_u_53 = {}
    local v_u_54 = 0
    local v_u_55 = 0
    local function v_u_75(p56) -- name: draw
        -- upvalues: (ref) v_u_3, (copy) p_u_37, (ref) v_u_55, (copy) v_u_47, (copy) v_u_45, (ref) v_u_50, (copy) v_u_51, (ref) v_u_6, (copy) v_u_52, (ref) v_u_4, (copy) p_u_39, (ref) v_u_7, (copy) p_u_42, (copy) v_u_48
        if v_u_3.opened == p_u_37 then
            local v57 = v_u_55
            local v58 = v_u_47.AbsoluteSize.Y
            local v59 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
            local v60 = v57 + v58 / math.max(v59, 0.01)
            local v61 = {}
            for v62, v63 in v_u_50 do
                if v_u_51[v62] + v63.high <= v_u_55 - v_u_6 or v_u_51[v62] >= v60 + v_u_6 then
                    continue
                end
                local v64 = v_u_52[(v62 - 1) % 9 + 1]
                v61[v64] = true
                local v65 = v64.card
                local v66 = v64.card
                local v67 = UDim2.fromOffset(6, v_u_51[v62])
                local v68 = UDim2.fromOffset(v_u_45, v63.high)
                v65.Position = v67
                v66.Size = v68
                v64.card.Visible = true
                if v64.kind ~= v63.kind then
                    v64.kind = v63.kind
                    v_u_3.say(v64.name, v63.kind)
                    if v64.picture then
                        v64.picture:Destroy()
                    end
                    local v_u_69 = v_u_4.make(v64.tile, v63.kind, 0, 0, 0, 0)
                    local v_u_70 = v64.tile.Head
                    v_u_69.Size = UDim2.fromScale(1, 1)
                    v_u_69.ChildAdded:Connect(function() -- name: there
                        -- upvalues: (copy) v_u_70, (copy) v_u_69
                        v_u_70.Visible = not v_u_69:FindFirstChildOfClass("WorldModel")
                    end)
                    v_u_70.Visible = not v_u_69:FindFirstChildOfClass("WorldModel")
                    v64.picture = v_u_69
                end
                if p56 or v64.one ~= v63 then
                    v64.one = v63
                    v64.at = v62
                    v64.button.area.Name = p_u_39 .. v63.id
                    v64.paint(v_u_3.RARITY[v63.kind])
                    v64.name.TextColor3 = v_u_7[v63.kind]
                    p_u_42(v64, v63)
                end
                for _, v71 in v64.others do
                    local v72
                    if v63.levels and (v_u_50[v62 + 1] and not v_u_50[v62 + 1].levels) then
                        v72 = v_u_52[v62 % 9 + 1].button.area
                    else
                        v72 = nil
                    end
                    v71.NextSelectionDown = v72
                end
            end
            for v73 in v_u_52[1].marks do
                v_u_3.mark(v73, nil)
            end
            for _, v74 in v_u_52 do
                v74.card.Visible = v61[v74] == true
                if not (v61[v74] and v74.one.mark) then
                    continue
                end
                v_u_3.mark(v74.one.mark, v74.marks[v74.one.mark])
            end
            v_u_48.Visible = v60 < v_u_47.CanvasSize.Y.Offset - 12
        end
    end
    local function v_u_81(p76, p77) -- name: move
        -- upvalues: (copy) v_u_47, (copy) v_u_45, (ref) v_u_3, (ref) v_u_55
        local v78 = Vector2.new
        local v79 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
        local v80 = v78(0, p76 * math.max(v79, 0.01))
        if p77 then
            v_u_3.tween(v_u_47, 0.2, {
                ["CanvasPosition"] = v80
            })
        else
            v_u_47.CanvasPosition = v80
            v_u_55 = p76
        end
    end
    local function v_u_98(p82, p83) -- name: reveal
        -- upvalues: (copy) v_u_47, (copy) v_u_45, (ref) v_u_55, (copy) v_u_51, (ref) v_u_50, (copy) v_u_81
        local v84 = v_u_47.AbsoluteSize.Y
        local v85 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
        local v86 = v84 / math.max(v85, 0.01)
        local v87 = v_u_55
        local v88 = v_u_51[p82] + v_u_50[p82].high + 60 - v86
        local v89 = v_u_51[p82] - 60
        local v90 = math.clamp(v87, v88, v89)
        local v91 = v_u_47.CanvasSize.Y.Offset
        local v92 = v_u_47.AbsoluteSize.Y
        local v93 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
        local v94 = v91 - v92 / math.max(v93, 0.01)
        local v95 = math.max(v94, 0)
        local v96 = math.clamp(v90, 0, v95)
        local v97 = v96 - v_u_55
        if math.abs(v97) > 1 then
            v_u_81(v96, p83)
        end
    end
    local v_u_99 = v_u_55
    local v_u_100 = v_u_50
    local v_u_101 = true
    for v102 = 1, 9 do
        local v103 = v_u_3.plate(v_u_47, "Row", 6, 0, v_u_45, v_u_5.LOW, "dark", 0)
        v103.Visible = false
        local v104, v105 = v_u_3.plate(v103, "Tile", 8, 8, 126, 0, "sky", 0)
        v104.Size = UDim2.new(0, 126, 1, -16)
        v_u_3.place(v_u_3.head(v104, 0, 0, 104), 0.5, 0.5, 0, 0)
        local v106 = v46 - 22 - v_u_5.MIDDLE
        local v107 = v_u_3.box(v103, "Who", v_u_5.MIDDLE, 0, v106, 0)
        local v_u_108 = nil
        local v109, v110 = v_u_5.button(v103, p_u_39, "Over", v46, 212, "green", function()
            -- upvalues: (copy) p_u_43, (ref) v_u_108
            p_u_43(v_u_108.one)
        end)
        v_u_108 = {
            ["one"] = nil,
            ["at"] = nil,
            ["card"] = nil,
            ["tile"] = nil,
            ["who"] = nil,
            ["name"] = nil,
            ["over"] = nil,
            ["button"] = nil,
            ["paint"] = nil,
            ["picture"] = nil,
            ["marks"] = nil,
            ["others"] = nil,
            ["at"] = v102,
            ["card"] = v103,
            ["tile"] = v104,
            ["who"] = v107,
            ["name"] = v_u_3.text(v107, "Name", "", 0, 0, v106, 52, 48, nil, "L"),
            ["over"] = v110,
            ["button"] = v109,
            ["paint"] = v105,
            ["marks"] = {},
            ["others"] = {}
        }
        p41(v_u_108)
        v_u_52[v102] = v_u_108
        local v_u_111 = v_u_108
        for _, v112 in v103:GetDescendants() do
            if not v112:IsA("GuiButton") then
                continue
            end
            v112.SelectionGained:Connect(function()
                -- upvalues: (copy) v_u_98, (ref) v_u_111
                v_u_98(v_u_111.at, true)
            end)
            if v112 == v109.area then
                continue
            end
            local v113 = v_u_111.others
            table.insert(v113, v112)
        end
    end
    v_u_47:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        -- upvalues: (ref) v_u_99, (copy) v_u_47, (copy) v_u_45, (copy) v_u_75
        local v114 = v_u_47.CanvasPosition.Y
        local v115 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
        v_u_99 = v114 / math.max(v115, 0.01)
        v_u_75(false)
    end)
    v_u_47:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        -- upvalues: (ref) v_u_99, (copy) v_u_47, (copy) v_u_45, (copy) v_u_75
        local v116 = v_u_99
        local v117 = Vector2.new
        local v118 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
        v_u_47.CanvasPosition = v117(0, v116 * math.max(v118, 0.01))
        v_u_99 = v116
        v_u_75(false)
    end)
    v_u_3.onWindow(function(p119)
        -- upvalues: (copy) p_u_37, (ref) v_u_53, (ref) v_u_54, (ref) v_u_99, (ref) v_u_101, (ref) v_u_3, (copy) v_u_52
        if p119 == p_u_37 then
            v_u_53 = {}
            v_u_54 = 0
            v_u_99 = 0
            v_u_101 = true
        else
            task.delay(0.2, function()
                -- upvalues: (ref) v_u_3, (ref) p_u_37, (ref) v_u_52
                if v_u_3.opened ~= p_u_37 then
                    for _, v120 in v_u_52 do
                        if not v120.picture then
                            continue
                        end
                        v120.picture:Destroy()
                        v120.picture = nil
                        v120.kind = nil
                    end
                end
            end)
        end
    end)
    return function(p121, p122)
        -- upvalues: (ref) v_u_53, (ref) v_u_54, (ref) v_u_100, (copy) v_u_51, (ref) v_u_3, (copy) v_u_47, (copy) v_u_49, (ref) v_u_101, (copy) v_u_45, (ref) v_u_99, (copy) v_u_98, (copy) v_u_75
        for _, v123 in p121 do
            if v_u_53[v123.id] then
                continue
            end
            v_u_54 = v_u_54 + 1
            v_u_53[v123.id] = v_u_54
        end
        table.sort(p121, function(p124, p125)
            -- upvalues: (ref) v_u_53
            return v_u_53[p124.id] < v_u_53[p125.id]
        end)
        v_u_100 = p121
        local v126 = 8
        local v127 = nil
        for v128, v129 in v_u_100 do
            v_u_51[v128] = v126
            v126 = v126 + (v129.high + 16)
            if v127 then
                continue
            end
            if v129.first then
                v127 = v128
            else
                v127 = nil
            end
        end
        v_u_3.long(v_u_47, v126)
        v_u_49.Visible = #v_u_100 == 0
        v_u_49.Text = p122 or ""
        if v_u_101 then
            v_u_101 = false
            local v130 = Vector2.new
            local v131 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
            v_u_47.CanvasPosition = v130(0, math.max(v131, 0.01) * 0)
            v_u_99 = 0
            if v127 then
                v_u_98(v127, false)
            end
        else
            local v132 = v_u_99
            local v133 = v_u_47.CanvasSize.Y.Offset
            local v134 = v_u_47.AbsoluteSize.Y
            local v135 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
            local v136 = v133 - v134 / math.max(v135, 0.01)
            if math.max(v136, 0) < v132 then
                local v137 = v_u_47.CanvasSize.Y.Offset
                local v138 = v_u_47.AbsoluteSize.Y
                local v139 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
                local v140 = v137 - v138 / math.max(v139, 0.01)
                local v141 = math.max(v140, 0)
                local v142 = Vector2.new
                local v143 = v_u_47.AbsoluteSize.X / (v_u_45 + 30)
                v_u_47.CanvasPosition = v142(0, v141 * math.max(v143, 0.01))
                v_u_99 = v141
            end
        end
        v_u_75(true)
    end
end
function v_u_5.learned(p144) -- name: learned
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v_u_145 = v_u_3.text(p144.tile, "Level", "", 0, 0, 126, 44, 36)
    v_u_3.place(v_u_145, 0, 1, 0, 0)
    v_u_145.ZIndex = 2
    local v_u_146, v147 = v_u_3.bar(p144.who, "Learned", 0, 54, 294, 34, "green", 4)
    local v_u_148 = v_u_3.text(v147, "Percent", "", 0, 0, 294, 34, 34)
    local v_u_149 = nil
    return function(p150)
        -- upvalues: (ref) v_u_3, (copy) v_u_145, (ref) v_u_2, (copy) v_u_148, (ref) v_u_149, (copy) v_u_146
        v_u_3.say(v_u_145, v_u_2.KIND[p150.kind].ofBest and "" or "Lv. " .. p150.level)
        v_u_3.say(v_u_148, v_u_3.percent(p150.learned))
        if v_u_149 ~= p150.learned then
            v_u_149 = p150.learned
            v_u_146(p150.learned)
        end
    end
end
return v_u_5
