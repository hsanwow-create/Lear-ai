local v1 = require("./Make")
local v_u_2 = v1.block
local v_u_3 = v1.part
local v4 = v1.jump
local v5 = v1.run
local v6 = v1.climb
local v7 = {
    0,
    1.5,
    2.6,
    3.2,
    3.2,
    2.6,
    1.5,
    0
}
local v8 = {}
local function v_u_21(p9, p10, p11, p12, p13, p14) -- name: way
    -- upvalues: (copy) v_u_2
    local v15 = p11 - p9
    local v16 = p12 - p10
    local v17 = v_u_2
    local v18 = (p9 + p11) / 2
    local v19 = (p10 + p12) / 2
    local v20 = v15 * v15 + v16 * v16
    return v17(v18, 0, v19, p13, math.sqrt(v20), p14, {
        ["sy"] = p13,
        ["yaw"] = math.atan2(v15, v16)
    })
end
local function v_u_27(p22, p23, p24, p25, p26) -- name: ball
    -- upvalues: (copy) v_u_3
    return v_u_3("deco", p22, p23, p24, p25, p25, p25, p26, {
        ["shape"] = "ball"
    })
end
local function v30(...) -- name: join
    local v28 = {}
    for _, v29 in { ... } do
        table.move(v29, 1, #v29, #v28 + 1, v28)
    end
    return v28
end
for v31, v32 in {
    "pink",
    "orange",
    "yellow",
    "green",
    "sky",
    "blue",
    "purple"
} do
    local v33 = 5 + (v31 - 0.5) * 30 / 7
    local v34 = v7[v31]
    local v35 = v7[v31 + 1]
    local v36 = math.min(v34, v35)
    local v37 = v7[v31]
    local v38 = v7[v31 + 1]
    local v39 = math.max(v37, v38)
    table.insert(v8, v_u_2(0, v36, v33, 1.8, 4.285714285714286, v32, {
        ["sy"] = 2
    }))
    if v36 >= v39 then
        continue
    end
    local v40 = {
        ["shape"] = "ramp",
        ["sy"] = nil,
        ["yaw"] = nil,
        ["sy"] = v39 - v36,
        ["yaw"] = v31 > 4 and 3.141592653589793 or 0
    }
    table.insert(v8, v_u_2(0, v39, v33, 1.8, 4.285714285714286, v32, v40))
end
local v41 = {}
for v42 = 1, 7 do
    local v43 = v42 * 4 + 5
    local v44 = v42 % 2 == 0 and "orange" or "yellow"
    table.insert(v41, v_u_2(0, 14, v43, 2.2, 4, v44))
end
local v45 = {
    { 0, 5.8 },
    { -5, 8.5 },
    { 5, 12.5 },
    { -5, 16.5 },
    { 5, 20.5 },
    { -5, 24.5 },
    { 0, 30 }
}
local v46 = {}
for v47 = 2, #v45 do
    local v48 = v45[v47 - 1]
    local v49 = v45[v47]
    local v50 = v48[1]
    local v51 = v48[2]
    local v52 = v49[1]
    local v53 = v49[2]
    local v54 = v47 % 2 == 0 and "green" or "yellow"
    table.insert(v46, v_u_21(v50, v51, v52, v53, 1.6, v54))
    local v55 = v49[1]
    local v56 = v49[2]
    table.insert(v46, v_u_2(v55, 0.1, v56, 2.6, 2.6, "orange", {
        ["shape"] = "disc",
        ["sy"] = 1.8
    }))
end
local function v60(p57, p58, p59) -- name: pencil
    -- upvalues: (copy) v_u_2
    return {
        v_u_2(p57, 0, p58 + 0.7, 3, 1.4, "pink", {
            ["sy"] = 2
        }),
        v_u_2(p57, 0, p58 + 3.9, 3, 5, p59, {
            ["sy"] = 2
        }),
        v_u_2(p57, -0.05, p58 + 6.4, 2.12, 2.12, "white", {
            ["sy"] = 2,
            ["yaw"] = 0.7853981633974483
        }),
        v_u_2(p57, -0.1, p58 + 7.6, 1.3, 1.6, "black", {
            ["sy"] = 1.2
        })
    }
end
local function v76(p61, p62, p63, p64, p65, p66) -- name: tower
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    local v67 = { v_u_3("truss", p61, (p62 + p63) / 2, p64, 2, p63 - p62, 2, "yellow"), v_u_2(p61, p63, p64 + 3.5, 6, 5, p66, {
            ["sy"] = 14
        }) }
    for v68 = 0, 2 do
        local v69 = v_u_2
        local v70 = p61 + p65 * 2.5
        local v71 = p63 + 1
        local v72 = p64 + 1.5 + v68 * 2
        table.insert(v67, v69(v70, v71, v72, 1, 1, p66))
    end
    local v73 = v_u_3
    local v74 = p63 - 3
    local v75 = p64 + 3.5
    table.insert(v67, v73("deco", p61, v74, v75, 6.2, 2, 1.2, "black"))
    return v67
end
local function v88(p77, p78, p79, p80, p81) -- name: domino
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_27
    local v82 = p77 - p79 * 5
    local v83 = { v_u_2(v82, 8, p78, 10, 1.2, "white", {
            ["sy"] = 10
        }), v_u_3("deco", v82, 3.4, p78, 0.4, 8, 1.4, "black") }
    for _, v84 in p81 do
        local v85 = v_u_27
        local v86 = v82 + v84[1]
        local v87 = v84[2] + 3.4
        table.insert(v83, v85(v86, v87, p78, 2.3, p80))
    end
    return v83
end
local function v_u_92(p89, p90, p91) -- name: foot
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    if p90 > 6 and p90 < 34 then
        return v_u_3("deco", p89, -5.1, p90, 1, 8, 1, p91)
    else
        return v_u_2(p89, 0.05, p90 < 20 and 5.8 or 34.2, 1.6, 1.6, p91, {
            ["shape"] = "disc"
        })
    end
end
local function v98(p93, p94, p95, p96) -- name: rope
    -- upvalues: (copy) v_u_21, (copy) v_u_2, (copy) v_u_92, (copy) v_u_3
    local v97 = p94[1] + (p94[1] > 0 and 2.4 or -2.4)
    return {
        v_u_21(p93[1], p93[2], p94[1], p94[2], 1.2, "yellow"),
        v_u_21(p94[1], p94[2], p95[1], p95[2], 1.2, "yellow"),
        v_u_2(p94[1], 0.05, p94[2], 1.6, 1.6, p96, {
            ["shape"] = "disc"
        }),
        v_u_92(p93[1], p93[2], p96),
        v_u_92(p95[1], p95[2], p96),
        v_u_3("deco", v97, 0, p94[2], 1.2, 17, 1.2, p96),
        v_u_3("deco", (v97 + p94[1]) / 2, -0.6, p94[2], 2.4, 0.5, 0.5, p96),
        v_u_3("deco", v97, 9, p94[2], 2.4, 2.4, 2.4, "yellow", {
            ["shape"] = "ball"
        }),
        v_u_3("deco", v97, 6.4, p94[2] + 1.8, 0.2, 2, 2.6, "orange")
    }
end
return {
    {
        ["id"] = "Beam",
        ["name"] = "Rainbow Beam",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "A long thin rainbow. Walk over it and don\'t look down.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v8, {
            v_u_3("deco", 0, -1.9, 8, 4.6, 4.6, 4.6, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", -2.6, -2, 7, 3.4, 3.4, 3.4, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 2.6, -2, 9, 3.4, 3.4, 3.4, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 0, -1.9, 32, 4.6, 4.6, 4.6, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 2.6, -2, 33, 3.4, 3.4, 3.4, "white", {
                ["shape"] = "ball"
            }),
            v_u_27(-2.6, -2, 31, 3.4, "white")
        }),
        ["route"] = {
            v5(0, 13, 1.2),
            v5(0, 21, 1.2),
            v5(0, 29, 1.2),
            v5(0, 36.5, 1.2)
        }
    },
    {
        ["id"] = "Hill",
        ["name"] = "Mountain Gap",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "Up the mountain, jump from top to top, down the other side.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_3("solid", 0, 2, 9.25, 7.6, 4, 8.5, "green", {
                ["shape"] = "ramp"
            }),
            v_u_3("solid", 0, 3.55, 12.45, 7.8, 1.04, 2.2, "white", {
                ["shape"] = "ramp"
            }),
            v_u_2(0, 0, 10.25, 6.8, 6.5, "grey", {
                ["sy"] = 2
            }),
            v_u_2(0, -2, 11.2, 5.2, 3.6, "grey", {
                ["sy"] = 2
            }),
            v_u_2(0, 5, 20, 7.6, 6, "white", {
                ["sy"] = 1
            }),
            v_u_2(0, 4, 20, 7, 5.4, "green", {
                ["sy"] = 2
            }),
            v_u_2(0, 2, 20, 5.8, 4.4, "grey", {
                ["sy"] = 4
            }),
            v_u_2(0, -2, 20, 3.6, 2.8, "grey", {
                ["sy"] = 3
            }),
            v_u_3("deco", 3.2, 7.5, 20, 0.4, 5, 0.4, "black"),
            v_u_3("deco", 3.2, 9, 21.4, 0.2, 2, 2.4, "orange"),
            v_u_3("solid", 0, 2, 30.75, 7.6, 4, 8.5, "green", {
                ["shape"] = "ramp",
                ["yaw"] = 3.141592653589793
            }),
            v_u_3("solid", 0, 3.55, 27.55, 7.8, 1.04, 2.2, "white", {
                ["shape"] = "ramp",
                ["yaw"] = 3.141592653589793
            }),
            v_u_2(0, 0, 29.75, 6.8, 6.5, "grey", {
                ["sy"] = 2
            }),
            v_u_2(0, -2, 28.8, 5.2, 3.6, "grey", {
                ["sy"] = 2
            })
        },
        ["route"] = { v4(0, 12.6, 0, 18.5, 0.7), v4(0, 22.1, 0, 28.1, 0.7) }
    },
    {
        ["id"] = "Truss",
        ["name"] = "Crane Climb",
        ["tier"] = 0,
        ["rise"] = 14,
        ["about"] = "Climb the crane and walk along its arm.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30({ v_u_3("truss", 0, 7, 6, 2, 14, 2, "yellow") }, v41, {
            v_u_3("deco", 3, 9.9, 8.4, 3.6, 4.8, 4.8, "orange"),
            v_u_3("deco", 3, 10.7, 8.9, 3.8, 2, 4, "sky"),
            v_u_3("deco", 0, 9.5, 25, 0.4, 8, 0.4, "black"),
            v_u_3("deco", 0, 4, 25, 5, 5, 5, "sky"),
            v_u_3("deco", 0, 4, 25, 5.2, 5.2, 1, "pink")
        }),
        ["route"] = {
            v6(0, 6, 14, 1),
            v5(0, 13, 1.2),
            v5(0, 21, 1.2),
            v5(0, 29, 1.2),
            v5(0, 36.5, 1.2)
        }
    },
    {
        ["id"] = "ZigBeam",
        ["name"] = "Snake Walk",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Walk along a long thin snake, round every bend up to its head.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v46, {
            v_u_2(0, 0.2, 31.4, 7, 7, "green", {
                ["shape"] = "disc",
                ["sy"] = 2
            }),
            v_u_3("deco", -2.3, 1.1, 32.5, 2, 2, 2, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", 2.3, 1.1, 32.5, 2, 2, 2, "white", {
                ["shape"] = "ball"
            }),
            v_u_3("deco", -2.3, 1.5, 33.1, 1.2, 1.2, 1.2, "black", {
                ["shape"] = "ball"
            }),
            v_u_27(2.3, 1.5, 33.1, 1.2, "black")
        }),
        ["route"] = {
            v5(0, 5.6),
            v5(-5, 8.5, 1.3),
            v5(5, 12.5, 1.3),
            v5(-5, 16.5, 1.3),
            v5(5, 20.5, 1.3),
            v5(-5, 24.5, 1.3),
            v5(0, 30.5, 1.3)
        }
    },
    {
        ["id"] = "Logs",
        ["name"] = "Pencil Hop",
        ["tier"] = 2,
        ["rise"] = 0,
        ["about"] = "Big pencils in the air. Walk to the point, jump to the next one.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v60(-2.6, 8.5, "yellow"), v60(3.2, 15.8, "sky"), (v60(-2.6, 23.1, "green"))),
        ["route"] = {
            v4(-1.1, 4.1, -2.6, 10.1, 0.9),
            v5(-2.6, 15.3, 0.9),
            v4(-2.9, 15.4, 2.7, 17.6, 0.9),
            v5(3.2, 22.6, 0.9),
            v4(3.5, 22.7, -2.1, 24.9, 0.9),
            v5(-2.6, 29.9, 0.9),
            v4(-2.6, 30.5, -2, 36.4, 0.9)
        }
    },
    {
        ["id"] = "Tower",
        ["name"] = "Castle Climb",
        ["tier"] = 2,
        ["rise"] = 20,
        ["about"] = "Three towers, each higher than the last. Climb, jump, climb.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v76(0, 0, 6, 6, -1, "sky"), { v_u_2(8.8, 6, 14.75, 6, 3.5, "orange") }, v76(8.8, 6, 14, 17.5, 1, "purple"), { v_u_2(0, 14, 26.25, 6, 3.5, "orange") }, v76(0, 14, 20, 29, -1, "pink"), { v_u_3("deco", -2.5, 24, 34.5, 0.3, 6, 0.3, "black"), v_u_3("deco", -2.5, 26, 33.2, 0.2, 2, 2.4, "yellow") }),
        ["route"] = {
            v6(0, 6, 6, 1.3),
            v4(1.9, 10.7, 7.2, 14, 1.3),
            v6(8.8, 17.5, 14, 1.3),
            v4(6.9, 22, 1.6, 25.4, 1.3),
            v6(0, 29, 20, 1.3),
            v5(0, 36.5)
        }
    },
    {
        ["id"] = "Wrap",
        ["name"] = "Domino Dodge",
        ["tier"] = 3,
        ["rise"] = 0,
        ["about"] = "Giant dominoes stand in the way. Jump round the end of each one.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v88(3.4, 6.9, 1, "blue", {
            { -2.6, 0 },
            { 2.6, 0 }
        }), { v_u_2(4.2, 0, 10.8, 5.2, 4, "sky"), v_u_2(-4.2, 0, 16.1, 5.2, 4, "sky") }, v88(-3.4, 20, -1, "pink", {
            { -2.6, 2 },
            { -2.6, -2 },
            { 2.6, 0 }
        }), { v_u_2(-4.2, 0, 23.9, 5.2, 4, "yellow"), v_u_2(4.2, 0, 29.2, 5.2, 4, "yellow") }, (v88(3.4, 33.1, 1, "orange", {
            { -2.6, 2 },
            { -2.6, -2 },
            { 2.6, 2 },
            { 2.6, -2 }
        }))),
        ["route"] = {
            v5(4, 2.5),
            v4(4, 4.1, 4.4, 10.4, 0.9, {
                ["vx"] = 4.8,
                ["vf"] = 6.9
            }),
            v4(2.4, 11.6, -3, 15.4, 1.2),
            v5(-4.4, 15.8),
            v4(-4.4, 17.2, -4.4, 23.5, 0.9, {
                ["vx"] = -4.9,
                ["vf"] = 20
            }),
            v4(-2.4, 24.7, 3, 28.5, 1.2),
            v5(4.4, 28.9),
            v4(4.4, 30.3, 4, 36.4, 0.9, {
                ["vx"] = 4.8,
                ["vf"] = 33.1
            })
        }
    },
    {
        ["id"] = "Tightrope",
        ["name"] = "Circus Ropes",
        ["tier"] = 4,
        ["rise"] = 0,
        ["about"] = "Thin ropes, high up in the circus. Walk, turn, jump.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v30(v98({ 0, 5.5 }, { -5, 10 }, { 0, 14.5 }, "pink"), v98({ 5, 15 }, { 8, 20 }, { 3, 24.5 }, "sky"), v98({ -2, 25 }, { -5, 29 }, { 0, 34.5 }, "purple"), { v_u_2(5, 0.05, 15, 2.4, 2.4, "sky", {
                ["shape"] = "disc"
            }), v_u_2(-2, 0.05, 25, 2.4, 2.4, "purple", {
                ["shape"] = "disc"
            }) }),
        ["route"] = {
            v5(-0.3, 5.3),
            v5(-5, 10, 1.7),
            v5(-0.8, 13.8, 1.7),
            v4(-0.6, 14, 4.8, 15, 1.4),
            v5(5.2, 15.4),
            v5(8, 20, 1.7),
            v5(3.8, 23.8, 1.7),
            v4(3.6, 24, -1.8, 25, 1.4),
            v5(-2.2, 25.4),
            v5(-5, 29, 1.7),
            v5(-0.3, 34.7, 1.7)
        }
    }
}
