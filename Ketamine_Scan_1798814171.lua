local v_u_1 = {
    ["DT"] = 0.016666666666666666,
    ["SPAN"] = 56,
    ["PLATFORM"] = 14
}
v_u_1.K = (v_u_1.SPAN - v_u_1.PLATFORM) / 30
v_u_1.SPEED = 20
v_u_1.T = v_u_1.K * 17.33 / v_u_1.SPEED
v_u_1.GRAVITY = 196.2
v_u_1.JUMP = 53.15
v_u_1.CLIMB = 13.8
v_u_1.FALL = 9 * v_u_1.K
v_u_1.EDGE = 0.45
v_u_1.BODY = 0.7
local v_u_2 = 5 * v_u_1.T
local v_u_3 = 14 * v_u_1.T
function v_u_1.motion(p4, p5) -- name: motion
    local v6 = p4.yaw or 0
    local v7 = p4.motion
    if v7 then
        local v8 = (p5 / v7.period + (v7.phase or 0)) % 1
        if v7.kind == "slide" then
            local v9 = v8 * 6.283185307179586
            local v10 = math.sin(v9) * (v7.amp or 0)
            if v7.axis == "x" then
                return v10, 0, 0, v6, true
            elseif v7.axis == "y" then
                return 0, v10, 0, v6, true
            else
                return 0, 0, v10, v6, true
            end
        elseif v7.kind == "spin" then
            return 0, 0, 0, v6 + v8 * 6.283185307179586, true
        elseif v7.kind == "orbit" then
            local v11 = v7.amp or 5
            if v7.axis == "x" then
                local v12 = v8 * 6.283185307179586
                local v13 = math.sin(v12) * v11
                local v14 = v8 * 6.283185307179586
                return 0, v13, -math.cos(v14) * v11, v6, true
            else
                local v15 = v8 * 6.283185307179586
                local v16 = math.cos(v15) * v11
                local v17 = v8 * 6.283185307179586
                return v16, 0, math.sin(v17) * v11, v6, true
            end
        else
            if v7.kind == "slam" then
                local v18
                if v8 < 0.5 then
                    v18 = 0
                elseif v8 < 0.58 then
                    v18 = ((v8 - 0.5) / 0.08) ^ 2
                else
                    v18 = v8 < 0.72 and 1 or (1 - v8) / 0.28
                end
                return 0, -v18 * (v7.amp or 5), 0, v6, true
            end
            if v7.kind ~= "swing" then
                return 0, 0, 0, v6, v8 < (v7.on or 0.5)
            end
            local v19 = v8 * 6.283185307179586
            local v20 = math.sin(v19) * (v7.amp or 1)
            local v21 = v7.length or 10
            return math.sin(v20) * v21, (1 - math.cos(v20)) * v21, 0, v6, true
        end
    else
        return 0, 0, 0, v6, true
    end
end
local v_u_22 = {}
local v_u_23 = {}
local function v_u_42(p24, p25) -- name: partsAt
    -- upvalues: (copy) v_u_23, (copy) v_u_1, (copy) v_u_22
    local v26 = v_u_23[p24]
    if not v26 then
        local v27 = {}
        local v28 = {
            ["kind"] = "solid",
            ["x"] = 0,
            ["y"] = nil,
            ["f"] = 0,
            ["sx"] = nil,
            ["sy"] = nil,
            ["sf"] = nil,
            ["y"] = 0 - v_u_1.K / 2,
            ["sx"] = v_u_1.PLATFORM,
            ["sy"] = v_u_1.K,
            ["sf"] = v_u_1.PLATFORM
        }
        local v29 = p24.rise
        local v30 = v_u_1.SPAN
        __set_list(v27, 1, {v28, {
    ["kind"] = "solid",
    ["x"] = 0,
    ["y"] = nil,
    ["f"] = nil,
    ["sx"] = nil,
    ["sy"] = nil,
    ["sf"] = nil,
    ["y"] = v29 - v_u_1.K / 2,
    ["f"] = v30,
    ["sx"] = v_u_1.PLATFORM,
    ["sy"] = v_u_1.K,
    ["sf"] = v_u_1.PLATFORM
}})
        v26 = {}
        for _, v31 in { false, true } do
            for _, v32 in p24.parts do
                if v32.kind == "deco" or v32.kind == "kill" ~= v31 then
                    continue
                end
                table.insert(v27, v32)
            end
        end
        for _, v33 in v27 do
            local v34 = v33.motion
            local v35 = (v33.sx + v33.sf) / 2 + 2 + (v34 and (v34.axis == "f" or v34.kind == "orbit") and (v34.amp or 5) or 0)
            local v36 = (v33.f - v35) / 8
            local v37 = math.floor(v36)
            local v38 = (v33.f + v35) / 8
            for v39 = v37, math.floor(v38) do
                v26[v39] = v26[v39] or {}
                local v40 = v26[v39]
                table.insert(v40, v33)
            end
        end
        v_u_23[p24] = v26
    end
    local v41 = p25 / 8
    return v26[math.floor(v41)] or v_u_22
end
function v_u_1.start(p43, p44, p45) -- name: start
    return {
        ["pieces"] = nil,
        ["samples"] = nil,
        ["t"] = nil,
        ["t0"] = nil,
        ["piece"] = 1,
        ["beat"] = 1,
        ["beatTime"] = 0,
        ["x"] = 0,
        ["y"] = 0,
        ["f"] = 0,
        ["vx"] = 0,
        ["vy"] = 0,
        ["vf"] = 0,
        ["grounded"] = true,
        ["climbing"] = false,
        ["jumped"] = false,
        ["face"] = 0,
        ["up"] = 0,
        ["from"] = 0,
        ["past"] = false,
        ["waiting"] = false,
        ["outcome"] = nil,
        ["pieces"] = p43,
        ["samples"] = p44,
        ["t"] = p45,
        ["t0"] = p45
    }
end
local function v_u_49(p46, p47, p48) -- name: finish
    p46.outcome = {
        ["done"] = p47,
        ["piece"] = p46.piece,
        ["beat"] = p46.beat,
        ["cause"] = p48,
        ["time"] = p46.t - p46.t0
    }
end
local v_u_50 = {
    ["act"] = "run",
    ["x"] = 0,
    ["f"] = nil,
    ["hard"] = 0,
    ["f"] = v_u_1.SPAN
}
local v_u_51 = {
    ["a"] = 0,
    ["b"] = 0,
    ["c"] = 0,
    ["p"] = 0,
    ["know"] = true
}
function v_u_1.step(p52) -- name: step
    -- upvalues: (copy) v_u_1, (copy) v_u_50, (copy) v_u_51, (copy) v_u_42, (copy) v_u_49, (copy) v_u_3, (copy) v_u_2
    if not p52.outcome then
        local v53 = v_u_1.DT
        local v54 = p52.pieces[p52.piece]
        local v55 = v54.route
        local v56 = v55[p52.beat] or v_u_50
        local v57 = p52.samples[p52.piece] and p52.samples[p52.piece][p52.beat] or v_u_51
        local v58 = v56.x
        local v59 = v56.f
        if v56.on then
            local v60, _, v61 = v_u_1.motion(v54.parts[v56.on], p52.t)
            v58 = v58 + v60
            v59 = v59 + v61
        end
        local v62 = false
        local v63 = false
        local v64, v65
        if v56.act == "jump" or v56.act == "bounce" then
            local v66 = v56.tx
            local v67 = v56.tf
            if v56.onto then
                local v68, _, v69 = v_u_1.motion(v54.parts[v56.onto], p52.t)
                v66 = v66 + v68
                v67 = v67 + v69
            end
            local v70 = v66 - v58
            local v71 = v67 - v59
            local v72 = v70 * v70 + v71 * v71
            local v73 = math.sqrt(v72)
            local v74 = math.max(v73, 0.01)
            local v75 = v70 / v74
            local v76 = v71 / v74
            local v77 = p52.jumped or v56.act == "bounce"
            if v77 or not v57.know then
                v64 = v59
                v65 = v58
            else
                local v78 = v58 + v75 * v57.a
                local v79 = v59 + v76 * v57.a
                v62 = (p52.x - v78) * v75 + (p52.f - v79) * v76 >= -0.15 and p52.grounded and true or v62
                v65 = v78 + v75 * 2
                v64 = v79 + v76 * 2
            end
            v63 = v77 or v62
            if v63 or not v57.know then
                v65 = v66 + v75 * v57.c - v76 * v57.b
                v64 = v67 + v76 * v57.c + v75 * v57.b
                if v56.vx and not p52.past then
                    local v80 = v56.vx - v76 * v57.b
                    local v81 = v56.vf + v75 * v57.b
                    p52.past = (v80 - p52.x) ^ 2 + (v81 - p52.f) ^ 2 < 0.5
                    if not p52.past then
                        v64 = v81
                        v65 = v80
                    end
                end
            end
        elseif v56.act == "wait" then
            p52.waiting = false
            v64 = v59
            v65 = v58
        elseif v57.b == 0 then
            v64 = v59
            v65 = v58
        else
            local v82 = v55[p52.beat - 1]
            local v83 = v58 - (not v82 and 0 or (v82.tx or v82.x))
            local v84 = v59 - (not v82 and 0 or (v82.tf or v82.f))
            local v85 = v83 * v83 + v84 * v84
            local v86 = math.sqrt(v85)
            local v87 = math.max(v86, 0.01)
            v65 = v58 - v84 / v87 * v57.b
            v64 = v59 + v83 / v87 * v57.b
        end
        if v62 then
            local v88 = v_u_1.JUMP
            local v89 = v_u_1.JUMP
            local v90 = p52.y
            p52.vy = v88
            p52.up = v89
            p52.from = v90
            p52.jumped = true
            p52.grounded = false
        end
        local v91 = v65 - p52.x
        local v92 = v64 - p52.f
        local v93 = v91 * v91 + v92 * v92
        local v94 = math.sqrt(v93)
        local v95, v96
        if v94 > 0.02 then
            local v97 = v_u_1.SPEED
            local v98 = v94 / v53
            local v99 = math.min(v97, v98)
            if v63 and not v56.vx then
                local v100 = p52.vy
                local v101 = p52.vy * p52.vy + 2 * v_u_1.GRAVITY * (p52.y - p52.from)
                local v102 = math.max(v101, 0)
                local v103 = (v100 + math.sqrt(v102) - p52.up * 0.6) / v_u_1.GRAVITY
                local v104 = v94 / math.max(v103, v53)
                v99 = math.min(v99, v104)
            end
            v95 = v91 / v94 * v99
            v96 = v92 / v94 * v99
            if v94 > 0.4 then
                p52.face = math.atan2(v95, v96)
            end
        else
            v95 = 0
            v96 = 0
        end
        p52.climbing = false
        local v105 = p52.x
        local v106 = p52.y
        local v107 = p52.f
        p52.vx = v95
        p52.vf = v96
        if not p52.grounded then
            p52.vy = p52.vy - v_u_1.GRAVITY * v53
        end
        local v108 = v105 + v95 * v53
        local v109 = v106 + p52.vy * v53
        local v110 = v107 + v96 * v53
        local v111 = v_u_1.EDGE
        local v112 = v_u_42(v54, v110)
        local v113 = false
        local v114 = (-1 / 0)
        local v115 = 0
        local v116 = 0
        local v117 = nil
        local v118 = false
        for v119 = 1, #v112 do
            local v120 = v112[v119]
            local v121 = v120.yaw or 0
            local v122, v123, v124, v125
            if v120.motion then
                v122, v123, v124, v121, v125 = v_u_1.motion(v120, p52.t)
            else
                v125 = true
                v124 = 0
                v122 = 0
                v123 = 0
            end
            if not v125 then
                continue
            end
            local v126 = v110 - v120.f - v124
            if math.abs(v126) >= (v120.sx + v120.sf) / 2 + 2 then
                continue
            end
            local v127 = v120.x + v122
            local v128 = v120.y + v123
            local v129 = v120.f + v124
            local v130 = v108 - v127
            local v131 = v110 - v129
            local v132
            if v121 == 0 then
                v132 = v130
            else
                local v133 = math.cos(v121)
                local v134 = math.sin(v121)
                v132 = v130 * v133 - v131 * v134
                v131 = v130 * v134 + v131 * v133
            end
            local v135 = v120.kind
            local v136 = v120.shape
            if v135 == "kill" then
                local v137 = math.max(v109, v114)
                local v138
                if v136 == "ball" then
                    local v139 = v120.sx / 2 + v_u_1.BODY
                    local v140 = v137 - v128
                    local v141 = v128 - (v137 + 4.6)
                    local v142 = math.max(v140, v141, 0)
                    v138 = v132 * v132 + v131 * v131 + v142 * v142 < v139 * v139
                elseif v136 == "disc" then
                    local v143 = v120.sx / 2 + v_u_1.BODY
                    if v132 * v132 + v131 * v131 < v143 * v143 and v137 < v128 + v120.sy / 2 then
                        v138 = v137 + 4.6 > v128 - v120.sy / 2
                    else
                        v138 = false
                    end
                else
                    local v144
                    if v136 == "ramp" then
                        local v145 = (v131 + v_u_1.BODY) / v120.sf
                        v144 = math.clamp(v145, -0.5, 0.5)
                    else
                        v144 = 0.5
                    end
                    if math.abs(v132) < v120.sx / 2 + v_u_1.BODY and (math.abs(v131) < v120.sf / 2 + v_u_1.BODY and v137 < v128 + v120.sy * v144) then
                        v138 = v137 + 4.6 > v128 - v120.sy / 2
                    else
                        v138 = false
                    end
                end
                v113 = v113 or v138
            elseif v135 == "truss" then
                if math.abs(v132) >= v120.sx / 2 + 0.6 or (math.abs(v131) >= v120.sf / 2 + 1.2 or (v109 >= v128 + v120.sy / 2 + 0.2 or v56.act ~= "climb")) then
                    continue
                end
                p52.climbing = true
            else
                local v146 = v128 + v120.sy / 2
                local v147
                if v136 == "ball" then
                    local v148 = v120.sx / 2
                    local v149 = v132 * v132 + v131 * v131
                    v147 = v149 < v148 * v148 * 0.7
                    local v150 = v148 * v148 - v149
                    local v151 = math.max(v150, 0)
                    v146 = v128 + math.sqrt(v151)
                elseif v136 == "disc" then
                    local v152 = v120.sx / 2 + v111
                    v147 = v132 * v132 + v131 * v131 < v152 * v152
                else
                    if math.abs(v132) < v120.sx / 2 + v111 then
                        v147 = math.abs(v131) < v120.sf / 2 + v111
                    else
                        v147 = false
                    end
                    if v136 == "ramp" then
                        local v153 = v120.sy
                        local v154 = v131 / v120.sf
                        v146 = v128 + v153 * math.clamp(v154, -0.5, 0.5)
                    end
                end
                if not v147 then
                    continue
                end
                if v146 - 1.1 <= v106 and (v109 <= v146 + (p52.grounded and 1.1 or 0) and p52.vy <= 0) then
                    if v114 >= v146 then
                        continue
                    end
                    v117 = v135 == "bouncy" and (v120.power or 90) or nil
                    local v155 = v135 == "conveyor" and (v120.push or 0) or 0
                    v115 = math.sin(v121) * v155
                    v116 = math.cos(v121) * v155
                    if v120.motion then
                        local v156, _, v157 = v_u_1.motion(v120, p52.t + v53)
                        v115 = v115 + (v156 - v122) / v53
                        v116 = v116 + (v157 - v124) / v53
                        v114 = v146
                    else
                        v114 = v146
                    end
                else
                    if v109 >= v146 - 1.1 or (v109 + 4.6 <= v128 - v120.sy / 2 or v136 == "ball") then
                        continue
                    end
                    if v109 + 4.6 < v128 + 0.5 and p52.vy > 0 then
                        p52.vy = 0
                        v109 = v106
                        v108 = v105
                        v110 = v107
                    else
                        v108 = v105
                        v110 = v107
                    end
                end
            end
        end
        if p52.climbing then
            p52.vy = 0
            v114 = v106 + v_u_1.CLIMB * v53
            local v158 = 3 * v_u_1.K / v_u_1.T * v53
            local v159 = v108 - v105
            local v160 = -v158
            v108 = v105 + math.clamp(v159, v160, v158)
            p52.grounded = false
        elseif v114 > (-1 / 0) then
            p52.grounded = true
            p52.vy = 0
            v108 = v108 + v115 * v53
            v107 = v110 + v116 * v53
            if v117 then
                p52.vy = v117
                p52.up = v117
                p52.from = v114
                p52.grounded = false
                v114 = v114 + 0.05
                v118 = true
            end
        else
            if p52.grounded then
                p52.vy = 0
            end
            p52.grounded = false
            v107 = v110
            v114 = v109
        end
        p52.x = v108
        p52.y = v114
        p52.f = v107
        p52.t = p52.t + v53
        p52.beatTime = p52.beatTime + v53
        if v113 then
            return v_u_49(p52, false, "hit")
        end
        if v114 < -v_u_1.FALL then
            local v161 = "short"
            local v162
            if v56.act == "jump" or v56.act == "bounce" then
                local v163 = v56.tx
                local v164 = v56.tf
                local v165 = v163 - v58
                local v166 = v164 - v59
                if v56.onto then
                    local v167, _, v168 = v_u_1.motion(v54.parts[v56.onto], p52.t)
                    v163 = v163 + v167
                    v164 = v164 + v168
                    v165 = v165 + v167
                    v166 = v166 + v168
                end
                local v169 = v165 * v165 + v166 * v166
                local v170 = math.sqrt(v169)
                local v171 = math.max(v170, 0.01)
                local v172 = ((v108 - v163) * v165 + (v107 - v164) * v166) / v171
                local v173 = ((v107 - v164) * v165 - (v108 - v163) * v166) / v171
                v162 = not v57.know and "nojump" or (not p52.jumped and v56.act == "jump" and "late" or (math.abs(v173) > math.abs(v172) and "side" or (v172 > 0 and "over" or v161)))
            else
                v162 = "side"
            end
            return v_u_49(p52, false, v162)
        end
        local v174 = p52.beatTime
        local v175
        if v56.act == "wait" then
            v175 = v_u_3
        else
            v175 = v_u_2
        end
        if v175 < v174 then
            return v_u_49(p52, false, "stuck")
        end
        if v118 then
            if v56.act ~= "bounce" or p52.beatTime > 0.1 then
                p52.beat = p52.beat + 1
                p52.beatTime = 0
                p52.jumped = false
                p52.past = false
                p52.waiting = false
                return
            end
        elseif v56.act == "bounce" then
            if p52.grounded and p52.beatTime > 0.1 then
                p52.beat = p52.beat + 1
                p52.beatTime = 0
                p52.jumped = false
                p52.past = false
                p52.waiting = false
                return
            end
        elseif v56.act == "jump" then
            if p52.grounded and not v62 and (p52.jumped and p52.beatTime > 0.1 or not v57.know and v94 < 0.35) then
                p52.beat = p52.beat + 1
                p52.beatTime = 0
                p52.jumped = false
                p52.past = false
                p52.waiting = false
                return
            end
        elseif v56.act == "wait" then
            if v94 < 0.55 then
                p52.waiting = true
                local v176 = v56.period
                local v177 = (p52.t / v176 % 1 - v57.p) % 1
                if not v57.know or v177 < v53 * 1.5 / v176 then
                    p52.beat = p52.beat + 1
                    p52.beatTime = 0
                    p52.jumped = false
                    p52.past = false
                    p52.waiting = false
                    return
                end
            end
        elseif v56.act == "climb" then
            if v56.top - 0.3 <= v114 then
                p52.y = v56.top + 0.05
                p52.vy = 25 * v_u_1.K / v_u_1.T
                p52.grounded = false
                p52.beat = p52.beat + 1
                p52.beatTime = 0
                p52.jumped = false
                p52.past = false
                p52.waiting = false
                return
            end
        elseif v94 < 0.35 and p52.grounded then
            if v55[p52.beat] then
                p52.beat = p52.beat + 1
                p52.beatTime = 0
                p52.jumped = false
                p52.past = false
                p52.waiting = false
                return
            end
            if p52.piece == #p52.pieces then
                return v_u_49(p52, true, "done")
            end
            p52.piece = p52.piece + 1
            p52.beat = 0
            p52.beat = p52.beat + 1
            p52.beatTime = 0
            p52.jumped = false
            p52.past = false
            p52.waiting = false
            local v178 = p52.x
            local v179 = p52.f - v_u_1.SPAN
            p52.x = v178
            p52.f = v179
            p52.y = p52.y - v54.rise
        end
    end
end
function v_u_1.run(p180, p181, p182) -- name: run
    -- upvalues: (copy) v_u_1
    local v183 = v_u_1.start(p180, p181, p182)
    while not v183.outcome do
        v_u_1.step(v183)
    end
    return v183.outcome
end
return v_u_1
