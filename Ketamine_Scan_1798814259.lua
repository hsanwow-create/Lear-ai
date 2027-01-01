local v1 = require("./Make")
local v_u_2 = v1.block
local v_u_3 = v1.lava
local v_u_4 = v1.part
local v5 = v1.jump
local v6 = v1.run
local v7 = v1.wait
local function v10(...) -- name: all
    local v8 = {}
    for _, v9 in { ... } do
        table.move(v9, 1, #v9, #v8 + 1, v8)
    end
    return v8
end
local function v19(p11, p12, ...) -- name: wave
    -- upvalues: (copy) v_u_3
    local v13 = {}
    for v14, v15 in { ... } do
        local v16 = v_u_3
        local v17 = p12 + 4.7
        local v18 = {
            ["motion"] = {
                ["kind"] = "slide",
                ["axis"] = "y",
                ["amp"] = 4.2,
                ["period"] = 2.2,
                ["phase"] = nil,
                ["phase"] = 0.02 - v15 / 35
            }
        }
        v13[v14] = v16(p11, v17, v15, 9.4, 0.6, 0.6, v18)
    end
    return v13
end
local function v24(p20, p21, p22) -- name: boot
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    local v23 = {
        ["kind"] = "slam",
        ["amp"] = 7,
        ["period"] = 2.6,
        ["phase"] = nil,
        ["phase"] = p21
    }
    return {
        v_u_3(0, 8.25, p20, 7, 2.5, 5.5, {
            ["motion"] = v23
        }),
        v_u_3(0, 10.5, p20 + 1, 6, 2, 3.5, {
            ["motion"] = v23
        }),
        v_u_4("deco", 0, 11.9, p20 + 1, 5.4, 0.8, 3.2, "white", {
            ["motion"] = v23
        }),
        v_u_4("deco", 0, 14.8, p20 + 1, 5, 5, 2.8, p22, {
            ["motion"] = v23
        })
    }
end
local function v32(p25, p26, p27, p28, p29, p30) -- name: hole
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    local v31 = {
        ["kind"] = "slide",
        ["axis"] = "x",
        ["amp"] = 3.8,
        ["period"] = nil,
        ["phase"] = nil,
        ["period"] = p29,
        ["phase"] = p30
    }
    return { v_u_3(p25 - (p28 + 5.4) / 2, p26 + 4, p27, 5.4, 8, 1, {
            ["motion"] = v31
        }), v_u_3(p25 + (p28 + 5.4) / 2, p26 + 4, p27, 5.4, 8, 1, {
            ["motion"] = v31
        }), v_u_4("deco", p25, p26 + 7.5, p27, p28, 1, 1, "green", {
            ["look"] = "neon",
            ["motion"] = nil,
            ["motion"] = v31
        }) }
end
local function v45(p33, p34, p35, p36) -- name: gate
    -- upvalues: (copy) v_u_4, (copy) v_u_3
    local v37 = { v_u_4("deco", p33 - 4.5, p34 + 3.5, p35, 1, 9, 1, "grey"), v_u_4("deco", p33 + 4.5, p34 + 3.5, p35, 1, 9, 1, "grey"), v_u_4("deco", p33, p34 + 8.5, p35, 10, 1, 1, "grey") }
    for v38 = 1, 4 do
        local v39 = v_u_3
        local v40 = p34 + v38 * 1.9 - 0.9
        local v41 = {
            ["motion"] = {
                ["kind"] = "blink",
                ["period"] = 3.6,
                ["on"] = 0.68,
                ["phase"] = nil,
                ["phase"] = p36
            }
        }
        table.insert(v37, v39(p33, v40, p35, 9, 0.5, 0.5, v41))
    end
    local v42 = v_u_4
    local v43 = p34 + 10
    local v44 = {
        ["shape"] = "ball",
        ["look"] = "neon",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "blink",
            ["period"] = 3.6,
            ["on"] = 0.31999999999999995,
            ["phase"] = nil,
            ["phase"] = p36 - 0.68
        }
    }
    table.insert(v37, v42("deco", p33, v43, p35, 2, 2, 2, "green", v44))
    return v37
end
local function v54(p46, p47, p48, p49, p50, p51, p52) -- name: ball
    -- upvalues: (copy) v_u_3
    local v53 = {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "swing",
            ["amp"] = nil,
            ["length"] = 14,
            ["period"] = nil,
            ["phase"] = nil,
            ["amp"] = p50,
            ["period"] = p51,
            ["phase"] = p52
        }
    }
    return v_u_3(p46, p47 + p49 / 2 + 0.4, p48, p49, p49, p49, v53)
end
local function v63(p55, p56, p57, p58, p59, p60, p61) -- name: bar
    -- upvalues: (copy) v_u_3
    local v62 = {
        ["yaw"] = p60,
        ["motion"] = {
            ["kind"] = "spin",
            ["period"] = nil,
            ["period"] = p61
        }
    }
    return v_u_3(p55, p56, p57, p58, 1, p59, v62)
end
local function v70(p64, p65, p66, p67, p68, p69) -- name: slice
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    return { v_u_2(p64, p65, p66, p67, p67, p68, {
            ["shape"] = "disc"
        }), v_u_4("deco", p64, p65 + 0.05, p66, p67 * 0.7, 0.1, p67 * 0.7, p69, {
            ["shape"] = "disc"
        }) }
end
local v71 = {}
local v78 = {
    ["id"] = "Spinner",
    ["name"] = "Crazy Clock",
    ["tier"] = 1,
    ["rise"] = 0,
    ["about"] = "The red hand runs round and round. Wait, then hop over it.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10({ v_u_2(0, 0, 20, 23, 23, "blue", {
            ["shape"] = "disc"
        }), v_u_2(0, 0.2, 20, 20, 20, "white", {
            ["shape"] = "disc"
        }), v_u_3(0, 0.9, 20, 22, 1.2, 1.2, {
            ["motion"] = {
                ["kind"] = "spin",
                ["period"] = 4.4,
                ["phase"] = 0.015
            }
        }) }, ((function(p72, p73) -- name: hours
        -- upvalues: (copy) v_u_4
        local v74 = {}
        for v75 = 0, 11 do
            local v76 = v75 / 12 * 3.141592653589793 * 2
            local v77 = v75 % 3 == 0
            v74[v75 + 1] = v_u_4("deco", math.sin(v76) * p73, 0.22, p72 + math.cos(v76) * p73, v77 and 1.2 or 0.7, 0.12, v77 and 2.2 or 1.4, v77 and "black" or "sky", {
                ["yaw"] = v76
            })
        end
        return v74
    end)(20, 8.4))),
    ["route"] = {
        v7(0, 3, 2.2),
        v5(0, 4, 0, 10, 0.65),
        v5(0, 16.8, 0, 23.2, 0.65),
        v5(0, 30.5, 0, 36.5, 0.65)
    }
}
__set_list(v71, 1, {v78, {
    ["id"] = "Swing",
    ["name"] = "Wrecking Ball",
    ["tier"] = 1,
    ["rise"] = 0,
    ["about"] = "A huge ball swings over the bridge. Run when it is gone.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = {
        v_u_2(0, 0, 11, 10, 5.4, "green"),
        v_u_2(0, 1.5, 18.6, 5, 2.9, "yellow"),
        v_u_2(0, 1.5, 21.5, 5, 2.9, "black"),
        v_u_2(0, 1.5, 24.4, 5, 2.9, "yellow"),
        v_u_2(0, 1.5, 27.3, 5, 2.9, "black"),
        v_u_2(0, 1.5, 30.2, 5, 2.9, "yellow"),
        v54(0, 1.5, 24.4, 7.8, 0.62, 3, 0.012)
    },
    ["route"] = {
        v5(0, 4, 0, 9.9, 0.85),
        v7(0, 11, 1.5),
        v5(0, 12.7, 0, 18.6, 0.85),
        v6(0, 29.4, 0.5),
        v5(0, 30.7, 0, 36.5, 0.85)
    }
}, {
    ["id"] = "Crusher",
    ["name"] = "Stompy Boots",
    ["tier"] = 1,
    ["rise"] = 0,
    ["about"] = "Giant boots stamp on your path. Rest on the green, then run.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10({
        v_u_2(0, 0, 10.5, 10, 4.6, "green"),
        v_u_2(0, 0, 16, 6.6, 6.4, "white"),
        v_u_2(0, 0, 21.1, 10, 3.8, "green"),
        v_u_2(0, 0, 26.1, 6.6, 6.2, "white"),
        v_u_2(0, 0, 30.6, 10, 2.8, "green")
    }, v24(16, -0.035, "blue"), (v24(26.1, 0.465, "blue"))),
    ["route"] = {
        v5(0, 4, 0, 10, 0.8),
        v7(0, 10.9, 2.6),
        v6(0, 21.1),
        v7(0, 21.1, 2.6),
        v5(0, 31, 0, 36.7, 0.8)
    }
}, {
    ["id"] = "Lasers",
    ["name"] = "Laser Wave",
    ["tier"] = 2,
    ["rise"] = 0,
    ["about"] = "Red beams go up and down like a wave. Run under it.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10({
        v_u_2(-2, 0, 10, 10, 3.6, "sky"),
        v_u_2(-2, 0, 14.6, 10, 5.6, "white"),
        v_u_2(2, 2.5, 22.25, 10, 3.5, "sky"),
        v_u_2(2, 2.5, 28, 10, 8, "white")
    }, v19(-2, 0, 13.8), v19(2, 2.5, 24.9, 27, 29.1)),
    ["route"] = {
        v5(-0.5, 4, -1.2, 9.8, 1),
        v7(-1.2, 10.4, 2.2),
        v5(-0.6, 16.4, 0.6, 21.7, 1),
        v7(0.8, 22.2, 2.2),
        v5(0.8, 30.8, 0.5, 36.6, 1)
    }
}, {
    ["id"] = "Holes",
    ["name"] = "Sliding Doors",
    ["tier"] = 2,
    ["rise"] = 0,
    ["about"] = "Red walls slide left and right. Walk through when the hole comes by.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10({ v_u_2(0, 0, 13.1, 8, 9.8, "sky"), v_u_2(0, 2, 26.5, 8, 10.8, "pink") }, v32(0, 0, 14.4, 5.8, 5, -0.014), (v32(0, 2, 27.2, 5.2, 5, 0.296))),
    ["route"] = {
        v5(0, 4, 0, 9.8, 0.8),
        v7(0, 10.8, 2.5),
        v5(0, 17, 0, 22.5, 0.8),
        v7(0, 23.5, 2.5),
        v5(0, 30.9, 0, 36.5, 0.8)
    }
}, {
    ["id"] = "Gates",
    ["name"] = "Traffic Gates",
    ["tier"] = 3,
    ["rise"] = 0,
    ["about"] = "Green lamp: go! Three laser gates open one after the other.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10({ v_u_2(0, 0, 11.4, 8, 6, "orange"), v_u_2(-2.5, 2, 20.7, 8, 6.2, "yellow"), v_u_2(1.5, 4, 29.7, 8, 5.4, "sky") }, v45(0, 0, 12.4, 0.01), v45(-2.5, 2, 21.9, 0.464), (v45(1.5, 4, 30.6, 0.314))),
    ["route"] = {
        v7(0, 2.8, 3.6),
        v5(0, 4, 0, 10, 1.1),
        v5(-0.5, 13.4, -1.6, 18.9, 1.1),
        v7(-2.5, 19.2, 3.6),
        v5(-1.2, 22.8, 0.4, 28.3, 1.1),
        v5(1.2, 31.4, 1, 36.8, 1.1)
    }
}, {
    ["id"] = "Sweeper",
    ["name"] = "Hop Then Chase",
    ["tier"] = 3,
    ["rise"] = 0,
    ["about"] = "Hop over the low bars onto the button. Then run behind the tall one.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = {
        v_u_2(-2.5, 0, 14, 11, 11, "yellow", {
            ["shape"] = "disc"
        }),
        v_u_2(-2.5, 2.4, 14, 5.8, 5.8, "green", {
            ["shape"] = "disc",
            ["sy"] = 2.4
        }),
        v_u_2(4, 0, 26, 12.6, 12.6, "purple", {
            ["shape"] = "disc"
        }),
        v63(-2.5, 0.7, 14, 10.6, 1.4, 0.13, 5.6),
        v63(-2.5, 0.7, 14, 10.6, 1.4, 1.7007963267948965, 5.6),
        v63(4, 1, 26, 12.4, 1.2, -0.08, 5.6),
        v63(4, 3.4, 26, 12.4, 1.2, -0.08, 5.6),
        v63(4, 5.8, 26, 12.4, 1.2, -0.08, 5.6)
    },
    ["route"] = {
        v7(-2.5, 2.8, 2.8),
        v5(-2.5, 4, -2.5, 9.9, 1.5),
        v5(-2.5, 9.5, -2.5, 13.8, 1.5),
        v7(-2.5, 14, 2.8),
        v5(-1.6, 15.7, 1.5, 21.6, 1.5),
        v6(0.3, 26),
        v5(0.4, 30.1, 0, 36.4, 1.5)
    }
}, {
    ["id"] = "BallRow",
    ["name"] = "Wrecking Row",
    ["tier"] = 4,
    ["rise"] = 0,
    ["about"] = "Three wrecking balls in a row, each a bit later. Find the gap.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = {
        v_u_2(0, 0, 10, 2.4, 2.4, "yellow", {
            ["sy"] = 2
        }),
        v_u_2(-1, 1.5, 17.1, 6, 3.6, "green", {
            ["sy"] = 2
        }),
        v_u_2(1, 1.5, 24.1, 2.4, 2.4, "sky", {
            ["sy"] = 2
        }),
        v_u_2(-1, 3.5, 30.7, 2.4, 3.4, "purple", {
            ["sy"] = 2
        }),
        v54(0, 0, 12.8, 6.8, 0.46, 3.4, -0.017),
        v54(0.6, 1.5, 21.9, 5.8, 0.6, 3.4, 0.813),
        v54(0.4, 3.5, 27.7, 5.6, 0.47, 3.4, 0.61)
    },
    ["route"] = {
        v7(0, 2.8, 1.7),
        v5(0, 4.1, 0, 10, 1.8),
        v5(-0.1, 10.3, -0.6, 16.4, 1.8),
        v7(-1, 17, 1.7),
        v5(-0.6, 18, 0.7, 24.1, 1.8),
        v5(0.7, 24.4, -0.7, 30.1, 1.8),
        v5(-0.8, 31.4, 0, 36.6, 1.8)
    }
}, {
    ["id"] = "Blender",
    ["name"] = "Smoothie Blender",
    ["tier"] = 5,
    ["rise"] = 0,
    ["about"] = "Hop from fruit to fruit while the blades spin. Up high you can rest.",
    ["parts"] = nil,
    ["route"] = nil,
    ["parts"] = v10(v70(4, 0, 10.6, 4.8, "orange", "yellow"), v70(9.8, 2.7, 16, 4.8, "green", "white"), v70(7.6, 0, 24.4, 4.8, "purple", "pink"), v70(0, 2.7, 20, 6.2, "pink", "white"), v70(-7.6, 0, 16.4, 4.8, "purple", "pink"), v70(-10, 2.7, 24, 4.8, "green", "white"), v70(-5, 0, 29.8, 4.8, "orange", "yellow"), { v63(0, 0.7, 20, 25.4, 2, -0.05, 4.2), v63(0, 0.7, 20, 25.4, 2, 1.5207963267948965, 4.2), v_u_4("deco", 0, -0.7, 20, 3.6, 4.8, 3.6, "grey", {
            ["shape"] = "disc"
        }) }),
    ["route"] = {
        v7(3, 2.8, 2.1),
        v5(3, 4, 3.9, 9.6, 1.7),
        v5(5, 11.6, 8.8, 15.1, 1.7),
        v5(9.4, 17.4, 7.9, 23.4, 1.7),
        v5(6.4, 23.7, 1.7, 21, 1.7),
        v7(-1.1, 19.5, 2.1),
        v5(-1.9, 19.1, -6.7, 16.8, 1.7),
        v5(-8, 17.7, -9.6, 22.9, 1.7),
        v5(-9.1, 25.1, -5.7, 29, 1.7),
        v5(-4.7, 31.2, -3.5, 36.4, 1.7)
    }
}})
return v71
