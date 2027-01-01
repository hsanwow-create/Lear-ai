local v_u_1 = require("./Sim")
local v_u_2 = {
    ["BINS"] = 12
}
local v_u_3 = v_u_1.K
local function v_u_12(p4) -- name: wrong
    -- upvalues: (copy) v_u_2
    local v5 = p4.a
    local v6 = math.abs(v5)
    local v7 = p4.b
    local v8 = v6 + math.abs(v7)
    local v9 = p4.c
    local v10 = v8 + math.abs(v9)
    if p4.bins then
        v10 = 1
        for _, v11 in p4.bins do
            v10 = v10 - math.abs(v11) / (v_u_2.BINS / 2)
        end
    end
    return math.max(v10, 0.001) * (p4.know and 1 or 1.25)
end
function v_u_2.clear(p13) -- name: clear
    -- upvalues: (copy) v_u_12
    for _, v14 in p13 do
        v14.off = v_u_12(v14)
        v14.top = 0
    end
end
function v_u_2.new(p15, p16, p17) -- name: new
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    local v18 = math.min(1, p16)
    local v19 = 1 - math.max(0, v18) * 0.85
    local v20 = {}
    for v21, v22 in p15.route do
        local v23 = v22.hard or 1
        local v24 = {
            ["a"] = 0,
            ["b"] = 0,
            ["c"] = 0,
            ["w"] = 0,
            ["know"] = nil,
            ["ok"] = 0,
            ["off"] = 0,
            ["top"] = 0,
            ["know"] = p16 > 0.3 and true or v23 == 0
        }
        if v22.act == "wait" then
            local v25 = v_u_2.BINS
            v24.bins = table.create(v25, 0)
        elseif v22.act == "jump" then
            local v26 = 4.5 * v_u_3 * v23
            local v27 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v26 * v19
            local v28 = 2.2 * v_u_3 * v23
            local v29 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v28 * v19
            local v30 = 3.5 * v_u_3 * v23
            local v31 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v30 * v19
            local v32 = 1.1 * v_u_3 * v19 * v23
            v24.a = v27
            v24.b = v29
            v24.c = v31
            v24.w = v32
        elseif v22.act == "bounce" then
            local v33 = 2.2 * v_u_3 * v23
            local v34 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v33 * v19
            local v35 = 3.5 * v_u_3 * v23
            local v36 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v35 * v19
            local v37 = 1.1 * v_u_3 * v19 * v23
            v24.know = true
            v24.b = v34
            v24.c = v36
            v24.w = v37
        else
            v24.know = true
            if v22.hard then
                local v38 = 2 * v_u_3 * v23
                local v39 = (p17() < 0.5 and -1 or 1) * (0.55 + 0.45 * p17()) * v38 * v19
                local v40 = 0.8 * v_u_3 * v19 * v23
                v24.b = v39
                v24.w = v40
            end
        end
        v20[v21] = v24
    end
    v_u_2.clear(v20)
    return v20
end
function v_u_2.sample(p41, p42) -- name: sample
    -- upvalues: (copy) v_u_2
    local v43 = {}
    for v44, v45 in p41 do
        local v46 = v45.bins
        local v47
        if v46 then
            local v48 = (-1 / 0)
            local v49 = 1
            for v50, v51 in v46 do
                local v52 = v51 + 0.4 * (v46[(v50 - 2) % #v46 + 1] + v46[v50 % #v46 + 1]) + p42() * 0.15
                if v48 >= v52 then
                    continue
                end
                v49 = v50
                v48 = v52
            end
            v47 = (v49 - 1 + 0.25 + 0.5 * p42()) / v_u_2.BINS
        else
            v47 = 0
        end
        local v53 = {}
        local v54 = v45.a
        local v55 = v45.w
        local v56 = 1 - p42() * 0.999999
        local v57 = math.log(v56) * -2
        local v58 = math.sqrt(v57)
        local v59 = 6.283185307179586 * p42()
        local v60 = v54 + v55 * (v58 * math.cos(v59))
        local v61 = math.min(120, v60)
        local v62 = math.max(-120, v61) * 256 + 0.5
        v53.a = math.floor(v62) / 256
        local v63 = v45.b
        local v64 = v45.w * 0.6
        local v65 = 1 - p42() * 0.999999
        local v66 = math.log(v65) * -2
        local v67 = math.sqrt(v66)
        local v68 = 6.283185307179586 * p42()
        local v69 = v63 + v64 * (v67 * math.cos(v68))
        local v70 = math.min(120, v69)
        local v71 = math.max(-120, v70) * 256 + 0.5
        v53.b = math.floor(v71) / 256
        local v72 = v45.c
        local v73 = v45.w * 0.8
        local v74 = 1 - p42() * 0.999999
        local v75 = math.log(v74) * -2
        local v76 = math.sqrt(v75)
        local v77 = 6.283185307179586 * p42()
        local v78 = v72 + v73 * (v76 * math.cos(v77))
        local v79 = math.min(120, v78)
        local v80 = math.max(-120, v79) * 256 + 0.5
        v53.c = math.floor(v80) / 256
        local v81 = math.min(120, v47)
        local v82 = math.max(-120, v81) * 256 + 0.5
        v53.p = math.floor(v82) / 256
        v53.know = v45.know
        v43[v44] = v53
    end
    return v43
end
local v_u_83 = 0.1 * v_u_3
local function v_u_95(p84, p85, p86) -- name: good
    -- upvalues: (copy) v_u_83, (copy) v_u_2
    p84.ok = p84.ok + (1 - p84.ok) * 0.25
    local v87 = p86 * 0.35 + 0.25
    local v88 = 0.95 - p86 * 0.1
    p84.a = (p84.a + (p85.a - p84.a) * v87) * v88
    p84.b = (p84.b + (p85.b - p84.b) * v87) * v88
    p84.c = (p84.c + (p85.c - p84.c) * v87) * v88
    if p84.w > 0 then
        local v89 = v_u_83
        local v90 = p84.w * (0.86 - p86 * 0.3)
        p84.w = math.max(v89, v90)
    end
    if p84.bins and p85.know then
        local v91 = p85.p
        local v92 = p84.bins
        local v93 = v91 * v_u_2.BINS
        local v94 = math.floor(v93) % v_u_2.BINS + 1
        v92[v94] = v92[v94] + (1 - v92[v94]) * 0.5
    end
end
local function v_u_119(p96, p97, p98, p99, p100, p101, p102) -- name: bad
    -- upvalues: (copy) v_u_83
    if not p100 then
        if p99 == "hit" or p99 == "stuck" then
            p100 = true
        elseif p97.act == "jump" then
            p100 = false
        else
            p100 = p97.act ~= "bounce"
        end
    end
    local v103 = p96.a
    local v104 = p98.a
    local v105 = p99 == "late" and true or p99 == "short"
    if math.abs(v104) <= math.abs(v103) then
        v103 = v104
    end
    local v106
    if p100 or v105 then
        v106 = p101
    else
        v106 = p101 * 0.25
    end
    p96.a = v103 * (1 - v106 * (0.6 + 0.8 * p102()))
    local v107 = p96.b
    local v108 = p98.b
    local v109 = p99 == "side"
    if math.abs(v108) <= math.abs(v107) then
        v107 = v108
    end
    local v110
    if p100 or v109 then
        v110 = p101
    else
        v110 = p101 * 0.25
    end
    p96.b = v107 * (1 - v110 * (0.6 + 0.8 * p102()))
    local v111 = p96.c
    local v112 = p98.c
    local v113 = p99 == "over" and true or p99 == "short"
    if math.abs(v112) <= math.abs(v111) then
        v111 = v112
    end
    local v114
    if p100 or v113 then
        v114 = p101
    else
        v114 = p101 * 0.25
    end
    p96.c = v111 * (1 - v114 * (0.6 + 0.8 * p102()))
    local v115 = p96.w
    local v116 = v_u_83
    local v117 = math.min(v115, v116)
    local v118 = p96.w * (1 - p101 * 0.12)
    p96.w = math.max(v117, v118)
end
local function v_u_126(p120, p121) -- name: lastAim
    local v122 = #p120.route
    local v123 = math.min(p121, v122)
    for v124 = v123, 1, -1 do
        local v125 = p120.route[v124]
        if v125.act ~= "jump" and (v125.act ~= "bounce" and not v125.hard) then
            continue
        end
        return v124
    end
    return v123
end
local function v_u_140(p127, p128) -- name: badMoment
    -- upvalues: (copy) v_u_1
    local v129 = {}
    for v130, v131 in p128 do
        v129[v130] = {
            ["a"] = 0,
            ["b"] = 0,
            ["c"] = 0,
            ["p"] = nil,
            ["know"] = nil,
            ["p"] = v131.p,
            ["know"] = p127.route[v130].act ~= "wait" and true or v131.know
        }
    end
    local v132 = v_u_1.run({ p127 }, { v129 }, 0)
    if v132.done then
        return nil
    end
    local v133 = v132.beat
    local v134 = #p127.route
    for v136 = math.min(v133, v134), 1, -1 do
        if p127.route[v136].act ~= "wait" then
            continue
        end
    end
    local v136 = nil
    if v136 and v136 == v132.beat then
        v129[v136].know = false
        if v_u_1.run({ p127 }, { v129 }, 0).beat <= v136 then
            local v137 = v136 - 1
            local v138 = #p127.route
            for v139 = math.min(v137, v138), 1, -1 do
                if p127.route[v139].act ~= "wait" then
                    continue
                end
                return v139
            end
            v136 = nil
        end
    end
    return v136
end
function v_u_2.why(p141, p142, p143) -- name: why
    -- upvalues: (copy) v_u_126, (copy) v_u_140
    local v144 = v_u_126(p141, p143.beat)
    local v145 = p143.beat
    local v146 = #p141.route
    for v148 = math.min(v145, v146), 1, -1 do
        if p141.route[v148].act ~= "wait" then
            continue
        end
    end
    local v148 = nil
    if not p142[v144].know then
        return v144, p141.route[v144].act
    end
    if v148 then
        if not p142[v148].know then
            return v148, "wait"
        end
        local v149 = v_u_140(p141, p142)
        if v149 then
            return v149, "moment"
        end
    end
    return v144, p143.cause
end
local function v_u_184(p150, p151, p152, p153, p154, p155) -- name: failed
    -- upvalues: (copy) v_u_2, (copy) v_u_95, (copy) v_u_3, (copy) v_u_119
    local v156, v157 = v_u_2.why(p150, p152, p153)
    local v158 = p153.beat
    local v159 = #p150.route
    local v160 = math.min(v158, v159)
    local v161 = #p150.route
    for v163 = math.min(v160, v161), 1, -1 do
        if p150.route[v163].act ~= "wait" then
            continue
        end
    end
    local v163 = nil
    for v164 = 1, v160 - 1 do
        if v164 == v156 or v164 == v163 and (v157 == "moment" or v157 == "wait") then
            continue
        end
        v_u_95(p151[v164], p152[v164], p154)
    end
    local v165 = p151[v156]
    v165.ok = v165.ok * 0.7
    if v157 == "jump" or v157 == "wait" then
        if p155() < p154 + 0.35 then
            for v166, v167 in p151 do
                if p150.route[v166].act ~= v157 then
                    continue
                end
                v167.know = true
            end
            return
        end
    else
        if v157 == "moment" then
            local v168 = p152[v156].p
            local v169 = p154 + 0.4
            local v170 = v165.bins
            local v171 = v168 * v_u_2.BINS
            local v172 = math.floor(v171) % v_u_2.BINS + 1
            v170[v172] = v170[v172] + (-1 - v170[v172]) * v169
            return
        end
        local v173 = p152[v156]
        if v163 then
            local v174 = v173.a
            local v175 = math.abs(v174)
            local v176 = v173.b
            local v177 = v175 + math.abs(v176)
            local v178 = v173.c
            if v177 + math.abs(v178) < 0.8 * v_u_3 then
                local v179 = p151[v163]
                local v180 = p152[v163].p
                local v181 = v179.bins
                local v182 = v180 * v_u_2.BINS
                local v183 = math.floor(v182) % v_u_2.BINS + 1
                v181[v183] = v181[v183] + (-1 - v181[v183]) * 0.3
            end
        end
        v_u_119(v165, p150.route[v156], v173, v157, v156 < p153.beat, p154, p155)
    end
end
local function v_u_195(p185) -- name: percent
    -- upvalues: (copy) v_u_12
    local v186 = 0
    local v187 = 0
    local v188 = 1
    for _, v189 in p185 do
        if v189.w <= 0 and (not v189.bins and v189.know) then
            continue
        end
        v186 = v186 + 1
        local v190 = v_u_12(v189) / v189.off
        v187 = v187 + (1 - math.min(v190, 1) * (1 - v189.ok))
        local v191 = v189.ok
        v188 = math.min(v188, v191)
    end
    local v192 = p185[1].top
    local v193
    if v186 == 0 then
        v193 = 1
    else
        local v194 = (v187 / v186 + v188) * 0.6
        v193 = math.min(v194, 1)
    end
    return math.max(v192, v193), v188
end
function v_u_2.progress(p196) -- name: progress
    -- upvalues: (copy) v_u_195
    return v_u_195(p196)
end
function v_u_2.learn(p197, p198, p199, p200, p201, p202) -- name: learn
    -- upvalues: (copy) v_u_195, (copy) v_u_95, (copy) v_u_184
    for v203 = 1, p200.piece do
        p198[v203][1].top = v_u_195(p198[v203])
    end
    local v204 = 1
    local v205
    if p200.done then
        v205 = p200.piece
    else
        v205 = p200.piece - 1
    end
    for v206 = v204, v205 do
        for v207, v208 in p198[v206] do
            v_u_95(v208, p199[v206][v207], p201)
        end
    end
    if not p200.done then
        local v209 = p198[p200.piece]
        v_u_184(p197[p200.piece], v209, p199[p200.piece], p200, p201, p202)
        local v210, v211 = v_u_195(v209)
        local v212 = v209[1]
        local v213 = v209[1].top + 0.01
        local v214 = v211 > 0 and 0.9 or 0.6
        local v215 = math.min(v213, v214)
        v212.top = math.max(v210, v215)
    end
end
function v_u_2.show(p216, p217, p218, p219, p220, p221) -- name: show
    -- upvalues: (copy) v_u_12, (copy) v_u_3, (copy) v_u_83, (copy) v_u_2
    local v222 = v_u_12(p216) / p216.off
    local v223 = math.min(v222, 1) * (1 - p216.ok)
    p216.know = true
    local v224 = p216.ok
    local v225 = 0.5 - p216.ok
    p216.ok = v224 + math.max(v225, 0) * p221
    if p216.w > 0 then
        local v226 = p216.a
        local v227 = -4 * v_u_3
        local v228 = 4 * v_u_3
        local v229 = math.min(v228, p217)
        p216.a = v226 + (math.max(v227, v229) - p216.a) * p221
        local v230 = p216.b
        local v231 = -4 * v_u_3
        local v232 = 4 * v_u_3
        local v233 = math.min(v232, p218)
        p216.b = v230 + (math.max(v231, v233) - p216.b) * p221
        local v234 = p216.c
        local v235 = -4 * v_u_3
        local v236 = 4 * v_u_3
        local v237 = math.min(v236, p219)
        p216.c = v234 + (math.max(v235, v237) - p216.c) * p221
        local v238 = p216.w
        local v239 = v_u_83
        local v240 = math.min(v238, v239)
        local v241 = p216.w * (1 - p221 * 0.6)
        p216.w = math.max(v240, v241)
    end
    if p216.bins and p220 then
        local v242 = p216.bins
        local v243 = p220 * v_u_2.BINS
        local v244 = math.floor(v243) % v_u_2.BINS + 1
        v242[v244] = v242[v244] + (1 - v242[v244]) * p221
    end
    local v245 = v_u_12(p216) / p216.off
    if v223 < math.min(v245, 1) * (1 - p216.ok) then
        local v246 = v_u_12(p216) * (1 - p216.ok) / v223
        p216.off = math.min(v246, 1000000)
    end
end
function v_u_2.mastery(p247) -- name: mastery
    local v248 = 0
    local v249 = 0
    for _, v250 in p247 do
        if v250.w <= 0 and (not v250.bins and v250.know) then
            continue
        end
        v248 = v248 + 1
        v249 = v249 + (not v250.know and 0 or v250.ok * 0.9 + 0.1)
    end
    return v248 == 0 and 1 or v249 / v248
end
function v_u_2.pack(p251) -- name: pack
    local v252 = 1
    for _, v253 in p251 do
        v252 = v252 + (#v253 * 8 + 1)
    end
    local v254 = buffer.create(v252)
    local v255 = #p251
    buffer.writeu8(v254, 0, v255)
    local v256 = 1
    for _, v257 in p251 do
        local v258 = #v257
        buffer.writeu8(v254, v256, v258)
        v256 = v256 + 1
        for _, v259 in v257 do
            local v260 = v259.a * 256
            buffer.writei16(v254, v256, v260)
            local v261 = v256 + 2
            local v262 = v259.b * 256
            buffer.writei16(v254, v261, v262)
            local v263 = v256 + 4
            local v264 = v259.c * 256
            buffer.writei16(v254, v263, v264)
            local v265 = v256 + 6
            local v266 = v259.p * 256
            buffer.writeu8(v254, v265, v266)
            local v267 = v256 + 7
            local v268 = v259.know and 1 or 0
            buffer.writeu8(v254, v267, v268)
            v256 = v256 + 8
        end
    end
    return v254
end
function v_u_2.unpack(p269) -- name: unpack
    local v270 = 1
    local v271 = {}
    for v272 = 1, buffer.readu8(p269, 0) do
        local v273 = buffer.readu8(p269, v270)
        local v274 = table.create(v273)
        for v275 = 1, buffer.readu8(p269, v270) do
            local v276 = v270 + 1 + (v275 - 1) * 8
            local v277 = {
                ["a"] = buffer.readi16(p269, v276) / 256
            }
            local v278 = v276 + 2
            v277.b = buffer.readi16(p269, v278) / 256
            local v279 = v276 + 4
            v277.c = buffer.readi16(p269, v279) / 256
            local v280 = v276 + 6
            v277.p = buffer.readu8(p269, v280) / 256
            local v281 = v276 + 7
            v277.know = buffer.readu8(p269, v281) == 1
            v274[v275] = v277
        end
        v270 = v270 + (#v274 * 8 + 1)
        v271[v272] = v274
    end
    return v271
end
return v_u_2
