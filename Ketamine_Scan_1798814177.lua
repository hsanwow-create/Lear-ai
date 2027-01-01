local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v3 = v1:WaitForChild("Obby")
local v_u_4 = require(v3:WaitForChild("Ui"))
local v_u_5 = require(script.Parent:WaitForChild("Run"))
local v6 = {}
local function v_u_50(p7) -- name: resultCard
    -- upvalues: (copy) v_u_4
    local v_u_8 = v_u_4.make("TextButton", {
        ["Name"] = "Result",
        ["Text"] = "",
        ["AutoButtonColor"] = false,
        ["Selectable"] = false,
        ["BackgroundTransparency"] = 1,
        ["Size"] = nil,
        ["Visible"] = false,
        ["Size"] = UDim2.fromOffset(800, 470)
    }, p7)
    v_u_4.place(v_u_8, 0.5, 0.5, 0, 5)
    v_u_4.mark("Result", v_u_8)
    local v_u_9 = v_u_4.scaleOf(v_u_8)
    local v_u_10 = 0
    local v_u_11 = 0
    local v_u_12 = 0
    local v_u_13 = nil
    local function v14() -- name: hide
        -- upvalues: (ref) v_u_10, (copy) v_u_8
        v_u_10 = v_u_10 + 1
        v_u_8.Visible = false
    end
    local function v_u_16() -- name: close
        -- upvalues: (ref) v_u_10, (ref) v_u_4, (copy) v_u_9, (copy) v_u_8
        local v_u_15 = v_u_10
        v_u_4.tween(v_u_9, 0.12, {
            ["Scale"] = 0.7
        }, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Once(function()
            -- upvalues: (ref) v_u_10, (copy) v_u_15, (ref) v_u_8
            if v_u_10 == v_u_15 then
                v_u_10 = v_u_10 + 1
                v_u_8.Visible = false
            end
        end)
    end
    v_u_8.Activated:Connect(v_u_16)
    local v_u_17 = v_u_4.card(v_u_8, "Body", 0, 0, 800, 470, "cloud", 28)
    v_u_17.Size = UDim2.fromScale(1, 1)
    local v18 = v_u_4.card(v_u_17, "Header", 0, 0, 800, v_u_4.HEAD, "green", 28)
    v_u_4.icon(v18, "Icon", "trophy", 18, -14, 120)
    v_u_4.text(v18, "Title", "YOU MADE IT!", 150, 0, 520, v_u_4.HEAD, 76, nil, "L")
    v_u_4.key(v_u_4.button(v18, "Close", 700, 10, 84, 84, "red", "X", v_u_16, {
        ["size"] = 56
    }), Enum.KeyCode.ButtonB, v_u_16)
    local function v26(p19, p20, p21, p22, p23) -- name: tile
        -- upvalues: (ref) v_u_4, (copy) v_u_17
        local v24 = v_u_4.card(v_u_17, p19, p20, 126, 368, 196, "night")
        v_u_4.text(v24, "Title", p21, 10, 8, 348, 48, 42)
        local v25 = v_u_4.text(v24, "Number", "", 184, p23, 368, 90, 100, p22)
        v25.AnchorPoint = Vector2.new(0.5, 0.5)
        return v24, v25
    end
    local v27, v_u_28 = v26("Time", 24, "Your time", v_u_4.WHITE, 98)
    local v_u_29 = v_u_4.text(v27, "Best", "", 10, 140, 348, 50, 46)
    local _, v_u_30 = v26("Pay", 408, "You earned", v_u_4.CASH, 112)
    local v_u_31 = v_u_4.text(v_u_17, "Clone", "", 24, 0, 752, 60, 58)
    local v_u_32 = v_u_4.text(v_u_17, "Taught", "", 24, 402, 752, 50, 44, v_u_4.CYAN)
    local function v_u_49(p33, p34) -- name: show
        -- upvalues: (ref) v_u_10, (copy) v_u_8, (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (ref) v_u_4, (copy) v_u_28, (copy) v_u_29, (copy) v_u_31, (copy) v_u_32, (copy) v_u_9, (copy) v_u_16, (copy) v_u_30
        v_u_10 = v_u_10 + 1
        v_u_8.Visible = false
        local v_u_35 = v_u_10
        if os.clock() < v_u_11 then
            task.wait(v_u_11 - os.clock())
            if v_u_10 ~= v_u_35 then
                return
            end
        end
        v_u_12 = os.clock()
        v_u_13 = p33
        v_u_4.say(v_u_28, v_u_4.time(p33.time))
        v_u_4.say(v_u_29, p33.isBest and "NEW BEST!" or "Best " .. v_u_4.time(p33.best))
        local v36 = v_u_29
        local v37
        if p33.isBest then
            v37 = v_u_4.GOLD
        else
            v37 = v_u_4.WHITE
        end
        v36.TextColor3 = v37
        v_u_4.say(v_u_31, p33.fell and "Your AI fell!" or (p33.beatClone and "You beat your AI!" or "Your AI was faster!"))
        local v38 = v_u_31
        local v39
        if p33.beatClone then
            v39 = v_u_4.CASH
        else
            v39 = v_u_4.GOLD
        end
        v38.TextColor3 = v39
        local v40 = v_u_31
        local v41 = v_u_32
        local v42 = p33.beatClone ~= nil
        local v43 = p33.taught > 0
        v40.Visible = v42
        v41.Visible = v43
        v_u_8.Size = UDim2.fromOffset(800, (v_u_31.Visible or v_u_32.Visible) and 470 or 346)
        v_u_31.Position = UDim2.fromOffset(24, v_u_32.Visible and 338 or 364)
        v_u_32.Position = UDim2.fromOffset(24, v_u_31.Visible and 402 or 370)
        local v44 = v_u_4.say
        local v45 = v_u_32
        local v46 = p33.taught
        v44(v45, (("You taught %*!"):format(v46 == 1 and "1 piece" or ("%* pieces"):format(v46))))
        local v47 = v_u_9
        v_u_8.Visible = true
        v47.Scale = 0.7
        v_u_4.tween(v_u_9, 0.25, {
            ["Scale"] = 1
        }, Enum.EasingStyle.Back)
        if not p34 then
            v_u_4.sound("win")
        end
        task.delay(6, function()
            -- upvalues: (ref) v_u_10, (copy) v_u_35, (ref) v_u_16
            if v_u_10 == v_u_35 then
                v_u_16()
            end
        end)
        for v48 = 1, 24 do
            v_u_4.say(v_u_30, "+" .. v_u_4.cash(p33.pay * v48 / 24))
            task.wait(0.03333333333333333)
            if v_u_10 == v_u_35 then
                continue
            end
            return
        end
        v_u_4.bump(v_u_30, 1.2)
    end
    return v_u_49, v14, function()
        -- upvalues: (ref) v_u_11, (copy) v_u_8, (ref) v_u_12, (copy) v_u_49, (ref) v_u_13, (ref) v_u_10
        v_u_11 = os.clock() + 3
        if v_u_8.Visible and os.clock() - v_u_12 < 3 then
            v_u_49(v_u_13, true)
        else
            v_u_10 = v_u_10 + 1
            v_u_8.Visible = false
        end
    end
end
local v_u_51 = {
    ["3"] = v_u_4.RED,
    ["2"] = Color3.fromHex("ffa02e"),
    ["1"] = v_u_4.GOLD,
    ["Again!"] = v_u_4.GOLD,
    ["GO!"] = v_u_4.CASH,
    ["FINISH!"] = v_u_4.CASH
}
function v6.start(p_u_52) -- name: start
    -- upvalues: (copy) v_u_4, (copy) v_u_50, (copy) v_u_5, (copy) v_u_51, (copy) v_u_2
    local v53, _, v54 = v_u_4.screen("Run", 3, 52)
    local v_u_55, v_u_56, v_u_57 = v_u_50(v53)
    local v_u_58 = v_u_4.box(v53, "Running", 0, 0, 0, 0)
    v_u_58.Size = UDim2.fromScale(1, 1)
    v_u_58.Visible = false
    local v_u_59 = v_u_4.box(v54, "Upper", 0, 0, 0, 0)
    v_u_59.Visible = false
    local v60 = v_u_4.box(v_u_59, "Timer", 0, 0, 500, 112, nil, v_u_4.INK)
    v_u_4.place(v60, 0.5, 0, 0, 14)
    v_u_4.outline(v60, 8)
    for v61 = 0, 23 do
        local v62 = v61 % 6
        local v63 = v61 // 6
        if (v62 + v63) % 2 ~= 0 then
            continue
        end
        v_u_4.box(v60, "Square", v62 * 28 + (v62 > 2 and 332 or 0), v63 * 28, 28, 28, nil, v_u_4.WHITE)
    end
    local v_u_64 = v_u_4.text(v60, "Time", "", 0, 0, 500, 112, 100, nil, "L")
    local v_u_65 = 0
    local function v_u_68(p66) -- name: tell
        -- upvalues: (ref) v_u_4, (copy) v_u_64, (ref) v_u_65
        local v67 = v_u_4.time(p66)
        v_u_4.say(v_u_64, v67)
        if #v67 ~= v_u_65 then
            v_u_65 = #v67
            v_u_64.Position = UDim2.fromOffset(250 - (v_u_65 * 53 - (p66 < 60 and 25 or 75)) / 2, 0)
        end
    end
    local v_u_69 = v_u_4.text(v_u_59, "Earn", "", 0, 0, v_u_4.TOP, 54, 52, v_u_4.CASH)
    v_u_4.place(v_u_69, 0.5, 0, 0, 134)
    local v_u_70 = v_u_4.text(v_u_59, "Times", "", 0, 0, 900, 44, 42)
    v_u_4.place(v_u_70, 0.5, 0, 0, 188)
    v_u_70.RichText = true
    local v_u_71 = v_u_4.box(v_u_58, "Count", 0, 0, 700, 240)
    v_u_4.place(v_u_71, 0.5, 0.5, 0, -40)
    local v_u_72 = v_u_4.text(v_u_71, "Number", "", 350, 120, 300, 100, 100)
    local v73 = v_u_4.scaleOf(v_u_72)
    v_u_72.AnchorPoint = Vector2.new(0.5, 0.5)
    v73.Scale = 2.3
    local v_u_74 = false
    local function v75() -- name: leave
        -- upvalues: (ref) v_u_74, (ref) v_u_5
        if not v_u_74 then
            v_u_74 = true
            v_u_5.leave()
            v_u_74 = false
        end
    end
    local v76 = v_u_4.button(v_u_58, "Leave", 0, 0, 300, 132, "red", "LEAVE", v75, {
        ["size"] = 64
    })
    v_u_4.place(v76.area, 0.5, 1, 0, -20)
    v_u_4.key(v76, Enum.KeyCode.ButtonB, v75)
    local function v82() -- name: fill
        -- upvalues: (copy) p_u_52, (copy) v_u_69, (ref) v_u_4, (copy) v_u_70
        local v77 = p_u_52.state
        if v77 then
            local v78 = v77.runPay or v77.perTry
            v_u_69.Visible = v78 > 0
            v_u_4.say(v_u_69, "Complete to earn +" .. v_u_4.cash(v78))
            local v79 = {}
            for _, v80 in {
                { "Best", v77.best, "ffdb3d" },
                { "AI", v77.cloneBest, "7debff" }
            } do
                if not v80[2] then
                    continue
                end
                local v81 = ("<font color=\"#%*\">%* %*</font>"):format(v80[3], v80[1], (v_u_4.time(v80[2])))
                table.insert(v79, v81)
            end
            v_u_70.Text = table.concat(v79, "     ")
        end
    end
    p_u_52.changed:Connect(v82)
    v82()
    local v_u_83 = nil
    local v_u_84 = false
    local v_u_85 = ""
    local function v_u_93() -- name: frame
        -- upvalues: (ref) v_u_5, (ref) v_u_83, (copy) v_u_68, (ref) v_u_84, (ref) v_u_85, (copy) v_u_71, (ref) v_u_4, (copy) v_u_72, (ref) v_u_51
        local v86 = workspace:GetServerTimeNow()
        local v87 = v_u_5.through or (1 / 0)
        local v88 = math.min(v86, v87) - v_u_83
        v_u_68(v88)
        local v89
        if v_u_5.through then
            v89 = "FINISH!"
        elseif v88 >= 0.5 then
            v89 = ""
        elseif v88 >= 0 then
            v89 = "GO!"
        elseif v_u_84 then
            v89 = "Again!"
        else
            local v90 = -v88 - 0.1
            local v91 = math.ceil(v90)
            local v92 = math.clamp(v91, 1, 3)
            v89 = tostring(v92)
        end
        if v89 ~= v_u_85 then
            v_u_85 = v89
            v_u_71.Visible = v89 ~= ""
            if v89 ~= "" then
                v_u_4.say(v_u_72, v89)
                v_u_72.TextColor3 = v_u_51[v89]
                v_u_4.bump(v_u_71, 1.3)
                v_u_4.sound(v89 == "FINISH!" and "win" or (v89 == "GO!" and "go" or "tick"))
            end
        end
    end
    local v_u_94 = nil
    p_u_52.on("run", function(p95)
        -- upvalues: (ref) v_u_84, (ref) v_u_83, (copy) p_u_52, (ref) v_u_85, (copy) v_u_71, (copy) v_u_58, (copy) v_u_59, (copy) v_u_93, (ref) v_u_94, (ref) v_u_2
        local v96
        if v_u_83 == nil then
            v96 = false
        else
            v96 = p_u_52.mode == "run"
        end
        v_u_84 = v96
        v_u_83 = p95.t0
        v_u_85 = ""
        v_u_71.Visible = false
        local v97
        if v_u_83 == nil then
            v97 = false
        else
            v97 = p_u_52.mode == "run"
        end
        local v98 = v_u_59
        v_u_58.Visible = v97
        v98.Visible = v97
        if v97 then
            v_u_93()
            v_u_94 = v_u_94 or v_u_2.RenderStepped:Connect(v_u_93)
        elseif v_u_94 then
            v_u_94:Disconnect()
            v_u_94 = nil
        end
    end)
    p_u_52.modeChanged:Connect(function(p99)
        -- upvalues: (ref) v_u_83, (copy) v_u_56, (copy) p_u_52, (copy) v_u_58, (copy) v_u_59, (copy) v_u_93, (ref) v_u_94, (ref) v_u_2
        if p99 ~= "run" then
            v_u_83 = nil
        end
        if p99 ~= "play" then
            v_u_56()
        end
        local v100
        if v_u_83 == nil then
            v100 = false
        else
            v100 = p_u_52.mode == "run"
        end
        local v101 = v_u_59
        v_u_58.Visible = v100
        v101.Visible = v100
        if v100 then
            v_u_93()
            v_u_94 = v_u_94 or v_u_2.RenderStepped:Connect(v_u_93)
        elseif v_u_94 then
            v_u_94:Disconnect()
            v_u_94 = nil
        end
    end)
    p_u_52.on("result", function(_, p102)
        -- upvalues: (copy) v_u_57
        if p102.first then
            v_u_57()
        end
    end)
    p_u_52.on("runEnd", function(p103)
        -- upvalues: (ref) v_u_83, (copy) p_u_52, (copy) v_u_58, (copy) v_u_59, (copy) v_u_93, (ref) v_u_94, (ref) v_u_2, (copy) v_u_55, (ref) v_u_85
        v_u_83 = nil
        local v104
        if v_u_83 == nil then
            v104 = false
        else
            v104 = p_u_52.mode == "run"
        end
        local v105 = v_u_59
        v_u_58.Visible = v104
        v105.Visible = v104
        if v104 then
            v_u_93()
            v_u_94 = v_u_94 or v_u_2.RenderStepped:Connect(v_u_93)
        elseif v_u_94 then
            v_u_94:Disconnect()
            v_u_94 = nil
        end
        if p103.done then
            v_u_55(p103, v_u_85 == "FINISH!")
        elseif p103.taught > 0 then
            local v106 = p_u_52.note
            local v107 = p103.taught
            v106(("You taught your AIs %*!"):format(v107 == 1 and "1 piece" or ("%* pieces"):format(v107)), "good")
        end
    end)
end
return v6
