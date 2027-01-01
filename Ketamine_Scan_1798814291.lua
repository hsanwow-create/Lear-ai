local v1 = require("./Make")
local v_u_2 = v1.block
local v_u_3 = v1.part
local v4 = v1.lava
local v5 = v1.jump
local v6 = v1.wait
local function v15(p7, p8, p9, p10, p11, p12, p13, p14) -- name: deco
    -- upvalues: (copy) v_u_3
    return v_u_3("deco", p7, p8, p9, p10, p11, p12, p13, p14)
end
local v16 = {
    v_u_2(0, 0, 20, 8.8, 8.8, "yellow", {
        ["shape"] = "disc",
        ["sy"] = 1.4,
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "y",
            ["amp"] = 8.5,
            ["period"] = 6,
            ["phase"] = 0.02
        }
    }),
    v_u_3("deco", 0, 3.5, 20, 0.9, 9, 0.9, "white", {
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "y",
            ["amp"] = 4.9,
            ["period"] = 6,
            ["phase"] = 0.02
        }
    }),
    v_u_3("deco", 0, 2.5, 20, 3, 11, 3, "purple", {
        ["shape"] = "disc"
    }),
    v15(0, 12.4, 20, 2.4, 2.4, 2.4, "yellow", {
        ["shape"] = "ball"
    })
}
local v17 = {
    ["kind"] = "slide",
    ["axis"] = "f",
    ["amp"] = 3.6,
    ["period"] = 3.6,
    ["phase"] = -0.038
}
local v18 = {
    ["kind"] = "blink",
    ["period"] = 3,
    ["on"] = 0.6,
    ["phase"] = -0.01
}
local v19 = {
    ["kind"] = "blink",
    ["period"] = 3,
    ["on"] = 0.6,
    ["phase"] = 0.67
}
for v20, v21 in {
    16,
    12,
    8,
    4
} do
    local v22 = 7.5 + v20
    local v23 = v20 % 2 == 1 and "pink" or "white"
    table.insert(v16, v15(0, v22, 20, v21, 1, v21, v23, {
        ["shape"] = "disc"
    }))
end
for v24, v25 in { "sky", "green", "orange" } do
    local v26 = {
        ["shape"] = "disc",
        ["sy"] = 9,
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "y",
            ["amp"] = 10.4,
            ["period"] = 6,
            ["phase"] = nil,
            ["phase"] = v24 / 4 + 0.02
        }
    }
    table.insert(v16, v_u_2(0, 7.5, 20, 2, 2, "white", v26))
    local v27 = {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "y",
            ["amp"] = 10.4,
            ["period"] = 6,
            ["phase"] = nil,
            ["phase"] = v24 / 4 + 0.02
        }
    }
    table.insert(v16, v15(0, 6.3, 20, 5.8, 5.8, 5.8, v25, v27))
end
local v28 = {}
for v29, v30 in {
    "white",
    "sky",
    "pink",
    "purple",
    "white"
} do
    local v31 = v29 % 2 == 1 and -3.8 or 3.8
    local v32 = 5 + 5 * v29
    local v33 = {
        ["kind"] = "blink",
        ["period"] = 3.6,
        ["on"] = 0.46,
        ["phase"] = nil,
        ["phase"] = -0.03 - 0.62 * v29 / 3.6
    }
    table.insert(v28, v_u_2(v31, 0, v32, 5.2, 4.4, v30, {
        ["sy"] = 4,
        ["look"] = "glass",
        ["motion"] = nil,
        ["motion"] = v33
    }))
    for v34 = -1, 1, 2 do
        local v35 = v31 + v34 * 1.1
        local v36 = v32 - 2.2
        table.insert(v28, v15(v35, -1.4, v36, 0.9, 1.5, 0.3, "black", {
            ["motion"] = v33
        }))
    end
end
local v37 = {
    v_u_2(0, 4, 24.4, 4.8, 5, "yellow", {
        ["sy"] = 1.4,
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "x",
            ["amp"] = 6,
            ["period"] = 4.8,
            ["phase"] = -0.01
        }
    }),
    v4(0, 3.5, 24.4, 4.6, 4.6, 4.6, {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "x",
            ["amp"] = 6,
            ["period"] = 4.8,
            ["phase"] = 0.3233333333333333
        }
    }),
    v4(0, 3.5, 24.4, 4.6, 4.6, 4.6, {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "x",
            ["amp"] = 6,
            ["period"] = 4.8,
            ["phase"] = 0.6566666666666666
        }
    }),
    v_u_2(-5.2, 0, 9.8, 3.6, 3.6, "green", {
        ["shape"] = "disc",
        ["sy"] = 1.6
    }),
    v_u_2(1.6, 0, 11.6, 3.6, 3.6, "sky", {
        ["shape"] = "disc",
        ["sy"] = 1.6
    }),
    v_u_3("deco", -3.4, -3.5, 24.4, 1.2, 14.9, 2, "white", nil),
    v_u_3("deco", 5.6, -3.5, 24.4, 1.2, 14.9, 2, "white", nil),
    v15(1.1, 3.5, 24.4, 9, 0.9, 0.9, "grey")
}
for v38 = 0, 20 do
    local v39 = ({
        "pink",
        "orange",
        "yellow",
        "green",
        "sky",
        "blue",
        "purple"
    })[v38 % 7 + 1]
    local v40 = {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "orbit",
            ["axis"] = "x",
            ["amp"] = 6,
            ["period"] = 4.8,
            ["phase"] = nil,
            ["phase"] = v38 / 21 - 0.01
        }
    }
    table.insert(v37, v15(3.6, 3.5, 24.4, 1.9, 1.9, 1.9, v39, v40))
end
local function v48(p41, p42, p43, p44, p45, p46) -- name: crab
    -- upvalues: (copy) v_u_2
    local v47 = {
        ["sy"] = 2.4,
        ["motion"] = nil,
        ["motion"] = {
            ["kind"] = "slide",
            ["axis"] = "x",
            ["amp"] = nil,
            ["period"] = 2.4,
            ["phase"] = nil,
            ["amp"] = p44,
            ["phase"] = p45
        }
    }
    return v_u_2(p41, p42, p43, 4, 3, p46, v47)
end
local v49 = {
    ["kind"] = "slide",
    ["axis"] = "f",
    ["amp"] = 2.4,
    ["period"] = 2.4,
    ["phase"] = 0.52
}
local v50 = {
    v48(-2.6, 1.5, 10.2, 2.4, 0.02, "orange"),
    v48(5.4, 3, 14.3, 3, 0.52, "pink"),
    v48(-4.2, 4.5, 18.4, 3, 0.02, "sky"),
    v48(5.4, 6, 22.5, 3, 0.52, "purple"),
    v_u_2(0, 7.5, 30.2, 4, 4.4, "green", {
        ["sy"] = 2.4,
        ["motion"] = nil,
        ["motion"] = v49
    }),
    v_u_3("deco", 0, 6, 27.9, 2.2, 2.2, 2.2, "yellow", {
        ["shape"] = "ball",
        ["motion"] = nil,
        ["motion"] = v49
    }),
    v_u_2(5.4, 0, 9, 3.4, 3.4, "yellow", {
        ["shape"] = "disc",
        ["sy"] = 1.6
    })
}
for v51 = 1, 4 do
    local v52 = v50[v51]
    for v53 = -1, 1, 2 do
        local v54 = v52.x + v53 * 2.7
        local v55 = v52.y - 0.5
        local v56 = v52.f
        local v57 = v52.color
        local v58 = {
            ["shape"] = "ball",
            ["motion"] = nil,
            ["motion"] = v52.motion
        }
        table.insert(v50, v15(v54, v55, v56, 2.2, 2.2, 2.2, v57, v58))
        local v59 = v52.x + v53 * 0.9
        local v60 = v52.y + 0.2
        local v61 = v52.f - 1.6
        local v62 = {
            ["motion"] = v52.motion
        }
        table.insert(v50, v15(v59, v60, v61, 0.9, 1.2, 0.3, "black", v62))
    end
end
return {
    {
        ["id"] = "Slider",
        ["name"] = "Mini Wagon",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "A little wagon rolls back and forth. Jump on when it is near, off when it is far.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_2(0, 0, 20, 8, 17.6, "sky", {
                ["motion"] = v17
            }),
            v_u_2(-4.4, 1.2, 20, 0.8, 17.6, "yellow", {
                ["sy"] = 2.2,
                ["motion"] = nil,
                ["motion"] = v17
            }),
            v_u_2(4.4, 1.2, 20, 0.8, 17.6, "yellow", {
                ["sy"] = 2.2,
                ["motion"] = nil,
                ["motion"] = v17
            }),
            v_u_3("deco", -4.2, -1.9, 14.7, 3, 3, 3, "black", {
                ["shape"] = "ball",
                ["motion"] = nil,
                ["motion"] = v17
            }),
            v_u_3("deco", 4.2, -1.9, 14.7, 3, 3, 3, "black", {
                ["shape"] = "ball",
                ["motion"] = nil,
                ["motion"] = v17
            }),
            v_u_3("deco", -4.2, -1.9, 25.3, 3, 3, 3, "black", {
                ["shape"] = "ball",
                ["motion"] = nil,
                ["motion"] = v17
            }),
            v15(4.2, -1.9, 25.3, 3, 3, 3, "black", {
                ["shape"] = "ball",
                ["motion"] = nil,
                ["motion"] = v17
            })
        },
        ["route"] = {
            v6(0, 3.2, 3.6),
            v5(0, 4, 0, 9.1, 0.5),
            v6(0, 21.7, 3.6, 1),
            v5(0, 30.8, 0, 36.3, 0.5)
        }
    },
    {
        ["id"] = "Blink",
        ["name"] = "Blinking Blocks",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Two blocks that come and go. The lamp is on while the block is there.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_2(0, 0, 13.4, 9, 9.4, "sky", {
                ["motion"] = v18
            }),
            v_u_2(0, 0, 26.6, 9, 9.4, "pink", {
                ["motion"] = v19
            }),
            v_u_3("deco", 5.2, 1.3, 13.4, 1, 13.4, 1, "white", nil),
            v_u_3("deco", 5.2, 1.3, 26.6, 1, 13.4, 1, "white", nil),
            v_u_3("deco", 5.2, 9.1, 13.4, 3, 3, 3, "sky", {
                ["shape"] = "ball",
                ["look"] = "neon",
                ["motion"] = nil,
                ["motion"] = v18
            }),
            v15(5.2, 9.1, 26.6, 3, 3, 3, "pink", {
                ["shape"] = "ball",
                ["look"] = "neon",
                ["motion"] = nil,
                ["motion"] = v19
            })
        },
        ["route"] = {
            v6(0, 2.6, 3),
            v5(0, 4, 0, 10.4, 0.6),
            v5(0, 17.1, 0, 23.6, 0.6),
            v5(0, 30.3, 0, 36.5, 0.6)
        }
    },
    {
        ["id"] = "Belt",
        ["name"] = "Airport Belts",
        ["tier"] = 1,
        ["rise"] = 0,
        ["about"] = "Two belts rush you forward. Jump before they throw you off.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_3("conveyor", 0, -0.5, 13.45, 8, 1, 9.3, "blue", {
                ["push"] = 9
            }),
            v_u_3("conveyor", 0, -0.5, 26.55, 8, 1, 9.3, "purple", {
                ["push"] = 9
            }),
            v_u_2(-4.4, 1, 13.45, 0.8, 9.3, "orange", {
                ["sy"] = 2
            }),
            v_u_2(4.4, 1, 13.45, 0.8, 9.3, "orange", {
                ["sy"] = 2
            }),
            v_u_2(-4.4, 1, 26.55, 0.8, 9.3, "orange", {
                ["sy"] = 2
            }),
            v_u_2(4.4, 1, 26.55, 0.8, 9.3, "orange", {
                ["sy"] = 2
            }),
            v_u_3("deco", -4.4, 4.5, 26.55, 1.4, 11, 2.8, "white", nil),
            v_u_3("deco", 4.4, 4.5, 26.55, 1.4, 11, 2.8, "white", nil),
            v15(0, 11.2, 26.55, 12, 2.8, 4, "yellow")
        },
        ["route"] = { v5(0, 4, 0, 10.6, 0.95), v5(0, 17.1, 0, 23.7, 0.95), v5(0, 30.2, 0, 36.6, 0.95) }
    },
    {
        ["id"] = "Lift",
        ["name"] = "Up We Go Lift",
        ["tier"] = 2,
        ["rise"] = 8,
        ["about"] = "Hop on the lift when it is low. Hop off when it is high.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_2(0, 4, 13.2, 10, 10, "yellow", {
                ["motion"] = {
                    ["kind"] = "slide",
                    ["axis"] = "y",
                    ["amp"] = 4.5,
                    ["period"] = 3.6,
                    ["phase"] = -0.03
                }
            }),
            v_u_2(0, 8, 26.4, 9, 10, "green"),
            v_u_3("deco", -5.8, 8.5, 13.2, 1.4, 25, 2.4, "white", nil),
            v_u_3("deco", 5.8, 8.5, 13.2, 1.4, 25, 2.4, "white", nil),
            v_u_3("deco", 0, 23, 10.5, 14.4, 4, 5.4, "orange", {
                ["shape"] = "ramp"
            }),
            v15(0, 23, 15.9, 14.4, 4, 5.4, "orange", {
                ["shape"] = "ramp",
                ["yaw"] = 3.141592653589793
            })
        },
        ["route"] = {
            v6(0, 2.6, 3.6),
            v5(0, 4, 0, 9.4, 1),
            v6(0, 15, 3.6),
            v5(0, 17.2, 0, 22.6, 1),
            v5(0, 30.4, 0, 36.4, 1)
        }
    },
    {
        ["id"] = "BeltBack",
        ["name"] = "Parcel Belts",
        ["tier"] = 2,
        ["rise"] = 0,
        ["about"] = "Belts for parcels, not for people! They push you sideways and back.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = {
            v_u_3("conveyor", 0, -0.5, 11, 5, 1, 11, "sky", {
                ["push"] = 8,
                ["yaw"] = 1.5707963267948966
            }),
            v_u_3("conveyor", 2, -0.5, 20, 7, 1, 6.2, "purple", {
                ["push"] = -8
            }),
            v_u_3("conveyor", 0, -0.5, 29, 5, 1, 11, "pink", {
                ["push"] = 8,
                ["yaw"] = -1.5707963267948966
            }),
            v_u_2(-6.9, 6, 11, 3, 5, "orange", {
                ["sy"] = 7.5
            }),
            v_u_3("deco", -5.35, 2, 11, 0.2, 4, 3.8, "black", nil),
            v_u_2(6.9, 6, 29, 3, 5, "orange", {
                ["sy"] = 7.5
            }),
            v_u_3("deco", 5.35, 2, 29, 0.2, 4, 3.8, "black", nil),
            v_u_2(7.2, 2.4, 11.2, 3.4, 3.4, "yellow", {
                ["sy"] = 3.4
            }),
            v_u_2(-7.2, 2.4, 28.8, 3.4, 3.4, "green", {
                ["sy"] = 3.4
            })
        },
        ["route"] = {
            v5(-1, 4, -2, 10.6, 1.1),
            v5(1, 12.5, 2, 18.8, 1.1),
            v5(2, 22.2, 2.5, 28.4, 1.1),
            v5(-1, 30.5, 0, 36.6, 1.1)
        }
    },
    {
        ["id"] = "Carousel",
        ["name"] = "Merry-Go-Round",
        ["tier"] = 3,
        ["rise"] = 0,
        ["about"] = "One seat is free, giant lollipops have the others. Ride half way round and jump off.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v16,
        ["route"] = {
            v6(0, 1, 6),
            v5(0, 4.4, 0, 17.2, 1.8, {
                ["onto"] = 1
            }),
            v6(0, 19, 6, 1),
            v5(0, 23.6, 0, 36.5, 1.8, {
                ["on"] = 1
            })
        }
    },
    {
        ["id"] = "Ghosts",
        ["name"] = "Ghost Steps",
        ["tier"] = 3,
        ["rise"] = 0,
        ["about"] = "Five ghosts appear one after the other. Follow the wave.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v28,
        ["route"] = {
            v6(-2, 2.4, 3.6),
            v5(-2.4, 4, -3.6, 9.6, 1.1),
            v5(-2.2, 10.7, 3, 14.6, 1.1),
            v5(2.2, 15.7, -3, 19.6, 1.1),
            v5(-2.2, 20.7, 3, 24.6, 1.1),
            v5(2.2, 25.7, -3, 29.6, 1.1),
            v5(-2.8, 30.9, -2, 36.8, 1.1)
        }
    },
    {
        ["id"] = "BigWheel",
        ["name"] = "Big Wheel",
        ["tier"] = 4,
        ["rise"] = 7,
        ["about"] = "Hop into the gondola between the red balls, ride over the top and jump out up high.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v37,
        ["route"] = {
            v5(-2.3, 4.3, -5, 9.4, 1.8),
            v5(-4.2, 10.1, 1.2, 11.4, 1.8),
            v6(1.6, 10.6, 4.8),
            v5(1.4, 12.6, 0, 22.9, 1.8, {
                ["onto"] = 1
            }),
            v6(0, 22.9, 4.8, 1),
            v5(0, 26, 0, 36.2, 1.8, {
                ["on"] = 1
            })
        }
    },
    {
        ["id"] = "Shuffle",
        ["name"] = "Crab Shuffle",
        ["tier"] = 5,
        ["rise"] = 9,
        ["about"] = "Four crabs run sideways, a turtle swims along. Hop up over their backs when they meet.",
        ["parts"] = nil,
        ["route"] = nil,
        ["parts"] = v50,
        ["route"] = {
            v5(2.5, 4.3, 5.1, 8.7, 1.8),
            v6(5.2, 8.8, 2.4),
            v5(4.6, 9, -1.8, 10, 1.8, {
                ["onto"] = 1
            }),
            v5(-1.6, 10.7, 4.6, 14, 1.8, {
                ["on"] = 1,
                ["onto"] = 2
            }),
            v6(5.4, 14.3, 2.4, 2),
            v5(4.5, 14.9, -3.4, 18.1, 1.8, {
                ["on"] = 2,
                ["onto"] = 3
            }),
            v5(-3.2, 19, 4.6, 22.2, 1.8, {
                ["on"] = 3,
                ["onto"] = 4
            }),
            v6(5.4, 22.5, 2.4, 4),
            v5(4.7, 23.2, 0, 29.2, 1.8, {
                ["on"] = 4,
                ["onto"] = 5
            }),
            v5(0, 31.6, 0, 36, 1.8, {
                ["on"] = 5
            })
        }
    }
}
