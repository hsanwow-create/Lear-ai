local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v6 = v2:WaitForChild("Obby")
local v_u_7 = require(v6:WaitForChild("Brain"))
local v_u_8 = require(v6:WaitForChild("Config"))
local v_u_9 = require(v6:WaitForChild("Course"))
local v_u_10 = require(v6:WaitForChild("Sim"))
local v_u_11 = require(v6:WaitForChild("Ui"))
local v_u_12 = require(script.Parent:WaitForChild("CloneBody"))
local v_u_13 = require(script.Parent:WaitForChild("Effects"))
local v_u_14 = require(script.Parent:WaitForChild("CloneFall"))
local v_u_15 = require(script.Parent:WaitForChild("Fallen"))
local v_u_16 = require(script.Parent:WaitForChild("CloneReplay"))
local v_u_17 = require(script.Parent:WaitForChild("CloneTalk"))
local v_u_18 = require(script.Parent:WaitForChild("CloneThin"))
local v_u_19 = require(script.Parent:WaitForChild("World"))
local v_u_20 = 8 * v_u_10.SPAN
local v_u_21 = nil
local v_u_22 = {
    ["COLORS"] = {
        ["Normal"] = Color3.fromRGB(255, 255, 255),
        ["Slime"] = Color3.fromRGB(150, 235, 60),
        ["Golden"] = Color3.fromRGB(255, 214, 64),
        ["Lava"] = Color3.fromRGB(255, 130, 40),
        ["Diamond"] = Color3.fromRGB(120, 232, 255),
        ["Thunder"] = Color3.fromRGB(80, 140, 255),
        ["Rainbow"] = Color3.fromRGB(255, 120, 220),
        ["Shadow"] = Color3.fromRGB(170, 172, 190),
        ["Galaxy"] = Color3.fromRGB(186, 120, 255),
        ["Glitch"] = Color3.fromRGB(255, 50, 150),
        ["Hacker"] = Color3.fromRGB(60, 255, 100),
        ["Christmas"] = Color3.fromRGB(255, 96, 88)
    },
    ["mine"] = function(_) -- name: mine
        return nil
    end
}
local function v_u_34(p23, p24, p25, p26, p27) -- name: text
    local v28 = Instance.new("TextLabel")
    v28.BackgroundTransparency = 1
    v28.Text = ""
    local v29 = UDim2.fromScale(0, p24)
    local v30 = UDim2.fromScale(1, p25)
    v28.Position = v29
    v28.Size = v30
    v28.Font = Enum.Font.FredokaOne
    v28.TextScaled = true
    v28.TextColor3 = p26
    if p27 > 0 then
        local v31 = Instance.new("UIStroke")
        v31.StrokeSizingMode = Enum.StrokeSizingMode.ScaledSize
        v31.Thickness = p27
        local v32 = Enum.LineJoinMode.Round
        local v33 = Color3.new(0, 0, 0)
        v31.LineJoinMode = v32
        v31.Color = v33
        v31.Parent = v28
    end
    v28.Parent = p23
    return v28
end
v_u_22.text = v_u_34
function v_u_22.board(p35, p36, p37, p38, p39) -- name: board
    local v40 = Instance.new("BillboardGui")
    v40.Name = p35
    v40.ResetOnSpawn = false
    v40.Size = UDim2.new(p36, p36 * 6, p37, p37 * 6)
    v40.MaxDistance = p39
    local v41 = Vector3.new(0, p38, 0)
    local v42 = Vector2.new(0, 0.5)
    v40.StudsOffsetWorldSpace = v41
    v40.SizeOffset = v42
    v40.LightInfluence = 0
    return v40
end
local function v_u_68(p43) -- name: newBubble
    -- upvalues: (copy) v_u_20
    local v44 = v_u_20
    local v_u_45 = Instance.new("BillboardGui")
    v_u_45.Name = "Thought"
    v_u_45.ResetOnSpawn = false
    v_u_45.Size = UDim2.new(9, 54, 4.2, 25.200000000000003)
    v_u_45.MaxDistance = v44
    local v46 = Vector2.new(0, 0.5)
    v_u_45.StudsOffsetWorldSpace = Vector3.new(0, 4, 0)
    v_u_45.SizeOffset = v46
    v_u_45.LightInfluence = 0
    v_u_45.AlwaysOnTop = true
    v_u_45.Enabled = false
    local v47 = Instance.new("UIScale")
    v47.Parent = v_u_45
    local function v60(p48, p49, p50, p51) -- name: blob
        -- upvalues: (copy) v_u_45
        local v52 = Instance.new("Frame")
        local v53 = Vector2.new(0.5, 0.5)
        local v54 = UDim2.fromScale(p48, p49)
        local v55 = UDim2.fromScale(p50, p51)
        v52.AnchorPoint = v53
        v52.Position = v54
        v52.Size = v55
        v52.BackgroundColor3 = Color3.new(1, 1, 1)
        local v56 = Instance.new("UICorner")
        local v57 = Instance.new("UIStroke")
        v56.CornerRadius = UDim.new(0.5, 0)
        local v58 = Color3.fromRGB(20, 20, 28)
        v57.Thickness = 2.5
        v57.Color = v58
        local v59 = v_u_45
        v56.Parent = v52
        v57.Parent = v52
        v52.Parent = v59
        return v52
    end
    v60(0.53, 0.94, 0.045, 0.1)
    v60(0.56, 0.8, 0.08, 0.17)
    local v61 = v60(0.5, 0.36, 0.96, 0.62)
    local v62 = Color3.fromRGB(20, 20, 28)
    local v63 = Instance.new("TextLabel")
    v63.BackgroundTransparency = 1
    v63.Text = ""
    local v64 = UDim2.fromScale(0, 0.14)
    local v65 = UDim2.fromScale(1, 0.72)
    v63.Position = v64
    v63.Size = v65
    v63.Font = Enum.Font.FredokaOne
    v63.TextScaled = true
    v63.TextColor3 = v62
    v63.Parent = v61
    local v66 = UDim2.fromScale(0.07, 0.14)
    local v67 = UDim2.fromScale(0.86, 0.72)
    v63.Position = v66
    v63.Size = v67
    v_u_45.Parent = p43
    return {
        ["gui"] = nil,
        ["scale"] = nil,
        ["words"] = nil,
        ["turn"] = 0,
        ["open"] = false,
        ["gui"] = v_u_45,
        ["scale"] = v47,
        ["words"] = v63
    }
end
function v_u_22.start(p_u_69) -- name: start
    -- upvalues: (ref) v_u_21, (copy) v_u_1, (copy) v_u_12, (copy) v_u_19, (copy) v_u_22, (copy) v_u_11, (copy) v_u_20, (copy) v_u_34, (copy) v_u_68, (copy) v_u_4, (copy) v_u_13, (copy) v_u_17, (copy) v_u_16, (copy) v_u_14, (copy) v_u_15, (copy) v_u_7, (copy) v_u_10, (copy) v_u_8, (copy) v_u_18, (copy) v_u_5, (copy) v_u_9, (copy) v_u_3
    local function v70()
        -- upvalues: (ref) v_u_21
        v_u_21 = require(script.Parent:WaitForChild("Sounds"))
    end
    pcall(v70)
    local v_u_71 = v_u_1.LocalPlayer
    local v_u_72 = v_u_71:WaitForChild("PlayerGui")
    local v_u_73 = {}
    local v_u_74 = {}
    local v_u_75 = 0
    local v_u_76 = 0
    local v_u_77 = {}
    local v_u_78 = {}
    local v_u_79 = 0
    local v_u_80 = nil
    local v_u_81 = nil
    local function v_u_83(p82) -- name: drop
        -- upvalues: (ref) v_u_12, (copy) v_u_74, (copy) v_u_73
        if p82.body then
            v_u_12.destroy(p82.body)
        end
        if p82.tag then
            p82.tag:Destroy()
        end
        if p82.bubble then
            p82.bubble.gui:Destroy()
        end
        table.remove(v_u_74, (table.find(v_u_74, p82)))
        v_u_73[p82.plot][p82.index] = nil
    end
    local function v_u_96(p84) -- name: label
        -- upvalues: (ref) v_u_19, (ref) v_u_22, (ref) v_u_11
        local v85 = p84.tag
        if v85 then
            local v86 = p84.body.height - p84.body.bare
            v85.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (1.4 + v86)
            if p84.bubble then
                p84.bubble.gui.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (4 + v86)
            end
            local v87 = v_u_19.part(p84.plot, (("Stand%*"):format(p84.index)))
            if v87 then
                v87 = v87:GetAttribute("Learned")
            end
            local v88 = v85.Kind
            local v89 = v85.Kind
            local v90 = p84.rarity
            local v91 = v_u_22.COLORS[p84.rarity] or Color3.new(1, 1, 1)
            v88.Text = v90
            v89.TextColor3 = v91
            local v92 = v85.Share
            local v93 = v85.Share
            local v94 = not v87 and "" or v_u_11.percent(v87)
            local v95 = Color3.fromRGB(v_u_19.shade(v87 or 0))
            v92.Text = v94
            v93.TextColor3 = v95
        end
    end
    local function v_u_105(p97, p98, p99, p100) -- name: ensure
        -- upvalues: (copy) v_u_73, (copy) p_u_69, (copy) v_u_74, (ref) v_u_76, (ref) v_u_12, (copy) v_u_96
        local v101 = v_u_73[p97] or {}
        v_u_73[p97] = v101
        local v102 = v101[p98]
        if v102 then
            if v102.rarity ~= p100 then
                v102.coming = nil
                v102.replay = nil
                v102.fall = nil
                v102.lesson = nil
                v102.state = "gone"
                v102.shown = false
                v102.rarity = p100
                if v102.body then
                    v_u_12.dress(v102.body, p100)
                end
                v_u_96(v102)
            end
            return v102
        end
        local v103 = {
            ["plot"] = nil,
            ["index"] = nil,
            ["key"] = nil,
            ["owner"] = nil,
            ["mine"] = nil,
            ["rarity"] = nil,
            ["state"] = "gone",
            ["since"] = 0,
            ["event"] = 1,
            ["wins"] = 0,
            ["passed"] = 0,
            ["at"] = Vector3.new(0, 0, 0),
            ["yaw"] = 0,
            ["stamp"] = 0,
            ["up"] = false,
            ["drawn"] = false,
            ["shown"] = false,
            ["near"] = 0,
            ["plot"] = p97,
            ["index"] = p98,
            ["key"] = p97 * 8 + p98,
            ["owner"] = p99,
            ["mine"] = p97 == p_u_69.plot,
            ["rarity"] = p100
        }
        v101[p98] = v103
        local v104 = v_u_74
        table.insert(v104, v103)
        v_u_76 = 0
        return v103
    end
    local function v_u_113(p106) -- name: embody
        -- upvalues: (ref) v_u_12, (ref) v_u_20, (ref) v_u_34, (copy) v_u_72, (ref) v_u_68, (copy) v_u_96
        local v107 = v_u_12.copy(p106.owner, p106.rarity)
        if v107 then
            p106.body = v107
            local v108 = ("Clone%*.%*"):format(p106.plot, p106.index)
            local v109 = not p106.mine and 110 or v_u_20
            local v110 = Instance.new("BillboardGui")
            v110.Name = v108
            v110.ResetOnSpawn = false
            v110.Size = UDim2.new(6, 36, 2.5, 15)
            v110.MaxDistance = v109
            local v111 = Vector2.new(0, 0.5)
            v110.StudsOffsetWorldSpace = Vector3.new(0, 1.4, 0)
            v110.SizeOffset = v111
            v110.LightInfluence = 0
            v_u_34(v110, 0, 0.44, Color3.new(1, 1, 1), 0.09).Name = "Kind"
            v_u_34(v110, 0.44, 0.56, Color3.new(1, 1, 1), 0.09).Name = "Share"
            local v112 = v_u_72
            v110.Adornee = v107.head
            v110.Parent = v112
            p106.tag = v110
            if p106.mine then
                p106.bubble = v_u_68(v_u_72)
                p106.bubble.gui.Adornee = v107.head
            end
            v_u_96(p106)
        end
    end
    local function v_u_120(p114, p115) -- name: say
        -- upvalues: (ref) v_u_4
        local v_u_116 = p114.bubble
        if v_u_116 then
            v_u_116.turn = v_u_116.turn + 1
            local v_u_117 = v_u_116.turn
            local v118 = v_u_116.words
            local v119 = v_u_116.scale
            v118.Text = p115
            v_u_116.open = true
            v119.Scale = 0.2
            v_u_4:Create(v_u_116.scale, TweenInfo.new(0.25, Enum.EasingStyle.Back), {
                ["Scale"] = 1
            }):Play()
            task.delay(2.4, function()
                -- upvalues: (copy) v_u_116, (copy) v_u_117
                if v_u_116.turn == v_u_117 then
                    v_u_116.open = false
                end
            end)
        end
    end
    local function v_u_127(p121) -- name: aside
        -- upvalues: (ref) v_u_81
        if not v_u_81 or p121 == v_u_81 then
            return 0
        end
        local v122 = workspace.CurrentCamera.CFrame.Position
        local v123 = v_u_81.at - v122
        local v124 = p121.at - v122
        local v125 = v124:Dot(v123) / v123:Dot(v123)
        local v126 = (20 - (v124 - v123 * math.clamp(v125, 0, 1)).Magnitude) / 4
        return math.clamp(v126, 0, 1)
    end
    local function v_u_130(p128, p129, ...) -- name: effect
        -- upvalues: (copy) v_u_127, (ref) v_u_13
        if v_u_127(p128) < 1 then
            v_u_13[p129](...)
        end
    end
    local function v_u_133(p131, p132) -- name: appear
        -- upvalues: (copy) v_u_130, (copy) v_u_120
        p131.shown = true
        p131.near = 0
        p131.at = p132.Position
        if p131.state == "start" then
            v_u_130(p131, "poof", p131.at + Vector3.new(0, 2.5, 0))
        end
        if p131.lesson then
            v_u_120(p131, p131.lesson)
            v_u_130(p131, "learn", p131.at + Vector3.new(0, 1, 0) * (p131.body.bare - 0.8) + workspace.CurrentCamera.CFrame.RightVector * 1.9)
            p131.lesson = nil
        end
    end
    local function v_u_163(p134, _) -- name: over
        -- upvalues: (copy) v_u_130, (ref) v_u_19, (copy) v_u_120, (ref) v_u_17, (ref) v_u_16, (ref) v_u_14, (ref) v_u_15, (copy) p_u_69, (ref) v_u_77, (ref) v_u_7
        local v135 = p134.replay
        local v136 = v135.out
        p134.since = v135.ends
        if v136.done then
            local v137 = p134.wins + 1
            p134.state = "cheer"
            p134.wins = v137
            p134.fall = {
                ["x"] = v135.x,
                ["y"] = v135.y,
                ["z"] = v135.z
            }
            if p134.shown then
                local v138 = v135.spots[#v135.spots]
                local v139 = v_u_130
                local v140 = v138.x
                local v141 = v138.y
                local v142 = v138.z
                local v143 = v_u_19.grid(p134.plot) * CFrame.new(v140, v141, v142)
                p134.at = v143.Position
                v139(p134, "finish", v143.Position)
            end
            if p134.mine then
                v_u_120(p134, v_u_17.say(p134.wins > 1 and "easy" or "done", v135.n + p134.index))
            end
        else
            p134.state = "fall"
            p134.wins = 0
            p134.event = 1
            local v144, v145, v146 = v_u_16.velocity(v135)
            local v147 = v_u_14.new
            local v148 = v136.cause
            local v149 = v135.n + p134.index
            local v150 = v135.x
            local v151 = v135.y
            local v152 = v135.z
            local v153 = v135.yaw
            local v154 = -math.sin(v153)
            local v155 = v135.yaw
            p134.fall = v147(v148, v149, v150, v151, v152, v144, v145, v146, v154, -math.cos(v155))
            if v136.cause == "hit" or v136.cause == "stuck" then
                p134.fall.left = true
                if p134.shown then
                    v_u_15.leave(p134.plot, p134.mine, v136.piece, p134.body)
                end
            end
            if p134.mine then
                local v156 = p_u_69.obbies[p134.plot]
                local v157 = not v156 and 0 or v156.version
                local v158 = v135.runner.pieces[v136.piece]
                local v159 = v136.piece > (v_u_77[v157] or 1)
                if v159 then
                    v_u_77 = {
                        [v157] = v136.piece
                    }
                end
                local v160 = v135.samples[v136.piece]
                local v161, v162 = v_u_7.why(v158, v160, v136)
                p134.lesson = v_u_17.say(v159 and "record" or v_u_17.why(v158, v161, v162, v160), v135.n + p134.index, v158.name)
            end
        end
    end
    local function v_u_175(p164, p165, p166) -- name: animate
        -- upvalues: (ref) v_u_12, (ref) v_u_10, (copy) v_u_130
        local v167
        if p166.climbing then
            local v168 = v_u_12.play
            local v169 = {}
            local v170 = v_u_12.climbSpeed(p165, v_u_10.CLIMB)
            v169.speed = math.min(v170, 5)
            v168(p165, "ClimbLoop", v169)
            v167 = not p166.grounded
            if v167 then
                v167 = not p166.climbing
            end
            p164.up = v167
            return
        elseif p166.grounded then
            local v171 = p166.vx * p166.vx + p166.vf * p166.vf
            local v172 = math.sqrt(v171)
            if v172 > 2 then
                v_u_12.play(p165, "Sprint", {
                    ["speed"] = v_u_12.runSpeed(p165, v172)
                })
            else
                v_u_12.play(p165, p166.waiting and "Think" or "IdleBreathe")
            end
            if p164.up and p164.mine then
                v_u_130(p164, "dust", p164.at)
            end
            v167 = not p166.grounded
            if v167 then
                v167 = not p166.climbing
            end
            p164.up = v167
            return
        elseif p166.vy > 8 then
            v_u_12.play(p165, "JumpUp", {
                ["from"] = nil,
                ["fade"] = 0.06,
                ["again"] = nil,
                ["from"] = v_u_12.mark("JumpUp", "release"),
                ["again"] = not p164.up
            })
            v167 = not p166.grounded
            if v167 then
                v167 = not p166.climbing
            end
            p164.up = v167
        else
            if p166.vy < -25 then
                local v173 = p166.y
                local v174 = p166.pieces[p166.piece].rise
                if v173 < math.min(0, v174) - 1.5 then
                    v_u_12.play(p165, "Flail")
                    v167 = not p166.grounded
                    if v167 then
                        v167 = not p166.climbing
                    end
                    p164.up = v167
                    return
                end
                if p166.jumped or (p166.vy < -25 or p166.y > 1) then
                    v_u_12.play(p165, "FallLoop", {
                        ["fade"] = 0.18
                    })
                end
            elseif p166.jumped or (p166.vy < -25 or p166.y > 1) then
                v_u_12.play(p165, "FallLoop", {
                    ["fade"] = 0.18
                })
            end
            v167 = not p166.grounded
            if v167 then
                v167 = not p166.climbing
            end
            p164.up = v167
        end
    end
    local function v_u_224(p176, p177, p178) -- name: show
        -- upvalues: (copy) v_u_96, (ref) v_u_16, (ref) v_u_12, (copy) v_u_163, (ref) v_u_19, (copy) v_u_175, (ref) v_u_21, (ref) v_u_14, (copy) v_u_130, (ref) v_u_15, (ref) v_u_8, (copy) v_u_133
        local v179 = p176.body
        local v180 = 0
        local v181 = p177 - p176.stamp
        p176.stamp = p177
        if p176.coming and p176.coming.runner.t0 - 0.35 <= p177 then
            p176.replay = p176.coming
            p176.coming = nil
            p176.fall = nil
            local v182 = p176.replay.yaw
            p176.state = "start"
            p176.shown = false
            p176.up = false
            p176.yaw = v182
            p176.passed = 0
            v_u_96(p176)
        end
        local v183 = nil
        local v184 = p176.yaw
        local v185 = p176.replay
        if p176.state == "start" or p176.state == "run" then
            local v186
            v180, v186 = v_u_16.to(v185, p177, p178)
            if not v186 then
                v_u_12.show(v179, false)
                local v187 = p177 - v181
                p176.shown = false
                p176.stamp = v187
                return v180
            end
            if v185.ends <= p177 then
                v_u_163(p176, p177)
            else
                local v188, v189, v190 = v_u_16.at(v185, p177)
                v183 = v_u_19.grid(p176.plot) * CFrame.new(v188, v189, v190)
                p176.at = v183.Position
                v184 = v185.yaw
                if v185.runner.t0 <= p177 then
                    p176.state = "run"
                    local v191 = v185.runner
                    v_u_175(p176, v179, v191)
                    if v191.piece > p176.passed and (v191.grounded and v191.beat > #v191.pieces[v191.piece].route) then
                        p176.passed = v191.piece
                        local v192 = p176.at
                        local v193 = v191.piece
                        if v_u_21 then
                            local v194 = v_u_21.play
                            pcall(v194, "step", v192, v193)
                        end
                    end
                else
                    v_u_12.play(v179, "IdleBreathe")
                end
            end
        end
        if p176.state == "fall" then
            local v195 = p176.fall
            local v196 = p177 - p176.since
            local v197, v198, v199, v200, v201, v202, v203, v204, v205 = v_u_14.at(v195, v196)
            local v206 = v179.bare / 5.2
            local v207 = v_u_19.grid(p176.plot) * CFrame.new(v197, v198, v199)
            p176.at = v207.Position
            while v195.events[p176.event] and v195.events[p176.event].t <= v196 do
                if p176.shown then
                    local v208 = v195.events[p176.event].kind
                    local v209 = v207.Position + Vector3.new(0, 1, 0) * (v205 - v198) * v206
                    if v208 == "burst" then
                        local v210 = v_u_130
                        local v211 = v179.colors
                        local v212 = v_u_19.grid(p176.plot)
                        local v213 = v195.vx
                        local v214 = v195.vz
                        v210(p176, "burst", v209, v211, v212:VectorToWorldSpace((Vector3.new(v213, 0, v214))))
                    elseif v208 == "stars" then
                        v_u_130(p176, "stars", v179.head.Position + Vector3.new(0, 1.5, 0))
                    else
                        v_u_130(p176, v208, v207.Position)
                    end
                end
                p176.event = p176.event + 1
            end
            if p176.shown and (not v195.left and (v204 or v195.length <= v196)) then
                v195.left = true
                v_u_15.leave(p176.plot, p176.mine, v185.out.piece, v179)
            end
            if v195.length <= v196 then
                p176.state = "gone"
                p176.shown = false
            elseif v204 then
                v183 = nil
            else
                v_u_12.play(v179, v203, {
                    ["fade"] = 0.08
                })
                v183 = v207 * CFrame.new(0, (v205 - v198) * v206, 0) * CFrame.Angles(0, v201, 0) * CFrame.Angles(v200, 0, 0) * CFrame.Angles(0, 0, v202) * CFrame.new(0, -2.6 * v206, 0)
                p176.yaw = v201
            end
            if v183 then
                v_u_12.show(v179, true)
                v_u_12.place(v179, v183)
                p176.shown = true
                return v180
            end
        elseif p176.state == "cheer" and p176.since + v_u_8.REST + 1.5 < p177 then
            if p176.shown then
                v_u_130(p176, "poof", p176.at + Vector3.new(0, 2.5, 0))
            end
            p176.state = "gone"
            p176.shown = false
        elseif p176.state == "cheer" then
            local v215 = v_u_19.grid(p176.plot):PointToObjectSpace(workspace.CurrentCamera.CFrame.Position)
            local v216 = p176.fall.x
            local v217 = p176.fall.y
            local v218 = p176.fall.z
            v183 = v_u_19.grid(p176.plot) * CFrame.new(v216, v217, v218)
            p176.at = v183.Position
            local v219 = p176.fall.x - v215.X
            local v220 = p176.fall.z - v215.Z
            v184 = math.atan2(v219, v220)
            v_u_12.play(v179, p176.since + 1.6 < p177 and "DanceBounce" or (p176.wins % 2 == 1 and "Cheer" or "Celebrate"))
        end
        if not v183 then
            v_u_12.show(v179, false)
            return v180
        end
        if p176.shown then
            local v221 = (v184 - p176.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
            local v222 = p176.yaw
            local v223 = math.min(v181, 0.25) * -14
            p176.yaw = v222 + v221 * (1 - math.exp(v223))
        else
            v_u_133(p176, v183)
            p176.yaw = v184
        end
        v_u_12.show(v179, true)
        v_u_12.place(v179, v183 * CFrame.Angles(0, p176.yaw, 0))
        return v180
    end
    local function v_u_232(p225, p226) -- name: makeWay
        -- upvalues: (ref) v_u_80, (copy) v_u_127, (ref) v_u_12, (copy) p_u_69, (ref) v_u_79, (ref) v_u_81
        local v227
        if v_u_80 then
            local v228 = (16 - (p225.at - v_u_80).Magnitude) / 4
            v227 = math.clamp(v228, 0, 1) * 0.65
        else
            v227 = v_u_127(p225)
        end
        v_u_12.ghost(p225.body, v227)
        local v229 = p_u_69.mode == "run"
        if v227 > 0 or v229 and p225.index == v_u_79 then
            p225.near = p226
        end
        local v230 = not (v229 or v_u_81) or p225.near + 1 < p226
        p225.tag.Enabled = v230
        local v231 = p225.bubble.gui
        if v230 then
            v230 = p225.bubble.open
        end
        v231.Enabled = v230
    end
    local function v_u_247(p233, p234) -- name: guess
        -- upvalues: (ref) v_u_19
        local v235
        if p233.coming and p233.coming.runner.t0 - 0.35 <= p234 then
            v235 = p233.coming
        else
            v235 = p233.replay
        end
        if not (v235 and v_u_19.grid(p233.plot)) then
            return false
        end
        local v236 = v235.spots
        local v237
        if v235.out.done then
            v237 = #v236
        else
            v237 = v235.out.piece + 0.5
        end
        local v238 = v237 - 1
        local v239 = (v235.ends - p234) / v235.out.time
        local v240 = v237 - v238 * math.clamp(v239, 0, 1)
        local v241 = v236[v240 // 1]
        local v242 = v236[math.ceil(v240)]
        local v243 = v240 % 1
        local v244 = v241.x + (v242.x - v241.x) * v243
        local v245 = v241.y + (v242.y - v241.y) * v243
        local v246 = v241.z + (v242.z - v241.z) * v243
        p233.at = (v_u_19.grid(p233.plot) * CFrame.new(v244, v245, v246)).Position
        return true
    end
    local function v_u_263(p248, p249, p250) -- name: rank
        -- upvalues: (copy) v_u_74, (copy) v_u_247, (ref) v_u_10, (ref) v_u_18, (ref) v_u_5
        local v251 = #v_u_74
        local v252 = table.create(v251)
        for v253, v254 in v_u_74 do
            local v255 = v254.drawn or v_u_247(v254, p250)
            local v256 = v254.at - p248
            v252[v253] = {
                ["distance"] = not v255 and (1 / 0) or v256.Magnitude,
                ["mine"] = v254.mine,
                ["behind"] = v256:Dot(p249) < 0
            }
            if not v254.drawn then
                continue
            end
            local v257 = v252[v253]
            v257.distance = v257.distance - v_u_10.SPAN
        end
        local v258 = v_u_18.pick
        local v259
        if v_u_5.TouchEnabled then
            v259 = v_u_18.MOST_TOUCH
        else
            v259 = v_u_18.MOST
        end
        local v260 = v258(v252, v259, v_u_18.FAR * v_u_10.SPAN)
        for v261, v262 in v_u_74 do
            v262.drawn = v260[v261]
        end
    end
    function v_u_22.mine(p264) -- name: mine
        -- upvalues: (copy) v_u_73, (copy) p_u_69
        local v265 = v_u_73[p_u_69.plot]
        if v265 then
            v265 = v_u_73[p_u_69.plot][p264]
        end
        local v266
        if v265 then
            v266 = v265.replay
        else
            v266 = v265
        end
        if not (v265 and v266) then
            return nil
        end
        local v267
        if v265.state == "start" then
            v267 = false
        else
            v267 = v265.state ~= "run"
        end
        local v268 = {
            ["at"] = v265.at
        }
        local v269
        if v267 then
            v269 = v266.out.piece
        else
            v269 = v266.runner.piece
        end
        v268.slot = v269
        v268.state = v265.state
        local v270
        if v265.body == nil then
            v270 = false
        else
            v270 = v265.body.shown
        end
        v268.drawn = v270
        return v268
    end
    local v_u_271 = {}
    p_u_69.on("obby", function(p272, p273)
        -- upvalues: (copy) v_u_271, (ref) v_u_15, (copy) v_u_73, (copy) v_u_83
        local v274 = v_u_271[p272]
        local v275 = 0
        v_u_271[p272] = p273
        if v274 and v274.owner == p273.owner then
            while p273.ids[v275 + 1] and (v274.ids[v275 + 1] == p273.ids[v275 + 1] and v274.dirs[v275 + 1] == p273.dirs[v275 + 1]) do
                v275 = v275 + 1
            end
        end
        v_u_15.keep(p272, v275)
        local v276 = v_u_73[p272]
        if v276 then
            local _, v277 = next(v276)
            if v277 and v277.owner ~= p273.owner then
                for _, v278 in v276 do
                    v_u_83(v278)
                end
            else
                for _, v279 in v276 do
                    local v280 = v279.replay
                    if (not v280 or v280.version == p273.version) and (not v279.coming or v279.coming.version == p273.version) then
                        continue
                    end
                    v279.coming = nil
                    v279.replay = nil
                    v279.fall = nil
                    v279.lesson = nil
                    v279.state = "gone"
                    v279.shown = false
                end
            end
        else
            return
        end
    end)
    p_u_69.on("try", function(p281, p282, p283)
        -- upvalues: (ref) v_u_19, (copy) v_u_105, (ref) v_u_7, (ref) v_u_16, (ref) v_u_10, (ref) v_u_9
        local v284 = v_u_19.course(p281)
        if v284 and (v284.version == p283.version and (v284.owner ~= 0 and workspace:GetServerTimeNow() <= p283.t0 + p283.out.time)) then
            local v285 = v_u_105(p281, p282, v284.owner, p283.rarity)
            local v286 = v_u_7.unpack(p283.data)
            local v287 = v_u_16.new(v_u_10, v_u_9, v284.pieces, v284.spots, v286, p283.t0, p283.out)
            local v288 = p283.n
            local v289 = p283.version
            v287.n = v288
            v287.version = v289
            v287.samples = v286
            v285.coming = v287
        end
    end)
    p_u_69.on("result", function(p290, p291)
        -- upvalues: (copy) v_u_73, (copy) p_u_69, (copy) v_u_130, (ref) v_u_19, (ref) v_u_13, (copy) v_u_120, (ref) v_u_17
        local v292 = v_u_73[p_u_69.plot]
        if v292 then
            v292 = v_u_73[p_u_69.plot][p290]
        end
        if v292 then
            if p291.pay and (p291.pay > 0 and v292.at ~= Vector3.new(0, 0, 0)) then
                v_u_130(v292, "money", v292.at + Vector3.new(0, 5, 0), p291.pay)
            end
            if p291.first then
                local v293 = v_u_19.course(p_u_69.plot)
                local v294 = v_u_19.grid(p_u_69.plot)
                if v293 and v294 then
                    local v295 = v293.spots[#v293.spots]
                    v_u_13.party((v294 * CFrame.new(v295.x, v295.y, v295.z)).Position)
                end
                v_u_120(v292, v_u_17.say("first", p291.n))
            end
        end
    end)
    p_u_69.on("gone", function(p296, p297)
        -- upvalues: (copy) v_u_73, (copy) v_u_130, (copy) v_u_83
        local v298 = v_u_73[p296]
        if v298 then
            v298 = v_u_73[p296][p297]
        end
        if v298 then
            if v298.shown then
                v_u_130(v298, "poof", v298.at + Vector3.new(0, 2.5, 0))
            end
            v_u_83(v298)
        end
    end)
    p_u_69.on("run", function(p299)
        -- upvalues: (ref) v_u_79
        v_u_79 = p299.rival
    end)
    local function v304(p300) -- name: mine
        -- upvalues: (copy) p_u_69, (copy) v_u_73, (copy) v_u_105, (copy) v_u_71, (copy) v_u_130, (copy) v_u_83
        if p_u_69.plot > 0 and p300 then
            for v301, v302 in p300.stands do
                local v303 = v_u_73[p_u_69.plot]
                if v303 then
                    v303 = v_u_73[p_u_69.plot][v301]
                end
                if v302.open and v302.clone ~= "" then
                    v_u_105(p_u_69.plot, v301, v_u_71.UserId, v302.clone)
                else
                    if not v303 then
                        continue
                    end
                    if v303.shown then
                        v_u_130(v303, "poof", v303.at + Vector3.new(0, 2.5, 0))
                    end
                    v_u_83(v303)
                end
            end
        end
    end
    p_u_69.changed:Connect(v304)
    v304(p_u_69.state)
    v_u_3.PreSimulation:Connect(function(p305)
        -- upvalues: (ref) v_u_75, (ref) v_u_76, (copy) v_u_263, (copy) v_u_73, (copy) p_u_69, (ref) v_u_81, (copy) v_u_74, (copy) v_u_113, (ref) v_u_12, (ref) v_u_19, (ref) v_u_18, (copy) v_u_224, (copy) v_u_78, (copy) v_u_71, (ref) v_u_80, (copy) v_u_232, (ref) v_u_15
        v_u_75 = v_u_75 + 1
        local v306 = workspace:GetServerTimeNow()
        local v307 = workspace.CurrentCamera
        local v308 = v307.CFrame.Position
        local v309 = v307.CFrame.LookVector
        if v_u_76 <= v306 then
            v_u_76 = v306 + 0.25
            v_u_263(v308, v309, v306)
        end
        local v310 = v_u_73[p_u_69.plot] or {}
        local v311
        if p_u_69.mode == "watch" then
            v311 = v310[p_u_69.watched]
        else
            v311 = nil
        end
        if v311 ~= v_u_81 then
            v_u_81 = v311
            for _, v312 in v310 do
                v312.near = 0
            end
            if v_u_81 then
                table.remove(v_u_74, (table.find(v_u_74, v_u_81)))
                local v313 = v_u_74
                local v314 = v_u_81
                table.insert(v313, 1, v314)
            end
        end
        local v315 = 300
        for _, v316 in v_u_74 do
            if not v316.body then
                v_u_113(v316)
            end
            local v317 = v316.body
            v316.drawn = v316.drawn or v316 == v_u_81
            if v317 and not v316.drawn then
                v_u_12.show(v317, false)
                v316.shown = false
            else
                if not (v317 and v_u_19.grid(v316.plot)) then
                    continue
                end
                local v318 = (v316.at - v308).Magnitude
                if v316 ~= v_u_81 and not v_u_18.due(v_u_75, v316.key, v318) then
                    continue
                end
                local v319 = v_u_224
                local v320 = math.max(v315, 30)
                local v321, v322 = pcall(v319, v316, v306, v320)
                if v321 then
                    v315 = v315 - v322
                elseif not v_u_78[v322] then
                    v_u_78[v322] = true
                    warn((("[Obby] CloneView: %*"):format(v322)))
                end
                local v323 = v316.at - v308
                if v316 ~= v_u_81 and (v323.Magnitude >= 30 and v323.Unit:Dot(v309) <= 0.4) then
                    continue
                end
                v_u_12.due[v317] = true
            end
        end
        local v324
        if p_u_69.mode == "run" then
            v324 = v_u_71.Character
        else
            v324 = nil
        end
        if v324 then
            v324 = v324:FindFirstChild("HumanoidRootPart")
        end
        local v325
        if v324 then
            v325 = v324.Position
        else
            v325 = nil
        end
        v_u_80 = v325
        for _, v326 in v310 do
            if not v326.body then
                continue
            end
            v_u_232(v326, v306)
        end
        v_u_12.step(p305)
        v_u_15.step(p305)
    end)
end
return v_u_22
