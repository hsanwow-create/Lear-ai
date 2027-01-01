require("../Sim")
local v_u_1 = require("./Make")
local v_u_2 = v_u_1.block
local v_u_3 = v_u_1.lava
local v4 = v_u_1.jump
local v5 = v_u_1.bounce
local v6 = v_u_1.wait
local function v_u_14(p7, p8, p9, p10, p11, p12, p13) -- name: disc
    -- upvalues: (copy) v_u_1
    return v_u_1.part("deco", p7, p8, p9, p10, p11, p10, p12, {
        ["shape"] = "disc",
        ["motion"] = nil,
        ["motion"] = p13
    })
end
local function v17(...) -- name: join
    local v15 = {}
    for _, v16 in { ... } do
        table.move(v16, 1, #v16, #v15 + 1, v15)
    end
    return v15
end
local function v29(p18, p19, p20, p21) -- name: flower
    -- upvalues: (copy) v_u_2, (copy) v_u_14
    local v22 = {}
    local v23 = v_u_2(p18, p19, p20, 4.4, 4.4, "yellow", {
        ["sy"] = 1.4
    })
    local v24 = v23.shape or "disc"
    v23.kind = "bouncy"
    v23.shape = v24
    v23.power = 70
    __set_list(v22, 1, {v23, v_u_14(p18, p19 - 5.6, p20, 1.4, 9, "green")})
    for v25 = 1, 5 do
        local v26 = v25 / 5 * 3.141592653589793 * 2
        local v27 = v_u_2(p18 + math.sin(v26) * 1.9, p19 - 0.25, p20 + math.cos(v26) * 1.9, 2.9, 2.9, p21, {
            ["sy"] = 0.9
        })
        local v28 = v27.shape or "disc"
        v27.kind = "bouncy"
        v27.shape = v28
        v27.power = 70
        table.insert(v22, v27)
    end
    return v22
end
local function v47(p30, p31, p32, p33, p34) -- name: hurdle
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    local v35 = {}
    for v36 = 1, p33 do
        local v37 = v_u_3
        local v38 = v36 * 3 - 1.5
        table.insert(v35, v37(0, v38, p30, p31, 1, 1, {
            ["yaw"] = p32
        }))
    end
    for v39 = -1, 1, 2 do
        local v40 = v39 * p31 / 2 * math.cos(p32)
        local v41 = p30 - v39 * p31 / 2 * math.sin(p32)
        local v42 = p33 * 3 + 1.5
        local v43 = v_u_1.part
        local v44 = v42 / 2 - 1.5
        table.insert(v35, v43("solid", v40, v44, v41, 1.8, v42, 1.8, "white", {
            ["shape"] = "disc"
        }))
        local v45 = v42 - 0.6
        local v46 = v_u_1.part("deco", v40, v45, v41, 2.6, 2.6, 2.6, p34, nil)
        v46.shape = "ball"
        table.insert(v35, v46)
    end
    return v35
end
local function v64(p48, p49, p50, p51, p52) -- name: rocket
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v53 = {}
    local v54 = v_u_2(p48, p49, p50, 2.8, 2.8, "yellow", nil)
    local v55 = v54.shape or "disc"
    v54.kind = "bouncy"
    v54.shape = v55
    v54.power = p52
    local v56 = p49 - 4
    local v57 = v_u_1.part("deco", p48, v56, p50, 3.1, 6, 3.1, "white", {
        ["shape"] = "disc",
        ["motion"] = nil
    })
    local v58 = v_u_1.part("deco", p48, p49 - 5.4, p50, 6.8, 2.6, 0.7, p51, {
        ["yaw"] = 0.7853981633974483
    })
    local v59 = v_u_1.part("deco", p48, p49 - 5.4, p50, 6.8, 2.6, 0.7, p51, {
        ["yaw"] = -0.7853981633974483
    })
    local v60 = p49 - 7.8
    local v61 = v_u_1.part("deco", p48, v60, p50, 3, 3, 3, "orange", {
        ["look"] = "neon"
    })
    v61.shape = "ball"
    local v62 = p49 - 9.5
    local v63 = v_u_1.part("deco", p48, v62, p50, 1.9, 1.9, 1.9, "yellow", {
        ["look"] = "neon"
    })
    v63.shape = "ball"
    __set_list(v53, 1, {v54, v57, v58, v59, v61, v63})
    return v53
end
local function v78(p65, p66, p67, p68, p69, p70, p71) -- name: saucer
    -- upvalues: (copy) v_u_2, (copy) v_u_14
    local v72 = {}
    local v73 = p68 - 1.2
    local v74 = v_u_2(p65, p66, p67, v73, v73, p69, {
        ["motion"] = p71
    })
    local v75 = v74.shape or "disc"
    v74.kind = "bouncy"
    v74.shape = v75
    v74.power = p70
    local v76 = v_u_2(p65, p66 - 0.6, p67, p68, p68, "grey", {
        ["sy"] = 0.8,
        ["motion"] = nil,
        ["motion"] = p71
    })
    local v77 = v76.shape or "disc"
    v76.kind = "bouncy"
    v76.shape = v77
    v76.power = p70
    __set_list(v72, 1, {v74, v76, v_u_14(p65, p66 - 1.8, p67, p68 - 1.2, 0.8, p69, p71)})
    return v72
end
local v79 = {}
local v80 = {
    ["id"] = "Bouncy",
    ["name"] = "Big Trampoline",
    ["tier"] = 0,
    ["rise"] = 0,
    ["about"] = "Too far to jump. Hop on the trampoline and fly over!",
    ["parts"] = nil,
    ["route"] = nil
}
local v81 = {}
local v82 = v_u_2(0, 0, 13.3, 9.8, 9.8, "sky", nil)
local v83 = v82.shape or "disc"
v82.kind = "bouncy"
v82.shape = v83
v82.power = 94
local v84 = v_u_1.part("deco", 0, 0.05, 13.3, 6.2, 0.1, 6.2, "white", {
    ["shape"] = "disc",
    ["motion"] = nil
})
local v85 = v_u_1.part("deco", 0, 0.12, 13.3, 2.9, 0.1, 2.9, "yellow", {
    ["shape"] = "disc",
    ["motion"] = nil
})
local v86 = v_u_2(0, -0.3, 13.3, 11.2, 11.2, "blue", {
    ["sy"] = 0.8
})
local v87 = v86.shape or "disc"
v86.kind = "bouncy"
v86.shape = v87
v86.power = 94
__set_list(v81, 1, {v82, v84, v85, v86, v_u_1.part("deco", -3.4, -2.8, 9.9, 1, 3.4, 1, "blue"), v_u_1.part("deco", 3.4, -2.8, 9.9, 1, 3.4, 1, "blue"), v_u_1.part("deco", -3.4, -2.8, 16.7, 1, 3.4, 1, "blue"), v_u_1.part("deco", 3.4, -2.8, 16.7, 1, 3.4, 1, "blue"), v_u_2(0, 0, 26.7, 11, 10, "green")})
v80.parts = v81
v80.route = { v4(0, 4.1, 0, 9.6, 0.7), v5(0, 13.3, 0, 23.8, 0.8), v4(0, 30.7, 0, 36.3, 0.6) }
local v88 = {
    ["id"] = "BounceUp",
    ["name"] = "Rainbow Tower",
    ["tier"] = 1,
    ["rise"] = 12,
    ["about"] = "One pad throws you right up to the top of the tower.",
    ["parts"] = nil,
    ["route"] = nil
}
local v89 = {}
local v90 = v_u_2(-3, 0, 11.3, 7.2, 7.2, "pink", nil)
local v91 = v90.shape or "disc"
v90.kind = "bouncy"
v90.shape = v91
v90.power = 95
__set_list(v89, 1, {v90, v_u_2(0, 12, 25, 12.6, 12.6, "orange", {
    ["shape"] = "disc",
    ["sy"] = 12
}), v_u_1.part("deco", 0, 1, 25, 13.15, 2, 13.15, "purple", {
    ["shape"] = "disc",
    ["motion"] = nil
}), v_u_1.part("deco", 0, 3, 25, 12.8, 2, 12.8, "blue", {
    ["shape"] = "disc",
    ["motion"] = nil
}), v_u_1.part("deco", 0, 5, 25, 13.15, 2, 13.15, "sky", {
    ["shape"] = "disc",
    ["motion"] = nil
}), v_u_1.part("deco", 0, 7, 25, 12.8, 2, 12.8, "green", {
    ["shape"] = "disc",
    ["motion"] = nil
}), v_u_1.part("deco", 0, 9, 25, 13.15, 2, 13.15, "yellow", {
    ["shape"] = "disc",
    ["motion"] = nil
}), v_u_1.part("deco", 4.6, 15, 26, 0.6, 6, 0.6, "white"), v_u_1.part("deco", 4.6, 16.9, 27.9, 0.3, 2, 3.2, "pink")})
v88.parts = v89
v88.route = { v4(-1.2, 4.1, -3, 9.6, 1.2), v5(-3, 11.3, 0, 22, 1.2), v4(0, 30.3, 0, 36.2, 1) }
local v92 = {
    ["id"] = "Trampolines",
    ["name"] = "Bouncy Flowers",
    ["tier"] = 2,
    ["rise"] = 0,
    ["about"] = "Big flowers that throw you on. Hop from bloom to bloom.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v17(v29(-4, 0, 11, "pink"), v29(4, 1.5, 17, "purple"), v29(-4, 3, 23, "orange"), (v29(4, 4.5, 29, "sky"))),
    ["route"] = {
        v4(-1.6, 4.1, -4, 9.8, 1.8),
        v5(-4, 11, 4, 17, 1.8),
        v5(4, 17, -4, 23, 1.8),
        v5(-4, 23, 4, 29, 1.8),
        v5(4, 29, 0, 37, 1.8)
    }
}
local v93 = {
    ["id"] = "OverWall",
    ["name"] = "Giant Hurdles",
    ["tier"] = 3,
    ["rise"] = 0,
    ["about"] = "Three glowing hurdles, each one taller. Bounce over them all.",
    ["parts"] = nil,
    ["route"] = nil
}
local v94 = {}
local v95 = v_u_2(-3, 0, 9.9, 3.4, 3.4, "sky", nil)
local v96 = v95.shape or "disc"
v95.kind = "bouncy"
v95.shape = v96
v95.power = 86
local v97 = v_u_2(3, 0, 18.4, 3.4, 3.4, "green", nil)
local v98 = v97.shape or "disc"
v97.kind = "bouncy"
v97.shape = v98
v97.power = 86
local v99 = v_u_2(-3, 0, 26.4, 3.4, 3.4, "yellow", nil)
local v100 = v99.shape or "disc"
v99.kind = "bouncy"
v99.shape = v100
v99.power = 95
__set_list(v94, 1, {v95, v97, v99})
v93.parts = v17(v94, v47(14.2, 14, 0.3, 3, "sky"), v47(22.7, 14, -0.3, 4, "green"), (v47(31, 11.3, 0, 5, "yellow")))
v93.route = {
    v4(-1.3, 4.1, -3, 9.6, 1.8),
    v5(-3, 9.9, 3, 18.4, 1.8),
    v5(3, 18.4, -3, 26.4, 1.8),
    v5(-3, 26.4, 0, 37, 1.8)
}
local v101 = {
    ["id"] = "Popcorn",
    ["name"] = "Popcorn Pop",
    ["tier"] = 4,
    ["rise"] = 0,
    ["about"] = "Popcorn flies out of the bucket. Bounce from pop to pop.",
    ["parts"] = nil,
    ["route"] = nil
}
local v102 = {}
local v103 = v_u_2(-3, 0, 10.4, 4.8, 4.8, "yellow", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v104 = v103.shape or "disc"
v103.kind = "bouncy"
v103.shape = v104
v103.power = 65
local v105 = v_u_2(3.2, 3, 13.9, 4.8, 4.8, "orange", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v106 = v105.shape or "disc"
v105.kind = "bouncy"
v105.shape = v106
v105.power = 65
local v107 = v_u_2(-2.4, 1, 18.3, 4.8, 4.8, "yellow", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v108 = v107.shape or "disc"
v107.kind = "bouncy"
v107.shape = v108
v107.power = 65
local v109 = v_u_2(4, 5, 21.9, 4.8, 4.8, "orange", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v110 = v109.shape or "disc"
v109.kind = "bouncy"
v109.shape = v110
v109.power = 65
local v111 = v_u_2(-3, 2, 25, 4.8, 4.8, "yellow", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v112 = v111.shape or "disc"
v111.kind = "bouncy"
v111.shape = v112
v111.power = 65
local v113 = v_u_2(2, 4, 29.8, 4.8, 4.8, "orange", {
    ["shape"] = "ball",
    ["sy"] = 4.8
})
local v114 = v113.shape or "disc"
v113.kind = "bouncy"
v113.shape = v114
v113.power = 65
__set_list(v102, 1, {v103, v105, v107, v109, v111, v113})
local v127 = (function(p115, p116, p117, p118) -- name: bucket
    -- upvalues: (copy) v_u_1
    local v119 = {}
    for v120 = 1, 12 do
        local v121 = v120 / 12 * 3.141592653589793 * 2
        local v122 = v_u_1.part
        local v123 = math.sin(v121) * p117
        local v124 = p115 + math.cos(v121) * p117
        local v125 = p117 * 0.54
        local v126 = v120 % 2 == 0 and "blue" or "white"
        table.insert(v119, v122("deco", v123, p116, v124, v125, p118, 0.6, v126, {
            ["yaw"] = v121
        }))
    end
    return v119
end)(20, -7.5, 7.4, 6)
local v128 = {}
local v129 = v_u_1.part("deco", -2.9, -5.2, 17.1, 5.8, 5.8, 5.8, "white", nil)
v129.shape = "ball"
local v130 = v_u_1.part("deco", 2.9, -5.2, 16.6, 5.8, 5.8, 5.8, "white", nil)
v130.shape = "ball"
local v131 = v_u_1.part("deco", 0, -4.8, 21.1, 5.8, 5.8, 5.8, "white", nil)
v131.shape = "ball"
local v132 = v_u_1.part("deco", -3.2, -5.2, 23.4, 5.8, 5.8, 5.8, "white", nil)
v132.shape = "ball"
local v133 = v_u_1.part("deco", 3.4, -5.2, 23, 5.8, 5.8, 5.8, "white", nil)
v133.shape = "ball"
__set_list(v128, 1, {v129, v130, v131, v132, v133})
v101.parts = v17(v102, v127, v128)
v101.route = {
    v4(-1.3, 4.2, -3, 9.7, 1.8),
    v5(-3, 10.4, 3.2, 13.9, 1.8),
    v5(3.2, 13.9, -2.4, 18.3, 1.8),
    v5(-2.4, 18.3, 4, 21.9, 1.8),
    v5(4, 21.9, -3, 25, 1.8),
    v5(-3, 25, 2, 29.8, 1.8),
    v5(2, 29.8, 0, 37, 1.8)
}
local v134 = {
    ["id"] = "RocketHop",
    ["name"] = "Rocket Hop",
    ["tier"] = 5,
    ["rise"] = 16,
    ["about"] = "Rockets shoot you up to a planet. Then hop across three flying saucers.",
    ["parts"] = nil,
    ["route"] = nil
}
local v135 = v78(-0.4, 17.8, 21.4, 3.8, "green", 66, {
    ["kind"] = "slide",
    ["axis"] = "y",
    ["amp"] = 8,
    ["period"] = 5,
    ["phase"] = 0.05
})
local v136 = v78(-6.8, 16, 26.2, 3.8, "pink", 66, {
    ["kind"] = "slide",
    ["axis"] = "y",
    ["amp"] = 8,
    ["period"] = 5,
    ["phase"] = 0.09
})
local v137 = v78(-1, 19, 30.4, 5.6, "sky", 66, {
    ["kind"] = "slide",
    ["axis"] = "y",
    ["amp"] = 8,
    ["period"] = 5,
    ["phase"] = 0.58
})
local v138 = v64(4.6, 0, 10.2, "blue", 103)
local v139 = v64(-5, 8, 11, "orange", 99)
local v140 = {}
local v141 = v_u_1.part("solid", 3.6, 12.8, 16.6, 6.4, 6.4, 6.4, "purple", nil)
v141.shape = "ball"
__set_list(v140, 1, {v141, v_u_14(3.6, 12.8, 16.6, 7.6, 0.6, "yellow")})
v134.parts = v17(v135, v136, v137, v138, v139, v140)
v134.route = {
    v4(2.2, 4.3, 4.5, 9.8, 3.4),
    v5(4.6, 10.2, -5, 11, 3.6),
    v5(-5, 11, 3.6, 16.6, 3.6),
    v6(3.6, 16.6, 5),
    v4(2.7, 17.7, -0.1, 21.1, 2.9, {
        ["onto"] = 1
    }),
    v5(-0.4, 21.4, -6.5, 26, 2.8, {
        ["on"] = 1,
        ["onto"] = 4
    }),
    v5(-6.8, 26.2, -1, 30.4, 2, {
        ["on"] = 4,
        ["onto"] = 7
    }),
    v5(-1, 30.4, 0, 37.6, 1.4, {
        ["on"] = 7
    })
}
__set_list(v79, 1, {v80, v88, v92, v93, v101, v134})
return v79
