local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v4 = game:GetService("RunService")
local v_u_5 = game:GetService("UserInputService")
local v_u_6 = require(v3:WaitForChild("Obby"):WaitForChild("Economy"))
local v_u_7 = require(v3:WaitForChild("Obby"):WaitForChild("Icons"))
local v8 = require(v3:WaitForChild("Obby"):WaitForChild("Sim"))
local v_u_9 = v8.SPAN
local v_u_10 = v8.PLATFORM / 2
local v_u_11 = v_u_9 / 40
local v_u_12 = v_u_10 / 5
local v_u_13 = 8 * v_u_9
local v_u_14 = 120 * v_u_11
local v_u_15 = Color3.fromRGB
local v_u_16 = Vector3.new
local v_u_17 = Vector2.new(180, 180)
local v_u_18 = v_u_15(255, 255, 255)
local v_u_19 = v_u_15(140, 180, 222)
local v_u_20 = v_u_15(13, 11, 31)
local v_u_21 = v_u_15(93, 255, 74)
local v22 = v_u_15(12, 122, 34)
local v_u_23 = v_u_15(255, 196, 20)
local v_u_24 = v_u_15(205, 96, 0)
local v_u_25 = v_u_15(255, 246, 180)
local v_u_26 = v_u_15(255, 45, 60)
local v27 = v_u_15(255, 150, 30)
local v_u_28 = v_u_15(255, 221, 40)
local v_u_29 = v_u_15(40, 215, 70)
local v_u_30 = v_u_15(40, 180, 255)
local v31 = v_u_15(160, 75, 255)
local v32 = v_u_15(255, 100, 190)
local v_u_33 = Random.new()
local function v_u_39(p34, p35) -- name: each
    local v36 = {}
    for v37, v38 in p34 do
        v36[v37] = p35(v38, v37)
    end
    return v36
end
local function v_u_44(p40, p41) -- name: curve
    -- upvalues: (copy) v_u_39
    local v_u_42 = p41 or 1
    return NumberSequence.new((v_u_39(p40, function(p43)
        -- upvalues: (copy) v_u_42
        return NumberSequenceKeypoint.new(p43[1], p43[2] * v_u_42, (p43[3] or 0) * v_u_42)
    end)))
end
local v_u_45 = {
    { 0, 0.4 },
    { 0.12, 0.8, 0.15 },
    { 0.3, 1, 0.25 },
    { 0.6, 0.75, 0.2 },
    { 1, 0 }
}
local v_u_46 = {
    { 0, 0.6 },
    { 0.08, 1, 0.25 },
    { 0.5, 0.9, 0.2 },
    { 0.75, 0.55 },
    { 1, 0 }
}
local v_u_47 = {
    { 0, 0.25 },
    { 0.17, 0.7 },
    { 0.33, 0.9 },
    { 0.5, 0.977 },
    { 0.67, 0.997 },
    { 1, 1 }
}
local v_u_48 = {
    { 0, 0 },
    { 0.16, 1.25 },
    { 0.3, 0.95 },
    { 0.75, 1 },
    { 1, 0 }
}
local function v_u_52(p49, p50, p51) -- name: flash
    -- upvalues: (copy) v_u_44
    return v_u_44({
        { 0, 1 },
        { p49, p51 },
        { p49 + p50, p51 },
        { 1, 1 }
    })
end
local function v_u_65(p53, p54, p55, p56, p57, p58) -- name: ball
    -- upvalues: (copy) v_u_17, (copy) v_u_46, (copy) v_u_39
    local v59 = {
        ["Texture"] = "rbxasset://textures/whiteCircle.png",
        ["Color"] = nil,
        ["Count"] = nil,
        ["Speed"] = nil,
        ["Life"] = nil,
        ["Drag"] = 3,
        ["SpreadAngle"] = nil,
        ["Acceleration"] = Vector3.new(0, -20, 0),
        ["Size"] = nil,
        ["ZOffset"] = 1,
        ["Color"] = p53,
        ["Count"] = p54,
        ["Speed"] = p55,
        ["Life"] = p57,
        ["SpreadAngle"] = v_u_17
    }
    local v60 = v_u_46
    local v_u_61 = p56 or 1
    v59.Size = NumberSequence.new((v_u_39(v60, function(p62)
        -- upvalues: (copy) v_u_61
        return NumberSequenceKeypoint.new(p62[1], p62[2] * v_u_61, (p62[3] or 0) * v_u_61)
    end)))
    for v63, v64 in p58 or {} do
        v59[v63] = v64
    end
    return v59
end
local function v83(p66, p67, p68, p69, p70, p71) -- name: balls
    -- upvalues: (copy) v_u_65, (copy) v_u_20
    local v72 = v_u_65
    local v73 = p66:Lerp(v_u_20, 0.4)
    local v74 = p67 * 0.7
    local v75 = math.ceil(v74)
    local v76 = { p68 * 0.85, p68 * 1.05 }
    local v77 = p69 * 1.2
    local v78 = { p70 * 0.65, p70 * 0.9 }
    local v79 = {
        ["ZOffset"] = 0
    }
    local v80 = {}
    for v81, v82 in p71 or {} do
        v79[v81] = v82
    end
    __set_list(v80, 1, {v72(v73, v75, v76, v77, v78, v79), (v_u_65(p66, p67, { p68 * 0.75, p68 }, p69, { p70 * 0.65, p70 }, p71))})
    return v80
end
local function v_u_101(p_u_84, p_u_85, p_u_86, p_u_87, p_u_88) -- name: puffs
    -- upvalues: (copy) v_u_17, (copy) v_u_45, (copy) v_u_39, (copy) v_u_19, (copy) v_u_18
    local function v100(p89, p90, p91, p92) -- name: tone
        -- upvalues: (copy) p_u_84, (copy) p_u_85, (copy) p_u_87, (ref) v_u_17, (ref) v_u_45, (copy) p_u_86, (ref) v_u_39, (copy) p_u_88
        local v93 = {
            ["Texture"] = "rbxasset://textures/whiteCircle.png",
            ["Color"] = nil,
            ["Count"] = nil,
            ["Speed"] = nil,
            ["Life"] = nil,
            ["Drag"] = 5,
            ["SpreadAngle"] = nil,
            ["Size"] = nil,
            ["ZOffset"] = nil,
            ["Color"] = p89
        }
        local v94 = p_u_84 * p90
        v93.Count = math.ceil(v94)
        v93.Speed = { p_u_85 * 0.4 * p91, p_u_85 * p91 }
        v93.Life = { p_u_87 * 0.6, p_u_87 }
        v93.SpreadAngle = v_u_17
        local v95 = v_u_45
        local v_u_96 = p_u_86 * p91 or 1
        v93.Size = NumberSequence.new((v_u_39(v95, function(p97)
            -- upvalues: (copy) v_u_96
            return NumberSequenceKeypoint.new(p97[1], p97[2] * v_u_96, (p97[3] or 0) * v_u_96)
        end)))
        v93.ZOffset = p92
        for v98, v99 in p_u_88 or {} do
            v93[v98] = v99
        end
        return v93
    end
    return { v100(v_u_19, 0.65, 1.15, -0.7), (v100(v_u_18, 1, 1, 0)) }
end
local function v_u_112(p102, p103, p104, p105, p106) -- name: rim
    -- upvalues: (copy) v_u_101
    local v107 = v_u_101
    local v108 = p103 * 7 * 0.6931471805599453
    local v109 = {
        ["Flat"] = true,
        ["SpreadAngle"] = nil,
        ["Drag"] = 7,
        ["At"] = Vector3.new(0, 0.5, 0),
        ["Acceleration"] = Vector3.new(0, 4, 0),
        ["SpreadAngle"] = Vector2.new(0, 180)
    }
    for v110, v111 in p106 or {} do
        v109[v110] = v111
    end
    return v107(p102, v108, p104, p105, v109)
end
local function v_u_127(p113, p114, p_u_115, p_u_116, p_u_117) -- name: hoops
    -- upvalues: (copy) v_u_39, (copy) v_u_16, (copy) v_u_47
    return v_u_39({
        { p113, 1.08, 0.2 },
        { p114, 1, 0.3 }
    }, function(p118)
        -- upvalues: (copy) p_u_116, (ref) v_u_16, (ref) v_u_47, (copy) p_u_115, (ref) v_u_39, (copy) p_u_117
        local v119 = {
            ["Texture"] = "rbxassetid://111366743100079",
            ["Color"] = nil,
            ["Count"] = 2,
            ["Speed"] = 0.001,
            ["Life"] = nil,
            ["SpreadAngle"] = nil,
            ["At"] = nil,
            ["Orientation"] = nil,
            ["Size"] = nil,
            ["Transparency"] = nil,
            ["Color"] = p118[1],
            ["Life"] = p_u_116 * p118[2],
            ["SpreadAngle"] = Vector2.zero,
            ["At"] = v_u_16(0, p118[3], 0),
            ["Orientation"] = Enum.ParticleOrientation.VelocityPerpendicular
        }
        local v120 = v_u_47
        local v_u_121 = p_u_115 * p118[2] or 1
        v119.Size = NumberSequence.new((v_u_39(v120, function(p122)
            -- upvalues: (copy) v_u_121
            return NumberSequenceKeypoint.new(p122[1], p122[2] * v_u_121, (p122[3] or 0) * v_u_121)
        end)))
        local v_u_123 = 1
        v119.Transparency = NumberSequence.new((v_u_39({
            { 0, 0 },
            { 0.55, 0 },
            { 1, 1 }
        }, function(p124)
            -- upvalues: (copy) v_u_123
            return NumberSequenceKeypoint.new(p124[1], p124[2] * v_u_123, (p124[3] or 0) * v_u_123)
        end)))
        for v125, v126 in p_u_117 or {} do
            v119[v125] = v126
        end
        return v119
    end)
end
local function v139(p128, p129, p130, p131, p132) -- name: light
    -- upvalues: (copy) v_u_47, (copy) v_u_39, (copy) v_u_52
    local v133 = {
        ["Texture"] = nil,
        ["Color"] = nil,
        ["Count"] = 1,
        ["Speed"] = 0,
        ["Life"] = nil,
        ["Size"] = nil,
        ["Transparency"] = nil,
        ["LightEmission"] = 0.2,
        ["Texture"] = p128,
        ["Color"] = p129,
        ["Life"] = p131
    }
    local v134 = v_u_47
    local v_u_135 = p130 or 1
    v133.Size = NumberSequence.new((v_u_39(v134, function(p136)
        -- upvalues: (copy) v_u_135
        return NumberSequenceKeypoint.new(p136[1], p136[2] * v_u_135, (p136[3] or 0) * v_u_135)
    end)))
    v133.Transparency = v_u_52(0.08, 0.35, 0)
    for v137, v138 in p132 or {} do
        v133[v137] = v138
    end
    return v133
end
local v_u_150 = {
    ["place"] = { v_u_127(v_u_19, v_u_18, v_u_10 + 2.4, 0.28), (v_u_39({
            { 0, 13 },
            { 0.33, 5 },
            { 0.55, 5 },
            { 0.78, 5 },
            { 1, 8 }
        }, function(p140)
            -- upvalues: (copy) v_u_112, (copy) v_u_10, (copy) v_u_11, (copy) v_u_9, (copy) v_u_16
            return v_u_112(p140[2], v_u_10 * 2, v_u_11, 0.55, {
                ["At"] = v_u_16(0, -0.8, -p140[1] * v_u_9)
            })
        end)) },
    ["turn"] = v_u_112(9, v_u_10 * 1.9, 0.75 * v_u_11, 0.4, {
        ["At"] = Vector3.new(0, -0.8, 0)
    }),
    ["sell"] = v_u_39({
        0,
        0.33,
        0.67,
        1
    }, function(p141)
        -- upvalues: (copy) v_u_101, (copy) v_u_11, (copy) v_u_9, (copy) v_u_16
        return v_u_101(5, 17 * v_u_11, 1.1 * v_u_11, 0.48, {
            ["At"] = v_u_16(0, 0, -p141 * v_u_9)
        })
    end),
    ["cash"] = { v83(v_u_21, 4, 10, 0.27, 0.5, {
            ["Acceleration"] = Vector3.new(0, 12, 0)
        }), (v139("rbxassetid://106672347670888", v_u_15(215, 255, 200), 1.1, 0.3, {
            ["ZOffset"] = 2
        })) },
    ["learn"] = { v_u_39({
            { v_u_15(120, 62, 0), 0.5, 1 },
            { v_u_28, 0.4, 1.3 },
            { v_u_15(84, 92, 116), 0.19, 1.2 }
        }, function(p142, p143)
            -- upvalues: (copy) v_u_48, (copy) v_u_39
            local v144 = {
                ["Texture"] = nil,
                ["Color"] = nil,
                ["Count"] = 1,
                ["Speed"] = 0,
                ["Life"] = 0.5,
                ["At"] = nil,
                ["Size"] = nil,
                ["ZOffset"] = nil,
                ["Texture"] = p143 == 3 and "rbxasset://textures/particles/SquareParticle.png" or "rbxasset://textures/whiteCircle.png",
                ["Color"] = p142[1],
                ["At"] = p143 == 3 and Vector3.new(0, 0.78, 0) or Vector3.new(0, 1.3, 0)
            }
            local v145 = v_u_48
            local v_u_146 = p142[2] or 1
            v144.Size = NumberSequence.new((v_u_39(v145, function(p147)
                -- upvalues: (copy) v_u_146
                return NumberSequenceKeypoint.new(p147[1], p147[2] * v_u_146, (p147[3] or 0) * v_u_146)
            end)))
            v144.ZOffset = p142[3]
            return v144
        end), v139("rbxassetid://106672347670888", v_u_18, 0.95, 0.42, {
            ["At"] = Vector3.new(0, 1.65, 0),
            ["Squash"] = nil,
            ["LightEmission"] = 0.6,
            ["ZOffset"] = 2,
            ["Squash"] = NumberSequence.new(0.7)
        }), (v_u_39({ v_u_15(255, 196, 0), v_u_15(255, 250, 215) }, function(p148, p149)
            -- upvalues: (copy) v_u_65
            return v_u_65(p148, 5 - p149, { 6, 9 }, 0.19 - p149 * 0.03, { 0.35, 0.5 }, {
                ["At"] = Vector3.new(0, -0.5, 0),
                ["Drag"] = 7,
                ["Acceleration"] = Vector3.new(0, 22, 0)
            })
        end)) },
    ["splat"] = { v_u_127(v_u_19, v_u_18, 2.9, 0.26), (v_u_112(10, 5, 0.7, 0.55)) },
    ["dust"] = v_u_101(6, 10, 0.65, 0.5, {
        ["At"] = Vector3.new(0, 0.4, 0),
        ["Acceleration"] = Vector3.new(0, 7, 0)
    }),
    ["bounce"] = { v_u_127(v_u_19, v_u_18, 2.2, 0.24), (v_u_112(5, 3.5, 0.4, 0.3)) },
    ["poof"] = { v_u_101(13, 19, 1.45, 0.7), (v_u_65(v_u_18, 4, { 26, 34 }, 0.25, { 0.35, 0.5 })) }
}
local v151 = {}
local v152 = v_u_127(v22, v_u_21, 8.1 * v_u_12, 0.45)
local v153 = v_u_127(v_u_21, v_u_18, 5.8 * v_u_12, 0.34, {
    ["At"] = Vector3.new(0, 0.4, 0),
    ["After"] = 0.06
})
local v154 = v_u_112(10, 10 * v_u_12, 0.75 * v_u_12, 0.55)
local v_u_155 = {
    v_u_26,
    v_u_28,
    v_u_30,
    v32
}
local v_u_156 = 3.5 * v_u_12
local v_u_157 = {
    ["Speed"] = { 22, 44 },
    ["Life"] = { 1, 1.5 }
}
local v_u_158 = 5
local v_u_159 = -22
__set_list(v151, 1, {v152, v153, v154, (v_u_39(v_u_155, function(p160, p161)
    -- upvalues: (copy) v_u_20, (copy) v_u_155, (copy) v_u_158, (copy) v_u_39, (copy) v_u_156, (copy) v_u_16, (copy) v_u_159, (copy) v_u_157
    local v162 = p160:Lerp(v_u_20, 0.35)
    local v163 = {}
    local v164 = {}
    local v165 = {}
    for v166 = 0, 16 do
        local v167 = v166 / 16
        local v168 = 3.141592653589793 * (v167 * 4 + p161 / #v_u_155)
        local v169 = math.cos(v168)
        local v170 = math.abs(v169)
        local v171 = math.max(v170, 0.14) * 0.6
        local v172 = v166 + 1
        local v173 = {}
        local v174 = math.sqrt(v171) * 0.7
        local v175 = v167 * 6 + 0.4
        local v176 = (1 - v167) * 4 + 0.2
        __set_list(v173, 1, {v167, v174 * math.min(1, v175, v176)})
        v163[v172] = v173
        v164[v166 + 1] = { v167, 1 - 1 / math.sqrt(v171) }
        v165[v166 + 1] = ColorSequenceKeypoint.new(v167, v162:Lerp(p160, v170 * v170))
    end
    local v177 = p161 % 2 == 0 and 1 or -1
    local v178 = {
        ["Texture"] = "rbxasset://textures/particles/SquareParticle.png",
        ["Color"] = nil,
        ["Count"] = nil,
        ["Speed"] = nil,
        ["Life"] = nil,
        ["Drag"] = 3,
        ["SpreadAngle"] = nil,
        ["Acceleration"] = Vector3.new(0, -14, 0),
        ["Rotation"] = nil,
        ["RotSpeed"] = nil,
        ["Size"] = nil,
        ["Squash"] = nil,
        ["ZOffset"] = nil,
        ["At"] = nil,
        ["Tilt"] = nil,
        ["Color"] = ColorSequence.new(v165),
        ["Count"] = v_u_158,
        ["Speed"] = { 26, 58 },
        ["Life"] = { 1.5, 2.3 },
        ["SpreadAngle"] = Vector2.new(24, 24),
        ["Rotation"] = { -180, 180 },
        ["RotSpeed"] = { -120, 120 }
    }
    local v_u_179 = 1
    v178.Size = NumberSequence.new((v_u_39(v163, function(p180)
        -- upvalues: (copy) v_u_179
        return NumberSequenceKeypoint.new(p180[1], p180[2] * v_u_179, (p180[3] or 0) * v_u_179)
    end)))
    local v_u_181 = 1
    v178.Squash = NumberSequence.new((v_u_39(v164, function(p182)
        -- upvalues: (copy) v_u_181
        return NumberSequenceKeypoint.new(p182[1], p182[2] * v_u_181, (p182[3] or 0) * v_u_181)
    end)))
    v178.ZOffset = p161 * 0.1 + 1
    v178.At = v_u_16(v177 * v_u_156, 0.5, 0)
    v178.Tilt = v177 * v_u_159
    for v183, v184 in v_u_157 or {} do
        v178[v183] = v184
    end
    return v178
end))})
v_u_150.finish = v151
local v185 = {}
local v186 = v139("rbxassetid://80865090509615", v_u_15(255, 150, 0), 7, 0.6, {
    ["At"] = Vector3.new(0, 2, 0),
    ["ZOffset"] = -3
})
local v187 = v_u_127(v_u_24, v_u_23, 14.5 * v_u_12, 0.56)
local v188 = v_u_127(v_u_23, v_u_18, 9.5 * v_u_12, 0.4, {
    ["At"] = Vector3.new(0, 0.4, 0),
    ["After"] = 0.08
})
local v189 = v_u_112(18, 16 * v_u_12, 1.05 * v_u_12, 0.9)
local v191 = v_u_39({ -6 * v_u_12, 6 * v_u_12 }, function(p190)
    -- upvalues: (copy) v_u_101, (copy) v_u_16
    return v_u_101(6, 20, 1, 0.55, {
        ["At"] = nil,
        ["SpreadAngle"] = nil,
        ["Again"] = 0.65,
        ["At"] = v_u_16(p190, 1, 0),
        ["SpreadAngle"] = Vector2.new(60, 60)
    })
end)
local v_u_192 = {
    v_u_26,
    v_u_28,
    v_u_30,
    v32,
    v_u_29,
    v31
}
local v_u_193 = 6 * v_u_12
local v_u_194 = {
    ["Again"] = 0.65
}
local v_u_195 = 9
local v_u_196 = 16
__set_list(v185, 1, {v186, v187, v188, v189, v191, (v_u_39(v_u_192, function(p197, p198)
    -- upvalues: (copy) v_u_20, (copy) v_u_192, (copy) v_u_195, (copy) v_u_39, (copy) v_u_193, (copy) v_u_16, (copy) v_u_196, (copy) v_u_194
    local v199 = p197:Lerp(v_u_20, 0.35)
    local v200 = {}
    local v201 = {}
    local v202 = {}
    for v203 = 0, 16 do
        local v204 = v203 / 16
        local v205 = 3.141592653589793 * (v204 * 4 + p198 / #v_u_192)
        local v206 = math.cos(v205)
        local v207 = math.abs(v206)
        local v208 = math.max(v207, 0.14) * 0.6
        local v209 = v203 + 1
        local v210 = {}
        local v211 = math.sqrt(v208) * 0.7
        local v212 = v204 * 6 + 0.4
        local v213 = (1 - v204) * 4 + 0.2
        __set_list(v210, 1, {v204, v211 * math.min(1, v212, v213)})
        v200[v209] = v210
        v201[v203 + 1] = { v204, 1 - 1 / math.sqrt(v208) }
        v202[v203 + 1] = ColorSequenceKeypoint.new(v204, v199:Lerp(p197, v207 * v207))
    end
    local v214 = p198 % 2 == 0 and 1 or -1
    local v215 = {
        ["Texture"] = "rbxasset://textures/particles/SquareParticle.png",
        ["Color"] = nil,
        ["Count"] = nil,
        ["Speed"] = nil,
        ["Life"] = nil,
        ["Drag"] = 3,
        ["SpreadAngle"] = nil,
        ["Acceleration"] = Vector3.new(0, -14, 0),
        ["Rotation"] = nil,
        ["RotSpeed"] = nil,
        ["Size"] = nil,
        ["Squash"] = nil,
        ["ZOffset"] = nil,
        ["At"] = nil,
        ["Tilt"] = nil,
        ["Color"] = ColorSequence.new(v202),
        ["Count"] = v_u_195,
        ["Speed"] = { 26, 58 },
        ["Life"] = { 1.5, 2.3 },
        ["SpreadAngle"] = Vector2.new(24, 24),
        ["Rotation"] = { -180, 180 },
        ["RotSpeed"] = { -120, 120 }
    }
    local v_u_216 = 1
    v215.Size = NumberSequence.new((v_u_39(v200, function(p217)
        -- upvalues: (copy) v_u_216
        return NumberSequenceKeypoint.new(p217[1], p217[2] * v_u_216, (p217[3] or 0) * v_u_216)
    end)))
    local v_u_218 = 1
    v215.Squash = NumberSequence.new((v_u_39(v201, function(p219)
        -- upvalues: (copy) v_u_218
        return NumberSequenceKeypoint.new(p219[1], p219[2] * v_u_218, (p219[3] or 0) * v_u_218)
    end)))
    v215.ZOffset = p198 * 0.1 + 1
    v215.At = v_u_16(v214 * v_u_193, 0.5, 0)
    v215.Tilt = v214 * v_u_196
    for v220, v221 in v_u_194 or {} do
        v215[v220] = v221
    end
    return v215
end))})
v_u_150.party = v185
v_u_150.rebirth = {
    v139("rbxassetid://80865090509615", v_u_15(255, 140, 0), 6.5, 1.7, {
        ["At"] = Vector3.new(0, 3, 0),
        ["ZOffset"] = -4,
        ["Transparency"] = nil,
        ["Transparency"] = v_u_52(0.1, 0.55, 0.15)
    }),
    v_u_112(10, 6, 0.85, 0.6),
    v_u_39({
        v_u_23,
        v_u_18,
        v27,
        v_u_18
    }, function(p222, p223)
        -- upvalues: (copy) v_u_127, (copy) v_u_20, (copy) v_u_52, (copy) v_u_47, (copy) v_u_39
        local v224 = (p223 - 1) * 0.28
        local v225 = {}
        local v226 = v_u_127(p222:Lerp(v_u_20, 0.3), p222, 3, 0.8, {
            ["Speed"] = 11,
            ["Drag"] = 0.6,
            ["After"] = nil,
            ["Transparency"] = nil,
            ["After"] = v224,
            ["Transparency"] = v_u_52(0.15, 0.4, 0)
        })
        local v227 = {
            ["Texture"] = "rbxassetid://78515841993583",
            ["Color"] = nil,
            ["Count"] = 4,
            ["Speed"] = nil,
            ["Life"] = nil,
            ["SpreadAngle"] = nil,
            ["Drag"] = 1.5,
            ["Size"] = nil,
            ["Squash"] = nil,
            ["Transparency"] = nil,
            ["LightEmission"] = 0.2,
            ["After"] = nil,
            ["ZOffset"] = 1,
            ["Color"] = p222,
            ["Speed"] = { 13, 21 },
            ["Life"] = { 0.4, 0.7 },
            ["SpreadAngle"] = Vector2.new(13, 13)
        }
        local v228 = v_u_47
        local v_u_229 = 1.9
        v227.Size = NumberSequence.new((v_u_39(v228, function(p230)
            -- upvalues: (copy) v_u_229
            return NumberSequenceKeypoint.new(p230[1], p230[2] * v_u_229, (p230[3] or 0) * v_u_229)
        end)))
        v227.Squash = NumberSequence.new(0.4)
        v227.Transparency = v_u_52(0.12, 0.35, 0)
        v227.After = v224 + 0.1
        __set_list(v225, 1, {v226, v227})
        return v225
    end),
    v_u_127(v_u_24, v_u_23, 11.8, 0.58, {
        ["After"] = 1.2
    }),
    v_u_127(v_u_23, v_u_18, 8.8, 0.46, {
        ["At"] = Vector3.new(0, 0.4, 0),
        ["After"] = 1.24
    }),
    v_u_112(13, 13, 0.9, 0.75, {
        ["After"] = 1.2
    }),
    (v83(v_u_23, 9, 34, 0.33, 0.75, {
        ["At"] = Vector3.new(0, 6, 0),
        ["After"] = 1.2
    }))
}
local v231 = {}
local v232 = v139("rbxassetid://80865090509615", v_u_25, 5, 0.35, {
    ["At"] = Vector3.new(0, 0.15, 0),
    ["Speed"] = 0.001,
    ["SpreadAngle"] = nil,
    ["Orientation"] = nil,
    ["SpreadAngle"] = Vector2.zero,
    ["Orientation"] = Enum.ParticleOrientation.VelocityPerpendicular
})
local v233 = v_u_127(v_u_24, v_u_23, 6, 0.3)
local v234 = {
    ["Texture"] = "rbxassetid://106672347670888",
    ["Color"] = nil,
    ["Count"] = 5,
    ["Speed"] = nil,
    ["Life"] = nil,
    ["Drag"] = 3,
    ["SpreadAngle"] = nil,
    ["LightEmission"] = 0.4,
    ["ZOffset"] = 1,
    ["Size"] = nil,
    ["Color"] = v_u_25,
    ["Speed"] = { 10, 18 },
    ["Life"] = { 0.3, 0.5 },
    ["SpreadAngle"] = Vector2.new(50, 50)
}
local v_u_235 = 0.9
v234.Size = NumberSequence.new((v_u_39(v_u_48, function(p236)
    -- upvalues: (copy) v_u_235
    return NumberSequenceKeypoint.new(p236[1], p236[2] * v_u_235, (p236[3] or 0) * v_u_235)
end)))
__set_list(v231, 1, {v232, v233, v234})
v_u_150.collect = v231
v_u_150.level = { v139("rbxassetid://80865090509615", v_u_25, 5.5, 0.45, {
        ["At"] = Vector3.new(0, 4, 0),
        ["ZOffset"] = -4,
        ["Squash"] = nil,
        ["Transparency"] = nil,
        ["Squash"] = NumberSequence.new(0.2),
        ["Transparency"] = v_u_52(0.12, 0.2, 0.1)
    }), (v_u_127(v_u_24, v_u_23, 5, 0.42, {
        ["Speed"] = 9,
        ["Drag"] = 2,
        ["Transparency"] = nil,
        ["Transparency"] = v_u_52(0.1, 0.45, 0)
    })) }
v_u_150.arrive = {
    v139("rbxassetid://80865090509615", v_u_18, 8, 0.3, {
        ["At"] = Vector3.new(0, 3, 0),
        ["ZOffset"] = 4,
        ["LightEmission"] = 0.5
    }),
    v_u_101(15, 23, 1.8, 0.75, {
        ["At"] = Vector3.new(0, 1.5, 0)
    }),
    v_u_112(9, 7, 0.9, 0.6),
    v_u_127(v_u_24, v_u_23, 8, 0.45),
    v139("rbxassetid://80865090509615", v_u_25, 8, 1, {
        ["At"] = Vector3.new(0, 4, 0),
        ["ZOffset"] = -4
    }),
    (v139("rbxassetid://106672347670888", v_u_18, 10, 1, {
        ["At"] = Vector3.new(0, 4, 0),
        ["Count"] = 3,
        ["ZOffset"] = -3,
        ["RotSpeed"] = 24,
        ["LightEmission"] = 0.4
    }))
}
local v237 = {}
local v_u_238 = {
    v_u_26,
    v_u_28,
    v_u_30,
    v32
}
local v_u_239 = {
    ["Speed"] = { 20, 36 },
    ["Life"] = { 1, 1.4 }
}
local v_u_240 = 5
local v_u_241 = 3
local v_u_242 = -22
__set_list(v237, 1, {v_u_127(v22, v_u_21, 8, 0.45), v_u_112(9, 7, 0.9, 0.6), (v_u_39(v_u_238, function(p243, p244)
    -- upvalues: (copy) v_u_20, (copy) v_u_238, (copy) v_u_240, (copy) v_u_39, (copy) v_u_241, (copy) v_u_16, (copy) v_u_242, (copy) v_u_239
    local v245 = p243:Lerp(v_u_20, 0.35)
    local v246 = {}
    local v247 = {}
    local v248 = {}
    for v249 = 0, 16 do
        local v250 = v249 / 16
        local v251 = 3.141592653589793 * (v250 * 4 + p244 / #v_u_238)
        local v252 = math.cos(v251)
        local v253 = math.abs(v252)
        local v254 = math.max(v253, 0.14) * 0.6
        local v255 = v249 + 1
        local v256 = {}
        local v257 = math.sqrt(v254) * 0.7
        local v258 = v250 * 6 + 0.4
        local v259 = (1 - v250) * 4 + 0.2
        __set_list(v256, 1, {v250, v257 * math.min(1, v258, v259)})
        v246[v255] = v256
        v247[v249 + 1] = { v250, 1 - 1 / math.sqrt(v254) }
        v248[v249 + 1] = ColorSequenceKeypoint.new(v250, v245:Lerp(p243, v253 * v253))
    end
    local v260 = p244 % 2 == 0 and 1 or -1
    local v261 = {
        ["Texture"] = "rbxasset://textures/particles/SquareParticle.png",
        ["Color"] = nil,
        ["Count"] = nil,
        ["Speed"] = nil,
        ["Life"] = nil,
        ["Drag"] = 3,
        ["SpreadAngle"] = nil,
        ["Acceleration"] = Vector3.new(0, -14, 0),
        ["Rotation"] = nil,
        ["RotSpeed"] = nil,
        ["Size"] = nil,
        ["Squash"] = nil,
        ["ZOffset"] = nil,
        ["At"] = nil,
        ["Tilt"] = nil,
        ["Color"] = ColorSequence.new(v248),
        ["Count"] = v_u_240,
        ["Speed"] = { 26, 58 },
        ["Life"] = { 1.5, 2.3 },
        ["SpreadAngle"] = Vector2.new(24, 24),
        ["Rotation"] = { -180, 180 },
        ["RotSpeed"] = { -120, 120 }
    }
    local v_u_262 = 1
    v261.Size = NumberSequence.new((v_u_39(v246, function(p263)
        -- upvalues: (copy) v_u_262
        return NumberSequenceKeypoint.new(p263[1], p263[2] * v_u_262, (p263[3] or 0) * v_u_262)
    end)))
    local v_u_264 = 1
    v261.Squash = NumberSequence.new((v_u_39(v247, function(p265)
        -- upvalues: (copy) v_u_264
        return NumberSequenceKeypoint.new(p265[1], p265[2] * v_u_264, (p265[3] or 0) * v_u_264)
    end)))
    v261.ZOffset = p244 * 0.1 + 1
    v261.At = v_u_16(v260 * v_u_241, 0.5, 0)
    v261.Tilt = v260 * v_u_242
    for v266, v267 in v_u_239 or {} do
        v261[v266] = v267
    end
    return v261
end))})
v_u_150.learned = v237
v_u_150.unlock = { v_u_101(10, 16, 1.2, 0.6, {
        ["At"] = Vector3.new(0, 3, 0)
    }), v139("rbxassetid://106672347670888", v_u_24, 5.6, 0.4, {
        ["At"] = Vector3.new(0, 3, 0),
        ["ZOffset"] = 1
    }), (v139("rbxassetid://106672347670888", v_u_25, 5, 0.38, {
        ["At"] = Vector3.new(0, 3, 0),
        ["ZOffset"] = 2
    })) }
local v_u_268 = {
    v_u_26,
    v27,
    v_u_28,
    v_u_29,
    v_u_30,
    v31,
    v32
}
local v_u_269 = {
    Vector3.new(-15, 21, -7),
    Vector3.new(14, 25, -10),
    Vector3.new(-5, 29, -14),
    Vector3.new(19, 19, -5),
    Vector3.new(-20, 26, -9),
    Vector3.new(4, 23, -8)
}
local v_u_270 = {
    ["dust"] = 10,
    ["learn"] = 6,
    ["splat"] = 6,
    ["bounce"] = 6,
    ["cash"] = 8,
    ["poof"] = 5,
    ["level"] = 4,
    ["place"] = 3,
    ["collect"] = 3
}
local v_u_271 = {
    ["plain"] = 44,
    ["trail"] = 12,
    ["smile"] = 4,
    ["coin"] = 24,
    ["text"] = 10,
    ["sum"] = 6,
    ["title"] = 2,
    ["star"] = 16
}
local function v_u_274(p272, p273) -- name: between
    -- upvalues: (copy) v_u_33
    return v_u_33:NextNumber(p272, p273)
end
for v275, v276 in {
    v_u_26,
    v_u_28,
    v32,
    v_u_29,
    v31,
    v27
} do
    v_u_150["boom" .. v275] = {
        v139("rbxassetid://80865090509615", v276, 3.6, 0.3, {
            ["ZOffset"] = -1
        }),
        v139("rbxassetid://106672347670888", v_u_18, 5, 0.3, {
            ["LightEmission"] = 0.6,
            ["ZOffset"] = 2
        }),
        v83(v276, 16, 36, 0.5, 0.95, {
            ["Acceleration"] = Vector3.new(0, -14, 0)
        }),
        (v_u_65(v276:Lerp(v_u_18, 0.75), 8, { 12, 18 }, 0.36, { 0.5, 0.75 }))
    }
end
local v_u_277 = Instance.new("Folder")
local v278 = workspace
v_u_277.Name = "Effects"
v_u_277.Archivable = false
v_u_277.Parent = v278
local v_u_279 = Instance.new("Part")
v_u_279.Name = "Origin"
v_u_279.Anchored = true
v_u_279.CanCollide = false
v_u_279.CanTouch = false
v_u_279.CanQuery = false
v_u_279.CastShadow = false
local v280 = CFrame.identity
v_u_279.Transparency = 1
v_u_279.CFrame = v280
v_u_279.Parent = v_u_277
local v_u_281 = {}
local v_u_282 = 0
local v_u_283 = 0
local v_u_284 = {
    ["At"] = true,
    ["Flat"] = true,
    ["Tilt"] = true,
    ["Count"] = true,
    ["After"] = true,
    ["Again"] = true
}
local function v_u_308(p_u_285) -- name: build
    -- upvalues: (copy) v_u_279, (copy) v_u_284, (copy) v_u_150
    local v_u_286 = {
        ["layers"] = nil,
        ["cost"] = 0,
        ["life"] = 0,
        ["busy"] = false,
        ["layers"] = {}
    }
    local function v_u_307(p287) -- name: add
        -- upvalues: (copy) v_u_307, (copy) p_u_285, (ref) v_u_279, (ref) v_u_284, (copy) v_u_286
        for _, v288 in p287 do
            if v288.Texture then
                local v289 = p_u_285
                local v290 = Instance.new("Attachment")
                local v291 = v_u_279
                v290.Name = v289
                v290.Parent = v291
                local v292 = Instance.new("ParticleEmitter")
                v292.Name = p_u_285
                v292.Rate = 0
                v292.Enabled = false
                for v293, v296 in v288 do
                    local v295 = v293 == "Life" and "Lifetime" or v293
                    local v296
                    if v293 == "Life" or (v293 == "Speed" or (v293 == "Rotation" or v293 == "RotSpeed")) then
                        if type(v296) == "table" then
                            v296 = NumberRange.new(v296[1], v296[2])
                        else
                            v296 = NumberRange.new(v296)
                        end
                    elseif v293 == "Color" and typeof(v296) == "Color3" then
                        v296 = ColorSequence.new(v296)
                    end
                    if v_u_284[v293] then
                        continue
                    end
                    v292[v295] = v296
                end
                v292.Parent = v290
                local v297 = CFrame.new(v288.At or Vector3.new(0, 0, 0))
                local v298 = CFrame.Angles
                local v299 = v288.Flat and 1.5707963267948966 or 0
                local v300 = v288.Tilt or 0
                local v301 = v297 * v298(v299, 0, (math.rad(v300)))
                local v302 = v_u_286.layers
                table.insert(v302, {
                    ["e"] = v292,
                    ["at"] = v290,
                    ["offset"] = v301,
                    ["o"] = v288
                })
                local v303 = v_u_286
                v303.cost = v303.cost + v288.Count * (v288.Again and 1.5 or 1)
                local v304 = v_u_286
                local v305 = v_u_286.life
                local v306 = (v288.After or 0) + (v288.Again or 0) + v292.Lifetime.Max + 0.1
                v304.life = math.max(v305, v306)
            else
                v_u_307(v288)
            end
        end
    end
    v_u_307(v_u_150[p_u_285])
    return v_u_286
end
local function v_u_331(p309, p310) -- name: fire
    -- upvalues: (copy) v_u_281, (copy) v_u_5, (copy) v_u_270, (copy) v_u_308, (ref) v_u_282, (ref) v_u_283
    local v311 = v_u_281[p309] or {}
    local v312 = v_u_5.PreferredInput == Enum.PreferredInput.Touch and 0.5 or 1
    v_u_281[p309] = v311
    local v_u_313 = nil
    for _, v314 in v311 do
        if v314.busy then
            continue
        end
        v_u_313 = v314
    end
    if not v_u_313 then
        if #v311 >= (v_u_270[p309] or 2) then
            return
        end
        v_u_313 = v_u_308(p309)
        table.insert(v311, v_u_313)
    end
    local v_u_315 = v_u_313.cost * v312
    local v316 = v312 * (v_u_270[p309] and 0.7 or 1)
    if v_u_282 < v316 * 28 and v_u_283 + v_u_315 <= v316 * 600 then
        local v317 = v_u_282 + 1
        local v318 = v_u_283 + v_u_315
        v_u_313.busy = true
        v_u_282 = v317
        v_u_283 = v318
        for _, v319 in v_u_313.layers do
            local v320 = v319.o.After or 0
            local v321
            if v319.o.Count > 3 then
                local v322 = v319.o.Count * v312
                v321 = math.ceil(v322)
            else
                v321 = v319.o.Count
            end
            v319.at.CFrame = p310 * v319.offset
            if v320 > 0 then
                task.delay(v320, v319.e.Emit, v319.e, v321)
            else
                v319.e:Emit(v321)
            end
            if not v319.o.Again then
                continue
            end
            local v323 = task.delay
            local v324 = v320 + v319.o.Again
            local v325 = v319.e.Emit
            local v326 = v319.e
            local v327 = v321 / 2
            v323(v324, v325, v326, (math.ceil(v327)))
        end
        task.delay(v_u_313.life, function()
            -- upvalues: (copy) v_u_313, (ref) v_u_282, (ref) v_u_283, (copy) v_u_315
            local v328 = v_u_313
            local v329 = v_u_282 - 1
            local v330 = v_u_283 - v_u_315
            v328.busy = false
            v_u_282 = v329
            v_u_283 = v330
        end)
    end
end
local v_u_332 = CFrame.new(0, 9000, 0)
local v_u_333 = {}
local v_u_334 = {
    ["plain"] = {},
    ["trail"] = {},
    ["smile"] = {},
    ["coin"] = {},
    ["tag"] = {},
    ["star"] = {}
}
local v_u_335 = {
    ["plain"] = 0,
    ["trail"] = 0,
    ["smile"] = 0,
    ["coin"] = 0
}
local function v_u_351(p336) -- name: newBrick
    -- upvalues: (copy) v_u_332, (copy) v_u_24, (copy) v_u_277
    local v337 = Instance.new("Part")
    v337.Name = "Brick"
    v337.Anchored = true
    v337.CanCollide = false
    v337.CanTouch = false
    v337.CanQuery = false
    v337.CastShadow = false
    local v338 = v_u_332
    v337.Material = Enum.Material.Plastic
    v337.MaterialVariant = "ObbyStuds"
    v337.CFrame = v338
    if p336 == "trail" then
        local v339 = Instance.new("Trail")
        local v340 = Instance.new("Attachment")
        local v341 = Instance.new("Attachment")
        v340.Position = Vector3.new(0, 0.3, 0)
        v341.Position = Vector3.new(0, -0.3, 0)
        v340.Parent = v337
        v341.Parent = v337
        v339.Attachment0 = v340
        v339.Attachment1 = v341
        v339.FaceCamera = true
        v339.Enabled = false
        local v342 = NumberSequence.new(0)
        local v343 = NumberSequence.new(1, 0)
        v339.Transparency = v342
        v339.WidthScale = v343
        v339.Parent = v337
    elseif p336 == "smile" then
        local v344 = Instance.new("Decal")
        local v345 = Enum.NormalId.Front
        v344.Texture = "rbxasset://textures/face.png"
        v344.Face = v345
        v344.Parent = v337
    elseif p336 == "coin" then
        local v346 = Enum.PartType.Cylinder
        local v347 = Enum.Material.SmoothPlastic
        v337.Shape = v346
        v337.Material = v347
        v337.MaterialVariant = ""
        for _, v348 in { Enum.NormalId.Left, Enum.NormalId.Right } do
            local v349 = Instance.new("Decal")
            local v350 = v_u_24
            v349.Texture = "rbxassetid://111366743100079"
            v349.Color3 = v350
            v349.Face = v348
            v349.Parent = v337
        end
    end
    v337.Parent = v_u_277
    return v337
end
local function v_u_368(p352) -- name: throw
    -- upvalues: (copy) v_u_5, (copy) v_u_333, (copy) v_u_334, (copy) v_u_335, (copy) v_u_271, (copy) v_u_351, (copy) v_u_16, (copy) v_u_33, (copy) v_u_274
    local v353 = p352.trail and "trail" or (p352.smile and "smile" or (p352.coin and "coin" or "plain"))
    if v_u_5.PreferredInput ~= Enum.PreferredInput.Touch or #v_u_333 < 30 then
        local v354 = table.remove(v_u_334[v353])
        if not v354 then
            if v_u_335[v353] >= v_u_271[v353] then
                return
            end
            local v355 = v_u_335
            v355[v353] = v355[v353] + 1
            v354 = v_u_351(v353)
        end
        local v356 = -(p352.after or 0)
        p352.part = v354
        p352.kind = v353
        p352.t = v356
        local v357 = p352.size
        local v358
        if type(v357) == "number" then
            v358 = v_u_16(p352.size, p352.size * 0.8, p352.size)
        else
            v358 = p352.size
        end
        p352.size = v358
        local v359 = p352.turn or CFrame.Angles(v_u_33:NextNumber(-3, 3), v_u_33:NextNumber(-3, 3), 0)
        local v360 = p352.spin or v_u_16(v_u_33:NextNumber(-11, 11), v_u_33:NextNumber(-7, 7), v_u_274(-11, 11))
        p352.turn = v359
        p352.spin = v360
        local v361 = p352.size
        local v362 = p352.color
        v354.Size = v361
        v354.Color = v362
        p352.ribbon = v354:FindFirstChildOfClass("Trail")
        if p352.ribbon then
            local v363 = p352.ribbon
            local v364 = p352.ribbon
            local v365 = ColorSequence.new(p352.color)
            local v366 = p352.trail
            v363.Color = v365
            v364.Lifetime = v366
        end
        local v367 = v_u_333
        table.insert(v367, p352)
    end
end
local function v_u_388(p369, p370) -- name: move
    -- upvalues: (copy) v_u_16
    local v371 = p369.t / p369.life
    local v372 = p369.orbit
    local v373 = Vector3.new(0, 0, 0)
    if v372 then
        local v374 = v372.angle + v372.turns * 2 * 3.141592653589793 * (1 - (1 - v371) ^ 1.6)
        local v375 = v372.from + (v372.to - v372.from) * v371
        p369.at = v372.cf * v_u_16(math.cos(v374) * v375, v372.rise * v371, math.sin(v374) * v375)
    else
        p369.v = p369.v - Vector3.new(0, 1, 0) * ((p369.fall or 72) * p370)
        p369.at = p369.at + p369.v * p370
        local v376 = (p369.floor or (-1 / 0)) + p369.size.Y / 2
        if p369.at.Y < v376 then
            p369.at = v_u_16(p369.at.X, v376, p369.at.Z)
            local v377
            if p369.v.Y < -9 then
                v377 = v_u_16(p369.v.X * 0.6, p369.v.Y * -0.42, p369.v.Z * 0.6)
            else
                v377 = v_u_16(p369.v.X * 0.7, 0, p369.v.Z * 0.7)
            end
            p369.v = v377
            p369.spin = p369.spin * 0.6
        end
        if p369.ribbon then
            local v378 = p369.t * 13
            local v379 = math.cos(v378)
            local v380 = p369.t * 13
            v373 = v_u_16(v379, 0, (math.sin(v380))) * 0.7
        end
    end
    p369.turn = p369.turn * CFrame.Angles(p369.spin.X * p370, p369.spin.Y * p370, p369.spin.Z * p370)
    if v371 > 0.72 then
        local v381 = p369.part
        local v382 = p369.size
        local v383 = (1 - v371) / 0.28
        v381.Size = v382 * math.max(v383, 0.05)
    end
    if p369.ribbon then
        local v384 = p369.ribbon
        local v385
        if v371 > 0.03 then
            v385 = v371 < 0.94
        else
            v385 = false
        end
        v384.Enabled = v385
    end
    local v386 = p369.at + v373
    local v387 = CFrame.new
    if p369.into then
        v386 = v386:Lerp(p369.into.Position, v371)
    end
    return v387(v386) * p369.turn
end
local v_u_389 = {}
local v_u_390 = {
    ["text"] = 0,
    ["sum"] = 0,
    ["title"] = 0,
    ["star"] = 0
}
local function v_u_403(p391) -- name: newTag
    -- upvalues: (copy) v_u_279, (copy) v_u_7, (copy) v_u_20, (copy) v_u_277
    local v392 = Instance.new("Attachment")
    local v393 = v_u_279
    v392.Name = "Tag"
    v392.Parent = v393
    local v394 = Instance.new("BillboardGui")
    local v395 = Instance.new("UIScale")
    local v396
    if p391 then
        v396 = v_u_7.label("star")
    else
        v396 = Instance.new("TextLabel")
    end
    local v397
    if p391 then
        v397 = nil
    else
        v397 = Instance.new("UIStroke")
    end
    v394.Name = "Tag"
    v394.Adornee = v392
    v394.LightInfluence = 0
    v394.ClipsDescendants = false
    v394.StudsOffset = Vector3.new(0, 0, 2)
    local v398 = Vector2.new(0.5, 0.5)
    local v399 = UDim2.fromScale(0.5, 0.5)
    local v400 = UDim2.fromScale(1, 1)
    v396.BackgroundTransparency = 1
    v396.AnchorPoint = v398
    v396.Position = v399
    v396.Size = v400
    if v397 then
        v396.FontFace = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Heavy)
        v396.TextScaled = true
        local v401 = v_u_20
        local v402 = Enum.LineJoinMode.Round
        v397.Color = v401
        v397.LineJoinMode = v402
        v397.Parent = v396
    end
    v394.Parent = v_u_277
    v396.Parent = v394
    v395.Parent = v396
    return {
        ["gui"] = v394,
        ["label"] = v396,
        ["stroke"] = v397,
        ["scale"] = v395,
        ["at"] = v392
    }
end
local function v_u_420(p404, p405, p406) -- name: write
    local v407 = workspace.CurrentCamera
    local v408, v409
    if v407 then
        v408 = (v407.CFrame.Position - p404.path(0)).Magnitude
        local v410 = v407.ViewportSize.Y
        local v411 = v407.FieldOfView / 2
        local v412 = math.rad(v411)
        v409 = v410 / (math.tan(v412) * 2)
    else
        v408 = 40
        v409 = 514
    end
    local v413 = v408 / 16
    local v414 = p406 * math.min(1, v413)
    local v415 = utf8.len(p405) * 0.8
    local v416 = math.max(1, v415)
    local v417 = p404.kind == "star" and 0 or v414 * 7
    p404.gui.Size = UDim2.new(v414 * v416, v417 * v416, v414, v417)
    if p404.stroke then
        p404.label.Text = p405
        local v418 = p404.stroke
        local v419 = (v414 * v409 / math.max(v408, 4) + v417) * 0.09
        v418.Thickness = math.clamp(v419, 1.2, 7)
    end
end
local function v_u_432(p421, p422, p423, p424, p425, p426) -- name: say
    -- upvalues: (copy) v_u_390, (copy) v_u_271, (copy) v_u_5, (copy) v_u_334, (copy) v_u_403, (copy) v_u_420, (copy) v_u_389
    if v_u_390[p421] >= v_u_271[p421] * (v_u_5.PreferredInput == Enum.PreferredInput.Touch and 0.5 or 1) then
        return nil
    end
    local v427 = table.remove
    local v428
    if p421 == "star" then
        v428 = v_u_334.star
    else
        v428 = v_u_334.tag
    end
    local v429 = v427(v428) or v_u_403(p421 == "star")
    local v430 = v_u_390
    v430[p421] = v430[p421] + 1
    v429.kind = p421
    v429.t = 0
    v429.life = p425
    v429.path = p426
    if v429.stroke then
        v429.label.TextColor3 = p423
    end
    v_u_420(v429, p422, p424)
    local v431 = v_u_389
    table.insert(v431, v429)
    return v429
end
local function v_u_443(p_u_433, p434, p435, p_u_436, p437) -- name: fling
    -- upvalues: (copy) v_u_33, (copy) v_u_16, (copy) v_u_432, (copy) v_u_18
    local v438 = v_u_33:NextNumber(0, 6)
    for v439 = 1, p434 do
        local v440 = v438 + v439 * 2 * 3.141592653589793 / p434
        local v_u_441 = v_u_16(math.cos(v440), v_u_33:NextNumber(1.1, 1.6), (math.sin(v440))) * p_u_436
        v_u_432("star", "", v_u_18, p435, p437, function(p442)
            -- upvalues: (copy) p_u_433, (copy) v_u_441, (copy) p_u_436
            return p_u_433 + v_u_441 * p442 - Vector3.new(0, 1, 0) * (p_u_436 * 2.4 * p442 * p442)
        end)
    end
end
local v_u_444 = Instance.new("Attachment")
v_u_444.Name = "Lamp"
v_u_444.Parent = v_u_279
local v_u_445 = Instance.new("PointLight")
v_u_445.Enabled = false
v_u_445.Shadows = false
v_u_445.Parent = v_u_444
local v_u_446 = 0
local v_u_447 = 1
local v_u_448 = 0
v4.Heartbeat:Connect(function(p449)
    -- upvalues: (copy) v_u_333, (copy) v_u_388, (copy) v_u_332, (copy) v_u_334, (copy) v_u_389, (copy) v_u_390, (ref) v_u_446, (copy) v_u_445, (ref) v_u_448, (ref) v_u_447
    local v450 = math.min(p449, 0.25)
    if #v_u_333 > 0 then
        local v451 = {}
        local v452 = {}
        for v453 = #v_u_333, 1, -1 do
            local v454 = v_u_333[v453]
            v454.t = v454.t + v450
            local v455 = #v451 + 1
            local v456 = #v452 + 1
            local v457 = v454.part
            local v458
            if v454.t >= 0 and v454.t < v454.life then
                local v459 = v_u_388
                local v460 = v454.t
                v458 = v459(v454, (math.min(v450, v460)))
            else
                v458 = v_u_332
            end
            v451[v455] = v457
            v452[v456] = v458
            if v454.t < v454.life then
                continue
            end
            v_u_333[v453] = v_u_333[#v_u_333]
            v_u_333[#v_u_333] = nil
            local v461 = v_u_334[v454.kind]
            local v462 = v454.part
            table.insert(v461, v462)
            if v454.ribbon then
                v454.ribbon.Enabled = false
            end
            if not v454.done then
                continue
            end
            v454.done(v454.at)
        end
        workspace:BulkMoveTo(v451, v452, Enum.BulkMoveMode.FireCFrameChanged)
    end
    for v463 = #v_u_389, 1, -1 do
        local v464 = v_u_389[v463]
        v464.t = v464.t + v450
        local v465 = v464.t
        local v466 = v464.life - v464.t
        v464.gui.Enabled = v466 > 0
        if v466 <= 0 then
            local v467 = v_u_390
            local v468 = v464.kind
            v467[v468] = v467[v468] - 1
            local v469
            if v464.kind == "star" then
                v469 = v_u_334.star
            else
                v469 = v_u_334.tag
            end
            local v470 = table.remove
            local v471 = v_u_389
            table.insert(v469, v470(v471, v463))
        else
            v464.at.Position = v464.path(v465)
            local v472 = v464.scale
            local v473
            if v465 < 0.09 then
                v473 = v465 * 0.85 / 0.09 + 0.35
            else
                v473 = v465 >= 0.2 and 1 or 1.2 - (v465 - 0.09) * 0.2 / 0.11
            end
            v472.Scale = v473
            local v474 = 1 - v466 / (v464.life * 0.27)
            local v475 = math.clamp(v474, 0, 1)
            if v464.stroke then
                local v476 = v464.stroke
                local v477 = v464.label
                local v478 = v475 * v475
                v476.Transparency = v475
                v477.TextTransparency = v478
            else
                v464.label.ImageTransparency = v475 * v475
            end
        end
    end
    if v_u_446 > 0 then
        v_u_446 = v_u_446 - v450
        local v479 = v_u_445
        local v480 = v_u_445
        local v481 = v_u_448
        local v482 = v_u_446 / v_u_447
        local v483 = v481 * math.max(0, v482) ^ 1.5
        local v484 = v_u_446 > 0
        v479.Brightness = v483
        v480.Enabled = v484
    end
end)
local v_u_485 = nil
local function v_u_501(p486, p487, p488, p489, p490, p491, p492, p493, p494) -- name: bang
    -- upvalues: (copy) v_u_33, (copy) v_u_368, (copy) v_u_16
    for v495 = 1, p487 do
        local v496 = (v495 + v_u_33:NextNumber(0, 0.8)) * 2 * 3.141592653589793 / p487
        local v497 = v_u_368
        local v498 = {
            ["at"] = p486.Position + v_u_16(math.cos(v496), 0, (math.sin(v496))),
            ["v"] = v_u_16(math.cos(v496) * p490, p491 * v_u_33:NextNumber(0.75, 1.2), math.sin(v496) * p490) * v_u_33:NextNumber(0.75, 1.15),
            ["size"] = p489 * v_u_33:NextNumber(0.8, 1.2),
            ["color"] = p488[v495 % #p488 + 1],
            ["life"] = p492 * v_u_33:NextNumber(0.85, 1),
            ["floor"] = p493
        }
        for v499, v500 in p494 or {} do
            v498[v499] = v500
        end
        v497(v498)
    end
end
local function v_u_508(p502) -- name: paints
    -- upvalues: (copy) v_u_28, (copy) v_u_30, (copy) v_u_29
    local v503 = {}
    for _, v504 in type(p502) ~= "table" and {} or p502 do
        if typeof(v504) ~= "Color3" then
            continue
        end
        table.insert(v503, v504)
    end
    local v505 = #v503 == 0 and { v_u_28, v_u_30, v_u_29 } or v503
    local v506 = v505[1]
    for _, v507 in v505 do
        if v507.R + v507.G + v507.B <= v506.R + v506.G + v506.B then
            continue
        end
        v506 = v507
    end
    return v505, v506
end
local v_u_509 = {}
local v_u_510 = "learn"
local v_u_511 = nil
local function v_u_519(p_u_512, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_510, (copy) v_u_150, (copy) v_u_331, (copy) v_u_511
    if v_u_485 then
        local v513 = v_u_485.play
        local v514 = v_u_510
        local v515 = p_u_512.Position
        pcall(v513, v514, v515)
    end
    local function v516(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_510, (ref) v_u_331, (copy) p_u_512, (ref) v_u_511
        if v_u_150[v_u_510] then
            v_u_331(v_u_510, p_u_512)
        end
        if v_u_511 then
            v_u_511(p_u_512, ...)
        end
    end
    local v517, v518 = pcall(v516, ...)
    if not v517 then
        warn((("[Effects] %*: %*"):format(v_u_510, v518)))
    end
end
function v_u_509.learn(p520, ...)
    -- upvalues: (copy) v_u_14, (copy) v_u_519
    local v521 = workspace.CurrentCamera
    if typeof(p520) == "Vector3" then
        local v522 = not v521 and Vector3.new(-0, -0, -1) or v521.CFrame.LookVector
        local v523 = CFrame.new(p520)
        local v524 = CFrame.Angles
        local v525 = -v522.X
        local v526 = -v522.Z
        p520 = v523 * v524(0, math.atan2(v525, v526), 0)
    end
    if typeof(p520) == "CFrame" then
        local v527
        if v521 then
            v527 = v521.CFrame.Position
        else
            v527 = p520.Position
        end
        if (v527 - p520.Position).Magnitude <= v_u_14 then
            v_u_519(p520, ...)
        end
    else
        return
    end
end
local v_u_528 = "dust"
local v_u_529 = nil
local function v_u_537(p_u_530, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_528, (copy) v_u_150, (copy) v_u_331, (copy) v_u_529
    if v_u_485 then
        local v531 = v_u_485.play
        local v532 = v_u_528
        local v533 = p_u_530.Position
        pcall(v531, v532, v533)
    end
    local function v534(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_528, (ref) v_u_331, (copy) p_u_530, (ref) v_u_529
        if v_u_150[v_u_528] then
            v_u_331(v_u_528, p_u_530)
        end
        if v_u_529 then
            v_u_529(p_u_530, ...)
        end
    end
    local v535, v536 = pcall(v534, ...)
    if not v535 then
        warn((("[Effects] %*: %*"):format(v_u_528, v536)))
    end
end
function v_u_509.dust(p538, ...)
    -- upvalues: (copy) v_u_14, (copy) v_u_537
    local v539 = workspace.CurrentCamera
    if typeof(p538) == "Vector3" then
        local v540 = not v539 and Vector3.new(-0, -0, -1) or v539.CFrame.LookVector
        local v541 = CFrame.new(p538)
        local v542 = CFrame.Angles
        local v543 = -v540.X
        local v544 = -v540.Z
        p538 = v541 * v542(0, math.atan2(v543, v544), 0)
    end
    if typeof(p538) == "CFrame" then
        local v545
        if v539 then
            v545 = v539.CFrame.Position
        else
            v545 = p538.Position
        end
        if (v545 - p538.Position).Magnitude <= v_u_14 then
            v_u_537(p538, ...)
        end
    else
        return
    end
end
local v_u_546 = "bounce"
local v_u_547 = nil
local function v_u_555(p_u_548, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_546, (copy) v_u_150, (copy) v_u_331, (copy) v_u_547
    if v_u_485 then
        local v549 = v_u_485.play
        local v550 = v_u_546
        local v551 = p_u_548.Position
        pcall(v549, v550, v551)
    end
    local function v552(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_546, (ref) v_u_331, (copy) p_u_548, (ref) v_u_547
        if v_u_150[v_u_546] then
            v_u_331(v_u_546, p_u_548)
        end
        if v_u_547 then
            v_u_547(p_u_548, ...)
        end
    end
    local v553, v554 = pcall(v552, ...)
    if not v553 then
        warn((("[Effects] %*: %*"):format(v_u_546, v554)))
    end
end
function v_u_509.bounce(p556, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_555
    local v557 = workspace.CurrentCamera
    if typeof(p556) == "Vector3" then
        local v558 = not v557 and Vector3.new(-0, -0, -1) or v557.CFrame.LookVector
        local v559 = CFrame.new(p556)
        local v560 = CFrame.Angles
        local v561 = -v558.X
        local v562 = -v558.Z
        p556 = v559 * v560(0, math.atan2(v561, v562), 0)
    end
    if typeof(p556) == "CFrame" then
        local v563
        if v557 then
            v563 = v557.CFrame.Position
        else
            v563 = p556.Position
        end
        if (v563 - p556.Position).Magnitude <= v_u_13 then
            v_u_555(p556, ...)
        end
    else
        return
    end
end
local v_u_564 = "poof"
local v_u_565 = nil
local function v_u_573(p_u_566, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_564, (copy) v_u_150, (copy) v_u_331, (copy) v_u_565
    if v_u_485 then
        local v567 = v_u_485.play
        local v568 = v_u_564
        local v569 = p_u_566.Position
        pcall(v567, v568, v569)
    end
    local function v570(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_564, (ref) v_u_331, (copy) p_u_566, (ref) v_u_565
        if v_u_150[v_u_564] then
            v_u_331(v_u_564, p_u_566)
        end
        if v_u_565 then
            v_u_565(p_u_566, ...)
        end
    end
    local v571, v572 = pcall(v570, ...)
    if not v571 then
        warn((("[Effects] %*: %*"):format(v_u_564, v572)))
    end
end
function v_u_509.poof(p574, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_573
    local v575 = workspace.CurrentCamera
    if typeof(p574) == "Vector3" then
        local v576 = not v575 and Vector3.new(-0, -0, -1) or v575.CFrame.LookVector
        local v577 = CFrame.new(p574)
        local v578 = CFrame.Angles
        local v579 = -v576.X
        local v580 = -v576.Z
        p574 = v577 * v578(0, math.atan2(v579, v580), 0)
    end
    if typeof(p574) == "CFrame" then
        local v581
        if v575 then
            v581 = v575.CFrame.Position
        else
            v581 = p574.Position
        end
        if (v581 - p574.Position).Magnitude <= v_u_13 then
            v_u_573(p574, ...)
        end
    else
        return
    end
end
local function v_u_587(p582)
    -- upvalues: (copy) v_u_10, (copy) v_u_33, (copy) v_u_11, (copy) v_u_16, (copy) v_u_368, (copy) v_u_9, (copy) v_u_18
    for v583 = 0, 7 do
        local v584
        if v583 % 2 == 0 then
            v584 = v_u_10
        else
            v584 = -v_u_10
        end
        local v585
        if v583 % 4 < 2 then
            v585 = v_u_10
        else
            v585 = -v_u_10
        end
        local v586 = p582:VectorToWorldSpace((v_u_16(v584 * v_u_33:NextNumber(1.2, 2), v_u_33:NextNumber(13, 19) * v_u_11, v585 * v_u_33:NextNumber(1.2, 2))))
        v_u_368({
            ["at"] = nil,
            ["v"] = nil,
            ["size"] = nil,
            ["color"] = nil,
            ["life"] = 0.55,
            ["fall"] = nil,
            ["at"] = p582 * v_u_16(v584, 0.3, v585 - (v583 < 4 and 0 or v_u_9)),
            ["v"] = v586,
            ["size"] = v_u_33:NextNumber(0.4, 0.55) * v_u_11,
            ["color"] = v_u_18,
            ["fall"] = 72 * v_u_11
        })
    end
end
local v_u_588 = "place"
local function v_u_596(p_u_589, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_588, (copy) v_u_150, (copy) v_u_331, (copy) v_u_587
    if v_u_485 then
        local v590 = v_u_485.play
        local v591 = v_u_588
        local v592 = p_u_589.Position
        pcall(v590, v591, v592)
    end
    local function v593(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_588, (ref) v_u_331, (copy) p_u_589, (ref) v_u_587
        if v_u_150[v_u_588] then
            v_u_331(v_u_588, p_u_589)
        end
        if v_u_587 then
            v_u_587(p_u_589, ...)
        end
    end
    local v594, v595 = pcall(v593, ...)
    if not v594 then
        warn((("[Effects] %*: %*"):format(v_u_588, v595)))
    end
end
function v_u_509.place(p597, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_596
    local v598 = workspace.CurrentCamera
    if typeof(p597) == "Vector3" then
        local v599 = not v598 and Vector3.new(-0, -0, -1) or v598.CFrame.LookVector
        local v600 = CFrame.new(p597)
        local v601 = CFrame.Angles
        local v602 = -v599.X
        local v603 = -v599.Z
        p597 = v600 * v601(0, math.atan2(v602, v603), 0)
    end
    if typeof(p597) == "CFrame" then
        local v604
        if v598 then
            v604 = v598.CFrame.Position
        else
            v604 = p597.Position
        end
        if (v604 - p597.Position).Magnitude <= v_u_13 then
            v_u_596(p597, ...)
        end
    else
        return
    end
end
local function v_u_611(p605)
    -- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_368, (copy) v_u_18, (copy) v_u_30
    for v606 = 0, 3 do
        local v607 = {
            ["cf"] = nil,
            ["angle"] = nil,
            ["turns"] = 0.25,
            ["from"] = nil,
            ["to"] = nil,
            ["rise"] = nil,
            ["cf"] = p605 + Vector3.new(0, 0.7, 0),
            ["angle"] = v606 * 3.141592653589793 / 2,
            ["from"] = v_u_10 + 2.4,
            ["to"] = v_u_10 + 1.6,
            ["rise"] = 0.9 * v_u_11
        }
        local v608 = v_u_368
        local v609 = {
            ["at"] = nil,
            ["orbit"] = nil,
            ["size"] = nil,
            ["color"] = nil,
            ["life"] = 0.42,
            ["trail"] = 0.18,
            ["at"] = p605.Position,
            ["orbit"] = v607,
            ["size"] = 0.6 * v_u_11
        }
        local v610
        if v606 % 2 == 0 then
            v610 = v_u_18
        else
            v610 = v_u_30
        end
        v609.color = v610
        v608(v609)
    end
end
local v_u_612 = "turn"
local function v_u_620(p_u_613, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_612, (copy) v_u_150, (copy) v_u_331, (copy) v_u_611
    if v_u_485 then
        local v614 = v_u_485.play
        local v615 = v_u_612
        local v616 = p_u_613.Position
        pcall(v614, v615, v616)
    end
    local function v617(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_612, (ref) v_u_331, (copy) p_u_613, (ref) v_u_611
        if v_u_150[v_u_612] then
            v_u_331(v_u_612, p_u_613)
        end
        if v_u_611 then
            v_u_611(p_u_613, ...)
        end
    end
    local v618, v619 = pcall(v617, ...)
    if not v618 then
        warn((("[Effects] %*: %*"):format(v_u_612, v619)))
    end
end
function v_u_509.turn(p621, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_620
    local v622 = workspace.CurrentCamera
    if typeof(p621) == "Vector3" then
        local v623 = not v622 and Vector3.new(-0, -0, -1) or v622.CFrame.LookVector
        local v624 = CFrame.new(p621)
        local v625 = CFrame.Angles
        local v626 = -v623.X
        local v627 = -v623.Z
        p621 = v624 * v625(0, math.atan2(v626, v627), 0)
    end
    if typeof(p621) == "CFrame" then
        local v628
        if v622 then
            v628 = v622.CFrame.Position
        else
            v628 = p621.Position
        end
        if (v628 - p621.Position).Magnitude <= v_u_13 then
            v_u_620(p621, ...)
        end
    else
        return
    end
end
local function v_u_632(p629)
    -- upvalues: (copy) v_u_368, (copy) v_u_33, (copy) v_u_11, (copy) v_u_9, (copy) v_u_16, (copy) v_u_274, (copy) v_u_26, (copy) v_u_18, (copy) v_u_30, (copy) v_u_28, (copy) v_u_331
    for v630 = 0, 7 do
        v_u_368({
            ["at"] = p629 * v_u_16(v_u_33:NextNumber(-3, 3) * v_u_11, 0.6, -v_u_9 * (v630 * 0.13 + 0.05)),
            ["v"] = v_u_16(v_u_33:NextNumber(-7, 7), v_u_33:NextNumber(17, 25), v_u_274(-7, 7)) * v_u_11,
            ["size"] = v_u_33:NextNumber(0.9, 1.3) * v_u_11,
            ["fall"] = 72 * v_u_11,
            ["color"] = ({
                v_u_26,
                v_u_18,
                v_u_30,
                v_u_28
            })[v630 % 4 + 1],
            ["life"] = v630 * 0.03 + 0.42,
            ["done"] = function(p631) -- name: done
                -- upvalues: (ref) v_u_331
                v_u_331("cash", CFrame.new(p631))
            end
        })
    end
end
local v_u_633 = "sell"
local function v_u_641(p_u_634, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_633, (copy) v_u_150, (copy) v_u_331, (copy) v_u_632
    if v_u_485 then
        local v635 = v_u_485.play
        local v636 = v_u_633
        local v637 = p_u_634.Position
        pcall(v635, v636, v637)
    end
    local function v638(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_633, (ref) v_u_331, (copy) p_u_634, (ref) v_u_632
        if v_u_150[v_u_633] then
            v_u_331(v_u_633, p_u_634)
        end
        if v_u_632 then
            v_u_632(p_u_634, ...)
        end
    end
    local v639, v640 = pcall(v638, ...)
    if not v639 then
        warn((("[Effects] %*: %*"):format(v_u_633, v640)))
    end
end
function v_u_509.sell(p642, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_641
    local v643 = workspace.CurrentCamera
    if typeof(p642) == "Vector3" then
        local v644 = not v643 and Vector3.new(-0, -0, -1) or v643.CFrame.LookVector
        local v645 = CFrame.new(p642)
        local v646 = CFrame.Angles
        local v647 = -v644.X
        local v648 = -v644.Z
        p642 = v645 * v646(0, math.atan2(v647, v648), 0)
    end
    if typeof(p642) == "CFrame" then
        local v649
        if v643 then
            v649 = v643.CFrame.Position
        else
            v649 = p642.Position
        end
        if (v649 - p642.Position).Magnitude <= v_u_13 then
            v_u_641(p642, ...)
        end
    else
        return
    end
end
local v_u_650 = {}
local v_u_651 = nil
local function v_u_672(p652, p653)
    -- upvalues: (ref) v_u_651, (copy) v_u_650, (copy) v_u_33, (copy) v_u_274, (copy) v_u_16, (copy) v_u_432, (copy) v_u_21, (copy) v_u_420, (copy) v_u_6, (copy) v_u_368, (copy) v_u_15
    if type(p653) == "number" and (p653 > 0 and p653 < (1 / 0)) then
        local v654 = p652.Position
        local v655 = v_u_651 or p653
        local v656 = nil
        v_u_651 = v655 * (p653 / v655) ^ 0.15
        for v657 = #v_u_650, 1, -1 do
            local v658 = v_u_650[v657]
            if v658.tag.path == v658.path and v658.tag.t < 0.15 then
                if (v658.at - v654).Magnitude >= 4 then
                    continue
                end
                v656 = v658
            else
                table.remove(v_u_650, v657)
            end
        end
        if not v656 then
            local v_u_659 = v654 + v_u_16(v_u_33:NextNumber(-0.7, 0.7), 0.6, v_u_274(-0.7, 0.7))
            local v663 = v_u_432("text", "", v_u_21, 1, 1.1, function(p660)
                -- upvalues: (copy) v_u_659
                local v661 = v_u_659
                local v662 = p660 / 1.1
                return v661 + Vector3.new(0, 1, 0) * ((1 - (1 - math.min(v662, 1)) ^ 2.5) * 3.4)
            end)
            if not v663 then
                return
            end
            v656 = {
                ["tag"] = nil,
                ["path"] = nil,
                ["at"] = nil,
                ["amount"] = 0,
                ["usual"] = nil,
                ["tag"] = v663,
                ["path"] = v663.path,
                ["at"] = v654,
                ["usual"] = v655
            }
            local v664 = v_u_650
            table.insert(v664, v656)
        end
        v656.amount = v656.amount + p653
        local v665 = v656.amount / v656.usual
        local v666 = v_u_420
        local v667 = v656.tag
        local v668 = "+$" .. v_u_6.short(v656.amount)
        local v669 = math.log(v665, 2) * 0.2 + 1
        v666(v667, v668, math.clamp(v669, 0.8, 1.9) * 1.7)
        if v665 >= 3 and not v656.notes then
            v656.notes = true
            for v670 = 1, 3 do
                local v671 = v670 * 2.1 + v_u_33:NextNumber(0, 1)
                v_u_368({
                    ["at"] = nil,
                    ["v"] = nil,
                    ["size"] = Vector3.new(1.3, 0.16, 0.7),
                    ["color"] = nil,
                    ["life"] = 0.95,
                    ["fall"] = 48,
                    ["at"] = v654,
                    ["v"] = v_u_16(math.cos(v671) * 8, v_u_33:NextNumber(20, 27), math.sin(v671) * 8),
                    ["color"] = v_u_15(30, 175, 60)
                })
            end
        end
    end
end
local v_u_673 = "money"
local function v_u_681(p_u_674, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_673, (copy) v_u_150, (copy) v_u_331, (copy) v_u_672
    if v_u_485 then
        local v675 = v_u_485.play
        local v676 = v_u_673
        local v677 = p_u_674.Position
        pcall(v675, v676, v677)
    end
    local function v678(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_673, (ref) v_u_331, (copy) p_u_674, (ref) v_u_672
        if v_u_150[v_u_673] then
            v_u_331(v_u_673, p_u_674)
        end
        if v_u_672 then
            v_u_672(p_u_674, ...)
        end
    end
    local v679, v680 = pcall(v678, ...)
    if not v679 then
        warn((("[Effects] %*: %*"):format(v_u_673, v680)))
    end
end
function v_u_509.money(p682, ...)
    -- upvalues: (copy) v_u_14, (copy) v_u_681
    local v683 = workspace.CurrentCamera
    if typeof(p682) == "Vector3" then
        local v684 = not v683 and Vector3.new(-0, -0, -1) or v683.CFrame.LookVector
        local v685 = CFrame.new(p682)
        local v686 = CFrame.Angles
        local v687 = -v684.X
        local v688 = -v684.Z
        p682 = v685 * v686(0, math.atan2(v687, v688), 0)
    end
    if typeof(p682) == "CFrame" then
        local v689
        if v683 then
            v689 = v683.CFrame.Position
        else
            v689 = p682.Position
        end
        if (v689 - p682.Position).Magnitude <= v_u_14 then
            v_u_681(p682, ...)
        end
    else
        return
    end
end
local v_u_690 = RaycastParams.new()
v_u_690.RespectCanCollide = true
local function v_u_705(p691, p692, p693)
    -- upvalues: (copy) v_u_508, (copy) v_u_690, (copy) v_u_331, (copy) v_u_5, (copy) v_u_368, (copy) v_u_33, (copy) v_u_274, (copy) v_u_16
    local v694, v695 = v_u_508(p692)
    local v696 = p691.Position
    local v697 = (typeof(p693) ~= "Vector3" or p693.Magnitude <= 0.01) and Vector3.new(0, 0, 0) or p693.Unit
    local v698 = workspace:Raycast(v696, Vector3.new(-0, -200, -0), v_u_690)
    v_u_331("dust", p691)
    for v699 = 1, v_u_5.PreferredInput == Enum.PreferredInput.Touch and 8 or 13 do
        local v700 = v699 == 1
        local v701 = v_u_368
        local v702 = {
            ["at"] = v696 + v_u_16(v_u_33:NextNumber(-0.6, 0.6), v700 and 1.6 or v_u_33:NextNumber(-1.4, 1.2), v_u_274(-0.4, 0.4)),
            ["v"] = v697 * v_u_33:NextNumber(6, 17) + v_u_16(v_u_33:NextNumber(-9, 9), v_u_33:NextNumber(15, 27), v_u_274(-9, 9)),
            ["smile"] = v700,
            ["size"] = v700 and Vector3.new(1.25, 1.25, 1.25) or v_u_33:NextNumber(0.6, 0.95)
        }
        local v703
        if v700 then
            v703 = v695
        else
            v703 = v694[v699 % #v694 + 1]
        end
        v702.color = v703
        v702.life = v_u_33:NextNumber(0.9, 1.1)
        local v704
        if v698 then
            v704 = v698.Position.Y
        else
            v704 = v698
        end
        v702.floor = v704
        v701(v702)
    end
end
local v_u_706 = "burst"
local function v_u_714(p_u_707, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_706, (copy) v_u_150, (copy) v_u_331, (copy) v_u_705
    if v_u_485 then
        local v708 = v_u_485.play
        local v709 = v_u_706
        local v710 = p_u_707.Position
        pcall(v708, v709, v710)
    end
    local function v711(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_706, (ref) v_u_331, (copy) p_u_707, (ref) v_u_705
        if v_u_150[v_u_706] then
            v_u_331(v_u_706, p_u_707)
        end
        if v_u_705 then
            v_u_705(p_u_707, ...)
        end
    end
    local v712, v713 = pcall(v711, ...)
    if not v712 then
        warn((("[Effects] %*: %*"):format(v_u_706, v713)))
    end
end
function v_u_509.burst(p715, ...)
    -- upvalues: (copy) v_u_14, (copy) v_u_714
    local v716 = workspace.CurrentCamera
    if typeof(p715) == "Vector3" then
        local v717 = not v716 and Vector3.new(-0, -0, -1) or v716.CFrame.LookVector
        local v718 = CFrame.new(p715)
        local v719 = CFrame.Angles
        local v720 = -v717.X
        local v721 = -v717.Z
        p715 = v718 * v719(0, math.atan2(v720, v721), 0)
    end
    if typeof(p715) == "CFrame" then
        local v722
        if v716 then
            v722 = v716.CFrame.Position
        else
            v722 = p715.Position
        end
        if (v722 - p715.Position).Magnitude <= v_u_14 then
            v_u_714(p715, ...)
        end
    else
        return
    end
end
local function v_u_724(p723)
    -- upvalues: (copy) v_u_443
    v_u_443(p723.Position + Vector3.new(0, 0.6, 0), 4, 0.95, 7, 0.55)
end
local v_u_725 = "splat"
local function v_u_733(p_u_726, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_725, (copy) v_u_150, (copy) v_u_331, (copy) v_u_724
    if v_u_485 then
        local v727 = v_u_485.play
        local v728 = v_u_725
        local v729 = p_u_726.Position
        pcall(v727, v728, v729)
    end
    local function v730(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_725, (ref) v_u_331, (copy) p_u_726, (ref) v_u_724
        if v_u_150[v_u_725] then
            v_u_331(v_u_725, p_u_726)
        end
        if v_u_724 then
            v_u_724(p_u_726, ...)
        end
    end
    local v731, v732 = pcall(v730, ...)
    if not v731 then
        warn((("[Effects] %*: %*"):format(v_u_725, v732)))
    end
end
function v_u_509.splat(p734, ...)
    -- upvalues: (copy) v_u_14, (copy) v_u_733
    local v735 = workspace.CurrentCamera
    if typeof(p734) == "Vector3" then
        local v736 = not v735 and Vector3.new(-0, -0, -1) or v735.CFrame.LookVector
        local v737 = CFrame.new(p734)
        local v738 = CFrame.Angles
        local v739 = -v736.X
        local v740 = -v736.Z
        p734 = v737 * v738(0, math.atan2(v739, v740), 0)
    end
    if typeof(p734) == "CFrame" then
        local v741
        if v735 then
            v741 = v735.CFrame.Position
        else
            v741 = p734.Position
        end
        if (v741 - p734.Position).Magnitude <= v_u_14 then
            v_u_733(p734, ...)
        end
    else
        return
    end
end
local function v_u_749(p_u_742)
    -- upvalues: (copy) v_u_16, (copy) v_u_432, (copy) v_u_18
    for v_u_743 = 1, 4 do
        v_u_432("star", "", v_u_18, 0.95, 0.9, function(p744)
            -- upvalues: (copy) v_u_743, (copy) p_u_742, (ref) v_u_16
            local v745 = v_u_743 * 3.141592653589793 / 2 + p744 * 8.5
            local v746 = p_u_742.Position
            local v747 = math.cos(v745) * 1.55
            local v748 = p744 * 13 + v_u_743
            return v746 + v_u_16(v747, math.sin(v748) * 0.22, math.sin(v745) * 1.55)
        end)
    end
end
local v_u_750 = "stars"
local function v_u_758(p_u_751, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_750, (copy) v_u_150, (copy) v_u_331, (copy) v_u_749
    if v_u_485 then
        local v752 = v_u_485.play
        local v753 = v_u_750
        local v754 = p_u_751.Position
        pcall(v752, v753, v754)
    end
    local function v755(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_750, (ref) v_u_331, (copy) p_u_751, (ref) v_u_749
        if v_u_150[v_u_750] then
            v_u_331(v_u_750, p_u_751)
        end
        if v_u_749 then
            v_u_749(p_u_751, ...)
        end
    end
    local v756, v757 = pcall(v755, ...)
    if not v756 then
        warn((("[Effects] %*: %*"):format(v_u_750, v757)))
    end
end
function v_u_509.stars(p759, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_758
    local v760 = workspace.CurrentCamera
    if typeof(p759) == "Vector3" then
        local v761 = not v760 and Vector3.new(-0, -0, -1) or v760.CFrame.LookVector
        local v762 = CFrame.new(p759)
        local v763 = CFrame.Angles
        local v764 = -v761.X
        local v765 = -v761.Z
        p759 = v762 * v763(0, math.atan2(v764, v765), 0)
    end
    if typeof(p759) == "CFrame" then
        local v766
        if v760 then
            v766 = v760.CFrame.Position
        else
            v766 = p759.Position
        end
        if (v766 - p759.Position).Magnitude <= v_u_13 then
            v_u_758(p759, ...)
        end
    else
        return
    end
end
local function v_u_770(p_u_767)
    -- upvalues: (copy) v_u_501, (copy) v_u_21, (copy) v_u_18, (copy) v_u_432
    local v768 = { v_u_21, v_u_18 }
    v_u_501(p_u_767 + Vector3.new(0, 1, 0), 6, v768, 0.6, 9, 22, 0.9)
    v_u_432("star", "", v_u_18, 2.3, 1.1, function(p769)
        -- upvalues: (copy) p_u_767
        return p_u_767.Position + Vector3.new(0, 1, 0) * (7.4 - (1 - math.min(p769, 1)) ^ 3 * 2.4)
    end)
end
local v_u_771 = "finish"
local function v_u_779(p_u_772, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_771, (copy) v_u_150, (copy) v_u_331, (copy) v_u_770
    if v_u_485 then
        local v773 = v_u_485.play
        local v774 = v_u_771
        local v775 = p_u_772.Position
        pcall(v773, v774, v775)
    end
    local function v776(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_771, (ref) v_u_331, (copy) p_u_772, (ref) v_u_770
        if v_u_150[v_u_771] then
            v_u_331(v_u_771, p_u_772)
        end
        if v_u_770 then
            v_u_770(p_u_772, ...)
        end
    end
    local v777, v778 = pcall(v776, ...)
    if not v777 then
        warn((("[Effects] %*: %*"):format(v_u_771, v778)))
    end
end
function v_u_509.finish(p780, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_779
    local v781 = workspace.CurrentCamera
    if typeof(p780) == "Vector3" then
        local v782 = not v781 and Vector3.new(-0, -0, -1) or v781.CFrame.LookVector
        local v783 = CFrame.new(p780)
        local v784 = CFrame.Angles
        local v785 = -v782.X
        local v786 = -v782.Z
        p780 = v783 * v784(0, math.atan2(v785, v786), 0)
    end
    if typeof(p780) == "CFrame" then
        local v787
        if v781 then
            v787 = v781.CFrame.Position
        else
            v787 = p780.Position
        end
        if (v787 - p780.Position).Magnitude <= v_u_13 then
            v_u_779(p780, ...)
        end
    else
        return
    end
end
local function v_u_803(p_u_788)
    -- upvalues: (copy) v_u_15, (ref) v_u_446, (ref) v_u_448, (copy) v_u_444, (copy) v_u_445, (ref) v_u_447, (copy) v_u_33, (copy) v_u_274, (copy) v_u_16, (copy) v_u_368, (copy) v_u_12, (copy) v_u_268, (copy) v_u_501, (copy) v_u_432, (copy) v_u_28, (copy) v_u_443, (copy) v_u_269, (copy) v_u_331
    local v789 = p_u_788.Position + Vector3.new(0, 4, 0)
    local v790 = v_u_15(255, 190, 60)
    if v_u_446 <= 0 or v_u_448 <= 2 then
        local v791 = v_u_445
        local v792 = v_u_445
        v_u_444.Position = v789
        v791.Color = v790
        v792.Range = 20
        v_u_446 = 1.4
        v_u_447 = 1.4
        v_u_448 = 2
    end
    for v793 = 1, 6 do
        local v794 = v793 % 2 == 0 and 1 or -1
        local v795 = p_u_788:VectorToWorldSpace((v_u_16(-v794 * v_u_33:NextNumber(1, 8), v_u_33:NextNumber(34, 44), v_u_274(-7, 7))))
        v_u_368({
            ["at"] = nil,
            ["v"] = nil,
            ["size"] = 0.5,
            ["color"] = nil,
            ["life"] = nil,
            ["fall"] = 40,
            ["trail"] = 0.55,
            ["at"] = p_u_788 * v_u_16(v794 * 6 * v_u_12, 1, 0),
            ["v"] = v795,
            ["color"] = v_u_268[v793],
            ["life"] = v_u_33:NextNumber(1.5, 1.9)
        })
    end
    v_u_501(p_u_788 + Vector3.new(0, 1, 0), 14, v_u_268, 0.8, 11, 34, 1.4)
    v_u_432("title", "FIRST FINISH!", v_u_28, 3.3, 2.7, function(p796)
        -- upvalues: (copy) p_u_788
        local v797 = p_u_788.Position
        local v798 = p796 / 2.7
        local v799 = 11.2 - (1 - math.min(v798, 1)) ^ 3 * 1.2
        local v800 = p796 * 5
        return v797 + Vector3.new(0, 1, 0) * (v799 + math.sin(v800) * 0.18)
    end)
    v_u_443(p_u_788.Position + Vector3.new(0, 10, 0), 6, 1.5, 11, 0.9)
    for v801, v802 in v_u_269 do
        task.delay(v801 * 0.34 - 0.04, v_u_331, "boom" .. v801, p_u_788 * CFrame.new(v802))
    end
end
local v_u_804 = "party"
local function v_u_812(p_u_805, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_804, (copy) v_u_150, (copy) v_u_331, (copy) v_u_803
    if v_u_485 then
        local v806 = v_u_485.play
        local v807 = v_u_804
        local v808 = p_u_805.Position
        pcall(v806, v807, v808)
    end
    local function v809(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_804, (ref) v_u_331, (copy) p_u_805, (ref) v_u_803
        if v_u_150[v_u_804] then
            v_u_331(v_u_804, p_u_805)
        end
        if v_u_803 then
            v_u_803(p_u_805, ...)
        end
    end
    local v810, v811 = pcall(v809, ...)
    if not v810 then
        warn((("[Effects] %*: %*"):format(v_u_804, v811)))
    end
end
function v_u_509.party(p813, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_812
    local v814 = workspace.CurrentCamera
    if typeof(p813) == "Vector3" then
        local v815 = not v814 and Vector3.new(-0, -0, -1) or v814.CFrame.LookVector
        local v816 = CFrame.new(p813)
        local v817 = CFrame.Angles
        local v818 = -v815.X
        local v819 = -v815.Z
        p813 = v816 * v817(0, math.atan2(v818, v819), 0)
    end
    if typeof(p813) == "CFrame" then
        local v820
        if v814 then
            v820 = v814.CFrame.Position
        else
            v820 = p813.Position
        end
        if (v820 - p813.Position).Magnitude <= v_u_13 then
            v_u_812(p813, ...)
        end
    else
        return
    end
end
local function v_u_829(p821)
    -- upvalues: (copy) v_u_25, (ref) v_u_446, (ref) v_u_448, (copy) v_u_444, (copy) v_u_445, (ref) v_u_447, (copy) v_u_368, (copy) v_u_268
    local v822 = p821.Position + Vector3.new(0, 3.5, 0)
    local v823 = v_u_25
    if v_u_446 <= 0 or v_u_448 <= 1.8 then
        local v824 = v_u_445
        local v825 = v_u_445
        v_u_444.Position = v822
        v824.Color = v823
        v825.Range = 17
        v_u_446 = 1.9
        v_u_447 = 1.9
        v_u_448 = 1.8
    end
    for v826 = 0, 17 do
        local v827 = {
            ["cf"] = nil,
            ["angle"] = nil,
            ["turns"] = 1.5,
            ["from"] = 3.6,
            ["to"] = 2.3,
            ["rise"] = 8.5,
            ["cf"] = p821,
            ["angle"] = v826 % 3 * 2 * 3.141592653589793 / 3 + v826 * 0.12
        }
        local v828 = v826 // 3 % 3 == 0
        v_u_368({
            ["at"] = nil,
            ["orbit"] = nil,
            ["size"] = nil,
            ["color"] = nil,
            ["life"] = 1.15,
            ["after"] = nil,
            ["trail"] = nil,
            ["at"] = p821.Position,
            ["orbit"] = v827,
            ["size"] = v828 and 0.6 or 0.8,
            ["color"] = v_u_268[v826 % #v_u_268 + 1],
            ["after"] = v826 * 0.045,
            ["trail"] = v828 and 0.3 or nil
        })
    end
end
local v_u_830 = "rebirth"
local function v_u_838(p_u_831, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_830, (copy) v_u_150, (copy) v_u_331, (copy) v_u_829
    if v_u_485 then
        local v832 = v_u_485.play
        local v833 = v_u_830
        local v834 = p_u_831.Position
        pcall(v832, v833, v834)
    end
    local function v835(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_830, (ref) v_u_331, (copy) p_u_831, (ref) v_u_829
        if v_u_150[v_u_830] then
            v_u_331(v_u_830, p_u_831)
        end
        if v_u_829 then
            v_u_829(p_u_831, ...)
        end
    end
    local v836, v837 = pcall(v835, ...)
    if not v836 then
        warn((("[Effects] %*: %*"):format(v_u_830, v837)))
    end
end
function v_u_509.rebirth(p839, ...)
    -- upvalues: (copy) v_u_13, (copy) v_u_838
    local v840 = workspace.CurrentCamera
    if typeof(p839) == "Vector3" then
        local v841 = not v840 and Vector3.new(-0, -0, -1) or v840.CFrame.LookVector
        local v842 = CFrame.new(p839)
        local v843 = CFrame.Angles
        local v844 = -v841.X
        local v845 = -v841.Z
        p839 = v842 * v843(0, math.atan2(v844, v845), 0)
    end
    if typeof(p839) == "CFrame" then
        local v846
        if v840 then
            v846 = v840.CFrame.Position
        else
            v846 = p839.Position
        end
        if (v846 - p839.Position).Magnitude <= v_u_13 then
            v_u_838(p839, ...)
        end
    else
        return
    end
end
local function v_u_857(p847, p848)
    -- upvalues: (copy) v_u_2, (copy) v_u_501, (copy) v_u_5, (copy) v_u_23, (copy) v_u_432, (copy) v_u_6, (copy) v_u_21
    if type(p848) == "number" and (p848 >= 1 and p848 < (1 / 0)) then
        local v_u_849 = v_u_2.LocalPlayer
        if v_u_849 then
            v_u_849 = v_u_849.Character
        end
        if v_u_849 then
            v_u_849 = v_u_849:FindFirstChild("HumanoidRootPart")
        end
        local v850 = math.log10(p848) // 1 + 5
        local v851 = math.min(v850, 11)
        local v852 = v_u_501
        if v_u_5.PreferredInput == Enum.PreferredInput.Touch then
            local v853 = v851 / 2
            v851 = math.ceil(v853)
        end
        v852(p847, v851, { v_u_23 }, Vector3.new(0.36, 1.1, 1.1), 15, 21, 0.68, nil, {
            ["coin"] = true,
            ["into"] = nil,
            ["fall"] = 62,
            ["into"] = v_u_849
        })
        local v_u_854 = p847.Position + Vector3.new(0, 3, 0)
        v_u_432("sum", "+$" .. v_u_6.short(p848), v_u_21, 2, 0.9, function(p855)
            -- upvalues: (copy) v_u_849, (copy) v_u_854
            local v856
            if v_u_849 then
                v856 = v_u_849.Position
            else
                v856 = v_u_854
            end
            return v856 + Vector3.new(0, 1, 0) * (3.6 + 3.8 * p855)
        end)
    end
end
local v_u_858 = "collect"
local function v_u_866(p_u_859, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_858, (copy) v_u_150, (copy) v_u_331, (copy) v_u_857
    if v_u_485 then
        local v860 = v_u_485.play
        local v861 = v_u_858
        local v862 = p_u_859.Position
        pcall(v860, v861, v862)
    end
    local function v863(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_858, (ref) v_u_331, (copy) p_u_859, (ref) v_u_857
        if v_u_150[v_u_858] then
            v_u_331(v_u_858, p_u_859)
        end
        if v_u_857 then
            v_u_857(p_u_859, ...)
        end
    end
    local v864, v865 = pcall(v863, ...)
    if not v864 then
        warn((("[Effects] %*: %*"):format(v_u_858, v865)))
    end
end
local v_u_867 = 120
function v_u_509.collect(p868, ...)
    -- upvalues: (copy) v_u_867, (copy) v_u_866
    local v869 = workspace.CurrentCamera
    if typeof(p868) == "Vector3" then
        local v870 = not v869 and Vector3.new(-0, -0, -1) or v869.CFrame.LookVector
        local v871 = CFrame.new(p868)
        local v872 = CFrame.Angles
        local v873 = -v870.X
        local v874 = -v870.Z
        p868 = v871 * v872(0, math.atan2(v873, v874), 0)
    end
    if typeof(p868) == "CFrame" then
        local v875
        if v869 then
            v875 = v869.CFrame.Position
        else
            v875 = p868.Position
        end
        if (v875 - p868.Position).Magnitude <= v_u_867 then
            v_u_866(p868, ...)
        end
    else
        return
    end
end
local function v_u_884(p876)
    -- upvalues: (copy) v_u_368, (copy) v_u_16, (copy) v_u_21, (copy) v_u_25, (ref) v_u_446, (ref) v_u_448, (copy) v_u_444, (copy) v_u_445, (ref) v_u_447
    for v877 = 0, 3 do
        local v878 = v877 < 2 and -3.1 or 3.1
        local v879 = v877 % 2 == 0 and 1 or -1
        v_u_368({
            ["at"] = nil,
            ["v"] = Vector3.new(0, 15, 0),
            ["fall"] = 16,
            ["size"] = Vector3.new(1.5, 0.5, 0.5),
            ["color"] = nil,
            ["life"] = 0.45,
            ["turn"] = nil,
            ["spin"] = Vector3.new(0, 0, 0),
            ["at"] = p876 * v_u_16(v878 - v879 / 2, 1.8, 0),
            ["color"] = v_u_21,
            ["turn"] = p876.Rotation * CFrame.Angles(0, 0, v879 * 3.141592653589793 / 4)
        })
    end
    local v880 = p876.Position + Vector3.new(0, 3, 0)
    local v881 = v_u_25
    if v_u_446 <= 0 or v_u_448 <= 1.4 then
        local v882 = v_u_445
        local v883 = v_u_445
        v_u_444.Position = v880
        v882.Color = v881
        v883.Range = 10
        v_u_446 = 0.35
        v_u_447 = 0.35
        v_u_448 = 1.4
    end
end
local v_u_885 = "level"
local function v_u_893(p_u_886, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_885, (copy) v_u_150, (copy) v_u_331, (copy) v_u_884
    if v_u_485 then
        local v887 = v_u_485.play
        local v888 = v_u_885
        local v889 = p_u_886.Position
        pcall(v887, v888, v889)
    end
    local function v890(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_885, (ref) v_u_331, (copy) p_u_886, (ref) v_u_884
        if v_u_150[v_u_885] then
            v_u_331(v_u_885, p_u_886)
        end
        if v_u_884 then
            v_u_884(p_u_886, ...)
        end
    end
    local v891, v892 = pcall(v890, ...)
    if not v891 then
        warn((("[Effects] %*: %*"):format(v_u_885, v892)))
    end
end
local v_u_894 = 120
function v_u_509.level(p895, ...)
    -- upvalues: (copy) v_u_894, (copy) v_u_893
    local v896 = workspace.CurrentCamera
    if typeof(p895) == "Vector3" then
        local v897 = not v896 and Vector3.new(-0, -0, -1) or v896.CFrame.LookVector
        local v898 = CFrame.new(p895)
        local v899 = CFrame.Angles
        local v900 = -v897.X
        local v901 = -v897.Z
        p895 = v898 * v899(0, math.atan2(v900, v901), 0)
    end
    if typeof(p895) == "CFrame" then
        local v902
        if v896 then
            v902 = v896.CFrame.Position
        else
            v902 = p895.Position
        end
        if (v902 - p895.Position).Magnitude <= v_u_894 then
            v_u_893(p895, ...)
        end
    else
        return
    end
end
local function v_u_910(p903, p904)
    -- upvalues: (copy) v_u_508, (copy) v_u_501, (copy) v_u_5, (copy) v_u_443, (ref) v_u_446, (ref) v_u_448, (copy) v_u_444, (copy) v_u_445, (ref) v_u_447
    local v905, v906 = v_u_508(p904)
    v_u_501(p903 + Vector3.new(0, 2, 0), v_u_5.PreferredInput == Enum.PreferredInput.Touch and 8 or 14, v905, 0.8, 11, 27, 1.15, p903.Position.Y - 2)
    v_u_443(p903.Position + Vector3.new(0, 4, 0), 5, 1.2, 10, 0.9)
    local v907 = p903.Position + Vector3.new(0, 3, 0)
    if v_u_446 <= 0 or v_u_448 <= 1.8 then
        local v908 = v_u_445
        local v909 = v_u_445
        v_u_444.Position = v907
        v908.Color = v906
        v909.Range = 16
        v_u_446 = 0.7
        v_u_447 = 0.7
        v_u_448 = 1.8
    end
end
local v_u_911 = "arrive"
local function v_u_919(p_u_912, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_911, (copy) v_u_150, (copy) v_u_331, (copy) v_u_910
    if v_u_485 then
        local v913 = v_u_485.play
        local v914 = v_u_911
        local v915 = p_u_912.Position
        pcall(v913, v914, v915)
    end
    local function v916(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_911, (ref) v_u_331, (copy) p_u_912, (ref) v_u_910
        if v_u_150[v_u_911] then
            v_u_331(v_u_911, p_u_912)
        end
        if v_u_910 then
            v_u_910(p_u_912, ...)
        end
    end
    local v917, v918 = pcall(v916, ...)
    if not v917 then
        warn((("[Effects] %*: %*"):format(v_u_911, v918)))
    end
end
local v_u_920 = 120
function v_u_509.arrive(p921, ...)
    -- upvalues: (copy) v_u_920, (copy) v_u_919
    local v922 = workspace.CurrentCamera
    if typeof(p921) == "Vector3" then
        local v923 = not v922 and Vector3.new(-0, -0, -1) or v922.CFrame.LookVector
        local v924 = CFrame.new(p921)
        local v925 = CFrame.Angles
        local v926 = -v923.X
        local v927 = -v923.Z
        p921 = v924 * v925(0, math.atan2(v926, v927), 0)
    end
    if typeof(p921) == "CFrame" then
        local v928
        if v922 then
            v928 = v922.CFrame.Position
        else
            v928 = p921.Position
        end
        if (v928 - p921.Position).Magnitude <= v_u_920 then
            v_u_919(p921, ...)
        end
    else
        return
    end
end
local function v_u_931(p929)
    -- upvalues: (copy) v_u_501, (copy) v_u_21, (copy) v_u_18, (copy) v_u_443
    local v930 = { v_u_21, v_u_18 }
    v_u_501(p929 + Vector3.new(0, 1, 0), 6, v930, 0.6, 9, 22, 0.9)
    v_u_443(p929.Position + Vector3.new(0, 4, 0), 6, 1.2, 10, 0.9)
end
local v_u_932 = "learned"
local function v_u_940(p_u_933, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_932, (copy) v_u_150, (copy) v_u_331, (copy) v_u_931
    if v_u_485 then
        local v934 = v_u_485.play
        local v935 = v_u_932
        local v936 = p_u_933.Position
        pcall(v934, v935, v936)
    end
    local function v937(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_932, (ref) v_u_331, (copy) p_u_933, (ref) v_u_931
        if v_u_150[v_u_932] then
            v_u_331(v_u_932, p_u_933)
        end
        if v_u_931 then
            v_u_931(p_u_933, ...)
        end
    end
    local v938, v939 = pcall(v937, ...)
    if not v938 then
        warn((("[Effects] %*: %*"):format(v_u_932, v939)))
    end
end
local v_u_941 = 120
function v_u_509.learned(p942, ...)
    -- upvalues: (copy) v_u_941, (copy) v_u_940
    local v943 = workspace.CurrentCamera
    if typeof(p942) == "Vector3" then
        local v944 = not v943 and Vector3.new(-0, -0, -1) or v943.CFrame.LookVector
        local v945 = CFrame.new(p942)
        local v946 = CFrame.Angles
        local v947 = -v944.X
        local v948 = -v944.Z
        p942 = v945 * v946(0, math.atan2(v947, v948), 0)
    end
    if typeof(p942) == "CFrame" then
        local v949
        if v943 then
            v949 = v943.CFrame.Position
        else
            v949 = p942.Position
        end
        if (v949 - p942.Position).Magnitude <= v_u_941 then
            v_u_940(p942, ...)
        end
    else
        return
    end
end
local function v_u_951(p950)
    -- upvalues: (copy) v_u_501, (copy) v_u_5, (copy) v_u_23, (copy) v_u_28, (copy) v_u_18
    v_u_501(p950 + Vector3.new(0, 3, 0), v_u_5.PreferredInput == Enum.PreferredInput.Touch and 5 or 9, { v_u_23, v_u_28, v_u_18 }, 0.85, 10, 20, 1, p950.Position.Y - 2)
end
local v_u_952 = "unlock"
local function v_u_960(p_u_953, ...) -- name: go
    -- upvalues: (ref) v_u_485, (copy) v_u_952, (copy) v_u_150, (copy) v_u_331, (copy) v_u_951
    if v_u_485 then
        local v954 = v_u_485.play
        local v955 = v_u_952
        local v956 = p_u_953.Position
        pcall(v954, v955, v956)
    end
    local function v957(...)
        -- upvalues: (ref) v_u_150, (ref) v_u_952, (ref) v_u_331, (copy) p_u_953, (ref) v_u_951
        if v_u_150[v_u_952] then
            v_u_331(v_u_952, p_u_953)
        end
        if v_u_951 then
            v_u_951(p_u_953, ...)
        end
    end
    local v958, v959 = pcall(v957, ...)
    if not v958 then
        warn((("[Effects] %*: %*"):format(v_u_952, v959)))
    end
end
local v_u_961 = 120
function v_u_509.open(p962, ...)
    -- upvalues: (copy) v_u_961, (copy) v_u_960
    local v963 = workspace.CurrentCamera
    if typeof(p962) == "Vector3" then
        local v964 = not v963 and Vector3.new(-0, -0, -1) or v963.CFrame.LookVector
        local v965 = CFrame.new(p962)
        local v966 = CFrame.Angles
        local v967 = -v964.X
        local v968 = -v964.Z
        p962 = v965 * v966(0, math.atan2(v967, v968), 0)
    end
    if typeof(p962) == "CFrame" then
        local v969
        if v963 then
            v969 = v963.CFrame.Position
        else
            v969 = p962.Position
        end
        if (v969 - p962.Position).Magnitude <= v_u_961 then
            v_u_960(p962, ...)
        end
    else
        return
    end
end
function v_u_509.start(p970) -- name: start
    -- upvalues: (ref) v_u_485, (copy) v_u_150, (copy) v_u_281, (copy) v_u_308, (copy) v_u_334, (copy) v_u_403, (copy) v_u_1, (copy) v_u_277, (copy) v_u_2, (copy) v_u_509
    task.spawn(pcall, function()
        -- upvalues: (ref) v_u_485
        v_u_485 = require(script.Parent:WaitForChild("Sounds", 5))
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_150, (ref) v_u_281, (ref) v_u_308, (ref) v_u_334, (ref) v_u_403, (ref) v_u_1, (ref) v_u_277
        for v971 in v_u_150 do
            v_u_281[v971] = v_u_281[v971] or { (v_u_308(v971)) }
            task.wait()
        end
        local v972 = v_u_334.star
        local v973 = v_u_403(true)
        table.insert(v972, v973)
        local v974 = v_u_1.PreloadAsync
        local v975 = v_u_1
        local v976 = { v_u_277 }
        pcall(v974, v975, v976)
    end)
    local v_u_977 = p970.state
    p970.changed:Connect(function(p978)
        -- upvalues: (ref) v_u_977, (ref) v_u_2, (ref) v_u_509
        local v979 = v_u_977
        v_u_977 = p978
        if v979 and p978.rebirths > v979.rebirths then
            local v980 = v_u_2.LocalPlayer
            if v980 then
                v980 = v980.Character
            end
            if v980 then
                v980 = v980:FindFirstChild("HumanoidRootPart")
            end
            if v980 then
                v_u_509.rebirth(v980.Position - Vector3.new(0, 3, 0))
            end
        end
    end)
end
return v_u_509
