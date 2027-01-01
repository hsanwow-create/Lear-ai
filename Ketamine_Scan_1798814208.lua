local v1 = require("./Make")
local v2 = v1.block
local v3 = v1.lava
local v4 = v1.part
local v_u_5 = v1.jump
local v6 = v1.run
local v7 = {}
for _, v8 in {
    {
        "orange",
        0,
        1.1,
        5,
        8
    },
    {
        "yellow",
        1.1,
        2,
        8,
        11
    },
    {
        "red",
        3.1,
        3.1,
        11,
        13
    },
    {
        "green",
        2.4,
        3,
        13,
        16.5
    },
    {
        "sky",
        3,
        3,
        16.5,
        20
    },
    {
        "blue",
        3,
        3,
        20,
        23.5
    },
    {
        "purple",
        3,
        2.4,
        23.5,
        27
    },
    {
        "red",
        3.1,
        3.1,
        27,
        29
    },
    {
        "pink",
        2,
        1.1,
        29,
        32
    },
    {
        "orange",
        1.1,
        0,
        32,
        35
    }
} do
    local v9 = v8[1]
    local v10 = v8[2]
    local v11 = v8[3]
    local v12 = math.min(v10, v11)
    local v13 = v8[2]
    local v14 = v8[3]
    local v15 = math.max(v13, v14)
    local v16 = (v8[4] + v8[5]) / 2
    local v17 = v8[5] - v8[4]
    local v18
    if v9 == "red" then
        v18 = v3(0, v15 - 1, v16, 10, 2, v17)
    else
        v18 = v2(0, v12, v16, 10, v17, v9)
    end
    table.insert(v7, v18)
    if v12 >= v15 then
        continue
    end
    local v19 = {
        ["shape"] = "ramp",
        ["sy"] = nil,
        ["yaw"] = nil,
        ["sy"] = v15 - v12,
        ["yaw"] = v8[2] > v8[3] and 3.141592653589793 or 0
    }
    table.insert(v7, v2(0, v15, v16, 10, v17, v9, v19))
end
for v20 = -1, 1, 2 do
    for _, v21 in {
        { 5.4, 9.9, 5 },
        { 8, 11.5, 3.6 },
        { 5.4, 30.1, 5 },
        { 8, 28.5, 3.6 }
    } do
        local v22 = v20 * v21[1]
        local v23 = v21[2]
        local v24 = v21[3]
        local v25 = v21[3]
        local v26 = v21[3]
        table.insert(v7, v4("deco", v22, -1.1, v23, v24, v25, v26, "white", {
            ["shape"] = "ball"
        }))
    end
end
local v27 = { v2(0, 0, 20, 10, 30, "orange"), v4("deco", -1.8, 0.03, 20, 0.4, 0.1, 30, "white"), v4("deco", 1.8, 0.03, 20, 0.4, 0.1, 30, "white") }
for v28, v29 in {
    8,
    16,
    24,
    32
} do
    local v30 = 1 + 0.5 * v28
    for _, v31 in { v30, v30 / 2 } do
        local v32 = v31 - 0.25
        table.insert(v27, v3(0, v32, v29, 10, 0.5, 0.5))
    end
    local v33 = v30 / 2 - 0.3
    local v34 = v30 + 1.4
    table.insert(v27, v4("deco", -5.35, v33, v29, 0.7, v34, 1.4, "white"))
    local v35 = v30 / 2 - 0.3
    local v36 = v30 + 1.4
    table.insert(v27, v4("deco", 5.35, v35, v29, 0.7, v36, 1.4, "white"))
end
local v37 = { v2(0, 0, 6.25, 10, 2.5, "sky"), v2(0, 0, 33.75, 10, 2.5, "sky") }
for v38 = 1, 5 do
    for v39 = -1, 1 do
        local v40 = v39 * 5
        local v41 = v38 * 5 + 5
        local v42
        if (v38 + v39) % 2 == 1 then
            v42 = v2(v40, 0, v41, 5, 5, v38 % 2 == 1 and "white" or "sky")
        else
            v42 = v3(v40, -0.35, v41, 5, 1.3, 5)
        end
        table.insert(v37, v42)
    end
end
for v43 = -1, 1, 2 do
    local v44 = v43 == 1 and "white" or "black"
    local v45 = v43 * 11
    table.insert(v37, v4("solid", v45, -0.4, 20, 4.4, 1.2, 4.4, v44, {
        ["shape"] = "disc"
    }))
    local v46 = v43 * 11
    table.insert(v37, v4("solid", v46, 1.6, 20, 2, 3, 2, v44, {
        ["shape"] = "disc"
    }))
    local v47 = v43 * 11
    table.insert(v37, v4("solid", v47, 4, 20, 3, 3, 3, v44, {
        ["shape"] = "ball"
    }))
end
local v48 = { v2(0, 0, 7, 10, 4, "yellow"), v2(0, 0, 20, 10, 3, "yellow"), v2(0, 0, 33, 10, 4, "yellow") }
for v49, v50 in { 7.5, 20, 32.5 } do
    local v51 = (v49 == 2 and 1 or -1) * 2.1
    table.insert(v48, v3(v51, 0.35, v50, 5.8, 0.5, 0.5))
    table.insert(v48, v3(0, 6.5, v50, 10, 0.8, 3))
    for v52 = -5.4, 5.4, 10.8 do
        table.insert(v48, v4("deco", v52, 2.95, v50, 0.8, 7.9, 1.5, "white"))
    end
end
for _, v53 in {
    { 9, 12.9 },
    { 16.3, 18.5 },
    { 21.5, 23.7 },
    { 27.1, 31 }
} do
    local v54 = (v53[1] + v53[2]) / 2
    local v55 = v53[2] - v53[1]
    table.insert(v48, v2(0, 0, v54, 10, v55, "green"))
end
local v56 = { v2(0, 0, 6.5, 10, 3, "white"), v2(0, 0, 20, 14, 24, "sky"), v2(0, 0, 33.5, 10, 3, "white") }
for v57, v58 in {
    11,
    17,
    23,
    29
} do
    local v59 = v57 % 2 == 1 and 1 or -1
    for v60 = 1.5, 5.5, 2 do
        local v61 = v59 * -2.2
        table.insert(v56, v3(v61, v60, v58, 9.6, 0.5, 0.5))
    end
    local v62 = v59 == 1 and "yellow" or "green"
    local v63 = v59 * 3
    table.insert(v56, v4("deco", v63, 3.4, v58, 0.8, 6.8, 1.2, v62))
    local v64 = v59 * 5.2
    table.insert(v56, v4("deco", v64, 0.03, v58, 3.6, 0.1, 3, v62))
    local v65 = v59 * -7.2
    table.insert(v56, v4("deco", v65, 3, v58, 0.8, 7.6, 1.2, "white"))
    if v57 >= 4 then
        break
    end
    local v66 = v58 + 3
    table.insert(v56, v3(-0.9, 0.35, v66, 0.5, 0.5, 4.9))
    local v67 = v58 + 3
    table.insert(v56, v3(0.9, 0.35, v67, 0.5, 0.5, 4.9))
end
local v68 = { v_u_5(-2.2, 4.3, -3.8, 10, 1.3) }
local v69 = {}
local function v78(p70, p71, p72, p73) -- name: hop
    -- upvalues: (copy) v_u_5
    local v74 = p71[1] - p70[1]
    local v75 = p71[3] - p70[3]
    local v76 = v74 * v74 + v75 * v75
    local v77 = math.sqrt(v76)
    return v_u_5(p70[1] + v74 / v77 * p72, p70[3] + v75 / v77 * p72, p71[1], p71[3], p73)
end
for v79, v80 in {
    "sky",
    "blue",
    "purple",
    "pink",
    "purple",
    "blue",
    "sky"
} do
    local v81 = v79 % 2 == 1 and -1 or 1
    local v82 = v81 * 4.6
    local v83 = 1.25 * v79
    local v84 = 7 + 3.2 * v79
    table.insert(v69, v2(v82, v83, v84, 6, 4.6, v80, {
        ["sy"] = 2
    }))
    local v85 = v83 + 0.3
    local v86 = v84 - 2.05
    table.insert(v69, v3(v82, v85, v86, 6, 0.5, 0.5))
    local v87 = v82 + v81 * 2.75
    local v88 = v83 + 0.3
    local v89 = v84 + 0.25
    table.insert(v69, v3(v87, v88, v89, 0.5, 0.5, 4.1))
    local v90
    if v79 < 7 then
        v90 = v_u_5(v81 * 2.4, v84 + 1.4, v81 * -3, v84 + 3.4, 1.3)
    else
        v90 = v_u_5(-3.4, v84 + 1.5, -2, 36.5, 1.3)
    end
    table.insert(v68, v90)
end
local v91 = {
    { -3.4, 0, 10.2 },
    { -9.4, 1, 14.1 },
    { -10.2, 2, 21.3 },
    { -3.2, 1, 25.2 },
    { -0.4, 2, 18.5 },
    { 7, 1, 15.4 },
    { 10, 2, 22.1 },
    { 5.3, 1, 28.6 }
}
local v92 = { v_u_5(-1.1, 4.3, -3.4, 10.2, 1.8) }
local v93 = {}
local v94 = {
    "white",
    "yellow",
    "green",
    "sky",
    "blue",
    "purple",
    "pink",
    "white"
}
for v95, v96 in v91 do
    local v97 = v96[1]
    local v98 = v96[2]
    local v99 = v96[3]
    local v100 = v94[v95]
    table.insert(v93, v2(v97, v98, v99, 3.6, 3.6, v100, {
        ["shape"] = "disc",
        ["sy"] = 2
    }))
    local v101 = v96[1]
    local v102 = v96[2] - 1.35
    local v103 = v96[3]
    table.insert(v93, v3(v101, v102, v103, 6.6, 0.5, 6.6, {
        ["shape"] = "disc"
    }))
    local v104 = v91[v95 + 1] or { 2.5, 0, 36.1 }
    table.insert(v92, v78(v96, v104, 1.05, 1.8))
end
return {
    {
        ["id"] = "Lava",
        ["name"] = "Laser Lines",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "Three red lasers lie across the floor. Hop over each one.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v2(0, 0, 6.75, 10, 3.5, "white"),
            v2(0, 0, 11.5, 10, 6, "sky"),
            v2(0, 0, 16, 10, 3, "white"),
            v2(0, 0, 20.5, 10, 6, "sky"),
            v2(0, 0, 25, 10, 3, "white"),
            v2(0, 0, 29.5, 10, 6, "sky"),
            v2(0, 0, 33.75, 10, 2.5, "white"),
            v3(0, 0.35, 11.5, 10, 0.5, 0.5),
            v3(0, 0.35, 20.5, 10, 0.5, 0.5),
            v3(0, 0.35, 29.5, 10, 0.5, 0.5)
        },
        ["route"] = { v_u_5(0, 9, 0, 14, 0.6), v_u_5(0, 18, 0, 23, 0.6), v_u_5(0, 27, 0, 32, 0.6) }
    },
    {
        ["id"] = "Rainbow",
        ["name"] = "Rainbow Hop",
        ["tier"] = 0,
        ["rise"] = 0,
        ["about"] = "Walk over the rainbow, but red is hot. Jump over it!",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v7,
        ["route"] = { v_u_5(0, 9, 0, 14.8, 0.6), v_u_5(0, 25.2, 0, 30.7, 0.6) }
    },
    {
        ["id"] = "Hurdles",
        ["name"] = "Hot Hurdles",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Four glowing hurdles, each one higher. Jump on time.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v27,
        ["route"] = {
            v_u_5(0, 4.6, 0, 10.6, 0.7),
            v_u_5(0, 12.6, 0, 18.6, 0.7),
            v_u_5(0, 20.6, 0, 26.6, 0.7),
            v_u_5(0, 28.6, 0, 34.6, 0.7)
        }
    },
    {
        ["id"] = "Checkers",
        ["name"] = "Lava Chess",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Touch only the white and blue squares. The red ones burn.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v37,
        ["route"] = {
            v6(0, 10),
            v_u_5(-1, 11, -5, 15, 0.8),
            v_u_5(-4, 16, 0, 20, 0.8),
            v_u_5(1, 21, 5, 25, 0.8),
            v_u_5(4, 26, 0, 30, 0.8)
        }
    },
    {
        ["id"] = "LowRoof",
        ["name"] = "Mind Your Head",
        ["tier"] = 2,
        ["rise"] = 0,
        ["about"] = "Do not jump under the red roofs. Jump where the floor is green.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v48,
        ["route"] = {
            v6(3.1, 7.5, 1.5),
            v_u_5(1.2, 12.1, -1.2, 17.6, 1.5),
            v6(-3.1, 20, 1.5),
            v_u_5(-1.2, 22.9, 1.2, 28.4, 1.5),
            v6(3.1, 32.5, 1.5)
        }
    },
    {
        ["id"] = "Slalom",
        ["name"] = "Laser Slalom",
        ["tier"] = 3,
        ["rise"] = 0,
        ["about"] = "Run a snake line round the laser fences and hop the lasers on the ice.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v56,
        ["route"] = {
            v6(5, 11, 1.4),
            v6(5, 14),
            v_u_5(3.3, 14, -3.1, 14, 1.4),
            v6(-5, 14),
            v6(-5, 17, 1.4),
            v6(-5, 20),
            v_u_5(-3.3, 20, 3.1, 20, 1.4),
            v6(5, 20),
            v6(5, 23, 1.4),
            v6(5, 26),
            v_u_5(3.3, 26, -3.1, 26, 1.4),
            v6(-5, 26),
            v6(-5, 29, 1.4),
            v6(-2, 33.5)
        }
    },
    {
        ["id"] = "LavaStairs",
        ["name"] = "Lava Stairs",
        ["tier"] = 4,
        ["rise"] = 10,
        ["about"] = "Zigzag up the stairs. The glowing edges burn your feet.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v69,
        ["route"] = v68
    },
    {
        ["id"] = "HotStones",
        ["name"] = "Hot Stones",
        ["tier"] = 5,
        ["rise"] = 0,
        ["about"] = "Tiny stones with burning rims. Land right in the middle.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v93,
        ["route"] = v92
    }
}
