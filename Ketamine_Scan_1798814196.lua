local v_u_1 = game:GetService("HttpService")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = v3:WaitForChild("ObbyNet")
local v5 = v3:WaitForChild("Obby")
local v_u_6 = require(v5:WaitForChild("Tops"))
local v_u_7 = require(v5:WaitForChild("Ui"))
local v8 = {}
local v_u_9 = {
    ["Playtime"] = "sky",
    ["Money"] = "green",
    ["Robux"] = "purple"
}
local v_u_10 = { Color3.fromRGB(255, 208, 40), Color3.fromRGB(214, 220, 236), Color3.fromRGB(226, 140, 74) }
local v_u_11 = v_u_7.FACES.night[1]
local v_u_12 = v_u_7.FACES.blue[2]
local function v_u_17(p13, p14) -- name: newLine
    -- upvalues: (copy) v_u_7, (copy) v_u_11, (copy) v_u_10
    local v15 = v_u_7.box(p13, "Row" .. p14, 14, (p14 - 1) * 78 + 6, 922, 70, 14, v_u_11)
    if v_u_10[p14] then
        v_u_7.box(v15, "Medal", 0, 0, 108, 70, 14, v_u_10[p14])
    end
    v_u_7.text(v15, "Place", tostring(p14), 4, 0, 100, 70, 56)
    local v16 = v_u_7.text(v15, "Player", "", 116, 0, 508, 70, 56, nil, "L")
    v16.TextTruncate = Enum.TextTruncate.AtEnd
    return {
        ["row"] = v15,
        ["rim"] = v_u_7.outline(v15, 5),
        ["name"] = v16,
        ["total"] = v_u_7.text(v15, "Total", "", 624, 0, 286, 70, 56, nil, "R")
    }
end
local function v_u_37(p_u_18, p19) -- name: start
    -- upvalues: (copy) v_u_7, (copy) v_u_2, (copy) v_u_9, (copy) v_u_4, (copy) v_u_1, (copy) v_u_17, (copy) v_u_12, (copy) v_u_10, (copy) v_u_11, (copy) v_u_6
    local v20 = v_u_7.make("SurfaceGui", {
        ["Name"] = nil,
        ["Face"] = nil,
        ["Active"] = true,
        ["ResetOnSpawn"] = false,
        ["ClipsDescendants"] = true,
        ["MaxDistance"] = 300,
        ["LightInfluence"] = 0,
        ["SizingMode"] = nil,
        ["PixelsPerStud"] = 40,
        ["ZIndexBehavior"] = nil,
        ["Name"] = "Top" .. p_u_18,
        ["Face"] = Enum.NormalId.Front,
        ["SizingMode"] = Enum.SurfaceGuiSizingMode.PixelsPerStud,
        ["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
    }, v_u_2.LocalPlayer:WaitForChild("PlayerGui"))
    v_u_7.box(v20, "Body", 0, 0, 960, 880, nil, v_u_7.FACES.night[4])
    local v_u_21 = v_u_7.text(v20, "None", "Loading...", 20, 116, 920, 764, 72)
    local v_u_22 = v_u_7.list(v20, "List", 0, 121, 960, 759)
    v_u_22.ScrollBarImageColor3 = v_u_7.WHITE
    v_u_7.text(v_u_7.card(v20, "Head", 0, 0, 960, 116, v_u_9[p_u_18], 0), "Title", p19, 20, 0, 920, 116, 92)
    local v_u_23 = {}
    local function v36() -- name: draw
        -- upvalues: (ref) v_u_4, (copy) p_u_18, (ref) v_u_1, (copy) v_u_23, (ref) v_u_17, (copy) v_u_22, (ref) v_u_2, (ref) v_u_12, (ref) v_u_10, (ref) v_u_11, (ref) v_u_7, (ref) v_u_6, (copy) v_u_21
        local v24 = v_u_4:GetAttribute("Top" .. p_u_18)
        if v24 then
            local v25 = v_u_1:JSONDecode(v24)
            for v26, v27 in v25 do
                local v28 = v_u_23[v26] or v_u_17(v_u_22, v26)
                v_u_23[v26] = v28
                local v29 = v27[1] == v_u_2.LocalPlayer.UserId
                local v30 = v28.row
                local v31 = v28.rim
                local v32
                if v29 then
                    v32 = v_u_12
                else
                    v32 = v_u_10[v26] or v_u_11
                end
                local v33
                if v29 then
                    v33 = v_u_7.WHITE
                else
                    v33 = v_u_7.INK
                end
                v30.BackgroundColor3 = v32
                v31.Color = v33
                v_u_7.say(v28.name, v27[2])
                v_u_7.say(v28.total, v_u_6.text(p_u_18, v27[3]))
            end
            for v34, v35 in v_u_23 do
                v35.row.Visible = v34 <= #v25
            end
            v_u_7.long(v_u_22, #v25 * 78 + 6)
            v_u_21.Visible = #v25 == 0
            v_u_7.say(v_u_21, "Nobody yet: be the first!")
        end
    end
    v_u_4:GetAttributeChangedSignal("Top" .. p_u_18):Connect(v36)
    v36()
    v20.Adornee = workspace:WaitForChild("Map", (1 / 0)):WaitForChild("Tops", (1 / 0)):WaitForChild(p_u_18, (1 / 0)):WaitForChild("Screen", (1 / 0))
end
function v8.start(_) -- name: start
    -- upvalues: (copy) v_u_6, (copy) v_u_37
    for _, v38 in v_u_6.LIST do
        task.spawn(v_u_37, v38.id, v38.title)
    end
end
return v8
