local v1 = {}
local v_u_2 = {
    ["go"] = 0,
    ["side"] = 0,
    ["h"] = 0,
    ["pitch"] = 0,
    ["turn"] = 0,
    ["roll"] = 0,
    ["tuck"] = 0,
    ["clip"] = "FallLoop"
}
local function v_u_14(p3, p4, p5, p6, p7) -- name: bounces
    local v_u_8 = {}
    local v_u_9 = {}
    while #v_u_8 == 0 or p5 > 9 and p4 + p5 * 2 / 196.2 < p7 do
        local v10 = p3.events
        table.insert(v10, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = p4
        })
        table.insert(v_u_9, p4)
        table.insert(v_u_8, p5)
        p4 = p4 + p5 * 2 / 196.2
        p5 = p5 * p6
    end
    return p4, #v_u_8, function(p11)
        -- upvalues: (copy) v_u_8, (copy) v_u_9
        for v12 = #v_u_8, 1, -1 do
            if v_u_9[v12] > p11 then
                continue
            end
            local v13 = p11 - v_u_9[v12]
            return v_u_8[v12] * v13 - v13 * 98.1 * v13
        end
        return 0
    end
end
local function v_u_41(p_u_15, p16, p_u_17) -- name: halt
    local v18 = p_u_15.y - 1.2
    local v_u_19 = math.clamp(v18, 0, 5)
    local v20 = v_u_19 * 2
    local v21 = -p_u_15.vy
    local v_u_22 = v20 / math.max(v21, 30)
    local v_u_23 = v_u_22 + p16
    local v24 = p_u_15.events
    table.insert(v24, {
        ["t"] = nil,
        ["kind"] = "dust",
        ["t"] = v_u_22
    })
    local v25 = (p_u_15.y - v_u_19 + p_u_17) * 2 / 196.2
    local v26 = v_u_23 + math.sqrt(v25)
    local v27 = math.min(v26, 1.05)
    local v28 = p_u_15.events
    table.insert(v28, {
        ["t"] = nil,
        ["kind"] = "burst",
        ["t"] = v27
    })
    p_u_15.gone = v27
    return v_u_22, v_u_23, function(p29)
        -- upvalues: (copy) v_u_22, (copy) p_u_15, (copy) v_u_19, (copy) p_u_17, (copy) v_u_23
        local v30 = p29 >= v_u_22 and 0 or 1 - p29 / v_u_22
        local v31 = p_u_15.y + 2.6 - v_u_19 * (1 - v30 * v30)
        local v32 = p_u_17
        local v33 = v_u_22
        local v34 = v_u_23
        local v35 = math.max(v33, 0)
        local v36 = (p29 - v35) / (v34 - v35)
        local v37 = math.clamp(v36, 0, 1)
        local v38 = v31 + v32 * (v37 * v37 * (3 - v37 * 2))
        local v39
        if v_u_23 < p29 then
            local v40 = p29 - v_u_23
            v39 = v40 * 0 - v40 * 98.1 * v40
        else
            v39 = 0
        end
        return v38 + v39
    end
end
local v_u_856 = {
    ["flop"] = function(p_u_42) -- name: flop
        -- upvalues: (copy) v_u_2
        local v43 = p_u_42.vy
        local v44 = p_u_42.vy * p_u_42.vy
        local v45 = p_u_42.y + 2.6 - 0.75
        local v46 = v44 + math.max(v45, 0) * 392.4
        local v47 = (v43 + math.sqrt(v46)) / 196.2
        local v_u_48 = math.max(v47, 0.1)
        local v49 = p_u_42.events
        table.insert(v49, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_48
        })
        local v50 = v_u_48 + 0.05
        local v51 = p_u_42.events
        table.insert(v51, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v50
        })
        local v52 = v_u_48 + 0.25
        local v53 = p_u_42.events
        table.insert(v53, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v52
        })
        return function(p54)
            -- upvalues: (ref) v_u_2, (copy) p_u_42, (copy) v_u_48
            local v55 = v_u_2
            local v56 = p_u_42
            local v57 = v_u_48
            local v58 = v56.speed * math.min(p54, v57)
            local v59 = v56.speed / 16
            local v60 = (math.min(v59, 1) * 0.6 + 0.4) * 14 * 0.12
            local v61 = v57 - p54
            local v62 = math.min(v61, 0) / 0.12
            v55.go = v58 + v60 * (1 - math.exp(v62))
            local v63 = v_u_2
            local v64
            if p54 < v_u_48 then
                local v65 = p_u_42
                v64 = v65.y + 2.6 + (v65.vy * p54 - p54 * 98.1 * p54)
            else
                local v66 = p54 - v_u_48
                v64 = v66 * 15 - v66 * 98.1 * v66 + 0.75
            end
            v63.h = v64
            local v67 = v_u_2
            local v68 = v_u_48 - 0.2
            local v69 = v_u_48
            local v70 = math.max(v68, 0)
            local v71 = (p54 - v70) / (v69 - v70)
            local v72 = math.clamp(v71, 0, 1)
            v67.pitch = -1.5707963267948966 * (v72 * v72 * (3 - v72 * 2))
            v_u_2.clip = v_u_48 - 0.1 < p54 and "Splat" or (p54 < v_u_48 * 0.6 and "Sprint" or "Flail")
        end
    end,
    ["plank"] = function(p_u_73) -- name: plank
        -- upvalues: (copy) v_u_2
        local v74 = p_u_73.vy
        local v75 = p_u_73.vy * p_u_73.vy
        local v76 = p_u_73.y + 2.6 - 2.6
        local v77 = v75 + math.max(v76, 0) * 392.4
        local v_u_78 = (v74 + math.sqrt(v77)) / 196.2
        local v_u_79 = v_u_78 + 0.44
        local v80 = p_u_73.events
        table.insert(v80, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v_u_78
        })
        local v81 = p_u_73.events
        table.insert(v81, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_79
        })
        local v82 = v_u_79 + 0.19
        local v83 = p_u_73.events
        table.insert(v83, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v82
        })
        local v84 = v_u_79 + 0.22
        local v85 = p_u_73.events
        table.insert(v85, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v84
        })
        return function(p86)
            -- upvalues: (copy) v_u_78, (ref) v_u_2, (copy) p_u_73, (copy) v_u_79
            local v87 = (p86 - v_u_78 - 0.18) / 0.26
            local v88 = math.clamp(v87, 0, 1)
            v_u_2.pitch = -1.5707963267948966 * v88 * v88
            local v89 = v_u_2
            local v90 = p_u_73
            local v91 = v_u_78
            local v92 = v90.speed * math.min(p86, v91)
            local v93 = v90.speed / 16
            local v94 = (math.min(v93, 1) * 0.6 + 0.4) * 0 * 1
            local v95 = v91 - p86
            local v96 = math.min(v95, 0) / 1
            local v97 = v92 + v94 * (1 - math.exp(v96))
            local v98 = v_u_2.pitch
            v89.go = v97 - math.sin(v98) * 2.6
            local v99 = v_u_2
            local v100
            if p86 < v_u_78 then
                local v101 = p_u_73
                v100 = v101.y + 2.6 + (v101.vy * p86 - p86 * 98.1 * p86)
            elseif v_u_79 < p86 then
                local v102 = p86 - v_u_79
                v100 = v102 * 19 - v102 * 98.1 * v102 + 0.75
            else
                v100 = 0
            end
            v99.h = v100
            v_u_2.clip = p86 < v_u_79 and "IdleBreathe" or "Splat"
        end
    end,
    ["slide"] = function(p_u_103) -- name: slide
        -- upvalues: (copy) v_u_2
        local v104 = p_u_103.vy
        local v105 = p_u_103.vy * p_u_103.vy
        local v106 = p_u_103.y + 2.6 - 1.4
        local v107 = v105 + math.max(v106, 0) * 392.4
        local v108 = (v104 + math.sqrt(v107)) / 196.2
        local v_u_109 = math.max(v108, 0.1)
        local v110 = p_u_103.events
        table.insert(v110, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_109
        })
        local v111 = v_u_109 + 0.12
        local v112 = p_u_103.events
        table.insert(v112, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v111
        })
        local v113 = v_u_109 + 0.3
        local v114 = p_u_103.events
        table.insert(v114, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v113
        })
        local v115 = v_u_109 + 0.6
        local v116 = p_u_103.events
        table.insert(v116, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v115
        })
        return function(p117)
            -- upvalues: (ref) v_u_2, (copy) p_u_103, (copy) v_u_109
            local v118 = v_u_2
            local v119 = p_u_103
            local v120 = v_u_109
            local v121 = v119.speed * math.min(p117, v120)
            local v122 = v119.speed / 16
            local v123 = (math.min(v122, 1) * 0.6 + 0.4) * 42 * 0.28
            local v124 = v120 - p117
            local v125 = math.min(v124, 0) / 0.28
            v118.go = v121 + v123 * (1 - math.exp(v125))
            local v126 = p_u_103
            v_u_2.h = v126.y + 2.6 + (v126.vy * p117 - p117 * 98.1 * p117)
            local v127 = v_u_2
            local v128 = v_u_109 - 0.25
            local v129 = v_u_109
            local v130 = math.max(v128, 0)
            local v131 = (p117 - v130) / (v129 - v130)
            local v132 = math.clamp(v131, 0, 1)
            local v133 = v132 * v132 * (3 - v132 * 2) * 1.25
            local v134 = v_u_109 + 0.35
            local v135 = v_u_109 + 0.55
            local v136 = math.max(v134, 0)
            local v137 = (p117 - v136) / (v135 - v136)
            local v138 = math.clamp(v137, 0, 1)
            v127.pitch = v133 + 0.32079632679489656 * (v138 * v138 * (3 - v138 * 2))
            local v139 = v_u_2
            local v140 = 0.2 * p_u_103.side
            local v141 = v_u_109
            local v142 = v_u_109 + 0.55
            local v143 = math.max(v141, 0)
            local v144 = (p117 - v143) / (v142 - v143)
            local v145 = math.clamp(v144, 0, 1)
            local v146 = 12.566370614359172 * (v145 * v145 * (3 - v145 * 2))
            v139.roll = v140 * math.sin(v146)
            v_u_2.clip = "Reach"
        end
    end,
    ["hang"] = function(p_u_147) -- name: hang
        -- upvalues: (copy) v_u_41, (copy) v_u_2
        local v_u_148, v_u_149, v_u_150 = v_u_41(p_u_147, 0.66, 0)
        return function(p151)
            -- upvalues: (ref) v_u_2, (copy) p_u_147, (copy) v_u_150, (copy) v_u_148, (copy) v_u_149
            local v152 = v_u_2
            local v153 = p_u_147.speed * 0.15
            local v154 = -p151 / 0.15
            v152.go = v153 * (1 - math.exp(v154))
            v_u_2.h = v_u_150(p151)
            local v155 = v_u_2
            local v156 = v_u_148
            local v157 = v_u_148 + 0.2
            local v158 = math.max(v156, 0)
            local v159 = (p151 - v158) / (v157 - v158)
            local v160 = math.clamp(v159, 0, 1)
            v155.pitch = v160 * v160 * (3 - v160 * 2) * -0.15
            v_u_2.clip = p151 < v_u_148 + 0.22 and "Sprint" or (p151 < v_u_149 and "Facepalm" or "Flail")
        end
    end,
    ["stick"] = function(p_u_161) -- name: stick
        -- upvalues: (copy) v_u_2
        local v162 = p_u_161.vy
        local v163 = p_u_161.vy * p_u_161.vy
        local v164 = p_u_161.y + 2.6 - 2.6
        local v165 = v163 + math.max(v164, 0) * 392.4
        local v_u_166 = (v162 + math.sqrt(v165)) / 196.2
        local v_u_167 = v_u_166 < 0.25 and 34 or 0
        local v_u_168 = v_u_166 + v_u_167 * 2 / 196.2
        local v169 = v_u_168 / 0.5
        local v_u_170 = -3.141592653589793 * (math.floor(v169) * 2 + 1)
        if v_u_167 > 0 then
            local v171 = p_u_161.events
            table.insert(v171, {
                ["t"] = nil,
                ["kind"] = "bounce",
                ["t"] = v_u_166
            })
        end
        local v172 = p_u_161.events
        table.insert(v172, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_168
        })
        local v173 = v_u_168 + 0.04
        local v174 = p_u_161.events
        table.insert(v174, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v173
        })
        local v175 = v_u_168 + 0.3
        local v176 = p_u_161.events
        table.insert(v176, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v175
        })
        return function(p177)
            -- upvalues: (ref) v_u_2, (copy) p_u_161, (copy) v_u_168, (copy) v_u_166, (copy) v_u_167, (copy) v_u_170
            local v178 = v_u_2
            local v179 = p_u_161
            local v180 = v_u_168
            local v181 = v179.speed * math.min(p177, v180)
            local v182 = v179.speed / 16
            local v183 = (math.min(v182, 1) * 0.6 + 0.4) * 0 * 1
            local v184 = v180 - p177
            local v185 = math.min(v184, 0) / 1
            v178.go = v181 + v183 * (1 - math.exp(v185))
            local v186 = v_u_2
            local v187
            if p177 < v_u_166 then
                local v188 = p_u_161
                v187 = v188.y + 2.6 + (v188.vy * p177 - p177 * 98.1 * p177)
            else
                local v189 = p177 - v_u_166
                v187 = v_u_167 * v189 - v189 * 98.1 * v189 + 2.6
            end
            v186.h = v187
            local v190 = v_u_2
            local v191 = v_u_170
            local v192 = v_u_168
            local v193 = math.max(0, 0)
            local v194 = (p177 - v193) / (v192 - v193)
            local v195 = math.clamp(v194, 0, 1)
            v190.pitch = v191 * (v195 * v195 * (3 - v195 * 2))
            local v196 = v_u_2
            local v197 = p177 - v_u_168
            local v198 = math.max(v197, 0) * 16
            v196.roll = math.sin(v198) * 0.12
            v_u_2.clip = p177 < v_u_168 - 0.08 and "Flail" or "HeadStuck"
        end
    end,
    ["tumble"] = function(p_u_199) -- name: tumble
        -- upvalues: (copy) v_u_2
        local v200 = p_u_199.vy
        local v201 = p_u_199.vy * p_u_199.vy
        local v202 = p_u_199.y + 2.6 - 1.95
        local v203 = v201 + math.max(v202, 0) * 392.4
        local v_u_204 = (v200 + math.sqrt(v203)) / 196.2
        local v_u_205 = v_u_204 + 0.55
        local v206 = p_u_199.events
        table.insert(v206, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_204
        })
        local v207 = v_u_204 + 0.2
        local v208 = p_u_199.events
        table.insert(v208, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v207
        })
        local v209 = p_u_199.events
        table.insert(v209, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_205
        })
        local v210 = v_u_205 + 0.15
        local v211 = p_u_199.events
        table.insert(v211, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v210
        })
        return function(p212)
            -- upvalues: (ref) v_u_2, (copy) p_u_199, (copy) v_u_204, (copy) v_u_205
            local v213 = v_u_2
            local v214 = p_u_199
            local v215 = v_u_204
            local v216 = v214.speed * math.min(p212, v215)
            local v217 = v214.speed / 16
            local v218 = (math.min(v217, 1) * 0.6 + 0.4) * 32 * 0.3
            local v219 = v215 - p212
            local v220 = math.min(v219, 0) / 0.3
            v213.go = v216 + v218 * (1 - math.exp(v220))
            local v221 = p_u_199
            v_u_2.h = v221.y + 2.6 + (v221.vy * p212 - p212 * 98.1 * p212)
            local v222 = v_u_2
            local v223 = v_u_205
            local v224 = math.max(0, 0)
            local v225 = (p212 - v224) / (v223 - v224)
            local v226 = math.clamp(v225, 0, 1)
            v222.pitch = -10.995574287564276 * (v226 * v226 * (3 - v226 * 2))
            local v227 = v_u_2
            local v228 = math.max(0, 0)
            local v229 = (p212 - v228) / (0.1 - v228)
            local v230 = math.clamp(v229, 0, 1)
            local v231 = v230 * v230 * (3 - v230 * 2)
            local v232 = v_u_205 - 0.12
            local v233 = v_u_205 + 0.03
            local v234 = math.max(v232, 0)
            local v235 = (p212 - v234) / (v233 - v234)
            local v236 = math.clamp(v235, 0, 1)
            v227.tuck = v231 - v236 * v236 * (3 - v236 * 2)
            v_u_2.clip = p212 < v_u_205 - 0.1 and "Ball" or "Splat"
        end
    end,
    ["swan"] = function(p_u_237) -- name: swan
        -- upvalues: (copy) v_u_2
        local v238 = p_u_237.vy
        local v239 = p_u_237.vy * p_u_237.vy
        local v240 = p_u_237.y + 2.6 - 2.6
        local v241 = v239 + math.max(v240, 0) * 392.4
        local v_u_242 = (v238 + math.sqrt(v241)) / 196.2
        local v_u_243 = v_u_242 < 0.25 and 48 or 0
        local v_u_244 = v_u_242 + v_u_243 * 2 / 196.2
        if v_u_243 > 0 then
            local v245 = p_u_237.events
            table.insert(v245, {
                ["t"] = nil,
                ["kind"] = "bounce",
                ["t"] = v_u_242
            })
        end
        local v246 = p_u_237.events
        table.insert(v246, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v_u_244
        })
        p_u_237.gone = v_u_244
        return function(p247)
            -- upvalues: (ref) v_u_2, (copy) p_u_237, (copy) v_u_244, (copy) v_u_242, (copy) v_u_243
            local v248 = v_u_2
            local v249 = p_u_237
            local v250 = v_u_244
            local v251 = v249.speed * math.min(p247, v250)
            local v252 = v249.speed / 16
            local v253 = (math.min(v252, 1) * 0.6 + 0.4) * 0 * 1
            local v254 = v250 - p247
            local v255 = math.min(v254, 0) / 1
            v248.go = v251 + v253 * (1 - math.exp(v255))
            local v256 = v_u_2
            local v257
            if p247 < v_u_242 then
                local v258 = p_u_237
                v257 = v258.y + 2.6 + (v258.vy * p247 - p247 * 98.1 * p247)
            else
                local v259 = p247 - v_u_242
                v257 = v_u_243 * v259 - v259 * 98.1 * v259 + 2.6
            end
            v256.h = v257
            local v260 = v_u_2
            local v261 = v_u_244
            local v262 = math.max(0, 0)
            local v263 = (p247 - v262) / (v261 - v262)
            local v264 = math.clamp(v263, 0, 1)
            v260.pitch = -2.9845130209103035 * (v264 * v264 * (3 - v264 * 2))
            v_u_2.clip = "Reach"
        end
    end,
    ["climb"] = function(p_u_265) -- name: climb
        -- upvalues: (copy) v_u_41, (copy) v_u_2
        local v_u_266, v_u_267, v_u_268 = v_u_41(p_u_265, 0.6, 2.5)
        return function(p269)
            -- upvalues: (ref) v_u_2, (copy) p_u_265, (copy) v_u_268, (copy) v_u_267, (copy) v_u_266
            local v270 = v_u_2
            local v271 = p_u_265.speed * 0.15
            local v272 = -p269 / 0.15
            v270.go = v271 * (1 - math.exp(v272))
            v_u_2.h = v_u_268(p269)
            local v273 = v_u_2
            local v274 = v_u_267 - 0.05
            local v275 = v_u_267 + 0.2
            local v276 = math.max(v274, 0)
            local v277 = (p269 - v276) / (v275 - v276)
            local v278 = math.clamp(v277, 0, 1)
            v273.pitch = v278 * v278 * (3 - v278 * 2) * 0.6
            v_u_2.clip = p269 < v_u_266 and "Flail" or (p269 < v_u_267 and "ClimbLoop" or "Flail")
        end
    end,
    ["penguin"] = function(p_u_279) -- name: penguin
        -- upvalues: (copy) v_u_2
        local v280 = p_u_279.vy
        local v281 = p_u_279.vy * p_u_279.vy
        local v282 = p_u_279.y + 2.6 - 0.75
        local v283 = v281 + math.max(v282, 0) * 392.4
        local v284 = (v280 + math.sqrt(v283)) / 196.2
        local v_u_285 = math.max(v284, 0.1)
        local v286 = p_u_279.events
        table.insert(v286, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_285
        })
        local v287 = v_u_285 + 0.1
        local v288 = p_u_279.events
        table.insert(v288, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v287
        })
        local v289 = v_u_285 + 0.3
        local v290 = p_u_279.events
        table.insert(v290, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v289
        })
        local v291 = v_u_285 + 0.6
        local v292 = p_u_279.events
        table.insert(v292, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v291
        })
        return function(p293)
            -- upvalues: (ref) v_u_2, (copy) p_u_279, (copy) v_u_285
            local v294 = v_u_2
            local v295 = p_u_279
            local v296 = v_u_285
            local v297 = v295.speed * math.min(p293, v296)
            local v298 = v295.speed / 16
            local v299 = (math.min(v298, 1) * 0.6 + 0.4) * 40 * 0.28
            local v300 = v296 - p293
            local v301 = math.min(v300, 0) / 0.28
            v294.go = v297 + v299 * (1 - math.exp(v301))
            local v302 = p_u_279
            v_u_2.h = v302.y + 2.6 + (v302.vy * p293 - p293 * 98.1 * p293)
            local v303 = v_u_2
            local v304 = v_u_285 - 0.25
            local v305 = v_u_285
            local v306 = math.max(v304, 0)
            local v307 = (p293 - v306) / (v305 - v306)
            local v308 = math.clamp(v307, 0, 1)
            v303.pitch = -1.5707963267948966 * (v308 * v308 * (3 - v308 * 2))
            local v309 = v_u_2
            local v310 = p_u_279.side * 2.6
            local v311 = v_u_285 + 0.1
            local v312 = v_u_285 + 0.7
            local v313 = math.max(v311, 0)
            local v314 = (p293 - v313) / (v312 - v313)
            local v315 = math.clamp(v314, 0, 1)
            v309.turn = v310 * (v315 * v315 * (3 - v315 * 2))
            v_u_2.clip = "Reach"
        end
    end,
    ["proud"] = function(p_u_316) -- name: proud
        -- upvalues: (copy) v_u_2
        local v317 = p_u_316.vy
        local v318 = p_u_316.vy * p_u_316.vy
        local v319 = p_u_316.y + 2.6 - 2.6
        local v320 = v318 + math.max(v319, 0) * 392.4
        local v_u_321 = (v317 + math.sqrt(v320)) / 196.2
        local v_u_322 = v_u_321 < 0.27 and 26 or 0
        local v_u_323 = v_u_321 + v_u_322 * 2 / 196.2
        local v_u_324 = v_u_323 + 0.56
        local v325 = p_u_316.events
        table.insert(v325, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_323
        })
        local v326 = p_u_316.events
        table.insert(v326, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_324
        })
        local v327 = v_u_324 + 0.04
        local v328 = p_u_316.events
        table.insert(v328, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v327
        })
        local v329 = v_u_324 + 0.12
        local v330 = p_u_316.events
        table.insert(v330, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v329
        })
        return function(p331)
            -- upvalues: (copy) v_u_323, (ref) v_u_2, (copy) p_u_316, (copy) v_u_321, (copy) v_u_324, (copy) v_u_322
            local v332 = (p331 - v_u_323 - 0.34) / 0.22
            local v333 = math.clamp(v332, 0, 1)
            local v334 = v_u_2
            local v335 = v_u_323
            local v336 = math.max(0, 0)
            local v337 = (p331 - v336) / (v335 - v336)
            local v338 = math.clamp(v337, 0, 1)
            v334.pitch = -6.283185307179586 * (v338 * v338 * (3 - v338 * 2)) + 1.5707963267948966 * v333 * v333
            local v339 = v_u_2
            local v340 = p_u_316
            local v341 = v_u_323
            local v342 = v340.speed * math.min(p331, v341)
            local v343 = v340.speed / 16
            local v344 = (math.min(v343, 1) * 0.6 + 0.4) * 0 * 1
            local v345 = v341 - p331
            local v346 = math.min(v345, 0) / 1
            local v347 = v342 + v344 * (1 - math.exp(v346))
            local v348 = 1.5707963267948966 * v333 * v333
            v339.go = v347 - math.sin(v348) * 2.6
            local v349 = v_u_2
            local v350
            if p331 < v_u_321 then
                local v351 = p_u_316
                v350 = v351.y + 2.6 + (v351.vy * p331 - p331 * 98.1 * p331)
            elseif p331 < v_u_324 then
                local v352 = p331 - v_u_321
                v350 = v_u_322 * v352 - v352 * 98.1 * v352 + 2.6
            else
                local v353 = p331 - v_u_324
                v350 = v353 * 14 - v353 * 98.1 * v353 + 0.75
            end
            v349.h = v350
            local v354 = v_u_2
            local v355 = math.max(0, 0)
            local v356 = (p331 - v355) / (0.08 - v355)
            local v357 = math.clamp(v356, 0, 1)
            local v358 = v357 * v357 * (3 - v357 * 2)
            local v359 = v_u_323 - 0.12
            local v360 = v_u_323
            local v361 = math.max(v359, 0)
            local v362 = (p331 - v361) / (v360 - v361)
            local v363 = math.clamp(v362, 0, 1)
            v354.tuck = v358 - v363 * v363 * (3 - v363 * 2)
            v_u_2.clip = p331 < v_u_323 - 0.12 and "Ball" or (p331 < v_u_324 and "Cheer" or "Splat")
        end
    end,
    ["skip"] = function(p_u_364) -- name: skip
        -- upvalues: (copy) v_u_14, (copy) v_u_2
        local v365 = p_u_364.vy
        local v366 = p_u_364.vy * p_u_364.vy
        local v367 = p_u_364.y + 2.6 - 0.75
        local v368 = v366 + math.max(v367, 0) * 392.4
        local v369 = (v365 + math.sqrt(v368)) / 196.2
        local v_u_370 = math.max(v369, 0.1)
        local v_u_371, _, v_u_372 = v_u_14(p_u_364, v_u_370, 24, 0.75, 0.9)
        local v373 = (v_u_371 - v_u_370 + 0.15) * 3.5 // 1
        local v_u_374 = math.clamp(v373, 1, 2)
        local v375 = p_u_364.events
        table.insert(v375, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_371
        })
        local v376 = v_u_371 + 0.03
        local v377 = p_u_364.events
        table.insert(v377, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v376
        })
        local v378 = v_u_371 + 0.12
        local v379 = p_u_364.events
        table.insert(v379, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v378
        })
        return function(p380)
            -- upvalues: (ref) v_u_2, (copy) p_u_364, (copy) v_u_370, (copy) v_u_372, (copy) v_u_374, (copy) v_u_371
            local v381 = v_u_2
            local v382 = p_u_364
            local v383 = v_u_370
            local v384 = v382.speed * math.min(p380, v383)
            local v385 = v382.speed / 16
            local v386 = (math.min(v385, 1) * 0.6 + 0.4) * 34 * 0.45
            local v387 = v383 - p380
            local v388 = math.min(v387, 0) / 0.45
            v381.go = v384 + v386 * (1 - math.exp(v388))
            local v389 = v_u_2
            local v390
            if p380 < v_u_370 then
                local v391 = p_u_364
                v390 = v391.y + 2.6 + (v391.vy * p380 - p380 * 98.1 * p380)
            else
                v390 = 0.75 + v_u_372(p380)
            end
            v389.h = v390
            local v392 = v_u_2
            local v393 = v_u_370 - 0.2
            local v394 = v_u_370
            local v395 = math.max(v393, 0)
            local v396 = (p380 - v395) / (v394 - v395)
            local v397 = math.clamp(v396, 0, 1)
            v392.pitch = -1.5707963267948966 * (v397 * v397 * (3 - v397 * 2))
            local v398 = v_u_2
            local v399 = p_u_364.side * v_u_374 * 2 * 3.141592653589793
            local v400 = v_u_370 - 0.05
            local v401 = v_u_371 + 0.1
            local v402 = math.max(v400, 0)
            local v403 = (p380 - v402) / (v401 - v402)
            local v404 = math.clamp(v403, 0, 1)
            v398.turn = v399 * (v404 * v404 * (3 - v404 * 2))
            v_u_2.clip = "Splat"
        end
    end,
    ["swim"] = function(p_u_405) -- name: swim
        -- upvalues: (copy) v_u_41, (copy) v_u_2
        local v_u_406, v_u_407, v_u_408 = v_u_41(p_u_405, 0.6, 0)
        return function(p409)
            -- upvalues: (copy) v_u_406, (copy) v_u_407, (ref) v_u_2, (copy) p_u_405, (copy) v_u_408
            local v410 = v_u_406
            local v411 = v_u_407
            local v412 = math.max(v410, 0)
            local v413 = (p409 - v412) / (v411 - v412)
            local v414 = math.clamp(v413, 0, 1)
            local v415 = v414 * v414 * (3 - v414 * 2)
            local v416 = v_u_2
            local v417 = p_u_405.speed * 0.15
            local v418 = -p409 / 0.15
            v416.go = v417 * (1 - math.exp(v418)) + v415 * 5
            local v419 = v_u_2
            local v420 = v_u_408(p409)
            local v421 = 12.566370614359172 * v415
            v419.h = v420 + math.sin(v421) * 0.35
            local v422 = v_u_2
            local v423 = math.max(0, 0)
            local v424 = (p409 - v423) / (0.14 - v423)
            local v425 = math.clamp(v424, 0, 1)
            v422.pitch = v425 * v425 * (3 - v425 * 2) * -1.4
            local v426 = v_u_2
            local v427 = 18.84955592153876 * v415
            v426.roll = math.sin(v427) * 0.35
            v_u_2.clip = "Flail"
        end
    end,
    ["ball"] = function(p_u_428) -- name: ball
        -- upvalues: (copy) v_u_14, (copy) v_u_2
        local v429 = v_u_14
        local v430 = p_u_428.vy
        local v431 = p_u_428.vy * p_u_428.vy
        local v432 = p_u_428.y + 2.6 - 1.95
        local v433 = v431 + math.max(v432, 0) * 392.4
        local v_u_434, v_u_435, v_u_436 = v429(p_u_428, (v430 + math.sqrt(v433)) / 196.2, 38, 0.68, 0.93)
        local v_u_437 = p_u_428.events[1].t
        local v438 = p_u_428.events
        table.insert(v438, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_434
        })
        local v439 = v_u_434 + 0.03
        local v440 = p_u_428.events
        table.insert(v440, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v439
        })
        local v441 = v_u_434 + 0.12
        local v442 = p_u_428.events
        table.insert(v442, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v441
        })
        return function(p443)
            -- upvalues: (ref) v_u_2, (copy) p_u_428, (copy) v_u_437, (copy) v_u_436, (copy) v_u_435, (copy) v_u_434
            local v444 = v_u_2
            local v445 = p_u_428
            local v446 = v_u_437
            local v447 = v445.speed * math.min(p443, v446)
            local v448 = v445.speed / 16
            local v449 = (math.min(v448, 1) * 0.6 + 0.4) * 20 * 0.7
            local v450 = v446 - p443
            local v451 = math.min(v450, 0) / 0.7
            v444.go = v447 + v449 * (1 - math.exp(v451))
            local v452 = v_u_2
            local v453
            if p443 < v_u_437 then
                local v454 = p_u_428
                v453 = v454.y + 2.6 + (v454.vy * p443 - p443 * 98.1 * p443)
            else
                v453 = 1.95 + v_u_436(p443)
            end
            v452.h = v453
            local v455 = v_u_2
            local v456 = -(2 * v_u_435 - 0.5) * 3.141592653589793
            local v457 = v_u_434
            local v458 = math.max(0, 0)
            local v459 = (p443 - v458) / (v457 - v458)
            local v460 = math.clamp(v459, 0, 1)
            v455.pitch = v456 * (v460 * v460 * (3 - v460 * 2))
            local v461 = v_u_2
            local v462 = math.max(0, 0)
            local v463 = (p443 - v462) / (0.1 - v462)
            local v464 = math.clamp(v463, 0, 1)
            local v465 = v464 * v464 * (3 - v464 * 2)
            local v466 = v_u_434 - 0.1
            local v467 = v_u_434 + 0.04
            local v468 = math.max(v466, 0)
            local v469 = (p443 - v468) / (v467 - v468)
            local v470 = math.clamp(v469, 0, 1)
            v461.tuck = v465 - v470 * v470 * (3 - v470 * 2)
            v_u_2.clip = p443 < v_u_434 - 0.08 and "Ball" or "Splat"
        end
    end,
    ["brakes"] = function(p_u_471) -- name: brakes
        -- upvalues: (copy) v_u_2
        local v472 = p_u_471.vy
        local v473 = p_u_471.vy * p_u_471.vy
        local v474 = p_u_471.y + 2.6 - 2.6
        local v475 = v473 + math.max(v474, 0) * 392.4
        local v_u_476 = (v472 + math.sqrt(v475)) / 196.2
        local v_u_477 = v_u_476 + 0.66
        local v478 = p_u_471.events
        table.insert(v478, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v_u_476
        })
        local v479 = v_u_476 + 0.14
        local v480 = p_u_471.events
        table.insert(v480, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v479
        })
        local v481 = v_u_476 + 0.28
        local v482 = p_u_471.events
        table.insert(v482, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v481
        })
        local v483 = p_u_471.events
        table.insert(v483, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_477
        })
        local v484 = v_u_477 + 0.12
        local v485 = p_u_471.events
        table.insert(v485, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v484
        })
        return function(p486)
            -- upvalues: (copy) v_u_477, (ref) v_u_2, (copy) v_u_476, (copy) p_u_471
            local v487 = (p486 - v_u_477 + 0.2) / 0.2
            local v488 = math.clamp(v487, 0, 1)
            local v489 = v_u_2
            local v490 = v_u_476 + 0.1
            local v491 = math.max(0, 0)
            local v492 = (p486 - v491) / (v490 - v491)
            local v493 = math.clamp(v492, 0, 1)
            local v494 = v493 * v493 * (3 - v493 * 2) * 0.5
            local v495 = v_u_477 - 0.32
            local v496 = v_u_477 - 0.12
            local v497 = math.max(v495, 0)
            local v498 = (p486 - v497) / (v496 - v497)
            local v499 = math.clamp(v498, 0, 1)
            v489.pitch = v494 * (1 - v499 * v499 * (3 - v499 * 2)) - 1.5707963267948966 * v488 * v488
            local v500 = v_u_2
            local v501 = p_u_471
            local v502 = v_u_476
            local v503 = v501.speed * math.min(p486, v502)
            local v504 = v501.speed / 16
            local v505 = (math.min(v504, 1) * 0.6 + 0.4) * 48 * 0.2
            local v506 = v502 - p486
            local v507 = math.min(v506, 0) / 0.2
            local v508 = v503 + v505 * (1 - math.exp(v507))
            local v509 = 1.5707963267948966 * v488 * v488
            v500.go = v508 + math.sin(v509) * 2.6
            local v510 = v_u_2
            local v511
            if p486 < v_u_477 then
                local v512 = p_u_471
                v511 = v512.y + 2.6 + (v512.vy * p486 - p486 * 98.1 * p486)
            else
                local v513 = p486 - v_u_477
                v511 = v513 * 14 - v513 * 98.1 * v513 + 0.75
            end
            v510.h = v511
            v_u_2.clip = p486 < v_u_477 - 0.1 and "Flail" or "Splat"
        end
    end,
    ["rocket"] = function(p_u_514) -- name: rocket
        -- upvalues: (copy) v_u_2
        local v515 = p_u_514.vy
        local v516 = p_u_514.vy * p_u_514.vy
        local v517 = p_u_514.y + 2.6 - 2.6
        local v518 = v516 + math.max(v517, 0) * 392.4
        local v_u_519 = (v515 + math.sqrt(v518)) / 196.2
        local v_u_520 = v_u_519 + 0.42
        local v521 = p_u_514.events
        table.insert(v521, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_519
        })
        local v522 = v_u_519 + 0.03
        local v523 = p_u_514.events
        table.insert(v523, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v522
        })
        local v524 = p_u_514.events
        table.insert(v524, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v_u_520
        })
        p_u_514.gone = v_u_520
        return function(p525)
            -- upvalues: (ref) v_u_2, (copy) p_u_514, (copy) v_u_519, (copy) v_u_520
            local v526 = v_u_2
            local v527 = p_u_514
            local v528 = v_u_519
            local v529 = v527.speed * math.min(p525, v528)
            local v530 = v527.speed / 16
            local v531 = (math.min(v530, 1) * 0.6 + 0.4) * 8 * 0.5
            local v532 = v528 - p525
            local v533 = math.min(v532, 0) / 0.5
            v526.go = v529 + v531 * (1 - math.exp(v533))
            local v534 = v_u_2
            local v535
            if p525 < v_u_519 then
                local v536 = p_u_514
                v535 = v536.y + 2.6 + (v536.vy * p525 - p525 * 98.1 * p525)
            else
                local v537 = p525 - v_u_519
                v535 = v537 * 80 - v537 * 98.1 * v537 + 2.6
            end
            v534.h = v535
            local v538 = v_u_2
            local v539 = p_u_514.side * 3 * 3.141592653589793
            local v540 = v_u_519
            local v541 = v_u_520 + 0.08
            local v542 = math.max(v540, 0)
            local v543 = (p525 - v542) / (v541 - v542)
            local v544 = math.clamp(v543, 0, 1)
            v538.turn = v539 * (v544 * v544 * (3 - v544 * 2))
            v_u_2.clip = p525 < v_u_519 + 0.05 and "FallLoop" or "Reach"
        end
    end,
    ["back"] = function(p_u_545) -- name: back
        -- upvalues: (copy) v_u_41, (copy) v_u_2
        local v_u_546, v_u_547, v_u_548 = v_u_41(p_u_545, 0.66, 0)
        return function(p549)
            -- upvalues: (ref) v_u_2, (copy) p_u_545, (copy) v_u_546, (copy) v_u_547, (copy) v_u_548
            local v550 = v_u_2
            local v551 = p_u_545.speed * 0.15
            local v552 = -p549 / 0.15
            local v553 = v551 * (1 - math.exp(v552))
            local v554 = v_u_546 + 0.1
            local v555 = v_u_547
            local v556 = math.max(v554, 0)
            local v557 = (p549 - v556) / (v555 - v556)
            local v558 = math.clamp(v557, 0, 1)
            v550.go = v553 - v558 * v558 * (3 - v558 * 2) * 6
            v_u_2.h = v_u_548(p549)
            local v559 = v_u_2
            local v560 = p_u_545.side * 3.141592653589793
            local v561 = v_u_546
            local v562 = v_u_546 + 0.18
            local v563 = math.max(v561, 0)
            local v564 = (p549 - v563) / (v562 - v563)
            local v565 = math.clamp(v564, 0, 1)
            v559.turn = v560 * (v565 * v565 * (3 - v565 * 2))
            v_u_2.clip = p549 < v_u_546 and "FallLoop" or (p549 < v_u_547 and "Sprint" or "Flail")
        end
    end,
    ["wheel"] = function(p_u_566) -- name: wheel
        -- upvalues: (copy) v_u_2
        local v567 = p_u_566.vy
        local v568 = p_u_566.vy * p_u_566.vy
        local v569 = p_u_566.y + 2.6 - 2.6
        local v570 = v568 + math.max(v569, 0) * 392.4
        local v_u_571 = (v567 + math.sqrt(v570)) / 196.2
        local v_u_572 = math.max(v_u_571, 0.05) + 0.62
        local v573 = p_u_566.events
        table.insert(v573, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_571
        })
        local v574 = v_u_571 + 0.31
        local v575 = p_u_566.events
        table.insert(v575, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v574
        })
        local v576 = v_u_572 + 0.1
        local v577 = p_u_566.events
        table.insert(v577, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v576
        })
        return function(p578)
            -- upvalues: (ref) v_u_2, (copy) p_u_566, (copy) v_u_571, (copy) v_u_572
            local v579 = v_u_2
            local v580 = p_u_566
            local v581 = v_u_571
            local v582 = v580.speed * math.min(p578, v581)
            local v583 = v580.speed / 16
            local v584 = (math.min(v583, 1) * 0.6 + 0.4) * 30 * 0.45
            local v585 = v581 - p578
            local v586 = math.min(v585, 0) / 0.45
            v579.go = v582 + v584 * (1 - math.exp(v586))
            local v587 = v_u_2
            local v588 = p_u_566.side * 1.5707963267948966
            local v589 = math.max(0, 0)
            local v590 = (p578 - v589) / (0.14 - v589)
            local v591 = math.clamp(v590, 0, 1)
            v587.turn = v588 * (v591 * v591 * (3 - v591 * 2))
            local v592 = v_u_2
            local v593 = -p_u_566.side * 4 * 3.141592653589793
            local v594 = v_u_572
            local v595 = math.max(0.02, 0)
            local v596 = (p578 - v595) / (v594 - v595)
            local v597 = math.clamp(v596, 0, 1)
            v592.roll = v593 * (v597 * v597 * (3 - v597 * 2))
            local v598 = v_u_2
            local v599 = p_u_566
            local v600 = v599.y + 2.6 + (v599.vy * p578 - p578 * 98.1 * p578)
            local v601 = v_u_2.roll / 2
            local v602 = math.sin(v601) ^ 2 * 1.1 + 2.6
            v598.h = math.max(v600, v602)
            v_u_2.clip = p578 < v_u_572 - 0.06 and "Splat" or "Dizzy"
        end
    end,
    ["log"] = function(p_u_603) -- name: log
        -- upvalues: (copy) v_u_2
        local v604 = p_u_603.vy
        local v605 = p_u_603.vy * p_u_603.vy
        local v606 = p_u_603.y + 2.6 - 2
        local v607 = v605 + math.max(v606, 0) * 392.4
        local v608 = (v604 + math.sqrt(v607)) / 196.2
        local v_u_609 = math.max(v608, 0.1)
        local v_u_610 = v_u_609 + 0.66
        local v611 = p_u_603.events
        table.insert(v611, {
            ["t"] = nil,
            ["kind"] = "splat",
            ["t"] = v_u_609
        })
        local v612 = v_u_609 + 0.15
        local v613 = p_u_603.events
        table.insert(v613, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v612
        })
        local v614 = v_u_609 + 0.4
        local v615 = p_u_603.events
        table.insert(v615, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v614
        })
        local v616 = v_u_610 + 0.05
        local v617 = p_u_603.events
        table.insert(v617, {
            ["t"] = nil,
            ["kind"] = "stars",
            ["t"] = v616
        })
        return function(p618)
            -- upvalues: (ref) v_u_2, (copy) p_u_603, (copy) v_u_609, (copy) v_u_610
            local v619 = v_u_2
            local v620 = p_u_603
            local v621 = v_u_609
            local v622 = v620.speed * math.min(p618, v621)
            local v623 = v620.speed / 16
            local v624 = (math.min(v623, 1) * 0.6 + 0.4) * 36 * 0.33
            local v625 = v621 - p618
            local v626 = math.min(v625, 0) / 0.33
            v619.go = v622 + v624 * (1 - math.exp(v626))
            local v627 = p_u_603
            v_u_2.h = v627.y + 2.6 + (v627.vy * p618 - p618 * 98.1 * p618)
            local v628 = v_u_2
            local v629 = p_u_603.side * 1.5707963267948966
            local v630 = v_u_609 - 0.2
            local v631 = v_u_609
            local v632 = math.max(v630, 0)
            local v633 = (p618 - v632) / (v631 - v632)
            local v634 = math.clamp(v633, 0, 1)
            v628.roll = v629 * (v634 * v634 * (3 - v634 * 2))
            local v635 = v_u_2
            local v636 = v_u_609 - 0.05
            local v637 = v_u_610
            local v638 = math.max(v636, 0)
            local v639 = (p618 - v638) / (v637 - v638)
            local v640 = math.clamp(v639, 0, 1)
            v635.pitch = -14.137166941154069 * (v640 * v640 * (3 - v640 * 2))
            v_u_2.clip = "Reach"
        end
    end,
    ["propeller"] = function(p_u_641) -- name: propeller
        -- upvalues: (copy) v_u_2
        local v642 = p_u_641.vy
        local v643 = p_u_641.vy * p_u_641.vy
        local v644 = p_u_641.y + 2.6 - 2.6
        local v645 = v643 + math.max(v644, 0) * 392.4
        local v_u_646 = (v642 + math.sqrt(v645)) / 196.2
        local v647 = v_u_646 + 0.68
        local v648 = p_u_641.events
        table.insert(v648, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_646
        })
        local v649 = v_u_646 + 0.25
        local v650 = p_u_641.events
        table.insert(v650, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v649
        })
        local v651 = p_u_641.events
        table.insert(v651, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v647
        })
        p_u_641.gone = v647
        return function(p652)
            -- upvalues: (copy) v_u_646, (ref) v_u_2, (copy) p_u_641
            local v653 = p652 - v_u_646
            local v654 = math.max(v653, 0)
            local v655 = v_u_2
            local v656 = p_u_641
            local v657 = v_u_646
            local v658 = v656.speed * math.min(p652, v657)
            local v659 = v656.speed / 16
            local v660 = (math.min(v659, 1) * 0.6 + 0.4) * 10 * 0.3
            local v661 = v657 - p652
            local v662 = math.min(v661, 0) / 0.3
            v655.go = v658 + v660 * (1 - math.exp(v662))
            local v663 = v_u_2
            local v664
            if p652 < v_u_646 then
                local v665 = p_u_641
                v664 = v665.y + 2.6 + (v665.vy * p652 - p652 * 98.1 * p652)
            else
                v664 = v654 * 14 * v654 * v654 / 0.68 + 2.6
            end
            v663.h = v664
            v_u_2.turn = p_u_641.side * 24 * v654 * v654
            local v666 = v_u_2
            local v667 = v654 * 14
            v666.roll = math.sin(v667) * 0.18
            v_u_2.clip = "Splat"
        end
    end,
    ["balance"] = function(p_u_668) -- name: balance
        -- upvalues: (copy) v_u_41, (copy) v_u_2
        local v_u_669, v_u_670, v_u_671 = v_u_41(p_u_668, 0.64, 0)
        return function(p672)
            -- upvalues: (copy) v_u_669, (copy) v_u_670, (ref) v_u_2, (copy) p_u_668, (copy) v_u_671
            local v673 = v_u_669
            local v674 = v_u_670 - 0.06
            local v675 = math.max(v673, 0)
            local v676 = (p672 - v675) / (v674 - v675)
            local v677 = math.clamp(v676, 0, 1)
            local v678 = v677 * v677 * (3 - v677 * 2)
            local v679 = v_u_2
            local v680 = p_u_668.speed * 0.15
            local v681 = -p672 / 0.15
            v679.go = v680 * (1 - math.exp(v681))
            v_u_2.h = v_u_671(p672)
            local v682 = v_u_2
            local v683 = p_u_668.side
            local v684 = v678 * 0.55
            local v685 = 12.566370614359172 * v678
            local v686 = v684 * math.sin(v685)
            local v687 = v_u_670 - 0.1
            local v688 = v_u_670 + 0.14
            local v689 = math.max(v687, 0)
            local v690 = (p672 - v689) / (v688 - v689)
            local v691 = math.clamp(v690, 0, 1)
            v682.roll = v683 * (v686 + v691 * v691 * (3 - v691 * 2) * 1.9)
            v_u_2.clip = "Flail"
        end
    end,
    ["fly"] = function(p_u_692) -- name: fly
        -- upvalues: (copy) v_u_2
        local v693 = p_u_692.events
        table.insert(v693, {
            ["t"] = 0.02,
            ["kind"] = "stars"
        })
        local v694 = p_u_692.events
        table.insert(v694, {
            ["t"] = 0.68,
            ["kind"] = "burst"
        })
        p_u_692.gone = 0.68
        return function(p695)
            -- upvalues: (ref) v_u_2, (copy) p_u_692
            v_u_2.go = -17 * p695
            v_u_2.h = p_u_692.y + 2.6 + (p695 * 74 - p695 * 98.1 * p695)
            local v696 = v_u_2
            local v697 = math.max(0, 0)
            local v698 = (p695 - v697) / (0.7 - v697)
            local v699 = math.clamp(v698, 0, 1)
            v696.pitch = 12.566370614359172 * (v699 * v699 * (3 - v699 * 2))
            local v700 = v_u_2
            local v701 = 0.5 * p_u_692.side
            local v702 = math.max(0, 0)
            local v703 = (p695 - v702) / (0.3 - v702)
            local v704 = math.clamp(v703, 0, 1)
            v700.roll = v701 * (v704 * v704 * (3 - v704 * 2))
            v_u_2.clip = "Flail"
        end
    end,
    ["pop"] = function(p_u_705) -- name: pop
        -- upvalues: (copy) v_u_2
        local v706 = p_u_705.events
        table.insert(v706, {
            ["t"] = 0.34,
            ["kind"] = "burst"
        })
        p_u_705.gone = 0.34
        return function(p707)
            -- upvalues: (ref) v_u_2, (copy) p_u_705
            v_u_2.h = p_u_705.y + 2.6 + 8 * p707 * p707
            local v708 = v_u_2
            local v709 = math.max(0, 0)
            local v710 = (p707 - v709) / (0.15 - v709)
            local v711 = math.clamp(v710, 0, 1)
            local v712 = v711 * v711 * (3 - v711 * 2) * 0.24
            local v713 = p707 * 60
            v708.roll = v712 * math.sin(v713)
            v_u_2.clip = "Flail"
        end
    end,
    ["hot"] = function(p_u_714) -- name: hot
        -- upvalues: (copy) v_u_14, (copy) v_u_2
        local v_u_715, _, v_u_716 = v_u_14(p_u_714, 0, 24, 1, 0.5)
        local v717 = p_u_714.events
        table.insert(v717, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_715
        })
        local v718 = v_u_715 + 0.02
        local v719 = p_u_714.events
        table.insert(v719, {
            ["t"] = nil,
            ["kind"] = "dust",
            ["t"] = v718
        })
        local v720 = v_u_715 + 0.32
        local v721 = p_u_714.events
        table.insert(v721, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v720
        })
        p_u_714.gone = v720
        return function(p722)
            -- upvalues: (ref) v_u_2, (copy) v_u_715, (copy) p_u_714, (copy) v_u_716
            local v723 = v_u_715
            v_u_2.go = math.min(p722, v723) * -8
            local v724 = v_u_2
            local v725 = p_u_714.y + 2.6
            local v726
            if p722 < v_u_715 then
                v726 = v_u_716(p722)
            else
                local v727 = p722 - v_u_715
                v726 = v727 * 66 - v727 * 98.1 * v727
            end
            v724.h = v725 + v726
            local v728 = v_u_2
            local v729 = p_u_714.side * 0.6
            local v730 = v_u_715
            local v731 = math.max(0, 0)
            local v732 = (p722 - v731) / (v730 - v731)
            local v733 = math.clamp(v732, 0, 1)
            local v734 = 6.283185307179586 * (v733 * v733 * (3 - v733 * 2))
            v728.turn = v729 * math.sin(v734)
            local v735 = v_u_2
            local v736 = v_u_715
            local v737 = v_u_715 + 0.15
            local v738 = math.max(v736, 0)
            local v739 = (p722 - v738) / (v737 - v738)
            local v740 = math.clamp(v739, 0, 1)
            v735.pitch = v740 * v740 * (3 - v740 * 2) * 0.3
            v_u_2.clip = p722 < v_u_715 and "Sprint" or "Reach"
        end
    end,
    ["balloon"] = function(p_u_741) -- name: balloon
        -- upvalues: (copy) v_u_2
        local v742 = p_u_741.events
        table.insert(v742, {
            ["t"] = 0.02,
            ["kind"] = "dust"
        })
        local v743 = p_u_741.events
        table.insert(v743, {
            ["t"] = 0.25,
            ["kind"] = "dust"
        })
        local v744 = p_u_741.events
        table.insert(v744, {
            ["t"] = 0.5,
            ["kind"] = "dust"
        })
        local v745 = p_u_741.events
        table.insert(v745, {
            ["t"] = 0.82,
            ["kind"] = "burst"
        })
        p_u_741.gone = 0.82
        return function(p746)
            -- upvalues: (ref) v_u_2, (copy) p_u_741
            local v747 = math.max(0, 0)
            local v748 = (p746 - v747) / (0.4 - v747)
            local v749 = math.clamp(v748, 0, 1)
            local v750 = v749 * v749 * (3 - v749 * 2) * 3.2
            local v751 = 16 * p746
            local v752 = v_u_2
            local v753 = v_u_2
            local v754 = v750 * math.sin(v751)
            local v755 = p_u_741.side * v750 * math.cos(v751)
            v752.go = v754
            v753.side = v755
            v_u_2.h = p_u_741.y + 2.6 + 4 * p746 + 10 * p746 * p746
            v_u_2.turn = p_u_741.side * v751
            local v756 = v_u_2
            local v757 = math.max(0, 0)
            local v758 = (p746 - v757) / (0.16 - v757)
            local v759 = math.clamp(v758, 0, 1)
            v756.pitch = v759 * v759 * (3 - v759 * 2) * -1.35
            v_u_2.clip = "Reach"
        end
    end,
    ["think"] = function(p_u_760) -- name: think
        -- upvalues: (copy) v_u_2
        local v761 = p_u_760.events
        table.insert(v761, {
            ["t"] = 0.7,
            ["kind"] = "bounce"
        })
        local v762 = p_u_760.events
        table.insert(v762, {
            ["t"] = 0.82,
            ["kind"] = "dust"
        })
        local v763 = p_u_760.events
        table.insert(v763, {
            ["t"] = 0.82,
            ["kind"] = "stars"
        })
        p_u_760.gone = 0.82
        return function(p764)
            -- upvalues: (ref) v_u_2, (copy) p_u_760
            local v765 = v_u_2
            local v766 = p_u_760.y + 2.6
            local v767
            if p764 > 0.7 then
                local v768 = p764 - 0.7
                v767 = v768 * 22 - v768 * 98.1 * v768
            else
                v767 = 0
            end
            v765.h = v766 + v767
            local v769 = v_u_2
            local v770 = p_u_760.side * 0.6
            local v771 = math.max(0, 0)
            local v772 = (p764 - v771) / (0.7 - v771)
            local v773 = math.clamp(v772, 0, 1)
            local v774 = 6.283185307179586 * (v773 * v773 * (3 - v773 * 2))
            v769.turn = v770 * math.sin(v774)
            v_u_2.clip = p764 < 0.7 and "Think" or "JumpUp"
        end
    end,
    ["keel"] = function(p_u_775) -- name: keel
        -- upvalues: (copy) v_u_2
        local v776 = p_u_775.events
        table.insert(v776, {
            ["t"] = 0.76,
            ["kind"] = "splat"
        })
        local v777 = p_u_775.events
        table.insert(v777, {
            ["t"] = 0.8,
            ["kind"] = "dust"
        })
        local v778 = p_u_775.events
        table.insert(v778, {
            ["t"] = 0.95,
            ["kind"] = "stars"
        })
        return function(p779)
            -- upvalues: (ref) v_u_2, (copy) p_u_775
            local v780 = (p779 - 0.48) / 0.28
            local v781 = math.clamp(v780, 0, 1)
            v_u_2.pitch = 1.5707963267948966 * v781 * v781
            local v782 = v_u_2
            local v783 = v_u_2.pitch
            v782.go = math.sin(v783) * -2.6
            local v784 = v_u_2
            local v785
            if p779 > 0.76 then
                local v786 = p_u_775.y + 0.75
                local v787 = p779 - 0.76
                v785 = v786 + (v787 * 15 - v787 * 98.1 * v787)
            else
                v785 = 0
            end
            v784.h = v785
            v_u_2.clip = p779 < 0.76 and "Facepalm" or "Splat"
        end
    end,
    ["circles"] = function(p_u_788) -- name: circles
        -- upvalues: (copy) v_u_2
        local v789 = p_u_788.events
        table.insert(v789, {
            ["t"] = 0.3,
            ["kind"] = "dust"
        })
        local v790 = p_u_788.events
        table.insert(v790, {
            ["t"] = 0.5,
            ["kind"] = "dust"
        })
        local v791 = p_u_788.events
        table.insert(v791, {
            ["t"] = 0.7,
            ["kind"] = "dust"
        })
        local v792 = p_u_788.events
        table.insert(v792, {
            ["t"] = 0.88,
            ["kind"] = "burst"
        })
        p_u_788.gone = 0.88
        return function(p793)
            -- upvalues: (ref) v_u_2, (copy) p_u_788
            local v794 = math.max(0, 0)
            local v795 = (p793 - v794) / (0.35 - v794)
            local v796 = math.clamp(v795, 0, 1)
            local v797 = v796 * v796 * (3 - v796 * 2) * 1.7
            local v798 = 13 * p793 * p793
            local v799 = v_u_2
            local v800 = v_u_2
            local v801 = v797 * math.sin(v798)
            local v802 = p_u_788.side * v797 * math.cos(v798)
            v799.go = v801
            v800.side = v802
            v_u_2.turn = p_u_788.side * v798
            local v803 = v_u_2
            local v804 = p_u_788.side * 0.35
            local v805 = math.max(0.1, 0)
            local v806 = (p793 - v805) / (0.8 - v805)
            local v807 = math.clamp(v806, 0, 1)
            v803.roll = v804 * (v807 * v807 * (3 - v807 * 2))
            v_u_2.clip = "Sprint"
        end
    end,
    ["crash"] = function(p_u_808) -- name: crash
        -- upvalues: (copy) v_u_2
        local v809 = p_u_808.vy
        local v810 = p_u_808.vy * p_u_808.vy
        local v811 = p_u_808.y + 2.6 - 1.5
        local v812 = v810 + math.max(v811, 0) * 392.4
        local v813 = (v809 + math.sqrt(v812)) / 196.2
        local v814 = math.min(v813, 0.6)
        local v815 = p_u_808.events
        table.insert(v815, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v814
        })
        p_u_808.gone = v814
        return function(p816)
            -- upvalues: (ref) v_u_2, (copy) p_u_808
            v_u_2.go = p_u_808.speed * p816
            local v817 = p_u_808
            v_u_2.h = v817.y + 2.6 + (v817.vy * p816 - p816 * 98.1 * p816)
            if p_u_808.cause == "late" then
                v_u_2.pitch = -14 * p816
                v_u_2.clip = "Flail"
                return
            elseif p_u_808.cause == "short" then
                local v818 = v_u_2
                local v819 = math.max(0, 0)
                local v820 = (p816 - v819) / (0.2 - v819)
                local v821 = math.clamp(v820, 0, 1)
                v818.pitch = v821 * v821 * (3 - v821 * 2) * -1.3
                v_u_2.clip = "Reach"
                return
            elseif p_u_808.cause == "over" then
                v_u_2.pitch = -18 * p816
                local v822 = v_u_2
                local v823 = math.max(0, 0)
                local v824 = (p816 - v823) / (0.1 - v823)
                local v825 = math.clamp(v824, 0, 1)
                v822.tuck = v825 * v825 * (3 - v825 * 2)
                v_u_2.clip = "Ball"
                return
            elseif p_u_808.cause == "side" then
                local v826 = v_u_2
                local v827 = p_u_808.side * 1.5707963267948966
                local v828 = math.max(0, 0)
                local v829 = (p816 - v828) / (0.14 - v828)
                local v830 = math.clamp(v829, 0, 1)
                v826.turn = v827 * (v830 * v830 * (3 - v830 * 2))
                v_u_2.roll = -p_u_808.side * 15 * p816
                v_u_2.clip = "Splat"
            else
                v_u_2.clip = p816 < 0.25 and "Sprint" or "Flail"
            end
        end
    end,
    ["trampoline"] = function(p_u_831) -- name: trampoline
        -- upvalues: (copy) v_u_2
        local v832 = p_u_831.y + 2.6 - 7
        local v833 = p_u_831.vy
        local v834 = p_u_831.vy * p_u_831.vy
        local v835 = p_u_831.y + 2.6 - v832
        local v836 = v834 + math.max(v835, 0) * 392.4
        local v_u_837 = (v833 + math.sqrt(v836)) / 196.2
        local v_u_838 = v_u_837 + 0.42
        local v839 = p_u_831.events
        table.insert(v839, {
            ["t"] = nil,
            ["kind"] = "bounce",
            ["t"] = v_u_837
        })
        local v840 = p_u_831.events
        table.insert(v840, {
            ["t"] = nil,
            ["kind"] = "burst",
            ["t"] = v_u_838
        })
        p_u_831.gone = v_u_838
        return function(p841)
            -- upvalues: (ref) v_u_2, (copy) p_u_831, (copy) v_u_837, (copy) v_u_838
            local v842 = v_u_2
            local v843 = p_u_831.speed * 0.15
            local v844 = -p841 / 0.15
            v842.go = v843 * (1 - math.exp(v844))
            local v845 = v_u_2
            local v846
            if p841 < v_u_837 then
                local v847 = p_u_831
                v846 = v847.y + 2.6 + (v847.vy * p841 - p841 * 98.1 * p841)
            else
                local v848 = p_u_831.y + 2.6 - 7
                local v849 = p841 - v_u_837
                v846 = v848 + (v849 * 76 - v849 * 98.1 * v849)
            end
            v845.h = v846
            local v850 = v_u_2
            local v851 = v_u_837
            local v852 = v_u_838
            local v853 = math.max(v851, 0)
            local v854 = (p841 - v853) / (v852 - v853)
            local v855 = math.clamp(v854, 0, 1)
            v850.pitch = 6.283185307179586 * (v855 * v855 * (3 - v855 * 2))
            v_u_2.clip = p841 < v_u_837 and "FallLoop" or "Splat"
        end
    end
}
local v_u_857 = {
    ["nojump"] = {
        "flop",
        "plank",
        "slide",
        "hang"
    },
    ["late"] = {
        "stick",
        "tumble",
        "swan",
        "climb"
    },
    ["short"] = {
        "penguin",
        "proud",
        "skip",
        "swim"
    },
    ["over"] = {
        "ball",
        "brakes",
        "rocket",
        "back"
    },
    ["side"] = {
        "wheel",
        "log",
        "propeller",
        "balance"
    },
    ["hit"] = {
        "fly",
        "pop",
        "hot",
        "balloon"
    },
    ["stuck"] = { "think", "keel", "circles" }
}
v1.GAGS = v_u_857
function v1.new(p858, p859, p860, p861, p862, p863, p864, p865, p866, p867) -- name: new
    -- upvalues: (copy) v_u_857, (copy) v_u_856
    local v868 = v_u_857[p858] or v_u_857.stuck
    local v869 = v868 == v_u_857.hit and true or v868 == v_u_857.stuck
    local v870 = p859 * 12.9898
    local v871 = math.sin(v870) * 43758.5453 % 1
    local v872 = p863 * p863 + p865 * p865
    local v873 = math.sqrt(v872)
    local v874 = p863 / v873
    local v875 = p865 / v873
    if v873 < 1 then
        local v876 = p866 * p866 + p867 * p867
        local v877 = math.sqrt(v876)
        v874 = v877 <= 0 and 0 or p866 / v877
        if v877 > 0 then
            v875 = p867 / v877
        else
            v875 = -1
        end
    end
    local v878 = {
        ["name"] = nil,
        ["events"] = nil,
        ["length"] = 0,
        ["gone"] = (1 / 0),
        ["x"] = nil,
        ["y"] = nil,
        ["z"] = nil,
        ["vy"] = nil,
        ["vx"] = nil,
        ["vz"] = nil,
        ["dx"] = nil,
        ["dz"] = nil,
        ["speed"] = nil,
        ["yaw"] = nil,
        ["floor"] = nil,
        ["cause"] = nil,
        ["side"] = nil,
        ["pose"] = nil,
        ["name"] = v868[p859 % #v868 + 1],
        ["events"] = {},
        ["x"] = p860,
        ["y"] = p861,
        ["z"] = p862,
        ["vy"] = p864,
        ["vx"] = p863,
        ["vz"] = p865,
        ["dx"] = v874,
        ["dz"] = v875,
        ["speed"] = v873
    }
    local v879 = -p866
    local v880 = -p867
    v878.yaw = math.atan2(v879, v880)
    v878.floor = not v869 and 0 or p861
    v878.cause = p858
    v878.side = v871 * 8 % 1 < 0.5 and -1 or 1
    function v878.pose() -- name: pose end
    if p858 == "hit" then
        local v881 = -v874 * 10
        local v882 = -v875 * 10
        v878.vx = v881
        v878.vz = v882
    end
    v878.pose = v_u_856[v878.name](v878)
    if v878.events[#v878.events].t > 1.08 then
        v878.events = {}
        v878.gone = (1 / 0)
        local v883 = v878.vy
        local v884 = v878.vy * v878.vy
        local v885 = v878.y + 2.6 - 2.6
        local v886 = v884 + math.max(v885, 0) * 392.4
        v878.name = ((v883 + math.sqrt(v886)) / 196.2 < 0.5 or v871 > 0.75) and "crash" or (v871 > 0.4 and "trampoline" or v868[#v868])
        v878.pose = v_u_856[v878.name](v878)
    end
    local v887 = v878.events[#v878.events].t + 0.15
    v878.length = math.clamp(v887, 0.7, 1.1)
    return v878
end
function v1.at(p888, p889) -- name: at
    -- upvalues: (copy) v_u_2
    local v890 = p888.length
    local v891 = math.clamp(p889, 0, v890)
    local v892 = v_u_2
    local v893 = v_u_2
    local v894 = v_u_2
    local v895 = v_u_2
    local v896 = v_u_2
    local v897 = v_u_2
    v_u_2.go = 0
    v892.side = 0
    v893.h = 0
    v894.pitch = 0
    v895.turn = 0
    v896.roll = 0
    v897.tuck = 0
    p888.pose(v891)
    local v898 = v_u_2.roll
    local v899 = math.sin(v898)
    local v900 = math.abs(v899)
    local v901 = v900 * 1
    local v902 = v_u_2.roll
    local v903 = math.cos(v902)
    local v904 = v901 + math.abs(v903) * 2.6
    local v905 = v900 * 2
    local v906 = math.max(v904, v905)
    local v907 = v_u_2.pitch
    local v908 = math.cos(v907)
    local v909 = v906 * math.abs(v908)
    local v910 = v_u_2.pitch
    local v911 = math.sin(v910)
    local v912 = v909 + math.abs(v911) * 0.75
    local v913 = v912 + (1.95 - v912) * v_u_2.tuck
    local v914 = v_u_2.h
    local v915 = p888.floor + v913
    local v916 = math.max(v914, v915)
    return p888.x + p888.dx * v_u_2.go - p888.dz * v_u_2.side, v916 - v913, p888.z + p888.dz * v_u_2.go + p888.dx * v_u_2.side, v_u_2.pitch, p888.yaw + v_u_2.turn, v_u_2.roll, v_u_2.clip, p888.gone <= v891, v916
end
return v1
