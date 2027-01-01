local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_3 = require(v2:WaitForChild("Config"))
local v_u_4 = require(v2:WaitForChild("Ui"))
local v_u_5 = require(script.Parent:WaitForChild("CloneView"))
local v6 = {}
local v_u_7 = { Color3.fromRGB(255, 208, 40), Color3.fromRGB(214, 220, 236), Color3.fromRGB(226, 140, 74) }
local v_u_8 = v_u_4.FACES.night[1]
local v_u_9 = v_u_4.FACES.blue[2]
local function v_u_28(p10) -- name: newBoard
    -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_7
    local v11 = Instance.new("SurfaceGui")
    local v12 = Enum.ZIndexBehavior.Sibling
    v11.Name = "Words"
    v11.MaxDistance = 150
    v11.LightInfluence = 0
    v11.ZIndexBehavior = v12
    v11.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    v11.PixelsPerStud = 40
    local v13 = (p10.Size.X - 0.4) * 40
    local function v21(p14, p15, p16, p17) -- name: words
        -- upvalues: (ref) v_u_5, (ref) v_u_4
        local v18 = v_u_5.text(p14, 0, 1, v_u_4.WHITE, 0.1)
        v18.AnchorPoint = Vector2.new(p15 == Enum.TextXAlignment.Right and 1 or 0, 0.5)
        local v19 = UDim2.new(0, p16, 0.5, 0)
        local v20 = UDim2.new(0, p17, 1, 0)
        v18.Position = v19
        v18.Size = v20
        v18.TextXAlignment = p15
        return v18
    end
    local v22 = v_u_4.box(v11, "Title", 0, 0, p10.Size.X * 40, 52, nil, p10:FindFirstChild("Frame").Color)
    v21(v22, Enum.TextXAlignment.Left, 18, v13 - 20).Text = "FASTEST"
    v21(v22, Enum.TextXAlignment.Right, 8 + v13 - 10, v13 - 20).Text = "TIMES"
    local v23 = {}
    for v24 = 1, 5 do
        local v25 = v_u_4.box(v11, "Line" .. v24, 8, ((v24 - 1) * 1.45 + 1.3) * 40 + 4, v13, 54, 12, v_u_8)
        local v26 = v_u_7[v24]
        if v26 then
            v26 = v_u_4.box(v25, "Medal", 10, 10, 36, 36, 18, v_u_7[v24])
        end
        if v26 then
            v_u_4.outline(v26, 3)
        end
        v23[v24] = {
            ["row"] = v25,
            ["medal"] = v26,
            ["name"] = v21(v25, Enum.TextXAlignment.Left, 56, v13 - 240),
            ["time"] = v21(v25, Enum.TextXAlignment.Right, v13 - 10, 164)
        }
    end
    local v27 = v_u_5.text(v11, 0.52, 0.16, v_u_4.WHITE, 0.1)
    v27.Name = "None"
    v27.Text = "No finish yet!"
    v11.Parent = p10
    return v11, v23, v27
end
local function v_u_73(p_u_29) -- name: start
    -- upvalues: (copy) v_u_28, (copy) v_u_3, (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_9, (copy) v_u_8
    local v_u_30 = p_u_29:WaitForChild("TimesBoard", (1 / 0))
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local v_u_31 = v_u_30:GetChildren()
    table.insert(v_u_31, v_u_30)
    local v_u_32, v_u_33, v_u_34 = v_u_28(v_u_30)
    local v_u_35 = {}
    for v36 = 1, v_u_3.MAX_CLONES do
        v_u_35[v36] = p_u_29:WaitForChild("Stand" .. v36)
    end
    local v_u_37 = {}
    local v_u_38 = false
    local function v_u_69() -- name: draw
        -- upvalues: (ref) v_u_38, (copy) p_u_29, (copy) v_u_32, (copy) v_u_31, (ref) v_u_1, (ref) v_u_4, (copy) v_u_30, (copy) v_u_35, (ref) v_u_5, (copy) v_u_34, (copy) v_u_33, (ref) v_u_9, (ref) v_u_8, (ref) v_u_37
        v_u_38 = false
        local v39 = p_u_29:GetAttribute("Owner") or 0
        v_u_32.Enabled = v39 ~= 0
        for _, v40 in v_u_31 do
            local v41 = v39 == 0 and 1 or 0
            local v42
            if v39 == 0 then
                v42 = false
            else
                v42 = v40.Name == "Post"
            end
            v40.LocalTransparencyModifier = v41
            v40.CanCollide = v42
        end
        if v39 ~= 0 then
            local v43 = v_u_1:GetPlayerByUserId(v39)
            local v44 = {
                ["id"] = 0,
                ["n"] = 0,
                ["words"] = nil,
                ["color"] = nil,
                ["best"] = nil,
                ["words"] = v43 == v_u_1.LocalPlayer and "You" or (not v43 and "Owner" or v43.DisplayName),
                ["color"] = v_u_4.WHITE,
                ["best"] = v_u_30:GetAttribute("Best")
            }
            local v45 = { v44 }
            local v46 = {}
            if v_u_35[1]:GetAttribute("Open") then
                v46[0] = v44.best or false
            end
            for v47, v48 in v_u_35 do
                local v49 = v48:GetAttribute("Id") or 0
                local v50 = v48:GetAttribute("Clone") or ""
                local v51 = v48:GetAttribute("Best")
                if v49 == 0 then
                    continue
                end
                v46[v49] = v51 or false
                if not v51 then
                    continue
                end
                local v52 = {
                    ["id"] = v49,
                    ["n"] = v47,
                    ["words"] = ("%*. %*"):format(v47, v50),
                    ["color"] = v_u_5.COLORS[v50] or v_u_4.WHITE,
                    ["best"] = v51
                }
                table.insert(v45, v52)
            end
            table.sort(v45, function(p53, p54)
                local v55 = p53.best or (1 / 0)
                local v56 = p54.best or (1 / 0)
                local v57
                if v55 < v56 then
                    v57 = true
                elseif v55 == v56 then
                    v57 = p53.n < p54.n
                else
                    v57 = false
                end
                return v57
            end)
            v_u_34.Visible = v45[1].best == nil
            if table.find(v45, v44) > 5 then
                v45[5] = v44
            end
            for v58, v59 in v_u_33 do
                local v60 = v45[v58]
                local v61 = v59.row
                local v62
                if v60 == nil then
                    v62 = false
                else
                    v62 = not v_u_34.Visible
                end
                v61.Visible = v62
                if not v60 then
                    continue
                end
                local v63 = v59.row
                local v64
                if v60 == v44 then
                    v64 = v_u_9
                else
                    v64 = v_u_8
                end
                v63.BackgroundColor3 = v64
                local v65 = v59.name
                local v66 = v59.name
                local v67 = v60.words
                local v68 = v60.color
                v65.Text = v67
                v66.TextColor3 = v68
                v59.time.Text = not v60.best and "-" or v_u_4.time(v60.best)
                if v59.medal then
                    v59.medal.Visible = v60.best ~= nil
                end
                if not v60.best or (v_u_37[v60.id] == nil or v_u_37[v60.id] == v60.best) then
                    continue
                end
                v_u_4.bump(v59.time, 1.3)
            end
            v_u_37 = v46
        end
    end
    local function v70() -- name: soon
        -- upvalues: (ref) v_u_38, (copy) v_u_69
        if not v_u_38 then
            v_u_38 = true
            task.delay(0.1, v_u_69)
        end
    end
    p_u_29:GetAttributeChangedSignal("Owner"):Connect(v70)
    v_u_30:GetAttributeChangedSignal("Best"):Connect(v70)
    for _, v71 in v_u_35 do
        for _, v72 in { "Id", "Clone", "Best" } do
            v71:GetAttributeChangedSignal(v72):Connect(v70)
        end
    end
    v_u_69()
end
function v6.start(_) -- name: start
    -- upvalues: (copy) v_u_3, (copy) v_u_73
    for v_u_74 = 1, v_u_3.PLOTS do
        task.spawn(function()
            -- upvalues: (ref) v_u_73, (copy) v_u_74
            v_u_73(workspace:WaitForChild("Plots"):WaitForChild("Plot" .. v_u_74))
        end)
    end
end
return v6
