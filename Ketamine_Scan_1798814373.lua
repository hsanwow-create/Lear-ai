local v_u_1 = require("./Sim")
local v_u_2 = {
    ["WIDE"] = 3,
    ["DEEP"] = 6
}
v_u_2.MAX = v_u_2.WIDE * v_u_2.DEEP - 1
v_u_2.HEIGHT = 20
local v_u_3 = {
    0,
    1,
    0,
    -1
}
local v_u_4 = {
    -1,
    0,
    1,
    0
}
local v_u_5 = v_u_2.DEEP
function v_u_2.rows(p6) -- name: rows
    -- upvalues: (copy) v_u_2
    local v7 = p6 + 2
    local v8 = v_u_2.DEEP
    return math.min(v7, v8)
end
function v_u_2.room(p9) -- name: room
    -- upvalues: (copy) v_u_2
    return p9 * v_u_2.WIDE - 1
end
function v_u_2.need(p10) -- name: need
    -- upvalues: (copy) v_u_2
    local v11 = (p10 + 1) / v_u_2.WIDE
    return math.ceil(v11)
end
local function v_u_20(p12, p13, p14) -- name: walk
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
    local v15 = 1
    local v16 = v_u_5
    local v17 = {
        [v16 * 100 + v15] = true
    }
    for v18 = 1, p13 do
        v15 = v15 + v_u_3[p12[v18]]
        v16 = v16 + v_u_4[p12[v18]]
        local v19
        if v15 >= 1 and v15 <= v_u_2.WIDE and v_u_2.DEEP - (p14 or v_u_2.DEEP) < v16 then
            v19 = v16 <= v_u_2.DEEP
        else
            v19 = false
        end
        if not v19 or v17[v16 * 100 + v15] then
            return nil, 0, 0
        end
        v17[v16 * 100 + v15] = true
    end
    return v17, v15, v16
end
function v_u_2.valid(p21, p22) -- name: valid
    -- upvalues: (copy) v_u_2, (copy) v_u_20
    for _, v23 in p21 do
        if v23 == 1 or (v23 == 2 or (v23 == 3 or v23 == 4)) then
            continue
        end
        return false
    end
    local v24
    if #p21 <= v_u_2.MAX then
        v24 = v_u_20(p21, #p21, p22) ~= nil
    else
        v24 = false
    end
    return v24
end
local function v_u_38(p25, p26, p27, p28) -- name: free
    -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
    local v29 = { p27 * 100 + p26 }
    local v30 = 0
    local v31 = {}
    while #v29 > 0 do
        local v32 = table.remove(v29)
        for v33 = 1, 4 do
            local v34 = v32 % 100 + v_u_3[v33]
            local v35 = v32 // 100 + v_u_4[v33]
            local v36 = v35 * 100 + v34
            local v37
            if v34 >= 1 and v34 <= v_u_2.WIDE and v_u_2.DEEP - (p28 or v_u_2.DEEP) < v35 then
                v37 = v35 <= v_u_2.DEEP
            else
                v37 = false
            end
            if not v37 or (p25[v36] or v31[v36]) then
                continue
            end
            v31[v36] = true
            v30 = v30 + 1
            table.insert(v29, v36)
        end
    end
    return v30
end
function v_u_2.nextDir(p39, p40) -- name: nextDir
    -- upvalues: (copy) v_u_20, (copy) v_u_5, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_38
    local v41, v42, v43 = v_u_20(p39, #p39, p40)
    if not v41 then
        return nil
    end
    local v44 = (-1 / 0)
    local v45 = nil
    for v46, v47 in (v_u_5 - v43) % 2 == 0 and {
        2,
        1,
        3,
        4
    } or {
        4,
        1,
        3,
        2
    } do
        local v48 = v42 + v_u_3[v47]
        local v49 = v43 + v_u_4[v47]
        local v50 = v49 * 100 + v48
        local v51
        if v48 >= 1 and v48 <= v_u_2.WIDE and v_u_2.DEEP - (p40 or v_u_2.DEEP) < v49 then
            v51 = v49 <= v_u_2.DEEP
        else
            v51 = false
        end
        if not v51 or v41[v50] then
            continue
        end
        v41[v50] = true
        local v52 = v_u_38(v41, v48, v49, p40) * 10 - v46
        v41[v50] = nil
        if v44 >= v52 then
            continue
        end
        v45 = v47
        v44 = v52
    end
    return v45
end
function v_u_2.turn(p53, p54, p55) -- name: turn
    -- upvalues: (copy) v_u_20, (copy) v_u_2
    for v56 = 1, 3 do
        local v57 = table.move(p53, 1, p54 - 1, 1, {})
        v57[p54] = (p53[p54] + v56 - 1) % 4 + 1
        if not v_u_20(v57, p54, p55) then
            continue
        end
        for v58 = p54 + 1, #p53 do
            v57[v58] = (p53[v58] + v56 - 1) % 4 + 1
            if v_u_20(v57, v58, p55) then
                continue
            end
            v57[v58] = nil
            local v59 = v_u_2.nextDir(v57, p55)
            if not v59 then
                break
            end
            v57[v58] = v59
        end
        if #v57 ~= #p53 then
            break
        end
        return v57
    end
    return nil
end
function v_u_2.spots(p60, p61) -- name: spots
    -- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
    local v62 = 0 * v_u_1.SPAN
    local v63 = v_u_2.HEIGHT
    local v64 = (v_u_5 - 1) * v_u_1.SPAN
    local v65 = {}
    for v66, v67 in p60 do
        v65[v66] = {
            ["x"] = v62,
            ["y"] = v63,
            ["z"] = v64,
            ["dir"] = v67
        }
        v62 = v62 + v_u_3[v67] * v_u_1.SPAN
        v64 = v64 + v_u_4[v67] * v_u_1.SPAN
        v63 = v63 + (p61[v66] or 0)
    end
    local v68 = {
        ["x"] = v62,
        ["y"] = v63,
        ["z"] = v64,
        ["dir"] = p60[#p60] or 1
    }
    table.insert(v65, v68)
    return v65
end
function v_u_2.place(p69, p70, p71, p72) -- name: place
    local v73 = p69.dir
    if v73 == 1 then
        return p69.x + p70, p69.y + p71, p69.z - p72
    elseif v73 == 2 then
        return p69.x + p72, p69.y + p71, p69.z + p70
    elseif v73 == 3 then
        return p69.x - p70, p69.y + p71, p69.z + p72
    else
        return p69.x - p72, p69.y + p71, p69.z - p70
    end
end
function v_u_2.unplace(p74, p75, p76, p77) -- name: unplace
    local v78 = p75 - p74.x
    local v79 = p77 - p74.z
    local v80 = p76 - p74.y
    local v81 = p74.dir
    if v81 == 1 then
        return v78, v80, -v79
    elseif v81 == 2 then
        return v79, v80, v78
    elseif v81 == 3 then
        return -v78, v80, v79
    else
        return -v79, v80, -v78
    end
end
return v_u_2
