local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_3 = require(v2:WaitForChild("Config"))
local v_u_4 = require(v2:WaitForChild("Economy"))
local v_u_5 = require(v2:WaitForChild("Ui"))
local v_u_6 = require(script.Parent:WaitForChild("CloneView"))
local v_u_7 = require(script.Parent:WaitForChild("Effects"))
local v_u_8 = require(script.Parent:WaitForChild("Guide"))
local v_u_9 = require(script.Parent:WaitForChild("Stands"))
local v10 = {}
local function v_u_22(p11, p12) -- name: shares
    local v13 = ""
    local v14 = ""
    for v15 = 0, 4 do
        local v16 = string.format
        local v17 = ("%%.%*f%%%%"):format(v15)
        local v18 = p11 * 100 * 10 ^ v15 + 1e-6
        v13 = v16(v17, math.floor(v18) / 10 ^ v15)
        local v19 = string.format
        local v20 = ("%%.%*f%%%%"):format(v15)
        local v21 = p12 * 100 * 10 ^ v15 + 1e-6
        v14 = v19(v20, math.floor(v21) / 10 ^ v15)
        if v13 == v14 then
            continue
        end
    end
    return v13, v14
end
function v10.start(p_u_23) -- name: start
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_9, (copy) v_u_1, (copy) v_u_8, (copy) v_u_22, (copy) v_u_4, (copy) v_u_7, (copy) v_u_3
    local v_u_24 = nil
    local v_u_25 = nil
    local v_u_26 = nil
    local v_u_27 = nil
    local v_u_28 = nil
    local v_u_29 = nil
    local v_u_30 = false
    local function v_u_36() -- name: press
        -- upvalues: (copy) p_u_23, (ref) v_u_30, (ref) v_u_5
        local v31 = p_u_23.state
        local v32
        if v31 then
            v32 = v31.prices.brain
        else
            v32 = v31
        end
        if v_u_30 or not v32 then
            return
        elseif v31.cash < v32 then
            local v33 = p_u_23.note
            local v34 = v_u_5.cash
            local v35 = v32 - v31.cash
            v33((("You need %* more!"):format((v34((math.ceil(v35)))))))
        else
            v_u_30 = true
            if p_u_23.ask("brain") then
                task.wait(0.4)
            end
            v_u_30 = false
        end
    end
    local function v_u_42(p37) -- name: make
        -- upvalues: (ref) v_u_24, (ref) v_u_25, (ref) v_u_6, (ref) v_u_26, (ref) v_u_5, (ref) v_u_27, (ref) v_u_28, (ref) v_u_9, (copy) v_u_36
        v_u_24 = p37
        v_u_25 = v_u_6.board("Words", 1, 1, 0, 150)
        v_u_25.Size = UDim2.new(14, 0, 1.41, 21.150000000000002)
        v_u_26 = v_u_6.text(v_u_25, 0, 0.5319148936170213, v_u_5.WHITE, 0.09)
        v_u_27 = v_u_6.text(v_u_25, 0.5319148936170213, 0.46808510638297873, v_u_5.GOLD, 0.09)
        v_u_25.Adornee = p37
        v_u_25.Parent = p37.Parent.Parent
        if not v_u_28 then
            v_u_28 = v_u_9.hang(p37.Name, p37, Vector3.new(0, 0, -2.6), 310, 132, v_u_36, true)
            local v38 = v_u_28.main.label
            local v39 = v_u_28.main.label
            local v40 = UDim2.fromOffset(62, 0)
            local v41 = UDim2.fromOffset(236, 62)
            v38.Position = v40
            v39.Size = v41
            v_u_28.small.Position = UDim2.fromOffset(62, 58)
            v_u_5.icon(v_u_28.main.design, "Up", "up", 2, 12, 74)
        end
    end
    local function v48() -- name: look
        -- upvalues: (ref) v_u_24, (ref) v_u_25, (copy) p_u_23, (ref) v_u_28
        if v_u_24 then
            local v43 = v_u_24.Parent:GetScale()
            v_u_25.Enabled = p_u_23.mode == "play"
            v_u_25.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (v_u_24.Size.Y / 2 + 4.5 * v43 + 0.3)
            local v44 = Vector3.new(-0, -0, -2.6) * v43
            local v45 = v_u_28.gui
            local v46 = v_u_28
            local v47 = v_u_24.CFrame * v44
            v45.StudsOffsetWorldSpace = v44
            v46.at = v47
        end
    end
    local function v_u_75(p_u_49) -- name: grows
        -- upvalues: (ref) v_u_24, (ref) v_u_25, (copy) p_u_23, (ref) v_u_28, (ref) v_u_1
        local v_u_50 = p_u_49:WaitForChild("Brain", (1 / 0))
        if not game:IsLoaded() then
            game.Loaded:Wait()
        end
        local v51 = -(p_u_49:GetAttribute("Brain") or 0) / 10
        v_u_50:ScaleTo(1.9 - math.exp(v51) * 1.2)
        if v_u_24 then
            local v52 = v_u_24.Parent:GetScale()
            v_u_25.Enabled = p_u_23.mode == "play"
            v_u_25.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (v_u_24.Size.Y / 2 + 4.5 * v52 + 0.3)
            local v53 = Vector3.new(-0, -0, -2.6) * v52
            local v54 = v_u_28.gui
            local v55 = v_u_28
            local v56 = v_u_24.CFrame * v53
            v54.StudsOffsetWorldSpace = v53
            v55.at = v56
        end
        local v_u_57 = 0
        p_u_49:GetAttributeChangedSignal("Brain"):Connect(function()
            -- upvalues: (ref) v_u_57, (copy) v_u_50, (copy) p_u_49, (ref) v_u_1, (ref) v_u_24, (ref) v_u_25, (ref) p_u_23, (ref) v_u_28
            v_u_57 = v_u_57 + 1
            local v58 = v_u_57
            local v59 = v_u_50:GetScale()
            local v60 = -(p_u_49:GetAttribute("Brain") or 0) / 10
            local v61 = 1.9 - math.exp(v60) * 1.2
            local v62 = 0
            while v62 < 0.6 and v58 == v_u_57 do
                v62 = v62 + v_u_1.PreRender:Wait()
                local v63 = v62 / 0.6
                local v64 = math.min(v63, 1)
                local v65 = v_u_50
                local v66 = v59 + (v61 - v59) * v64
                local v67
                if v59 < v61 then
                    local v68 = v61 * 0.12
                    local v69 = 3.141592653589793 * v64
                    v67 = v68 * math.sin(v69)
                else
                    v67 = 0
                end
                v65:ScaleTo(v66 + v67)
                if not v_u_24 then
                    continue
                end
                local v70 = v_u_24.Parent:GetScale()
                v_u_25.Enabled = p_u_23.mode == "play"
                v_u_25.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (v_u_24.Size.Y / 2 + 4.5 * v70 + 0.3)
                local v71 = Vector3.new(-0, -0, -2.6) * v70
                local v72 = v_u_28.gui
                local v73 = v_u_28
                local v74 = v_u_24.CFrame * v71
                v72.StudsOffsetWorldSpace = v71
                v73.at = v74
            end
        end)
    end
    local function v_u_89() -- name: draw
        -- upvalues: (copy) p_u_23, (ref) v_u_8, (ref) v_u_24, (copy) v_u_42, (ref) v_u_22, (ref) v_u_4, (ref) v_u_26, (ref) v_u_27, (ref) v_u_29, (ref) v_u_7, (ref) v_u_28, (ref) v_u_5, (ref) v_u_25
        local v76 = p_u_23.state
        if v76 and v_u_8.over(v76) then
            local v77 = workspace:FindFirstChild("Plots")
            if v77 then
                v77 = workspace.Plots:FindFirstChild("Plot" .. p_u_23.plot)
            end
            if v77 then
                v77 = v77:FindFirstChild("BrainStand", true)
            end
            if v77 and v77 ~= v_u_24 then
                v_u_42(v77)
            elseif not v77 then
                return
            end
            local v78 = v76.brain
            local v79 = v76.prices.brain
            local v80, v81 = v_u_22(v_u_4.learnRate(v78, 1, v76.rebirths), v_u_4.learnRate(v78 + 1, 1, v76.rebirths))
            v_u_26.Text = ("BRAIN LEVEL %*"):format(v78)
            local v82 = v_u_27
            local v83
            if v79 then
                v83 = ("Learning %* > %*"):format(v80, v81)
            else
                v83 = ("Learning %*"):format(v80)
            end
            v82.Text = v83
            if v_u_29 and v_u_29 < v78 then
                v_u_7.level((v77.CFrame * CFrame.new(0, v77.Size.Y / 2, 0)).Position)
            end
            v_u_29 = v78
            v_u_28.used = v79 ~= nil
            if v79 then
                v_u_28.main.say(v_u_5.cash(v79))
                v_u_28.main.paint(v79 <= v76.cash and "orange" or "grey")
                v_u_5.say(v_u_28.small, (("Level %* > %*"):format(v78, v78 + 1)))
            end
            if v_u_24 then
                local v84 = v_u_24.Parent:GetScale()
                v_u_25.Enabled = p_u_23.mode == "play"
                v_u_25.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (v_u_24.Size.Y / 2 + 4.5 * v84 + 0.3)
                local v85 = Vector3.new(-0, -0, -2.6) * v84
                local v86 = v_u_28.gui
                local v87 = v_u_28
                local v88 = v_u_24.CFrame * v85
                v86.StudsOffsetWorldSpace = v85
                v87.at = v88
            end
        else
            return
        end
    end
    p_u_23.changed:Connect(v_u_89)
    p_u_23.modeChanged:Connect(v48)
    local v_u_90 = v_u_28
    local v_u_91 = v_u_25
    local v_u_92 = v_u_24
    for v_u_93 = 1, v_u_3.PLOTS do
        task.spawn(function()
            -- upvalues: (copy) v_u_75, (copy) v_u_93
            v_u_75(workspace:WaitForChild("Plots"):WaitForChild("Plot" .. v_u_93))
        end)
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_92, (ref) v_u_91, (copy) p_u_23, (ref) v_u_90, (copy) v_u_89
        while true do
            if v_u_92 then
                if v_u_92 then
                    local v94 = v_u_92.Parent:GetScale()
                    v_u_91.Enabled = p_u_23.mode == "play"
                    v_u_91.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * (v_u_92.Size.Y / 2 + 4.5 * v94 + 0.3)
                    local v95 = Vector3.new(-0, -0, -2.6) * v94
                    local v96 = v_u_90.gui
                    local v97 = v_u_90
                    local v98 = v_u_92.CFrame * v95
                    v96.StudsOffsetWorldSpace = v95
                    v97.at = v98
                end
            else
                v_u_89()
            end
            task.wait(0.5)
        end
    end)
end
return v10
