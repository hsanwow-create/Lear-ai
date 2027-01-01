local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("TextChatService")
local v3 = v1:WaitForChild("Obby")
local v_u_4 = require(v3:WaitForChild("Offers"))
local v_u_5 = require(v3:WaitForChild("Ui"))
local v_u_6 = require(script.Parent:WaitForChild("ClonesWindow"))
local v_u_7 = require(script.Parent:WaitForChild("Guide"))
local v_u_8 = require(script.Parent:WaitForChild("Run"))
local v9 = {}
local function v_u_13(p10) -- name: standing
    local v11 = {}
    for _, v12 in p10.stands do
        if v12.clone == "" then
            continue
        end
        table.insert(v11, v12)
    end
    return v11
end
local function v_u_46(p14) -- name: cashBox
    -- upvalues: (copy) v_u_5
    local v_u_15 = v_u_5.box(p14, "Cash", 0, 0, 500, 144)
    v_u_5.icon(v_u_15, "Icon", "cash", 0, 0, 104)
    local v_u_16 = v_u_5.text(v_u_15, "Amount", "", 116, 0, 340, 104, 92, v_u_5.CASH, "L")
    local v_u_17 = v_u_5.text(v_u_15, "Waits", "", 8, 98, 492, 46, 38, v_u_5.CASH, "L")
    local v_u_18 = v_u_5.card(v_u_15, "Boost", 0, 0, 236, 68, "gold", 12)
    local v_u_19 = v_u_5.text(v_u_18, "Clock", "", 0, 0, 236, 68, 42)
    local v_u_20 = 0
    local v_u_21 = 0
    local v_u_22 = 0
    local function v28(p23) -- name: place
        -- upvalues: (copy) v_u_18, (ref) v_u_22
        local v24 = v_u_18
        local v25
        if p23 then
            v25 = UDim2.fromOffset(8, -84)
        else
            local v26 = UDim2.fromOffset
            local v27 = v_u_22 / 50
            v25 = v26(math.ceil(v27) * 50 + 140, 20)
        end
        v24.Position = v25
    end
    v_u_18.Visible = os.clock() < v_u_21
    if v_u_18.Visible then
        v_u_5.say(v_u_19, (("x%* %*"):format(v_u_20, (v_u_5.clock(v_u_21 - os.clock())))))
    end
    task.spawn(function()
        -- upvalues: (copy) v_u_18, (ref) v_u_21, (ref) v_u_5, (copy) v_u_19, (ref) v_u_20
        while true do
            repeat
                task.wait(0.2)
                v_u_18.Visible = os.clock() < v_u_21
            until v_u_18.Visible
            v_u_5.say(v_u_19, (("x%* %*"):format(v_u_20, (v_u_5.clock(v_u_21 - os.clock())))))
        end
    end)
    local v_u_29 = 0
    local v_u_30 = 0
    local v_u_31 = nil
    local v_u_32 = 0
    local v_u_33 = false
    return v_u_15, function(p34)
        -- upvalues: (copy) v_u_17, (ref) v_u_5, (ref) v_u_20, (ref) v_u_21, (copy) v_u_18, (copy) v_u_19, (ref) v_u_22, (ref) v_u_31, (ref) v_u_29, (copy) v_u_16, (copy) v_u_15, (ref) v_u_30, (ref) v_u_32, (ref) v_u_33
        local v35 = p34.boosts[1]
        local v36 = p34.cash
        local v37 = 0
        for _, v38 in p34.stands do
            v37 = v37 + v38.money
        end
        v_u_17.Visible = v37 >= 1
        v_u_5.say(v_u_17, (("+%* on your stands"):format((v_u_5.cash(v37)))))
        local v39 = not v35 and 0 or os.clock() + v35.left
        if v35 and v35.times == v_u_20 then
            local v40 = v39 - v_u_21
            if math.abs(v40) > 1 then
                v_u_20 = not v35 and 0 or v35.times
                v_u_21 = v39
                v_u_18.Visible = os.clock() < v_u_21
                if v_u_18.Visible then
                    v_u_5.say(v_u_19, (("x%* %*"):format(v_u_20, (v_u_5.clock(v_u_21 - os.clock())))))
                end
            end
        else
            v_u_20 = not v35 and 0 or v35.times
            v_u_21 = v39
            v_u_18.Visible = os.clock() < v_u_21
            if v_u_18.Visible then
                v_u_5.say(v_u_19, (("x%* %*"):format(v_u_20, (v_u_5.clock(v_u_21 - os.clock())))))
            end
        end
        local v41 = v_u_5.width(v_u_5.cash(v36)) * 92
        v_u_22 = math.min(v41, 300)
        if v36 == v_u_31 then
            return
        elseif v_u_31 then
            if v_u_5.cash(v36) ~= v_u_5.cash(v_u_31) then
                v_u_5.bump(v_u_15, 1.12)
            end
            local v42 = v_u_29
            local v43 = os.clock()
            v_u_30 = v42
            v_u_31 = v36
            v_u_32 = v43
            if not v_u_33 then
                v_u_33 = true
                task.spawn(function()
                    -- upvalues: (ref) v_u_32, (ref) v_u_29, (ref) v_u_31, (ref) v_u_30, (ref) v_u_5, (ref) v_u_16, (ref) v_u_33
                    task.wait()
                    local v44 = (os.clock() - v_u_32) / 0.4
                    local v45
                    if v44 >= 1 then
                        v45 = v_u_31
                    else
                        v45 = v_u_30 + (v_u_31 - v_u_30) * v44
                    end
                    v_u_29 = v45
                    v_u_5.say(v_u_16, v_u_5.cash(v_u_29))
                    if v44 < 1 then
                        continue
                    end
                    v_u_33 = false
                end)
            end
        else
            v_u_29 = v36
            v_u_31 = v36
            v_u_5.say(v_u_16, v_u_5.cash(v36))
            return
        end
    end, v28
end
local function v_u_60(p47, p48, p49, p50, p51, p52, p53, p54) -- name: arrange
    -- upvalues: (copy) v_u_5
    v_u_5.icon(p47.design, "Icon", p48, p49[1], p49[2], p49[3])
    local v55 = p47.label
    local v56 = p47.label
    local v57 = p47.label
    local v58 = UDim2.fromOffset(p51, p52)
    local v59 = UDim2.fromOffset(p53, p54)
    v55.Position = v58
    v56.Size = v59
    v57.ZIndex = 2
    p47.say(p50)
end
local v_u_61 = {
    { "Rebirth", "rebirth", Enum.KeyCode.DPadUp },
    { "Shop", "shop", Enum.KeyCode.DPadDown },
    {
        "Clones",
        "clones",
        Enum.KeyCode.DPadLeft,
        "My AI"
    }
}
local v_u_62 = Color3.fromHex("ff4040")
local function v_u_111(p63) -- name: notes
    -- upvalues: (copy) v_u_5, (copy) v_u_62
    local v_u_64 = v_u_5.screen("Notes", 20)
    local v_u_65 = {}
    local function v_u_82(p66) -- name: draw
        -- upvalues: (ref) v_u_5, (copy) v_u_64, (ref) v_u_62
        local v67 = v_u_5.spot()
        local v68 = not v67 and 960 or v67.Size.X.Offset
        local v69 = v67 and v_u_5.width(p66.words) * 50 > v68 - 40 and 36 or 50
        local v70 = 0
        local v71 = 1
        local v72 = 0
        for v73 in string.gmatch(p66.words, "%S+") do
            local v74 = v_u_5.width(v73 .. " ") * v69
            if v70 > 0 and v70 + v74 > v68 - 40 then
                v71 = v71 + 1
                v70 = 0
            end
            v70 = v70 + v74
            v72 = math.max(v72, v70)
        end
        local v75 = v72 * 1.08 + 40
        local v76 = math.min(v75, v68)
        local v77 = v71 * v69
        if p66.box then
            p66.box:Destroy()
        end
        local v78 = v_u_5.box(v67 or v_u_64, "Note", 0, 0, v76, v77)
        v78.AnchorPoint = Vector2.new(0.5, 0.5)
        local v79
        if p66.colour == v_u_62 and v_u_5.opened == "SellClones" then
            v79 = Color3.new(1, 1, 1)
        else
            v79 = p66.colour
        end
        p66.text = v_u_5.lines(v78, "Words", p66.words, 0, 0, v76, v77, v69, v79)
        p66.edge = p66.text:FindFirstChildOfClass("UIStroke")
        local v80
        if v67 then
            local v81 = v67.Size.Y.Offset - v77
            v80 = math.max(v81, 0)
        else
            v80 = 110
        end
        p66.rise = v80
        p66.last = not v67 and 0 or -p66.rise / 2
        p66.box = v78
        p66.high = v77
        p66.placed = false
        return v71
    end
    local function v_u_91(p83) -- name: float
        local v84 = p83.till - os.clock()
        local v85 = math.max(v84, 0)
        local v86 = 1 - v85 / 0.6
        local v87 = math.clamp(v86, 0, 1)
        p83.text.Position = UDim2.fromOffset(0, p83.last + p83.rise * v85 / p83.stay)
        local v88 = p83.edge
        local v89 = p83.text
        local v90 = v87 * v87
        v88.Transparency = v87
        v89.TextTransparency = v90
    end
    local function v_u_97() -- name: stack
        -- upvalues: (ref) v_u_5, (copy) v_u_65
        local v92 = v_u_5.spot()
        local v93 = 236
        for v94, v95 in v_u_65 do
            local v96
            if v92 then
                v96 = UDim2.fromScale(0.5, 0.5)
            else
                v96 = UDim2.new(0.5, 0, 0, v93 + v95.high / 2)
            end
            if v95.placed then
                v_u_5.tween(v95.box, 0.15, {
                    ["Position"] = v96
                })
            else
                v95.box.Position = v96
                v95.placed = true
            end
            v95.box.Visible = not v92 or v94 == #v_u_65
            v93 = v93 + (v95.high + 8)
        end
    end
    v_u_5.onWindow(function()
        -- upvalues: (copy) v_u_65, (copy) v_u_82, (copy) v_u_91, (copy) v_u_97
        for _, v98 in v_u_65 do
            v_u_82(v98)
            v_u_91(v98)
        end
        v_u_97()
    end)
    p63.on("note", function(p99, p100)
        -- upvalues: (ref) v_u_5, (copy) v_u_65, (copy) v_u_91, (copy) v_u_97, (ref) v_u_62, (copy) v_u_82
        v_u_5.sound(p100 ~= "good" and p100 ~= "gift" and "deny" or p100)
        for v101, v102 in v_u_65 do
            if v102.words ~= p99 then
                continue
            end
            local v103 = v_u_65
            local v104 = table.remove(v_u_65, v101)
            table.insert(v103, v104)
            v102.till = os.clock() + v102.stay
            v_u_91(v102)
            v_u_97()
            v_u_5.bump(v102.box)
            return
        end
        if #v_u_65 == 3 then
            local v105 = v_u_65[1]
            local v106 = table.find(v_u_65, v105)
            if v106 then
                table.remove(v_u_65, v106)
                v105.till = 0
                v105.box:Destroy()
                v_u_97()
            end
        end
        local v107 = {
            ["words"] = p99
        }
        local v108
        if p100 == "good" or p100 == "gift" then
            v108 = v_u_5.CASH
        else
            v108 = v_u_62
        end
        v107.colour = v108
        v107.stay = (v_u_82(v107) - 1) * 1.5 + 2.5
        v107.till = os.clock() + v107.stay
        local v109 = v_u_65
        table.insert(v109, v107)
        v_u_97()
        v_u_5.bump(v107.box, 0.6)
        while os.clock() < v107.till do
            v_u_91(v107)
            task.wait()
        end
        local v110 = table.find(v_u_65, v107)
        if v110 then
            table.remove(v_u_65, v110)
            v107.till = 0
            v107.box:Destroy()
            v_u_97()
        end
    end)
end
function v9.start(p_u_112) -- name: start
    -- upvalues: (copy) v_u_5, (copy) v_u_46, (copy) v_u_61, (copy) v_u_60, (copy) v_u_13, (copy) v_u_8, (copy) v_u_7, (copy) v_u_2, (copy) v_u_6, (copy) v_u_4, (copy) v_u_111
    local v_u_113, v114, v_u_115 = v_u_5.screen("Hud", 1)
    local v_u_116, v_u_117, v_u_118 = v_u_46(v_u_113)
    v_u_5.mark("Cash", v_u_116)
    local v_u_119 = v_u_5.box(v_u_113, "Menu", 0, 0, 0, 0)
    local v120 = {}
    local v_u_121 = {}
    local v_u_122 = nil
    for v123, v124 in v_u_61 do
        local v_u_125 = v124[1]
        local function v126() -- name: press
            -- upvalues: (ref) v_u_5, (copy) v_u_125
            v_u_5.show(v_u_125)
        end
        local v127 = v_u_5.button(v_u_119, v_u_125, 0, 0, 136, 136, "black", "", v126, {
            ["size"] = 40
        })
        v_u_60(v127, v124[2], { 10, -2, 116 }, v124[4] or v_u_125, -8, 92, 152, 50)
        v_u_5.key(v127, v124[3], v126)
        v_u_5.mark(v_u_125, v127.area)
        if v123 < #v_u_61 then
            v120[v123] = v127.area
        else
            local v128 = v127.area
            v_u_122 = v127.area
            v128.Parent = v_u_113
        end
        v_u_121[v_u_125] = v_u_5.badge(v127.design, 126, 10)
        v_u_121[v_u_125].Visible = false
    end
    local function v129() -- name: build
        -- upvalues: (copy) p_u_112, (ref) v_u_5
        if p_u_112.state then
            p_u_112.setMode("build")
            v_u_5.shield()
        end
    end
    local function v130() -- name: run
        -- upvalues: (copy) p_u_112, (ref) v_u_13, (ref) v_u_8
        if p_u_112.state then
            if #p_u_112.state.ids == 0 then
                p_u_112.note("Build something first!")
                return
            elseif #v_u_13(p_u_112.state) == 0 then
                p_u_112.note("Equip an AI first!")
            else
                v_u_8.go()
            end
        else
            return
        end
    end
    local v_u_131 = v_u_5.box(v_u_115, "Row", 0, 0, v_u_5.TOP, 100)
    local v_u_132 = {}
    for v133, v134 in {
        {
            "Watch",
            "blue",
            function() -- name: watch
                -- upvalues: (copy) p_u_112
                p_u_112.setMode("watch")
            end,
            Enum.KeyCode.ButtonR1
        },
        {
            "Build",
            "orange",
            v129,
            Enum.KeyCode.ButtonY
        },
        {
            "Run",
            "grey",
            v130,
            Enum.KeyCode.ButtonX
        }
    } do
        local v135 = v134[1]
        local v136 = v_u_5.slab(v_u_131, v135, (v133 - 1) * 238, 0, 224, 88, v134[2], "", v134[3], 38)
        v136.area.Position = UDim2.fromOffset((v133 - 1) * 238 + 112, v136.area.Size.Y.Offset / 2)
        v136.design.Position = UDim2.new(0.5, 0, 0, 56)
        v_u_60(v136, string.lower(v135), { 4, 2, 72 }, string.upper(v135), 66, 0, 148, 78)
        v_u_5.key(v136, v134[4], v134[3])
        v136.design.Key.Position = UDim2.fromOffset(-14, 46)
        v_u_5.mark(v135, v136.area)
        v_u_132[v135] = v136
    end
    local function v137() -- name: goHome
        -- upvalues: (ref) v_u_8
        v_u_8.home()
    end
    local v_u_138 = v_u_5.button(v_u_113, "Home", 0, 0, 300, 132, "blue", "HOME", v137, {
        ["size"] = 64
    })
    v_u_5.place(v_u_138.area, 0.5, 1, 0, -20)
    v_u_5.key(v_u_138, Enum.KeyCode.ButtonB, v137)
    v_u_5.mark("Home", v_u_138.area)
    local function v146(p139, p140, p141, p142, p143, p144) -- name: eye
        -- upvalues: (ref) v_u_5, (copy) v_u_113
        local v145 = v_u_5.button(v_u_113, p139, 0, 0, p140, 96, p141, p142, p144, {
            ["size"] = 54
        })
        v_u_5.key(v145, p143, p144)
        return v145.area, v145
    end
    local v_u_147 = v146("Back", 300, "red", "BACK", Enum.KeyCode.ButtonB, function()
        -- upvalues: (copy) p_u_112
        p_u_112.setMode("play")
    end)
    local v148, v_u_149 = v_u_5.card(v_u_113, "Watched", 0, 0, 340, 104, "night")
    v_u_5.place(v148, 0.5, 1, 0, -24)
    local v_u_150 = v_u_5.text(v148, "Kind", "", 0, 4, 340, 52, 44)
    local v_u_151 = v_u_5.text(v148, "Knows", "", 0, 54, 340, 44, 38)
    local v_u_152 = { v148 }
    for v153, v_u_154 in {
        ["Before"] = { -1, "left", Enum.KeyCode.ButtonL1 },
        ["After"] = { 1, "right", Enum.KeyCode.ButtonR1 }
    } do
        local v155, v156 = v146(v153, 108, "blue", "", v_u_154[3], function()
            -- upvalues: (copy) p_u_112, (copy) v_u_154
            p_u_112.setWatched(v_u_154[1])
        end)
        v_u_5.icon(v156.design, "Icon", v_u_154[2], 16, 10, 76)
        v_u_5.place(v155, 0.5, 1, v_u_154[1] * 250, -10)
        table.insert(v_u_152, v155)
    end
    local v_u_157 = 0
    local v_u_158 = 1
    local v_u_159 = false
    local function v_u_180() -- name: mode
        -- upvalues: (copy) p_u_112, (copy) v_u_119, (ref) v_u_122, (copy) v_u_131, (copy) v_u_132, (ref) v_u_159, (ref) v_u_7, (ref) v_u_5, (copy) v_u_138, (copy) v_u_147, (ref) v_u_2, (ref) v_u_158, (copy) v_u_152, (ref) v_u_13, (copy) v_u_149, (copy) v_u_150, (copy) v_u_151, (copy) v_u_116, (ref) v_u_157, (copy) v_u_118
        local v160 = p_u_112.state
        local v161 = p_u_112.mode == "play"
        local v162 = p_u_112.mode == "watch"
        local v163
        if v160 == nil then
            v163 = false
        else
            v163 = #v160.ids > 0
        end
        local v164 = v_u_122
        v_u_119.Visible = v161
        v164.Visible = v161
        local v165 = v_u_131
        local v166 = v_u_132.Watch.area
        local v167 = v161 and not v_u_159
        if v167 then
            local v168
            if v160 then
                v168 = v_u_7.straight(v160)
            else
                v168 = v160
            end
            v167 = not v168
        end
        v165.Visible = v167
        v166.Visible = v163
        v_u_5.place(v_u_131, 0.5, 0, v163 and 0 or -119, 0)
        local v169 = v_u_138.area
        local v170 = v_u_147
        if v161 then
            v161 = p_u_112.away
        end
        v169.Visible = v161
        v170.Visible = v162
        local v171 = v_u_2:FindFirstChildOfClass("ChatWindowConfiguration")
        if v171 then
            v171.WidthScale = v_u_158
        end
        local v172 = v_u_5.mark
        local v173 = "Watch"
        local v174
        if v162 then
            v174 = v_u_147
        else
            v174 = v_u_132.Watch.area
        end
        v172(v173, v174)
        for _, v175 in v_u_152 do
            local v176
            if v162 then
                v176 = #v_u_13(v160) > 1
            else
                v176 = v162
            end
            v175.Visible = v176
        end
        if v162 and v160 then
            local v177 = v160.stands[p_u_112.watched]
            v_u_149(v_u_5.RARITY[v177.clone] or "night")
            v_u_5.say(v_u_150, (("%*. %*"):format(p_u_112.watched, v177.clone)))
            v_u_5.say(v_u_151, v_u_5.percent(v177.learned) .. " learned")
        end
        local v178 = v_u_116
        local v179
        if v160 == nil then
            v179 = false
        else
            v179 = p_u_112.mode ~= "gift"
        end
        v178.Visible = v179
        if p_u_112.mode == "build" then
            v_u_5.place(v_u_116, 0, 0, 24, v_u_157)
        else
            v_u_5.place(v_u_116, 0, 1, 24, -10)
        end
        v_u_118(v162)
    end
    v_u_5.place(v_u_119, 0, 0.5, 24, 0)
    local v_u_181 = v_u_159
    local v_u_182 = v_u_157
    local v_u_183 = v_u_158
    for v184, v185 in v120 do
        v_u_5.place(v185, 0, 0.5, 0, (v184 - (#v120 + 1) / 2) * 144)
    end
    v_u_5.place(v_u_122, 1, 0.5, -24, 0)
    v114(function(p186, p187, p188)
        -- upvalues: (ref) v_u_5, (copy) v_u_113, (ref) v_u_183, (copy) v_u_115, (ref) v_u_182, (copy) v_u_147, (copy) v_u_180
        local v189 = 1 / v_u_5.scaleOf(v_u_113).Scale
        local v190 = (v_u_115.Position.X.Offset - v_u_5.TOP / 2 - 16 * v189) / (0.4 * p186)
        v_u_183 = math.clamp(v190, 0.5, 1)
        local v191
        if p188 > 0 and p187 < 1100 then
            v191 = 0.27 * (p187 + 58 * v189) - 58 * v189
        else
            v191 = 58 * v189 + 0.175 * p187
        end
        v_u_182 = v191
        v_u_5.place(v_u_147, 1, 1, -24, -(p188 <= 0 and 24 or p188 + 12))
        v_u_180()
    end)
    local function v195() -- name: draw
        -- upvalues: (copy) p_u_112, (copy) v_u_117, (copy) v_u_180, (copy) v_u_132, (ref) v_u_13, (ref) v_u_6, (copy) v_u_121
        local v192 = p_u_112.state
        if v192 then
            v_u_117(v192)
            v_u_180()
            v_u_132.Run.paint(#v192.ids > 0 and #v_u_13(v192) > 0 and "green" or "grey")
            for v193, v194 in {
                ["Rebirth"] = v192.rebirth.ready,
                ["Clones"] = v_u_6.calls(v192)
            } do
                v_u_121[v193].Visible = v194
            end
        end
    end
    v195()
    p_u_112.changed:Connect(v195)
    p_u_112.modeChanged:Connect(v_u_180)
    p_u_112.awayChanged:Connect(v_u_180)
    p_u_112.watchedChanged:Connect(v_u_180)
    p_u_112.on("result", function(_, p196)
        -- upvalues: (copy) p_u_112, (ref) v_u_181, (copy) v_u_180
        if p196.first and p_u_112.state then
            v_u_181 = true
            v_u_180()
            task.wait(3)
            v_u_181 = false
            v_u_180()
        end
    end)
    p_u_112.on("gift", function(p197, p198)
        -- upvalues: (ref) v_u_4, (copy) p_u_112
        local v199 = v_u_4.byId[p198]
        local v200 = p_u_112.note
        local v201 = "A gift from %*: %*!"
        local v202
        if v199.group == "cash" then
            v202 = v199.line
        else
            v202 = v199.name
        end
        v200(v201:format(p197, v202), "gift")
    end)
    v_u_111(p_u_112)
end
return v9
