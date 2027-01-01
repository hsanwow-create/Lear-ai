local v_u_1 = require("./Make")
local v_u_2 = v_u_1.block
local v_u_3 = v_u_1.part
local v_u_4 = v_u_1.jump
local v5 = {
    "blue",
    "sky",
    "green",
    "yellow",
    "orange",
    "pink",
    "purple"
}
local v6 = {}
local v7 = {}
local function v11(p8) -- name: join
    local v9 = {}
    for _, v10 in p8 do
        table.move(v10, 1, #v10, #v9 + 1, v9)
    end
    return v9
end
local function v17(p12, p13, p14, p15, p16) -- name: brickStack
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    return { v_u_2(p12, p13, p14, 7, 6, p15, {
            ["sy"] = 1.8
        }), v_u_3("deco", p12, p13 - 2.7, p14, 5.4, 1.8, 4.4, p16), v_u_3("deco", p12, p13 - 4.5, p14, 3.6, 1.8, 2.8, "white") }
end
local function v31(p18, p19) -- name: hops
    -- upvalues: (copy) v_u_4
    local v20 = p18[1][1] * 4 / p18[1][2]
    local v21 = 4
    local v22 = {}
    for v23, v24 in p18 do
        v22[v23] = v_u_4(v20, v21, v24[1], v24[2], p19)
        local v25 = p18[v23 + 1]
        if not v25 then
            continue
        end
        local v26 = v25[1] - v24[1]
        local v27 = v25[2] - v24[2]
        local v28 = v24[3]
        local v29 = v26 * v26 + v27 * v27
        local v30 = v28 / math.sqrt(v29)
        v20 = v24[1] + v26 * v30
        v21 = v24[2] + v27 * v30
    end
    return v22
end
local function v35(p32, p33, p34) -- name: beachBall
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    return { v_u_2(p32, 0, p33, 6, 6, p34, {
            ["shape"] = "ball",
            ["sy"] = 6
        }), v_u_3("deco", p32, -3, p33, 6.16, 0.9, 6.16, "white", {
            ["shape"] = "disc"
        }), v_u_3("deco", p32, -0.1, p33, 1.8, 0.24, 1.8, "white", {
            ["shape"] = "disc"
        }) }
end
local function v40(p36, p37, p38, p39) -- name: tile
    -- upvalues: (copy) v_u_2
    return { v_u_2(p36, p37, p38, 4.2, 3.4, p39), v_u_2(p36, p37 - 0.2, p38, 4.8, 4, "white", {
            ["sy"] = 0.8
        }) }
end
local function v51(p_u_41, p_u_42, p_u_43, p44, p45) -- name: mushroom
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v_u_46 = p44 / 2 - 0.7
    local function v50(p47, p48, p49) -- name: dot
        -- upvalues: (ref) v_u_3, (copy) p_u_41, (copy) v_u_46, (copy) p_u_42, (copy) p_u_43
        return v_u_3("deco", p_u_41 + v_u_46 * p47, p_u_42 - 0.76, p_u_43 + v_u_46 * p48, p49, 0.3, p49, "white", {
            ["shape"] = "disc"
        })
    end
    return {
        v_u_2(p_u_41, p_u_42, p_u_43, p44 - 2.4, p44 - 2.4, p45, {
            ["shape"] = "disc"
        }),
        v_u_2(p_u_41, p_u_42 - 0.38, p_u_43, p44 - 1.9, p44 - 1.9, p45, {
            ["shape"] = "disc"
        }),
        v_u_2(p_u_41, p_u_42 - 0.76, p_u_43, p44, p44, p45, {
            ["shape"] = "disc"
        }),
        v_u_3("deco", p_u_41, p_u_42 - 4.5, p_u_43, p44 * 0.35, 6, p44 * 0.35, "white", {
            ["shape"] = "disc"
        }),
        v_u_3("deco", p_u_41 + v_u_46 * 0.85, p_u_42 - 0.76, p_u_43 + v_u_46 * -0.5, 1.3, 0.3, 1.3, "white", {
            ["shape"] = "disc"
        }),
        v_u_3("deco", p_u_41 + v_u_46 * 0.35, p_u_42 - 0.76, p_u_43 + v_u_46 * 0.95, 1.1, 0.3, 1.1, "white", {
            ["shape"] = "disc"
        }),
        v50(-0.95, -0.3, 1.3)
    }
end
local function v56(p52, p53, p54, p55) -- name: crayon
    -- upvalues: (copy) v_u_2, (copy) v_u_3
    return {
        v_u_2(p52, p53, p54, 2.2, 2.2, p55, {
            ["shape"] = "disc"
        }),
        v_u_2(p52, p53 - 0.45, p54, 2.75, 2.75, p55, {
            ["shape"] = "disc"
        }),
        v_u_2(p52, p53 - 0.9, p54, 3.3, 3.3, p55, {
            ["shape"] = "disc"
        }),
        v_u_2(p52, p53 - 1.35, p54, 3.85, 3.85, p55, {
            ["shape"] = "disc",
            ["sy"] = nil,
            ["sy"] = p53 + 9.15
        }),
        v_u_3("deco", p52, p53 - 6.3, p54, 4, 3.6, 4, "white", {
            ["shape"] = "disc"
        })
    }
end
local function v65(p57, p58, p59, p60) -- name: ring
    -- upvalues: (copy) v_u_1
    local v61 = {}
    for v62 = 1, 8 do
        local v63 = v62 * 3.141592653589793 / 4
        local v64 = p60 + 0.5
        v61[v62] = v_u_1.lava(p57 + math.sin(v63) * v64, p58, p59 + math.cos(v63) * v64, (p60 + 1) * 2 * 0.41421356237309503, 1, 1, {
            ["yaw"] = v63
        })
    end
    return v61
end
local function v68(p66, p67) -- name: lilypad
    -- upvalues: (copy) v_u_2
    return { v_u_2(p66, 0, p67, 4, 4, "green", {
            ["shape"] = "disc",
            ["sy"] = 1.3
        }) }
end
local function v74(p69, p70) -- name: lotus
    -- upvalues: (copy) v_u_3
    local v71 = { v_u_3("deco", p69, -0.5, p70, 1.4, 1.4, 1.4, "yellow", {
            ["shape"] = "ball"
        }) }
    for v72 = 1, 6 do
        local v73 = v72 * 3.141592653589793 / 3
        v71[v72 + 1] = v_u_3("deco", p69 + math.sin(v73), -0.7, p70 + math.cos(v73), 1.1, 1, 1.3, "pink", {
            ["shape"] = "ramp",
            ["yaw"] = nil,
            ["yaw"] = v73
        })
    end
    return v71
end
local function v85(p_u_75, p_u_76, p_u_77, p78) -- name: rocket
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local function v84(p79, p80, p81, p82) -- name: flame
        -- upvalues: (ref) v_u_3, (copy) p_u_75, (copy) p_u_76, (copy) p_u_77
        local v83 = {
            ["shape"] = "ball",
            ["look"] = "neon",
            ["motion"] = nil,
            ["motion"] = {
                ["kind"] = "slide",
                ["axis"] = "y",
                ["amp"] = nil,
                ["period"] = 0.5,
                ["amp"] = p81
            }
        }
        return v_u_3("deco", p_u_75, p_u_76 - p79, p_u_77, p80, p80, p80, p82, v83)
    end
    return {
        v_u_2(p_u_75, p_u_76, p_u_77, 3.2, 3.2, p78, {
            ["sy"] = 3,
            ["yaw"] = 0.7853981633974483
        }),
        v_u_3("deco", p_u_75, p_u_76 - 3.6, p_u_77, 2, 1.2, 2, "grey", {
            ["shape"] = "disc"
        }),
        v84(5, 2.4, 0.2, "orange"),
        v84(6.6, 1.5, 0.4, "yellow")
    }
end
for v86 = 1, 13 do
    local v87 = (v86 - 1) * 3.141592653589793 / 4
    local v88 = v86 % 2 == 0 and 8.2 or 9.4
    local v89 = math.sin(v87) * v88
    local v90 = 19.8 - math.cos(v87) * v88
    v6[v86] = v_u_2(v89, v86 * 1.3 + ({ 0, 0.6, -0.3 })[v86 % 3 + 1], v90, 2.6, 2.6, v5[(v86 - 1) % 7 + 1], {
        ["yaw"] = -v87
    })
    local v91 = {}
    local v92 = v87 - 0.035
    local v93 = math.sin(v92) * v88
    local v94 = v87 - 0.035
    __set_list(v91, 1, {v93, 19.8 - math.cos(v94) * v88, 0.9})
    v7[v86] = v91
end
v7[1] = { 0, 9.9, 0.8 }
v7[14] = { 0, 36.1, 0 }
return {
    {
        ["id"] = "Steps",
        ["name"] = "Stepping Blocks",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "Three wide blocks with small gaps. Everybody\'s first jump.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({ v17(-1, 0, 11, "blue", "sky"), v17(1.2, 1.5, 20, "green", "yellow"), (v17(-0.5, 0.5, 29, "orange", "pink")) }),
        ["route"] = v31({
            { -0.9, 9.5, 3.4 },
            { 0.8, 18.5, 3.3 },
            { -0.2, 27.5, 3.3 },
            { 0, 36.5, 0 }
        }, 0.5)
    },
    {
        ["id"] = "Balls",
        ["name"] = "Beach Balls",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "Four big balls. Land on the middle or roll off.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v35(-2.2, 10.6, "pink"),
            v35(2.2, 17.3, "orange"),
            v35(-2.2, 24, "sky"),
            (v35(1.4, 30.6, "green"))
        }),
        ["route"] = v31({
            { -2.2, 10.6, 1.2 },
            { 2.2, 17.3, 1.2 },
            { -2.2, 24, 1.2 },
            { 1.4, 30.6, 1.2 },
            { 0.6, 36.8, 0 }
        }, 0.5)
    },
    {
        ["id"] = "Stairs",
        ["name"] = "Rainbow Stairs",
        ["tier"] = 0,
        ["rise"] = 9,
        ["about"] = "Jump up the rainbow, step by step, into the clouds.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_2(0, 1.5, 8.8, 8, 3.6, "pink", {
                ["sy"] = 3
            }),
            v_u_2(0, 3, 14.4, 8, 3.6, "orange", {
                ["sy"] = 4.5
            }),
            v_u_2(0, 4.5, 20, 8, 3.6, "yellow", {
                ["sy"] = 6
            }),
            v_u_2(0, 6, 25.6, 8, 3.6, "green", {
                ["sy"] = 7.5
            }),
            v_u_2(0, 7.5, 31.2, 8, 3.6, "blue", {
                ["sy"] = 9
            }),
            v_u_3("deco", -6.6, 7, 29.8, 4.8, 4.8, 4.8, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", -8.4, 6.2, 27, 3.8, 3.8, 3.8, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 6.6, 7, 29.8, 4.8, 4.8, 4.8, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 8.4, 6.2, 27, 3.8, 3.8, 3.8, "white", {
                ["shape"] = "ball"
            })
        },
        ["route"] = v31({
            { 0, 8.3, 1.1 },
            { 0, 13.9, 1.1 },
            { 0, 19.5, 1.1 },
            { 0, 25.1, 1.1 },
            { 0, 30.7, 1.1 },
            { 0, 36.4, 0 }
        }, 0.45)
    },
    {
        ["id"] = "Hopscotch",
        ["name"] = "Hopscotch",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Hop left, hop right, like in the playground. Mind the stone!",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v40(0, 0, 10.2, "yellow"),
            v40(-3.7, 1.3, 16.7, "pink"),
            v40(3.7, 1.3, 16.7, "sky"),
            v40(0, 0, 23.2, "yellow"),
            v40(-3.7, 1.3, 29.7, "pink"),
            v40(3.7, 1.3, 29.7, "sky"),
            { v_u_3("deco", 4.8, 1.9, 17.2, 1.6, 1.6, 1.6, "grey", {
                    ["shape"] = "ball"
                }) }
        }),
        ["route"] = v31({
            { 0, 9.8, 1.5 },
            { -3.4, 16.2, 1.6 },
            { -0.1, 23, 1.3 },
            { 3.4, 29.2, 1.3 },
            { 2, 36.3, 0 }
        }, 0.7)
    },
    {
        ["id"] = "Mushrooms",
        ["name"] = "Mushroom Hop",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Big ones, small ones, high ones, low ones. Hop over the caps.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v51(-2.6, 1.5, 11, 6, "pink"),
            v51(3, 4, 16.8, 5, "purple"),
            v51(-3, 2, 23.2, 7, "orange"),
            (v51(2.6, 4.5, 29.8, 5, "sky"))
        }),
        ["route"] = v31({
            { -2.3, 9.6, 2.6 },
            { 2.3, 16.1, 1.3 },
            { -2.6, 22.8, 2.3 },
            { 2, 29, 1.9 },
            { 0.5, 36.5, 0 }
        }, 0.8)
    },
    {
        ["id"] = "Pillars",
        ["name"] = "Giant Crayons",
        ["tier"] = 2,
        ["rise"] = 0,
        ["about"] = "Hop from tip to tip. The tips are small!",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v56(-2.7, 1, 10, "blue"),
            v56(2.4, 2.5, 14.1, "green"),
            v56(-2, 4.5, 18.7, "yellow"),
            v56(2.8, 2.5, 24, "orange"),
            (v56(-2, 1, 29.3, "pink"))
        }),
        ["route"] = v31({
            { -2.6, 9.8, 0.4 },
            { 2.1, 13.9, 0.4 },
            { -1.7, 18.4, 0.4 },
            { 2.7, 23.9, 0.4 },
            { -1.9, 29.2, 0.4 },
            { -1, 36.2, 0 }
        }, 0.85)
    },
    {
        ["id"] = "LeapDown",
        ["name"] = "High Dive",
        ["tier"] = 2,
        ["rise"] = 0,
        ["about"] = "Hop up the tower, leap off and drop through the red ring.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            {
                v_u_2(4.4, 2.8, 10, 5, 5, "yellow", {
                    ["sy"] = 1.6
                }),
                v_u_2(-3.3, 5.6, 10.6, 5, 5, "orange", {
                    ["sy"] = 1.6
                }),
                v_u_2(-9.6, 8.4, 17.4, 5.5, 5.5, "pink", {
                    ["sy"] = 1.6
                }),
                v_u_3("deco", -9.6, -2, 17.4, 3.2, 17.8, 3.2, "white", {
                    ["shape"] = "disc"
                }),
                v_u_3("deco", -12, 10.9, 19.8, 0.3, 5, 0.3, "grey"),
                v_u_3("deco", -12, 12.3, 18.4, 0.2, 2, 2.6, "purple"),
                v_u_2(-6.3, -4.6, 25.7, 5.6, 5.6, "green", {
                    ["shape"] = "disc",
                    ["sy"] = 1.6
                }),
                v_u_2(1.8, -2.3, 29.2, 5.5, 5.5, "sky", {
                    ["shape"] = "disc",
                    ["sy"] = 1.6
                })
            },
            (v65(-6.3, 5.6, 25.7, 3.6))
        }),
        ["route"] = v31({
            { 3.9, 8.9, 1 },
            { -2.1, 10.5, 2.7 },
            { -7.9, 16, 3.1 },
            { -6.3, 25.7, 1.7 },
            { 0.3, 28.6, 2 },
            { 1.4, 36.1, 0 }
        }, 0.8)
    },
    {
        ["id"] = "Lilypads",
        ["name"] = "Frog Pond",
        ["tier"] = 3,
        ["rise"] = 0,
        ["about"] = "Little leaves, far apart. Hop like a frog and stay dry.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v68(-5, 10.3),
            v68(2.2, 14.3),
            v68(8.2, 19.8),
            v68(2.2, 25.5),
            v68(-4.7, 29.6),
            v68(-9.5, 20),
            v74(-3.5, 20),
            v74(7.8, 27),
            {
                v_u_3("deco", 0, -1.4, 20, 25.4, 0.6, 25.4, "sky", {
                    ["shape"] = "disc",
                    ["look"] = "glass"
                }),
                v_u_3("deco", -9.5, 1.2, 20, 3.6, 3.6, 3.6, "green", {
                    ["shape"] = "ball"
                }),
                v_u_3("deco", -8.5, 3, 19.1, 1.5, 1.5, 1.5, "white", {
                    ["shape"] = "ball"
                }),
                v_u_3("deco", -10.5, 3, 19.1, 1.5, 1.5, 1.5, "white", {
                    ["shape"] = "ball"
                }),
                v_u_3("deco", -8.5, 3.1, 18.5, 0.75, 0.75, 0.75, "black", {
                    ["shape"] = "ball"
                }),
                v_u_3("deco", -10.5, 3.1, 18.5, 0.75, 0.75, 0.75, "black", {
                    ["shape"] = "ball"
                })
            }
        }),
        ["route"] = v31({
            { -4.6, 9.7, 1 },
            { 1.6, 14, 1.6 },
            { 7.7, 19.4, 0.8 },
            { 2.7, 25, 1.6 },
            { -4.1, 29.2, 1.1 },
            { -2.8, 36.2, 0 }
        }, 1)
    },
    {
        ["id"] = "Leaps",
        ["name"] = "Rocket Leaps",
        ["tier"] = 4,
        ["rise"] = 0,
        ["about"] = "Five giant leaps over four little rockets. Run up and jump late!",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v85(3, -1.2, 11.5, "white"),
            v85(-3, -0.6, 16.8, "sky"),
            v85(3, -1.4, 22.6, "purple"),
            (v85(-2.5, -0.6, 28.2, "pink"))
        }),
        ["route"] = v31({
            { 2.9, 11.1, 1.2 },
            { -2.7, 16.5, 1 },
            { 2.7, 22.3, 1 },
            { -2.2, 27.9, 1.5 },
            { -1.6, 35.8, 0 }
        }, 1.95)
    },
    {
        ["id"] = "StarHop",
        ["name"] = "Star Tower",
        ["tier"] = 5,
        ["rise"] = 18,
        ["about"] = "Tiny tiles all the way round the tower, up to the star.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v11({
            v6,
            (function(p95) -- name: star
                -- upvalues: (copy) v_u_3
                return {
                    v_u_3("deco", -0.4949747468305833, p95 + 2.9, 19.505025253169418, 1.2, 2.6, 1.4, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 0.7853981633974483
                    }),
                    v_u_3("deco", 0.4949747468305833, p95 + 2.9, 20.494974746830582, 1.2, 2.6, 1.4, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 3.9269908169872414
                    }),
                    v_u_3("deco", -1.8384776310850237, p95 + 0.8, 18.161522368914977, 1.2, 1.6, 2.4, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 0.7853981633974483
                    }),
                    v_u_3("deco", 1.8384776310850237, p95 + 0.8, 21.838477631085023, 1.2, 1.6, 2.4, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 3.9269908169872414
                    }),
                    v_u_3("deco", -1.0606601717798214, p95 + -1.3, 18.939339828220177, 1.2, 2.6, 2, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 0.7853981633974483
                    }),
                    v_u_3("deco", 1.0606601717798214, p95 + -1.3, 21.060660171779823, 1.2, 2.6, 2, "yellow", {
                        ["shape"] = "ramp",
                        ["look"] = "neon",
                        ["yaw"] = 3.9269908169872414
                    }),
                    v_u_3("deco", 0, p95 + 0.5, 20, 1.2, 2.2, 2.8, "yellow", {
                        ["look"] = "neon",
                        ["yaw"] = 0.7853981633974483
                    })
                }
            end)(22.6),
            { v_u_2(0, 2, 20, 5, 5, "blue", {
                    ["shape"] = "disc",
                    ["sy"] = 12
                }), v_u_2(0, 11, 20, 4.4, 4.4, "purple", {
                    ["shape"] = "disc",
                    ["sy"] = 9
                }), v_u_2(0, 20, 20, 3.8, 3.8, "pink", {
                    ["shape"] = "disc",
                    ["sy"] = 9
                }) }
        }),
        ["route"] = v31(v7, 0.85)
    }
}
