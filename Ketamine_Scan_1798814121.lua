local v_u_1 = {
    {
        ["part"] = "LowerTorso",
        ["joint"] = "Root",
        ["on"] = "HumanoidRootPart"
    },
    {
        ["part"] = "UpperTorso",
        ["joint"] = "Waist",
        ["on"] = "LowerTorso"
    },
    {
        ["part"] = "Head",
        ["joint"] = "Neck",
        ["on"] = "UpperTorso"
    },
    {
        ["part"] = "LeftUpperArm",
        ["joint"] = "LeftShoulder",
        ["on"] = "UpperTorso"
    },
    {
        ["part"] = "LeftLowerArm",
        ["joint"] = "LeftElbow",
        ["on"] = "LeftUpperArm"
    },
    {
        ["part"] = "LeftHand",
        ["joint"] = "LeftWrist",
        ["on"] = "LeftLowerArm"
    },
    {
        ["part"] = "RightUpperArm",
        ["joint"] = "RightShoulder",
        ["on"] = "UpperTorso"
    },
    {
        ["part"] = "RightLowerArm",
        ["joint"] = "RightElbow",
        ["on"] = "RightUpperArm"
    },
    {
        ["part"] = "RightHand",
        ["joint"] = "RightWrist",
        ["on"] = "RightLowerArm"
    },
    {
        ["part"] = "LeftUpperLeg",
        ["joint"] = "LeftHip",
        ["on"] = "LowerTorso"
    },
    {
        ["part"] = "LeftLowerLeg",
        ["joint"] = "LeftKnee",
        ["on"] = "LeftUpperLeg"
    },
    {
        ["part"] = "LeftFoot",
        ["joint"] = "LeftAnkle",
        ["on"] = "LeftLowerLeg"
    },
    {
        ["part"] = "RightUpperLeg",
        ["joint"] = "RightHip",
        ["on"] = "LowerTorso"
    },
    {
        ["part"] = "RightLowerLeg",
        ["joint"] = "RightKnee",
        ["on"] = "RightUpperLeg"
    },
    {
        ["part"] = "RightFoot",
        ["joint"] = "RightAnkle",
        ["on"] = "RightLowerLeg"
    }
}
local v_u_2 = {
    "LuaSourceContainer",
    "Sound",
    "ForceField",
    "LayerCollector",
    "BackpackItem",
    "Animator"
}
local v_u_3 = {
    ["UpperTorso"] = true,
    ["Head"] = true,
    ["LeftUpperLeg"] = true,
    ["RightUpperLeg"] = true
}
local v_u_4 = {}
local v5 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["alpha"] = 0.35,
    ["glitter"] = nil,
    ["torso"] = { 122, 222, 48 },
    ["limb"] = { 104, 204, 40 },
    ["head"] = { 170, 240, 90 },
    ["tips"] = { 62, 170, 30 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/explosion01_implosion_main.dds",
            ["color"] = nil,
            ["light"] = 0.2,
            ["size"] = 0.4,
            ["rate"] = 4,
            ["life"] = nil,
            ["fall"] = -0.5,
            ["color"] = { 230, 255, 180 },
            ["life"] = { 1.8, 2.8 }
        }
    }
}
v_u_4.Slime = v5
local v6 = {
    ["torso"] = { 255, 190, 30 },
    ["limb"] = { 240, 165, 18 },
    ["head"] = { 255, 206, 70 },
    ["tips"] = { 168, 88, 4 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
            ["color"] = nil,
            ["light"] = 0.7,
            ["size"] = 1.1,
            ["rate"] = 4,
            ["life"] = nil,
            ["color"] = { 255, 246, 200 },
            ["life"] = { 0.5, 0.9 }
        }
    }
}
v_u_4.Golden = v6
local v7 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["glow"] = true,
    ["glitter"] = nil,
    ["torso"] = { 52, 38, 36 },
    ["limb"] = { 70, 42, 34 },
    ["head"] = { 214, 96, 40 },
    ["tips"] = { 255, 106, 10 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/explosion01_implosion_main.dds",
            ["color"] = nil,
            ["fade"] = nil,
            ["light"] = 0.4,
            ["size"] = 0.4,
            ["rate"] = 7,
            ["life"] = nil,
            ["fall"] = -1.8,
            ["color"] = { 255, 170, 40 },
            ["fade"] = { 255, 80, 10 },
            ["life"] = { 1, 1.7 }
        }
    }
}
v_u_4.Lava = v7
local v8 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["alpha"] = 0.15,
    ["glitter"] = nil,
    ["torso"] = { 116, 226, 255 },
    ["limb"] = { 70, 190, 250 },
    ["head"] = { 170, 240, 255 },
    ["tips"] = { 16, 100, 215 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
            ["color"] = nil,
            ["light"] = 0.6,
            ["size"] = 0.9,
            ["rate"] = 9,
            ["life"] = nil,
            ["color"] = { 255, 255, 255 },
            ["life"] = { 0.7, 1.3 }
        }
    }
}
v_u_4.Diamond = v8
local v9 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["glow"] = true,
    ["glitter"] = nil,
    ["torso"] = { 30, 78, 214 },
    ["limb"] = { 22, 54, 168 },
    ["head"] = { 120, 160, 240 },
    ["tips"] = { 255, 222, 30 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/SquareParticle.png",
            ["color"] = nil,
            ["light"] = 0.3,
            ["size"] = 0.3,
            ["squash"] = 3,
            ["rate"] = 28,
            ["life"] = nil,
            ["color"] = { 255, 232, 60 },
            ["life"] = { 0.12, 0.4 }
        }
    }
}
v_u_4.Thunder = v9
v_u_4.Rainbow = {
    ["hues"] = 0.125
}
local v10 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["hand"] = nil,
    ["glow"] = true,
    ["glitter"] = nil,
    ["torso"] = { 14, 14, 20 },
    ["limb"] = { 14, 14, 20 },
    ["head"] = { 140, 142, 160 },
    ["tips"] = { 14, 14, 20 },
    ["hand"] = { 240, 243, 255 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/smoke_main.dds",
            ["color"] = nil,
            ["light"] = 0,
            ["size"] = 2.6,
            ["rate"] = 5,
            ["life"] = nil,
            ["fall"] = -0.7,
            ["behind"] = true,
            ["color"] = { 18, 16, 26 },
            ["life"] = { 1.4, 2.2 }
        }
    }
}
v_u_4.Shadow = v10
local v11 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["hand"] = nil,
    ["glow"] = true,
    ["glitter"] = nil,
    ["torso"] = { 38, 16, 86 },
    ["limb"] = { 28, 12, 64 },
    ["head"] = { 98, 52, 190 },
    ["tips"] = { 150, 50, 255 },
    ["hand"] = { 0, 180, 255 },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
            ["color"] = nil,
            ["light"] = 0.6,
            ["size"] = 0.45,
            ["rate"] = 9,
            ["life"] = nil,
            ["color"] = { 236, 222, 255 },
            ["life"] = { 0.7, 1.3 }
        },
        {
            ["texture"] = "rbxasset://textures/particles/explosion01_implosion_main.dds",
            ["color"] = nil,
            ["fade"] = nil,
            ["light"] = 0.3,
            ["size"] = 0.5,
            ["rate"] = 7,
            ["life"] = nil,
            ["ring"] = true,
            ["color"] = { 0, 190, 255 },
            ["fade"] = { 160, 60, 255 },
            ["life"] = { 1.1, 1.7 }
        }
    }
}
v_u_4.Galaxy = v11
local v12 = {
    ["hues"] = 0.4,
    ["jumps"] = nil,
    ["glow"] = true,
    ["glitter"] = nil,
    ["jumps"] = {
        { 255, 45, 160 },
        { 0, 225, 255 },
        { 255, 255, 255 }
    },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/SquareParticle.png",
            ["color"] = nil,
            ["light"] = 0,
            ["size"] = 0.4,
            ["squash"] = -2,
            ["still"] = true,
            ["rate"] = 9,
            ["life"] = nil,
            ["color"] = { 0, 225, 255 },
            ["life"] = { 0.2, 0.5 }
        },
        {
            ["texture"] = "rbxasset://textures/particles/SquareParticle.png",
            ["color"] = nil,
            ["light"] = 0,
            ["size"] = 0.4,
            ["squash"] = -2,
            ["still"] = true,
            ["rate"] = 9,
            ["life"] = nil,
            ["color"] = { 255, 45, 160 },
            ["life"] = { 0.2, 0.5 }
        }
    }
}
v_u_4.Glitch = v12
local v13 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["head"] = nil,
    ["tips"] = nil,
    ["glow"] = true,
    ["code"] = nil,
    ["glitter"] = nil,
    ["torso"] = { 14, 22, 18 },
    ["limb"] = { 14, 46, 26 },
    ["head"] = { 84, 196, 110 },
    ["tips"] = { 40, 255, 90 },
    ["code"] = {
        { 0, 0.46 },
        { 0.12, 0.6 },
        { 0.12, 0.36 },
        { 0, 0.28 }
    },
    ["glitter"] = {
        {
            ["texture"] = "rbxasset://textures/particles/SquareParticle.png",
            ["color"] = nil,
            ["fade"] = nil,
            ["light"] = 0.3,
            ["size"] = 0.35,
            ["squash"] = 2,
            ["still"] = true,
            ["rate"] = 8,
            ["life"] = nil,
            ["fall"] = 2.4,
            ["color"] = { 90, 255, 120 },
            ["fade"] = { 0, 170, 60 },
            ["life"] = { 1, 1.5 }
        },
        {
            ["texture"] = "rbxasset://textures/particles/SquareParticle.png",
            ["color"] = nil,
            ["light"] = 0.3,
            ["size"] = 0.16,
            ["still"] = true,
            ["rate"] = 7,
            ["life"] = nil,
            ["ring"] = true,
            ["color"] = { 60, 255, 100 },
            ["life"] = { 1.1, 1.7 }
        }
    }
}
v_u_4.Hacker = v13
local v14 = {
    ["torso"] = nil,
    ["limb"] = nil,
    ["tips"] = nil,
    ["foot"] = nil,
    ["buckle"] = nil,
    ["suit"] = true,
    ["glitter"] = nil,
    ["torso"] = { 226, 32, 50 },
    ["limb"] = { 204, 20, 40 },
    ["tips"] = { 244, 246, 252 },
    ["foot"] = { 34, 32, 40 },
    ["buckle"] = { 255, 200, 40 },
    ["glitter"] = {
        {
            ["texture"] = "rbxassetid://4509687978",
            ["color"] = nil,
            ["light"] = 0.5,
            ["size"] = 0.45,
            ["rate"] = 6,
            ["life"] = nil,
            ["fall"] = 1,
            ["color"] = { 255, 255, 255 },
            ["life"] = { 1.4, 2 }
        }
    }
}
v_u_4.Christmas = v14
local v_u_15 = {
    ["hand"] = true,
    ["foot"] = true,
    ["hair"] = true
}
local v_u_16 = {
    ["due"] = {}
}
local v_u_17 = {}
local v_u_18 = 0
local v_u_19 = {}
local v_u_20 = false
local v_u_21 = {}
local function v_u_61(p22) -- name: clipOf
    -- upvalues: (copy) v_u_21, (copy) v_u_1
    if v_u_21[p22] then
        return v_u_21[p22]
    end
    local v23 = require(script.Parent:WaitForChild("CloneClips"))[p22]
    local v24 = ("no clip called %*"):format(p22)
    local v25 = assert(v23, v24)
    local v26 = game:GetService("TweenService")
    local v27 = {}
    local v28 = {}
    for v29 = 1, #v_u_1 do
        v27[v29] = {}
    end
    for _, v30 in v25.keys do
        if v30.mark then
            v28[v30.mark] = v28[v30.mark] or v30.t
        end
        for v31, v32 in v_u_1 do
            local v33 = v30[v32.part]
            if not v33 then
                continue
            end
            local v34 = v27[v31]
            local v35 = {
                ["t"] = v30.t
            }
            local v36 = CFrame.new(v33[4] or 0, v33[5] or 0, v33[6] or 0)
            local v37 = CFrame.Angles
            local v38 = v33[1]
            local v39 = math.rad(v38)
            local v40 = v33[2]
            local v41 = math.rad(v40)
            local v42 = v33[3]
            v35.at = v36 * v37(v39, v41, (math.rad(v42)))
            v35.ease = Enum.EasingStyle[v30.ease or "Cubic"]
            v35.dir = Enum.EasingDirection[v30.dir or "InOut"]
            table.insert(v34, v35)
        end
    end
    local v43 = v25.keys[#v25.keys].t
    local v44 = v43 * 30
    local v45 = math.round(v44)
    local v46 = math.max(1, v45)
    local v47 = {
        ["frames"] = {},
        ["moves"] = {},
        ["count"] = v46,
        ["rate"] = v46 / v43,
        ["loop"] = v25.loop == true,
        ["fade"] = v25.fade or 0.12,
        ["speed"] = v25.speed or 1,
        ["marks"] = v28
    }
    for v48 = 0, v46 do
        local v49 = v48 / v46 * v43
        local v50 = {}
        for v51, v52 in v27 do
            local v53 = CFrame.identity
            for v54, v55 in v52 do
                local v56 = v52[v54 + 1]
                if v56 and v49 >= v56.t then
                    continue
                end
                if v56 and v55.t < v49 then
                    v53 = v55.at:Lerp(v56.at, v26:GetValue((v49 - v55.t) / (v56.t - v55.t), v55.ease, v55.dir))
                else
                    v53 = v55.at
                end
            end
            v50[v51] = v53
        end
        local v57 = v47.moves
        local v58 = v48 + 1
        local v59 = v50[1].Position
        local v60 = v50[1].Rotation
        v57[v58] = v59
        v50[1] = v60
        v47.frames[v48 + 1] = v50
    end
    v_u_21[p22] = v47
    return v47
end
function v_u_16.mark(p62, p63) -- name: mark
    -- upvalues: (copy) v_u_61
    return v_u_61(p62).marks[p63]
end
function v_u_16.runSpeed(p64, p65) -- name: runSpeed
    -- upvalues: (copy) v_u_61
    return p65 / v_u_61("Sprint").speed / p64.scale
end
function v_u_16.climbSpeed(p66, p67) -- name: climbSpeed
    -- upvalues: (copy) v_u_61
    return p67 / v_u_61("ClimbLoop").speed / p66.scale
end
local function v_u_69(p68) -- name: rgb
    return Color3.fromRGB(p68[1], p68[2], p68[3])
end
local function v_u_82(p70, p71, p72, p73, p74) -- name: hang
    local v75 = Instance.new("Part")
    local v76 = Instance.new("Motor6D")
    local v77 = Enum.Material.SmoothPlastic
    v75.Name = p71
    v75.Size = p74
    v75.Material = v77
    v75.CanCollide = false
    v75.CanTouch = false
    v75.CanQuery = false
    v75.Massless = true
    v75.CastShadow = false
    local v78 = p72.CFrame * p73
    local v79 = p70.ghost
    v75.CFrame = v78
    v75.LocalTransparencyModifier = v79
    v76.Part0 = p72
    v76.Part1 = v75
    v76.C0 = p73
    local v80 = p70.model
    v76.Parent = v75
    v75.Parent = v80
    local v81 = p70.halos
    table.insert(v81, v75)
    return v75, v76
end
local function v_u_108(p83, p84) -- name: glitter
    -- upvalues: (copy) v_u_82, (copy) v_u_69
    local v85 = v_u_82
    local v86 = "Glitter"
    local v87 = p83.model:FindFirstChild("LowerTorso")
    local v88
    if p84.ring then
        v88 = CFrame.new(0, p83.scale * 0.3, 0) * CFrame.Angles(0.3, 0, 0.12)
    else
        v88 = CFrame.new(0, p83.height / 2 - p83.waist, 0)
    end
    local v89
    if p84.ring then
        v89 = Vector3.new(5.4, 0.2, 5.4) * p83.scale
    else
        local v90 = p83.scale * 2.6
        local v91 = p83.height
        local v92 = p83.scale * 1.4
        v89 = Vector3.new(v90, v91, v92)
    end
    local v93, v94 = v85(p83, v86, v87, v88, v89)
    local v95 = Instance.new("ParticleEmitter")
    v93.Transparency = 1
    local v96 = p84.texture
    local v97 = p84.light
    v95.Texture = v96
    v95.LightEmission = v97
    local v98 = ColorSequence.new
    local v99 = p84.color
    v95.Color = v98(Color3.fromRGB(v99[1], v99[2], v99[3]), v_u_69(p84.fade or p84.color))
    v95.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, p84.size * p83.scale), NumberSequenceKeypoint.new(1, 0) })
    local v100 = p84.rate
    local v101 = NumberRange.new(p84.life[1], p84.life[2])
    local v102 = NumberRange.new(-(p84.fall or 0))
    v95.Rate = v100
    v95.Lifetime = v101
    v95.Speed = v102
    v95.Squash = NumberSequence.new(p84.squash or 0)
    if not p84.still then
        local v103 = NumberRange.new(-90, 90)
        local v104 = NumberRange.new(-40, 40)
        v95.Rotation = v103
        v95.RotSpeed = v104
    end
    local v105 = p83.shown
    local v106 = p83.ghost
    v95.LockedToPart = true
    v95.Enabled = v105
    v95.LocalTransparencyModifier = v106
    if p84.ring then
        v95.Shape = Enum.ParticleEmitterShape.Disc
        v95.ShapePartial = 0.1
        p83.ring = v94
    else
        v95.ZOffset = p84.behind and -1.6 or 1
    end
    v95.Parent = v93
    local v107 = p83.emitters
    table.insert(v107, v95)
end
local function v_u_206(p109, p110) -- name: suit
    -- upvalues: (copy) v_u_82
    local v111 = Enum.PartType.Block
    local v112 = Enum.PartType.Cylinder
    local v113 = p109.model:FindFirstChild("LowerTorso")
    local v114 = p109.model:FindFirstChild("UpperTorso")
    local v115 = v113.Size
    local v116 = p109.scale
    local v117 = CFrame.new(0, v115.Y / 2 - v116 * 0.2, 0)
    local v118 = v115.X * 1.04
    local v119 = v116 * 0.38
    local v120 = v115.Z * 1.1
    local v121 = Vector3.new(v118, v119, v120)
    local v122 = p110.foot
    local v123 = v_u_82(p109, "Suit", v113, v117, v121)
    local v124 = Color3.fromRGB(v122[1], v122[2], v122[3])
    v123.Shape = v111
    v123.Color = v124
    local v125 = v117 * CFrame.new(0, 0, -v115.Z * 0.55)
    local v126 = v116 * 0.6
    local v127 = v116 * 0.5
    local v128 = v116 * 0.12
    local v129 = Vector3.new(v126, v127, v128)
    local v130 = p110.buckle
    local v131 = v_u_82(p109, "Suit", v113, v125, v129)
    local v132 = Color3.fromRGB(v130[1], v130[2], v130[3])
    v131.Shape = v111
    v131.Color = v132
    local v133 = CFrame.new(0, 0, -0.25 * v114.Size.Z - v116 * 0.06)
    local v134 = v116 * 0.36
    local v135 = v114.Size.Y
    local v136 = 0.5 * v114.Size.Z
    local v137 = Vector3.new(v134, v135, v136)
    local v138 = p110.tips
    local v139 = v_u_82(p109, "Suit", v114, v133, v137)
    local v140 = Color3.fromRGB(v138[1], v138[2], v138[3])
    v139.Shape = v111
    v139.Color = v140
    for _, v141 in { "LeftLowerLeg", "RightLowerLeg" } do
        local v142 = p109.model:FindFirstChild(v141)
        local v143 = CFrame.new(0, v116 * 0.14 - v142.Size.Y / 2, 0)
        local v144 = v142.Size.X * 1.1
        local v145 = v116 * 0.28
        local v146 = v142.Size.Z * 1.1
        local v147 = Vector3.new(v144, v145, v146)
        local v148 = p110.tips
        local v149 = v_u_82(p109, "Suit", v142, v143, v147)
        local v150 = Color3.fromRGB(v148[1], v148[2], v148[3])
        v149.Shape = v111
        v149.Color = v150
    end
    local v151 = p109.head
    local v152 = v151.Size.X
    local v153 = 1.3 * v151.Size.Y
    local v154 = math.min(v152, v153)
    local v155 = v151.Size.Y / 2
    local v156 = 0
    for _, v157 in p109.skins do
        if v157.role ~= "hair" then
            continue
        end
        local v158 = v151.CFrame:ToObjectSpace(v157.part.CFrame)
        local v159 = v157.part.Size / 2
        local v160 = v158:VectorToObjectSpace(Vector3.new(0, 1, 0))
        local v161 = v158.Position.Y
        local v162 = v160.X
        local v163 = v161 + math.abs(v162) * v159.X
        local v164 = v160.Y
        local v165 = v163 + math.abs(v164) * v159.Y
        local v166 = v160.Z
        local v167 = v165 + math.abs(v166) * v159.Z
        v155 = math.max(v155, v167)
        local v168 = v159.X
        local v169 = v159.Z
        local v170 = math.min(v168, v169) * 2
        v156 = math.max(v156, v170)
    end
    local v171 = v151.Size.Y / 2 + v154 * 0.5
    local v172 = math.min(v155, v171)
    local v173 = v156 * 1.12
    local v174 = v154 * 1.42
    local v175 = v154 * 1.6
    local v176 = math.clamp(v173, v174, v175)
    local v177 = CFrame.Angles(0, 0, 1.5707963267948966)
    local v178 = CFrame.new(0, v172 - v176 * 0.1, v176 * 0.05) * CFrame.Angles(0.13962634015954636, 0, 0)
    local v179 = v178 * v177
    local v180 = Vector3.new(0.22, 1, 1) * v176
    local v181 = p110.tips
    local v182 = v_u_82(p109, "Suit", v151, v179, v180)
    local v183 = Color3.fromRGB(v181[1], v181[2], v181[3])
    v182.Shape = v112
    v182.Color = v183
    local v184 = v178 * CFrame.new(0, v176 * 0.06, 0)
    for _, v185 in {
        { 0, 0.86, 0.3 },
        { 18, 0.64, 0.3 },
        { 52, 0.4, 0.36 }
    } do
        local v186 = CFrame.Angles
        local v187 = v185[1]
        local v188 = v184 * v186(0, 0, -math.rad(v187))
        local v189 = v188 * CFrame.new(0, v185[3] / 2 * v176, 0) * v177
        local v190 = v185[3]
        local v191 = v185[2]
        local v192 = v185[2]
        local v193 = Vector3.new(v190, v191, v192) * v176
        local v194 = p110.torso
        local v195 = v_u_82(p109, "Suit", v151, v189, v193)
        local v196 = Color3.fromRGB(v194[1], v194[2], v194[3])
        v195.Shape = v112
        v195.Color = v196
        v184 = v188 * CFrame.new(0, (v185[3] - 0.05) * v176, 0)
    end
    local v197 = v184 * CFrame.new(0, v176 * 0.15, 0)
    local v198 = Vector3.new(0.34, 0.34, 0.34) * v176
    local v199 = p110.tips
    local v200 = Enum.PartType.Ball
    local v201 = v_u_82(p109, "Suit", v151, v197, v198)
    local v202 = Color3.fromRGB(v199[1], v199[2], v199[3])
    v201.Shape = v200
    v201.Color = v202
    local v203 = p109.bare - v151.Size.Y / 2 + v172 + v176 * 0.76
    local v204 = p109.undo
    local v205 = { p109, "height", p109.height }
    table.insert(v204, v205)
    p109.height = v203
end
local function v_u_213(p207, p208) -- name: hue
    -- upvalues: (ref) v_u_18
    p207.hued = v_u_18
    for v209, v210 in p207.skins do
        local v211
        if p208.jumps then
            local v212 = p208.jumps[(v209 + v_u_18 // p208.hues) % 3 + 1]
            v211 = Color3.fromRGB(v212[1], v212[2], v212[3])
        else
            v211 = Color3.fromHSV((v210.y * 0.8 - v_u_18 * 0.15) % 1, 0.78, 1)
        end
        v210.part.Color = v211
        if not v210.tint then
            continue
        end
        v210.tint.Color = v211
    end
end
local function v_u_221(p214) -- name: ownColors
    local v215 = {}
    for _, v216 in { "UpperTorso", "LeftUpperLeg", "Head" } do
        local v217 = p214.model:FindFirstChild(v216).Color
        table.insert(v215, v217)
    end
    for _, v218 in p214.skins do
        local v219 = v218.part
        if v218.role ~= "hair" or (#v215 >= 5 or (not v219:IsA("MeshPart") or (v219.TextureID ~= "" or v219:FindFirstChildOfClass("SurfaceAppearance")))) then
            continue
        end
        local v220 = v219.Color
        table.insert(v215, v220)
    end
    return v215
end
function v_u_16.dress(p222, p223) -- name: dress
    -- upvalues: (copy) v_u_4, (copy) v_u_221, (copy) v_u_15, (copy) v_u_213, (copy) v_u_69, (copy) v_u_206, (copy) v_u_82, (copy) v_u_108
    if p222.rarity == p223 then
        return
    else
        p222.rarity = p223
        for v224 = #p222.undo, 1, -1 do
            local v225 = p222.undo[v224]
            v225[1][v225[2]] = v225[3]
        end
        for _, v226 in p222.halos do
            v226:Destroy()
        end
        local v227 = p222.undo
        table.clear(v227)
        local v228 = p222.halos
        table.clear(v228)
        local v229 = p222.emitters
        table.clear(v229)
        p222.ring = nil
        local v230 = v_u_4[p223]
        if v230 then
            local v231 = p222.head.Color
            for _, v232 in p222.model:GetChildren() do
                if not v232:IsA("CharacterAppearance") then
                    continue
                end
                local v233 = p222.undo
                local v234 = { v232, "Parent", v232.Parent }
                table.insert(v233, v234)
                v232.Parent = nil
            end
            for _, v235 in p222.skins do
                local v236 = v235.part
                local v237 = v235.role
                local v238 = v235.worn
                if v230.suit and (v237 == "head" or (v237 == "hair" or v238 and not v236:FindFirstChildOfClass("WrapLayer"))) then
                    if v237 == "head" then
                        local v239 = p222.undo
                        local v240 = { v236, "Color", v236.Color }
                        table.insert(v239, v240)
                        v236.Color = v231
                    else
                        if not v238 or v238.AccessoryType ~= Enum.AccessoryType.Hat and not v236:FindFirstChild("HatAttachment") then
                            continue
                        end
                        local v241 = p222.undo
                        local v242 = { v236, "Transparency", v236.Transparency }
                        table.insert(v241, v242)
                        v236.Transparency = 1
                    end
                else
                    local v243
                    if v230.hues then
                        v243 = v236.Color
                    else
                        local v244 = v230[v237] or v230.tips
                        v243 = Color3.fromRGB(v244[1], v244[2], v244[3])
                    end
                    local v245 = p222.undo
                    local v246 = { v236, "Color", v236.Color }
                    table.insert(v245, v246)
                    v236.Color = v243
                    local v247
                    if v230.glow and v_u_15[v237] then
                        v247 = Enum.Material.Neon
                    else
                        v247 = Enum.Material.SmoothPlastic
                    end
                    local v248 = p222.undo
                    local v249 = { v236, "Material", v236.Material }
                    table.insert(v248, v249)
                    v236.Material = v247
                    if v230.alpha and v237 ~= "head" then
                        local v250 = v236.Transparency
                        local v251 = v230.alpha
                        local v252 = math.max(v250, v251)
                        local v253 = p222.undo
                        local v254 = { v236, "Transparency", v236.Transparency }
                        table.insert(v253, v254)
                        v236.Transparency = v252
                    end
                    local v255 = v236:FindFirstChildWhichIsA("FileMesh")
                    local v256 = v236:FindFirstChildOfClass("SurfaceAppearance")
                    if v255 then
                        local v257 = p222.undo
                        local v258 = { v255, "TextureId", v255.TextureId }
                        table.insert(v257, v258)
                        v255.TextureId = ""
                        local v259 = p222.undo
                        local v260 = { v255, "VertexColor", v255.VertexColor }
                        table.insert(v259, v260)
                        v255.VertexColor = Vector3.new(1, 1, 1)
                    elseif v236:IsA("MeshPart") and v237 ~= "head" then
                        local v261 = p222.undo
                        local v262 = { v236, "TextureID", v236.TextureID }
                        table.insert(v261, v262)
                        v236.TextureID = ""
                    end
                    v235.tint = nil
                    if v256 and (v237 == "head" or v256.AlphaMode == Enum.AlphaMode.Transparency) then
                        v235.tint = v256
                        local v263 = p222.undo
                        local v264 = { v256, "Color", v256.Color }
                        table.insert(v263, v264)
                        v256.Color = v243
                    else
                        if not v256 then
                            continue
                        end
                        local v265 = p222.undo
                        local v266 = { v256, "Parent", v256.Parent }
                        table.insert(v265, v266)
                        v256.Parent = nil
                    end
                end
            end
            if v230.hues then
                v_u_213(p222, v230)
                p222.colors = {}
                for v267 = 1, v230.jumps and 3 or 5 do
                    local v268 = p222.colors
                    local v269
                    if v230.jumps then
                        local v270 = v230.jumps[v267]
                        v269 = Color3.fromRGB(v270[1], v270[2], v270[3])
                    else
                        v269 = Color3.fromHSV((v267 - 1) / 5, 0.78, 1)
                    end
                    v268[v267] = v269
                end
            else
                local v271 = {}
                local v272 = v230.torso
                local v273 = Color3.fromRGB(v272[1], v272[2], v272[3])
                local v274 = v230.limb
                local v275 = Color3.fromRGB(v274[1], v274[2], v274[3])
                local v276 = v230.head or v230.tips
                __set_list(v271, 1, {v273, v275, Color3.fromRGB(v276[1], v276[2], v276[3]), v_u_69(v230.tips)})
                p222.colors = v271
                if v230.hand then
                    local v277 = p222.colors
                    local v278 = v_u_69
                    local v279 = v230.hand
                    table.insert(v277, v278(v279))
                end
            end
            if v230.suit then
                v_u_206(p222, v230)
            end
            for v280, v281 in v230.code or {} do
                local v282 = p222.model:FindFirstChild("UpperTorso")
                local v283 = v282.Size
                local v284 = v_u_82
                local v285 = CFrame.new((0.36 - v281[1] - v281[2] / 2) * v283.X, (0.5 - 0.2 * v280) * v283.Y, 0)
                local v286 = v281[2] * v283.X
                local v287 = 0.1 * v283.Y
                local v288 = 1.2 * v283.Z
                local v289 = v284(p222, "Code", v282, v285, (Vector3.new(v286, v287, v288)))
                local v290 = v230.tips
                local v291 = Color3.fromRGB(v290[1], v290[2], v290[3])
                local v292 = Enum.Material.Neon
                v289.Color = v291
                v289.Material = v292
            end
            for _, v293 in v230.glitter or {} do
                v_u_108(p222, v293)
            end
        else
            p222.colors = v_u_221(p222)
        end
    end
end
local function v_u_294() -- name: away
    return CFrame.new(0, -400, 30000)
end
local function v_u_299(p295, p296) -- name: roleOf
    if p296 then
        local v297 = p296.AccessoryType
        return (v297 == Enum.AccessoryType.Hair or p295:FindFirstChild("HairAttachment")) and "hair" or ((v297 == Enum.AccessoryType.LeftShoe or v297 == Enum.AccessoryType.RightShoe) and "foot" or "limb")
    else
        for _, v298 in {
            "Torso",
            "Head",
            "Hand",
            "Foot"
        } do
            if not string.find(p295.Name, v298) then
                continue
            end
            return string.lower(v298)
        end
        return "limb"
    end
end
function v_u_16.make(p300, p301) -- name: make
    -- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_299, (copy) v_u_294, (copy) v_u_16, (copy) v_u_17
    if not p300:FindFirstChild("LowerTorso") then
        return nil
    end
    p300.Archivable = true
    local v302 = p300:Clone()
    local v303 = v302:FindFirstChild("HumanoidRootPart")
    local v304 = v302:FindFirstChildOfClass("Humanoid")
    local v305 = {
        ["HumanoidRootPart"] = CFrame.identity
    }
    local v306 = {}
    for v307, v308 in v_u_1 do
        local v309 = v302:FindFirstChild(v308.part)
        if v309 then
            v309 = v309:FindFirstChild(v308.joint)
        end
        local v310 = nil
        local v311 = nil
        if v309 and v309:IsA("Motor6D") then
            v310 = v309.C0
            v311 = v309.C1
        elseif v309 and (v309:IsA("AnimationConstraint") and (v309.Attachment0 and v309.Attachment1)) then
            v310 = v309.Attachment0.CFrame
            v311 = v309.Attachment1.CFrame
        end
        if not (v303 and (v304 and (v310 and v311))) then
            v302:Destroy()
            return nil
        end
        v306[v307] = v309
        v305[v308.part] = v305[v308.on] * v310 * v311:Inverse()
    end
    assert(v304)
    local v312 = game:GetService("UserInputService").TouchEnabled
    local v313 = v302:GetDescendants()
    table.insert(v313, v302)
    for _, v314 in v313 do
        for _, v315 in v314:GetTags() do
            v314:RemoveTag(v315)
        end
        if v314:IsA("BasePart") then
            v314.CanCollide = false
            v314.CanTouch = false
            v314.CanQuery = false
            v314.CollisionGroup = "Clones"
            local v316 = v314 == v303
            local v317 = v_u_3[v314.Name] == true
            v314.Anchored = v316
            v314.Massless = true
            v314.CastShadow = v317
            v314.LocalTransparencyModifier = 0
        elseif v314:IsA("Decal") then
            v314.LocalTransparencyModifier = 0
        elseif v314:IsA("Motor6D") or v314:IsA("AnimationConstraint") then
            v314.Transform = CFrame.identity
        else
            local v318 = v312 and v314:IsA("WrapLayer") and v314:FindFirstAncestorOfClass("Accessory")
            if v318 then
                v318:Destroy()
            end
        end
        for _, v319 in v_u_2 do
            if not v314:IsA(v319) then
                continue
            end
            v314:Destroy()
        end
    end
    local v320 = Enum.HumanoidHealthDisplayType.AlwaysOff
    local v321 = Enum.HumanoidDisplayDistanceType.None
    v304.HealthDisplayType = v320
    v304.DisplayDistanceType = v321
    v304.EvaluateStateMachine = false
    v304.BreakJointsOnDeath = false
    v304.RequiresNeck = false
    local v322 = v302:FindFirstChild("Head")
    local v323 = v304.HipHeight + v303.Size.Y / 2
    local v324 = v323 + v305.Head.Position.Y + v322.Size.Y / 2
    local v325 = {}
    for _, v326 in v302:GetDescendants() do
        if not v326:IsA("BasePart") or (v326 == v303 or v326.Transparency >= 1) then
            continue
        end
        local v327 = v326:FindFirstAncestorOfClass("Accessory")
        if v327 and (v327.AccessoryType == Enum.AccessoryType.Eyebrow or v327.AccessoryType == Enum.AccessoryType.Eyelash) then
            continue
        end
        local v328 = v326:FindFirstChildWhichIsA("JointInstance")
        local v329
        if v327 then
            v329 = v328 and (v328.Part1 and v328.Part1.Name) or "Head"
        else
            v329 = v326.Name
        end
        local v330 = {
            ["part"] = v326,
            ["role"] = v_u_299(v326, v327),
            ["worn"] = v327,
            ["y"] = ((v305[v329] or v305.Head).Position.Y + v323) / v324
        }
        table.insert(v325, v330)
    end
    v302.Name = "Clone"
    v302.PrimaryPart = v303
    v302:PivotTo(v_u_294())
    local v331 = workspace:FindFirstChild("Clones") or Instance.new("Folder")
    local v332 = workspace
    v331.Name = "Clones"
    v331.Parent = v332
    v302.Parent = v331
    local v333 = {
        ["model"] = nil,
        ["root"] = nil,
        ["head"] = nil,
        ["height"] = nil,
        ["bare"] = nil,
        ["colors"] = nil,
        ["hips"] = nil,
        ["waist"] = nil,
        ["scale"] = nil,
        ["joints"] = nil,
        ["skins"] = nil,
        ["rarity"] = "",
        ["undo"] = nil,
        ["emitters"] = nil,
        ["halos"] = nil,
        ["hued"] = 0,
        ["clip"] = "",
        ["t"] = 0,
        ["speed"] = 1,
        ["fade"] = 0,
        ["faded"] = 0,
        ["still"] = -1,
        ["pose"] = nil,
        ["from"] = nil,
        ["shown"] = false,
        ["fresh"] = true,
        ["at"] = nil,
        ["placed"] = false,
        ["owed"] = 0,
        ["ghost"] = 0,
        ["model"] = v302,
        ["root"] = v303,
        ["head"] = v322,
        ["height"] = v324,
        ["bare"] = v324,
        ["colors"] = {},
        ["hips"] = CFrame.new(0, v323, 0),
        ["waist"] = v323 + v305.LowerTorso.Position.Y
    }
    local v334 = v304.HipHeight / 2.19
    v333.scale = math.clamp(v334, 0.3, 4)
    v333.joints = v306
    v333.skins = v325
    v333.undo = {}
    v333.emitters = {}
    v333.halos = {}
    local v335 = #v_u_1
    local v336 = CFrame.identity
    v333.pose = table.create(v335, v336)
    local v337 = #v_u_1
    local v338 = CFrame.identity
    v333.from = table.create(v337, v338)
    v333.at = CFrame.new(0, -400, 30000)
    v_u_16.dress(v333, p301)
    local v339 = v_u_17
    table.insert(v339, v333)
    return v333
end
function v_u_16.copy(p340, p341) -- name: copy
    -- upvalues: (ref) v_u_20, (copy) v_u_19, (copy) v_u_16
    if v_u_20 then
        return nil
    end
    local v342 = game:GetService("Players"):GetPlayerByUserId(p340)
    local v343
    if v342 then
        v343 = v342.Character
    else
        v343 = v342
    end
    if not (v342 and (v343 and v343.Parent)) then
        return nil
    end
    local v344 = v_u_19[p340]
    if not v344 or v344.character ~= v343 then
        v344 = {
            ["character"] = v343,
            ["at"] = os.clock()
        }
        v_u_19[p340] = v344
    end
    local v345 = os.clock() - v344.at
    if v345 < 1 or v345 < 8 and not v342:HasAppearanceLoaded() then
        return nil
    end
    v_u_20 = true
    local v346 = v_u_16.make(v343, p341)
    if not v346 then
        v344.at = os.clock()
    end
    return v346
end
function v_u_16.destroy(p347) -- name: destroy
    -- upvalues: (copy) v_u_17, (copy) v_u_16
    local v348 = table.find(v_u_17, p347)
    if v348 then
        table.remove(v_u_17, v348)
        v_u_16.due[p347] = nil
        p347.model:Destroy()
    end
end
function v_u_16.grow(p349, p350) -- name: grow
    p349.model:ScaleTo(p350)
    local v351 = CFrame.new(0, p349.hips.Position.Y * p350, 0)
    local v352 = p349.waist * p350
    local v353 = p349.height * p350
    local v354 = p349.scale * p350
    p349.hips = v351
    p349.waist = v352
    p349.height = v353
    p349.scale = v354
end
function v_u_16.show(p355, p356) -- name: show
    if p355.shown ~= p356 then
        p355.shown = p356
        p355.fresh = true
        p355.placed = true
        p355.owed = 0
        for _, v357 in p355.emitters do
            v357.Enabled = p356
        end
    end
end
function v_u_16.ghost(p358, p359) -- name: ghost
    if p358.ghost ~= p359 then
        local v360 = p358.head
        if p358.ghost == 0 and v360:IsA("MeshPart") then
            p358.face = v360.TextureID
            v360.TextureID = ""
        elseif p359 == 0 and p358.face then
            v360.TextureID = p358.face
            p358.face = nil
        end
        p358.ghost = p359
        for _, v361 in p358.model:GetDescendants() do
            if not (v361:IsA("BasePart") or (v361:IsA("Decal") or v361:IsA("ParticleEmitter"))) then
                continue
            end
            v361.LocalTransparencyModifier = p359
        end
    end
end
function v_u_16.place(p362, p363) -- name: place
    p362.at = p363 * p362.hips
    p362.placed = true
end
function v_u_16.play(p364, p365, p366) -- name: play
    -- upvalues: (copy) v_u_61, (copy) v_u_1
    if p364.clip ~= p365 or p366 and p366.again then
        local v367 = v_u_61(p365)
        p364.clip = p365
        p364.baked = v367
        p364.still = -1
        p364.owed = 0
        local v368 = p366 and (p366.from or 0) or 0
        local v369 = p366 and (p366.speed or 1) or 1
        p364.t = v368
        p364.speed = v369
        p364.fade = p366 and p366.fade or v367.fade
        p364.faded = 0
        table.move(p364.pose, 1, #v_u_1, 1, p364.from)
    end
end
local function v_u_386(p370, p371, p372) -- name: pose
    p370.t = p370.t + p372 * p370.speed
    p370.faded = p370.faded + p372
    if p370.fresh then
        p370.fresh = false
        p370.fade = 0
    end
    local v373 = p370.t * p371.rate
    local v374 = math.round(v373)
    local v375
    if p371.loop then
        v375 = v374 % p371.count
    else
        local v376 = p371.count
        v375 = math.min(v374, v376)
    end
    local v377 = p370.faded >= p370.fade and 1 or p370.faded / p370.fade
    if v377 == 1 then
        if p370.still == v375 then
            return
        end
        p370.still = v375
    end
    local v378 = v377 * (v377 * (3 - v377 * 2))
    local v379 = p371.frames[v375 + 1]
    local v380 = p370.joints
    local v381 = p370.pose
    local v382 = p370.from
    for v383, v385 in v379 do
        local v385
        if v383 == 1 then
            v385 = v385 + p371.moves[v375 + 1] * p370.scale
        end
        if v378 < 1 then
            v385 = v382[v383]:Lerp(v385, v378)
        end
        v381[v383] = v385
        v380[v383].Transform = v385
    end
end
local v_u_387 = {}
local v_u_388 = {}
function v_u_16.step(p389) -- name: step
    -- upvalues: (ref) v_u_18, (ref) v_u_20, (copy) v_u_16, (copy) v_u_17, (copy) v_u_386, (copy) v_u_4, (copy) v_u_213, (copy) v_u_387, (copy) v_u_388
    v_u_18 = v_u_18 + p389
    v_u_20 = false
    local v390 = v_u_16.due
    local v391 = 0
    for _, v392 in v_u_17 do
        if v392.shown then
            v392.owed = v392.owed + p389
            if v390[v392] then
                if v392.baked then
                    local v393 = v_u_386
                    local v394 = v392.baked
                    local v395 = v392.owed
                    v393(v392, v394, (math.min(v395, 0.25)))
                end
                v392.owed = 0
                if v392.ring then
                    v392.ring.Transform = CFrame.Angles(0, v_u_18 * 0.9 % 6.283185307179586, 0)
                end
                local v396 = v_u_4[v392.rarity]
                if v396 and (v396.hues and v_u_18 - v392.hued >= v396.hues) then
                    v_u_213(v392, v396)
                end
            end
        end
        if not v392.placed then
            continue
        end
        v391 = v391 + 1
        local v397 = v_u_387
        local v398 = v_u_388
        local v399 = v392.root
        local v400
        if v392.shown then
            v400 = v392.at
        else
            v400 = CFrame.new(0, -400, 30000)
        end
        v397[v391] = v399
        v398[v391] = v400
        v392.placed = false
    end
    for v401 = #v_u_387, v391 + 1, -1 do
        local v402 = v_u_388
        v_u_387[v401] = nil
        v402[v401] = nil
    end
    table.clear(v390)
    if v391 > 0 then
        workspace:BulkMoveTo(v_u_387, v_u_388, Enum.BulkMoveMode.FireCFrameChanged)
    end
end
return v_u_16
