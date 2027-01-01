local v1 = require("./Course")
local v_u_2 = require("./Economy")
local v_u_3 = require("./Offers")
local v_u_4 = {
    ["PIECE"] = {},
    ["KIND"] = {},
    ["ITEM"] = {},
    ["THINGS"] = {},
    ["CLONES"] = {}
}
for _, v5 in require("./Pieces").list do
    local v6 = v_u_4.PIECE
    local v7 = v5.id
    local v8 = v5.name
    v6[v7] = string.gsub(v8, "[^%w %+%-%.%(%)]", "")
end
for _, v9 in v_u_2.CLONES do
    v_u_4.KIND[v9.id] = v9.id
end
for _, v10 in v_u_3.SHOP do
    local v11 = v_u_4.ITEM
    local v12 = v10.id
    local v13
    if v10.group == "cash" then
        v13 = "Cash Pack " .. v10.name
    else
        v13 = v10.group == "rebirth" and "Rebirth Skip" or v10.name
    end
    v11[v12] = string.gsub(v13, "[^%w %+%-%.%(%)]", "")
    if v10.clones then
        v_u_4.KIND[v10.clones.kind] = v10.clones.kind
    end
    v_u_4.CLONES[v10.id] = v10.group == "clone" and true or nil
end
for _, v14 in { v_u_4.PIECE, v_u_4.KIND, v_u_4.ITEM } do
    for v15, v16 in v14 do
        v_u_4.THINGS[v15] = v16
    end
end
local function v22(p17, p18, p19) -- name: count
    local v20 = {}
    for v21 = p17, p18 do
        v20[v21] = p19(v21)
    end
    return v20
end
local v24 = v22(1, v1.MAX, function(p23)
    return ("Section %*"):format(p23)
end)
local v_u_26 = v22(1, v1.MAX, function(p25)
    return p25 == 1 and "1 Section" or ("%* Sections"):format(p25)
end)
local v27 = table.clone(v_u_26)
v27[0] = "No Piece Yet"
v_u_4.WHERE = {
    ["play"] = "At Home",
    ["build"] = "BUILD",
    ["watch"] = "WATCH",
    ["run"] = "Own Run",
    ["gift"] = "Present Room",
    ["CloneShop"] = "Clone Shop",
    ["Clones"] = "Clones",
    ["Daily"] = "Daily Gifts",
    ["Rebirth"] = "Rebirth",
    ["SellClones"] = "Sell Clones",
    ["Shop"] = "Robux Shop",
    ["Chest"] = "Chest"
}
v_u_4.SELLS = {
    ["CloneShop"] = true,
    ["Rebirth"] = true,
    ["Shop"] = true
}
v_u_4.BUTTON = {
    ["Home"] = "HOME",
    ["Before"] = "Arrow Left",
    ["After"] = "Arrow Right",
    ["Gifting"] = "Gifting"
}
local v_u_28 = {
    { " left!", "Friend Has Left" },
    { " it already!", "Has It Already" },
    { " that already!", "Has It Already" },
    { "buying that for ", "Has It Already" },
    { "prices are different for ", "Friend Pays Another Price" },
    { "Saving is having trouble", nil },
    { "You need ", "Not Enough Cash" },
    { "Sold out!", "Sold Out" },
    { "buying the last one", "Sold Out" },
    { "AIs are gone", "Sold Out" },
    { "at rebirth ", "Needs A Rebirth" },
    { "to unlock this", "Needs A Rebirth" },
    { "Not yet: ", "Not Ready For A Rebirth" },
    { "Inventory full", "Inventory Full" },
    { " is full", "Obby Full" },
    { "No space left", "Obby Full" },
    { "boxed in", "No Room There" },
    { "no other way", "No Room There" },
    { "Build your obby first", "No Piece Yet" },
    { "Build something first", "No Piece Yet" },
    { "Unequip an AI first", "No Stand Free" },
    { "Equip an AI first", "No AI On A Stand" },
    { "Put an AI on this stand", "No AI On A Stand" },
    { "Come back tomorrow", "Gift Is Not Ready" },
    { " comes after day ", "Gift Is Not Ready" },
    { "You can\'t sell ", "Can Not Be Sold" },
    { "This AI brings ", "Can Not Be Sold" },
    { "Not so fast", "Too Fast" },
    { "One moment!", "Too Fast" },
    { "One purchase at a time", "Too Fast" },
    { "still on its way", "Still Loading" },
    { "still loading", "Still Loading" },
    { "not for sale yet", "Not For Sale Yet" },
    { "did not answer", "No Answer" },
    { "did not work", "No Answer" },
    { "stands are open!", "Nothing Left To Buy" },
    { "as big as it gets", "Nothing Left To Buy" },
    { "He always earns ", "Nothing Left To Buy" },
    { "Join our group", "Not In The Group" },
    { "Join the group", "Not In The Group" },
    { "Favorite the game", "Chest Still Shut" },
    { "Do all three", "Chest Still Shut" },
    { "Do both", "Chest Still Shut" }
}
local v29 = {}
local v30 = {
    [true] = "First Visit",
    [false] = "Came Back"
}
local v31 = {
    ["short"] = "Jumped Too Short",
    ["late"] = "Jumped Too Late",
    ["side"] = "Missed To The Side",
    ["over"] = "Jumped Too Far",
    ["nojump"] = "Did Not Jump",
    ["hit"] = "Got Hit",
    ["stuck"] = "Got Stuck"
}
local v32 = {
    ["Phone"] = "Phone",
    ["Tablet"] = "Tablet",
    ["PC"] = "PC",
    ["Gamepad"] = "Gamepad"
}
for _, v33 in v_u_28 do
    if not v33[2] then
        continue
    end
    v29[v33[2]] = v33[2]
end
function v_u_4.reason(p34) -- name: reason
    -- upvalues: (copy) v_u_28
    for _, v35 in v_u_28 do
        if not string.find(p34, v35[1], 1, true) then
            continue
        end
        return v35[2]
    end
    return "Other"
end
v29.Other = "Other"
local function v43(p36, p_u_37) -- name: walk
    local v38 = {}
    for v39, v40 in p_u_37 do
        v38[v39] = v40[1]
    end
    return {
        ["name"] = p36,
        ["steps"] = v38,
        ["at"] = function(p41) -- name: at
            -- upvalues: (copy) p_u_37
            for v42 = #p_u_37, 1, -1 do
                if not p_u_37[v42][2](p41) then
                    continue
                end
                return v42
            end
            return 0
        end
    }
end
local function v56(p44, p_u_45, p46, p_u_47) -- name: ladder
    local v48 = {}
    for v49, v50 in p_u_45 do
        v48[v49] = p46(v50)
    end
    return {
        ["name"] = p44,
        ["steps"] = v48,
        ["at"] = function(p51) -- name: at
            -- upvalues: (copy) p_u_47, (copy) p_u_45
            local v52 = p_u_47(p51)
            local v53 = 0
            for v54, v55 in p_u_45 do
                if v55 > v52 then
                    continue
                end
                v53 = v54
            end
            return v53
        end
    }
end
local v57 = {}
local v58 = {}
local v_u_59 = 2
__set_list(v58, 1, {"Told To Run It Themselves", function(p60)
    -- upvalues: (copy) v_u_59
    return v_u_59 <= p60.state.step
end})
local v61 = {}
local v_u_62 = 3
__set_list(v61, 1, {"Told To Wait For A Finish", function(p63)
    -- upvalues: (copy) v_u_62
    return v_u_62 <= p63.state.step
end})
local v64 = {}
local v_u_65 = 4
__set_list(v64, 1, {"First AI Finish", function(p66)
    -- upvalues: (copy) v_u_65
    return v_u_65 <= p66.state.step
end})
local v67 = {}
local v_u_68 = 5
__set_list(v67, 1, {"Second Stand Or Skipped", function(p69)
    -- upvalues: (copy) v_u_68
    return v_u_68 <= p69.state.step
end})
local v70 = {}
local v_u_71 = 6
__set_list(v70, 1, {"Second AI And Tutorial Over", function(p72)
    -- upvalues: (copy) v_u_71
    return v_u_71 <= p72.state.step
end})
__set_list(v57, 1, {{ "Entered Server", function()
        return true
    end }, { "Save Loaded", function()
        return true
    end }, { "Game Loaded On Device", function(p73)
        return p73.loaded
    end }, { "Started Moving", function(p74)
        return p74.moved
    end }, { "Opened BUILD", function(p75)
        return p75.build
    end }, { "Placed First Piece", function(p76)
        return #p76.state.ids > 0 and true or p76.state.step >= 1
    end }, { "Left BUILD", function(p77)
        return p77.left
    end }, { "First AI Try Over", function(p78)
        local v79 = p78.left
        if v79 then
            v79 = p78.tried
        end
        return v79
    end }, { "Opened WATCH Or Waited", function(p80)
        local v81 = p80.left and p80.tried
        if v81 then
            v81 = p80.watch
        end
        return v81
    end }, v58, { "Pressed RUN Or Waited", function(p82)
        local v83
        if p82.state.step >= 2 then
            v83 = p82.run
        else
            v83 = false
        end
        return v83
    end }, v61, v64, v67, { "Opened The AI Shop Or Skipped", function(p84)
        local v85
        if p84.state.step >= 5 then
            v85 = p84.shop
        else
            v85 = false
        end
        return v85
    end }, v70})
v_u_4.ONBOARDING = v43("Onboarding", v57)
local function v86() -- name: never
    return false
end
local function v88(p87) -- name: ready
    return p87.state.rebirth.ready
end
local function v90(p89) -- name: offered
    return p89.offered == p89.state.rebirths
end
local v91 = {}
local v92 = {}
local v_u_93 = 6
__set_list(v92, 1, {"Tutorial Over", function(p94)
    -- upvalues: (copy) v_u_93
    return v_u_93 <= p94.state.step
end})
local v95 = {}
local v_u_96 = 500
__set_list(v95, 1, {"Earned 500 Cash", function(p97)
    -- upvalues: (copy) v_u_96
    return v_u_96 <= p97.earned
end})
local v98 = {}
local v_u_99 = 1000
__set_list(v98, 1, {"Earned 1K Cash", function(p100)
    -- upvalues: (copy) v_u_99
    return v_u_99 <= p100.earned
end})
local v101 = {}
local v_u_102 = 2500
__set_list(v101, 1, {"Earned 2.5K Cash", function(p103)
    -- upvalues: (copy) v_u_102
    return v_u_102 <= p103.earned
end})
local v104 = {}
local v_u_105 = 5000
__set_list(v104, 1, {"Earned 5K Cash", function(p106)
    -- upvalues: (copy) v_u_105
    return v_u_105 <= p106.earned
end})
local v107 = {}
local v_u_108 = 10000
__set_list(v107, 1, {"Earned 10K Cash", function(p109)
    -- upvalues: (copy) v_u_108
    return v_u_108 <= p109.earned
end})
local v110 = {}
local v_u_111 = 20000
__set_list(v110, 1, {"Earned 20K Cash", function(p112)
    -- upvalues: (copy) v_u_111
    return v_u_111 <= p112.earned
end})
local v113 = {}
local v_u_114 = 40000
__set_list(v113, 1, {"Earned 40K Cash", function(p115)
    -- upvalues: (copy) v_u_114
    return v_u_114 <= p115.earned
end})
__set_list(v91, 1, {v92, v95, v98, v101, v104, v107, v110, v113, { "Ready For Rebirth 1", v88 }, { "Opened The Rebirth Window", v90 }, { "Rebirth 1", v86 }})
v_u_4.FIRST = v43("Road To Rebirth 1", v91)
local v116 = {}
local v117 = {}
local v_u_118 = 0.1
__set_list(v117, 1, {"Has 10 Percent Of The Price", function(p119)
    -- upvalues: (copy) v_u_118, (copy) v_u_2
    return p119.state.cash >= v_u_118 * v_u_2.rebirth(p119.state.rebirths).cash
end})
local v120 = {}
local v_u_121 = 0.25
__set_list(v120, 1, {"Has 25 Percent Of The Price", function(p122)
    -- upvalues: (copy) v_u_121, (copy) v_u_2
    return p122.state.cash >= v_u_121 * v_u_2.rebirth(p122.state.rebirths).cash
end})
local v123 = {}
local v_u_124 = 0.5
__set_list(v123, 1, {"Has 50 Percent Of The Price", function(p125)
    -- upvalues: (copy) v_u_124, (copy) v_u_2
    return p125.state.cash >= v_u_124 * v_u_2.rebirth(p125.state.rebirths).cash
end})
local v126 = {}
local v_u_127 = 0.75
__set_list(v126, 1, {"Has 75 Percent Of The Price", function(p128)
    -- upvalues: (copy) v_u_127, (copy) v_u_2
    return p128.state.cash >= v_u_127 * v_u_2.rebirth(p128.state.rebirths).cash
end})
__set_list(v116, 1, {{ "Reborn", function()
        return true
    end }, { "An AI Finished Again", function(p129)
        return p129.state.longest > 0
    end }, v117, v120, v123, v126, { "Ready For The Next One", v88 }, { "Opened The Rebirth Window", v90 }, { "Reborn Again", v86 }})
v_u_4.NEXT = v43("Next Rebirth", v116)
v_u_4.NEXT.fields = { (v22(1, 11, function(p130)
        if p130 == 11 then
            return ("After Rebirth %* Or Later"):format(p130)
        else
            return ("After Rebirth %*"):format(p130)
        end
    end)) }
function v_u_4.road(p131) -- name: road
    -- upvalues: (copy) v_u_4
    local v132 = p131.state.rebirths
    local v133
    if v132 == 0 then
        v133 = v_u_4.FIRST
    else
        v133 = v_u_4.NEXT
    end
    return v133, p131.state.step < 6 and 0 or v133.at(p131), math.min(v132, 11)
end
local function v136(p134, p135, ...) -- name: round
    return {
        ["name"] = p134,
        ["steps"] = p135,
        ["fields"] = { ... },
        ["at"] = function() -- name: at
            return 0
        end
    }
end
v_u_4.BUILD = v136("Build To Finish", {
    "Opened BUILD",
    "Changed A Section",
    "Left BUILD",
    "An AI Got To It",
    "An AI Finished",
    "Collected Cash",
    "Opened BUILD Again"
}, v27)
v_u_4.SHOP = v136("AI Shop Trip", {
    "Opened The AI Shop",
    "Looked For 3 Seconds",
    "Pressed A Price",
    "Got An AI",
    "He Is On A Stand",
    "His First Try Is Over",
    "His First Finish"
}, {
    [true] = "Could Pay For One",
    [false] = "Could Pay For None"
})
function v_u_4.canPay(p137, p138) -- name: canPay
    -- upvalues: (copy) v_u_2
    local v139 = v_u_2.restock(p137.owned)
    for _, v140 in v_u_2.CLONES do
        if v140.rebirths > p137.rebirths or (v140.price > p137.cash or v_u_2.left(p137.shelf, v140.id, p138, v139) <= 0) then
            continue
        end
        return true
    end
    return false
end
v_u_4.RUN = v136("Run It Yourself", {
    "Pressed RUN",
    "First Jump",
    "Past The First Section",
    "A Quarter Done",
    "Halfway",
    "Three Quarters Done",
    "Finished",
    "Ran Again"
}, v_u_26)
function v_u_4.ran(p141, p142) -- name: ran
    local v143 = p141 * 4 // p142
    return math.min(v143, 3) + 3
end
local v144 = table.clone(v_u_4.WHERE)
local v145 = table.clone(v_u_4.ITEM)
v144.CloneShop = "AI Shop"
v144.Clones = "My AI"
v144.SellClones = "Sell AI"
v145.none = "Pressed Nothing"
v_u_4.ROBUX = v136("Robux Purchase", {
    "Saw Robux Prices",
    "Looked For 3 Seconds",
    "Pressed A Robux Price",
    "Roblox Window Opened",
    "Paid",
    "Got It"
}, v144, v145)
v_u_4.VISIT = v56("Minutes In A Visit", {
    0,
    0.5,
    1,
    2,
    3,
    4,
    5,
    6,
    8,
    10,
    12,
    15,
    20,
    25,
    30,
    45,
    60,
    90,
    120,
    180,
    240
}, function(p146)
    return p146 == 0 and "Joined" or (p146 == 0.5 and "30 Seconds" or (p146 == 1 and "1 Minute" or ("%* Minutes"):format(p146)))
end, function(p147)
    return p147.minutes
end)
v_u_4.VISIT.fields = { v30 }
v_u_4.LADDERS = { v56("Upgrades Bought", {
        0,
        1,
        2,
        3,
        5,
        10,
        15,
        20,
        30,
        40,
        50,
        75,
        100,
        150,
        200,
        300,
        500
    }, function(p148)
        return p148 == 0 and "No Upgrade Yet" or (p148 == 1 and "1 Upgrade" or ("%* Upgrades"):format(p148))
    end, function(p149)
        local v150 = p149.state.brain
        local v151 = 0
        for _, v152 in p149.state.stands do
            v151 = v151 + (v152.open and 1 or 0)
        end
        local v153 = v150 + v151 - 1
        for _, v154 in p149.state.clones do
            v153 = v153 + (v154.level - 1)
        end
        return v153
    end), (v56("Daily Gift Days", {
        0,
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        10,
        14,
        21,
        30,
        45,
        60,
        90
    }, function(p155)
        return p155 == 0 and "No Gift Yet" or (p155 == 1 and "1 Day" or ("%* Days"):format(p155))
    end, function(p156)
        return p156.state.daily.claimed
    end)) }
v_u_4.all = {
    v_u_4.ONBOARDING,
    v_u_4.FIRST,
    v_u_4.NEXT,
    v_u_4.BUILD,
    v_u_4.SHOP,
    v_u_4.RUN,
    v_u_4.ROBUX,
    v_u_4.VISIT
}
table.move(v_u_4.LADDERS, 1, #v_u_4.LADDERS, #v_u_4.all + 1, v_u_4.all)
v_u_4.byName = {}
local function v160(p157) -- name: open
    local v158 = 0
    for _, v159 in p157.state.stands do
        v158 = v158 + (v159.open and 1 or 0)
    end
    return v158
end
for _, v161 in v_u_4.all do
    v_u_4.byName[v161.name] = v161
end
local v_u_162 = {}
local v163 = {}
local v164 = {}
for v165, v166 in v_u_2.CLONES do
    v_u_162[v166.id] = v165
    if v165 <= 1 then
        continue
    end
    table.insert(v163, v165)
end
for v167 = 1, v1.MAX do
    v164[v167] = v167
end
v_u_4.REACHED = {
    v56("Reached Stands", {
        2,
        3,
        4,
        5,
        6,
        7,
        8
    }, function(p168)
        return ("%* Stands"):format(p168)
    end, v160),
    v56("Reached Clone Tries", {
        10,
        100,
        1000,
        10000,
        100000
    }, function(p169)
        return ("%* Tries"):format(p169)
    end, function(p170)
        return p170.state.tries
    end),
    v56("Reached Clone Finishes", {
        1,
        10,
        100,
        1000,
        10000
    }, function(p171)
        return p171 == 1 and "1 Finish" or ("%* Finishes"):format(p171)
    end, function(p172)
        return p172.state.finishes
    end),
    v56("Reached Visits", {
        2,
        3,
        5,
        10,
        20,
        50,
        100
    }, function(p173)
        return ("%* Visits"):format(p173)
    end, function(p174)
        return p174.visits
    end),
    v56("Reached Play Time", {
        10,
        30,
        60,
        120,
        300,
        600,
        1200,
        3000,
        6000
    }, function(p175)
        if p175 < 60 then
            return ("%* Minutes"):format(p175)
        else
            return p175 == 60 and "1 Hour" or ("%* Hours"):format(p175 / 60)
        end
    end, function(p176)
        return p176.played / 60
    end),
    v56("Reached Obby Length", v164, function(p177)
        -- upvalues: (copy) v_u_26
        return v_u_26[p177]
    end, function(p178)
        return #p178.state.ids
    end),
    v56("Reached AI Kind", v163, function(p179)
        -- upvalues: (copy) v_u_2
        return ("%* AI Or Better"):format(v_u_2.CLONES[p179].id)
    end, function(p180)
        -- upvalues: (copy) v_u_162
        local v181 = 0
        for _, v182 in p180.state.clones do
            local v183 = v_u_162[v182.kind] or 1
            v181 = math.max(v181, v183)
        end
        return v181
    end),
    v56("Reached AI Level", {
        2,
        3,
        5,
        10,
        15,
        20,
        25,
        30,
        40,
        50,
        75,
        100
    }, function(p184)
        return ("Level %*"):format(p184)
    end, function(p185)
        local v186 = 0
        for _, v187 in p185.state.clones do
            local v188 = v187.level
            v186 = math.max(v186, v188)
        end
        return v186
    end),
    (v56("Reached Brain Level", {
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
        12,
        15,
        20
    }, function(p189)
        return ("Brain %*"):format(p189)
    end, function(p190)
        return p190.state.brain
    end))
}
v_u_4.TUTORIAL = {
    {
        ["name"] = "Place A Piece",
        ["done"] = nil,
        ["done"] = function(p191) -- name: done
            return #p191.state.ids >= 1
        end
    },
    {
        ["name"] = "Watch Your Clone",
        ["done"] = nil,
        ["done"] = function(p192) -- name: done
            return p192.watch
        end
    },
    {
        ["name"] = "Run It Yourself",
        ["done"] = nil,
        ["done"] = function(p193) -- name: done
            return p193.run
        end
    },
    {
        ["name"] = "Wait For A Finish",
        ["done"] = nil,
        ["done"] = function(p194) -- name: done
            return p194.won or p194.state.finishes > 0
        end
    },
    {
        ["name"] = "Second Stand",
        ["done"] = nil,
        ["done"] = function(p195) -- name: done
            -- upvalues: (copy) v_u_4
            return v_u_4.REACHED[1].at(p195) >= 1
        end
    },
    {
        ["name"] = "Second Clone",
        ["done"] = nil,
        ["done"] = function(p196) -- name: done
            return #p196.state.clones >= 2
        end
    }
}
local v198 = v22(1, #v_u_4.TUTORIAL, function(p197)
    -- upvalues: (copy) v_u_4
    return ("%* %*"):format(p197, v_u_4.TUTORIAL[p197].name)
end)
local v199 = table.clone(v198)
local v200 = #v199 + 1
v199[0] = "Save Not Loaded Yet"
v199[v200] = "After The Tutorial"
local v201 = {}
for _, v202 in {
    "place",
    "swap",
    "turn",
    "sell",
    "clone",
    "equip",
    "unequip",
    "sellClone",
    "level",
    "brain",
    "slot",
    "rebirth",
    "run",
    "leave",
    "buy",
    "daily",
    "present",
    "chest",
    "step"
} do
    v201[v202] = v202
end
v_u_4.EVENTS = {
    ["Save Loaded"] = { v30 },
    ["Save Did Not Load"] = {},
    ["Saving Had Trouble"] = {},
    ["Game Loaded On Device"] = { v32, v30 },
    ["Started Moving"] = { v32, v30 },
    ["Opened A Screen"] = { v_u_4.WHERE },
    ["Time On A Screen"] = { v_u_4.WHERE },
    ["Left The Game"] = {
        v_u_4.WHERE,
        v199,
        {
            [true] = v30[true],
            [false] = v30[false],
            ["unknown"] = "Not Known Yet"
        }
    },
    ["Tutorial Step"] = {
        v198,
        {
            [true] = "Done",
            [false] = "Skipped"
        }
    },
    ["Told No"] = { v_u_4.WHERE, v29 },
    ["Pressed A Button"] = { v_u_4.BUTTON, v_u_4.WHERE },
    ["Something Broke"] = { v201 },
    ["Placed A Piece"] = { v_u_4.PIECE, v24 },
    ["Swapped In A Piece"] = { v_u_4.PIECE },
    ["Turned A Piece"] = { v_u_4.PIECE },
    ["Sold A Piece"] = { v_u_4.PIECE },
    ["Bought A Clone"] = { v_u_4.KIND },
    ["Equipped A Clone"] = { v_u_4.KIND },
    ["Unequipped A Clone"] = { v_u_4.KIND },
    ["Sold A Clone"] = { v_u_4.KIND },
    ["Leveled Up A Clone"] = {
        v_u_4.KIND,
        {
            [true] = "MAX",
            [false] = "One Level"
        }
    },
    ["Clone Fell"] = { v_u_4.PIECE, v31 },
    ["Clone Finished"] = { v_u_4.KIND },
    ["Upgraded The Brain"] = {},
    ["Opened A Stand"] = {},
    ["Rebirth"] = {},
    ["Collected Cash"] = {},
    ["Took A Daily Gift"] = { (v22(1, #v_u_3.DAILY, function(p203)
            return ("Day %*"):format(p203)
        end)) },
    ["Opened A Present"] = { (v22(1, #v_u_3.TREE, function(p204)
            -- upvalues: (copy) v_u_3
            local v205 = v_u_3.TREE[p204]
            if v205.clones then
                return ("%* Clone"):format(v205.clones.kind)
            elseif v205.boost then
                return ("x%* Cash"):format(v205.boost.times)
            else
                return ("%* Hours Of Cash"):format(v205.minutes // 60)
            end
        end)) },
    ["Opened The Chest"] = {},
    ["Started A Run"] = { v_u_26 },
    ["Fell In A Run"] = { v_u_4.PIECE },
    ["Finished A Run"] = { v_u_26 },
    ["Gave Up A Run"] = { v_u_26 },
    ["Pressed A Robux Price"] = { v_u_4.ITEM, v_u_4.WHERE },
    ["Roblox Window Opened"] = { v_u_4.ITEM },
    ["Roblox Window Shut Unpaid"] = { v_u_4.ITEM },
    ["Paid With Robux"] = { v_u_4.ITEM },
    ["Got It For Robux"] = { v_u_4.ITEM }
}
for _, v206 in v_u_4.REACHED do
    v_u_4.EVENTS[v206.name] = { v206.steps }
end
v_u_4.CASH = {
    ["start"] = {
        ["kind"] = "Onboarding",
        ["sku"] = "Start Cash"
    },
    ["step"] = {
        ["kind"] = "Onboarding",
        ["sku"] = "First Finish"
    },
    ["pads"] = {
        ["kind"] = "Gameplay",
        ["sku"] = "Green Pads"
    },
    ["run"] = {
        ["kind"] = "Gameplay",
        ["sku"] = "Own Run"
    },
    ["daily"] = {
        ["kind"] = "TimedReward",
        ["sku"] = "Daily Gift"
    },
    ["present"] = {
        ["kind"] = "TimedReward",
        ["sku"] = "Tree Present"
    },
    ["robux"] = {
        ["kind"] = "IAP",
        ["sku"] = "Robux Shop"
    },
    ["place"] = {
        ["kind"] = "Shop",
        ["sku"] = "Piece"
    },
    ["swap"] = {
        ["kind"] = "Shop",
        ["sku"] = "Piece"
    },
    ["sell"] = {
        ["kind"] = "Shop",
        ["sku"] = "Piece"
    },
    ["clone"] = {
        ["kind"] = "Shop",
        ["sku"] = "Clone"
    },
    ["sellClone"] = {
        ["kind"] = "Shop",
        ["sku"] = "Clone"
    },
    ["level"] = {
        ["kind"] = "Shop",
        ["sku"] = "Level Up"
    },
    ["brain"] = {
        ["kind"] = "Shop",
        ["sku"] = "Brain"
    },
    ["slot"] = {
        ["kind"] = "Shop",
        ["sku"] = "Stand"
    },
    ["rebirth"] = {
        ["kind"] = "Shop",
        ["sku"] = "Rebirth"
    },
    ["loaded"] = {
        ["kind"] = "Gameplay",
        ["sku"] = "Changed At Loading"
    },
    ["other"] = {
        ["kind"] = "Gameplay",
        ["sku"] = "Other"
    }
}
return v_u_4
