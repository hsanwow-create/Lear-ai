require("../Sim")
return {
    ["block"] = function(p1, p2, p3, p4, p5, p6, p7) -- name: block
        local v8 = {
            ["kind"] = "solid",
            ["x"] = nil,
            ["y"] = nil,
            ["f"] = nil,
            ["sx"] = nil,
            ["sy"] = 1,
            ["sf"] = nil,
            ["color"] = nil,
            ["x"] = p1,
            ["y"] = p2,
            ["f"] = p3,
            ["sx"] = p4,
            ["sf"] = p5,
            ["color"] = p6
        }
        for v9, v10 in p7 or {} do
            v8[v9] = v10
        end
        v8.y = v8.y - v8.sy / 2
        return v8
    end,
    ["lava"] = function(p11, p12, p13, p14, p15, p16, p17) -- name: lava
        local v18 = {
            ["kind"] = "kill",
            ["x"] = nil,
            ["y"] = nil,
            ["f"] = nil,
            ["sx"] = nil,
            ["sy"] = nil,
            ["sf"] = nil,
            ["color"] = "red",
            ["x"] = p11,
            ["y"] = p12,
            ["f"] = p13,
            ["sx"] = p14,
            ["sy"] = p15,
            ["sf"] = p16
        }
        for v19, v20 in p17 or {} do
            v18[v19] = v20
        end
        return v18
    end,
    ["part"] = function(p21, p22, p23, p24, p25, p26, p27, p28, p29) -- name: part
        local v30 = {
            ["kind"] = p21,
            ["x"] = p22,
            ["y"] = p23,
            ["f"] = p24,
            ["sx"] = p25,
            ["sy"] = p26,
            ["sf"] = p27,
            ["color"] = p28
        }
        for v31, v32 in p29 or {} do
            v30[v31] = v32
        end
        return v30
    end,
    ["jump"] = function(p33, p34, p35, p36, p37, p38) -- name: jump
        local v39 = {
            ["act"] = "jump",
            ["x"] = nil,
            ["f"] = nil,
            ["tx"] = nil,
            ["tf"] = nil,
            ["hard"] = nil,
            ["x"] = p33,
            ["f"] = p34,
            ["tx"] = p35,
            ["tf"] = p36,
            ["hard"] = p37
        }
        for v40, v41 in p38 or {} do
            v39[v40] = v41
        end
        return v39
    end,
    ["bounce"] = function(p42, p43, p44, p45, p46, p47) -- name: bounce
        local v48 = {
            ["act"] = "bounce",
            ["x"] = nil,
            ["f"] = nil,
            ["tx"] = nil,
            ["tf"] = nil,
            ["hard"] = nil,
            ["x"] = p42,
            ["f"] = p43,
            ["tx"] = p44,
            ["tf"] = p45,
            ["hard"] = p46
        }
        for v49, v50 in p47 or {} do
            v48[v49] = v50
        end
        return v48
    end,
    ["run"] = function(p51, p52, p53) -- name: run
        return {
            ["act"] = "run",
            ["x"] = nil,
            ["f"] = nil,
            ["hard"] = nil,
            ["x"] = p51,
            ["f"] = p52,
            ["hard"] = p53
        }
    end,
    ["wait"] = function(p54, p55, p56, p57) -- name: wait
        return {
            ["act"] = "wait",
            ["x"] = nil,
            ["f"] = nil,
            ["period"] = nil,
            ["on"] = nil,
            ["x"] = p54,
            ["f"] = p55,
            ["period"] = p56,
            ["on"] = p57
        }
    end,
    ["climb"] = function(p58, p59, p60, p61) -- name: climb
        return {
            ["act"] = "climb",
            ["x"] = nil,
            ["f"] = nil,
            ["top"] = nil,
            ["hard"] = nil,
            ["x"] = p58,
            ["f"] = p59,
            ["top"] = p60,
            ["hard"] = p61
        }
    end
}
