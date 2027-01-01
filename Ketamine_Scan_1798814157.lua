local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v4 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_5 = require(v4:WaitForChild("Config"))
local v_u_6 = require(v4:WaitForChild("Economy"))
local v_u_7 = require(v4:WaitForChild("Ui"))
local v_u_8 = require(script.Parent:WaitForChild("CloneView"))
local v9 = {}
local v_u_10 = {
    {
        ["name"] = "Clone",
        ["words"] = "AI SHOP",
        ["window"] = "CloneShop",
        ["color"] = nil,
        ["aside"] = nil,
        ["color"] = Color3.fromRGB(70, 160, 255),
        ["aside"] = { Vector3.new(1.5, 1, 0), Vector3.new(4, 4, 0), Vector3.new(6.2, 1.1, 0) }
    },
    {
        ["name"] = "Sell",
        ["words"] = "SELL",
        ["window"] = "SellClones",
        ["color"] = nil,
        ["aside"] = nil,
        ["color"] = Color3.fromRGB(255, 84, 84),
        ["aside"] = { Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), Vector3.new(-3, 0.5, 0) }
    }
}
local function v_u_17(p11, p12) -- name: overAwning
    -- upvalues: (copy) v_u_8, (copy) v_u_7
    local v13 = p12.name == "Clone"
    local v14 = v13 and 3.9 or 2.8
    local v15 = v_u_8.board("Words", p11.Size.X, v14, -p11.Size.Y / 2, 150)
    v_u_8.text(v15, 0, 2.8 / v14, p12.color, 0.1).Text = p12.words
    local v16
    if v13 then
        v16 = v_u_8.text(v15, 2.8 / v14, 1.1 / v14, v_u_7.WHITE, 0.09)
    else
        v16 = nil
    end
    v15.Parent = p11
    return v15, v16
end
local function v_u_24(p18, p19) -- name: onCounter
    -- upvalues: (copy) v_u_8, (copy) v_u_7
    local v20 = Instance.new("SurfaceGui")
    v20.Name = "Words"
    v20.MaxDistance = 150
    v20.LightInfluence = 0
    v20.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    v20.PixelsPerStud = 28
    local v21 = v_u_8.text(v20, 0, 1, v_u_7.WHITE, 0.1)
    local v22 = Vector2.new(0.5, 0.5)
    local v23 = UDim2.fromScale(0.5, 0.5)
    v21.AnchorPoint = v22
    v21.Position = v23
    v21.Text = p19
    v21.Size = UDim2.fromScale(0.96, 1.36)
    v20.Parent = p18
end
function v9.start(p_u_25) -- name: start
    -- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_17, (copy) v_u_24, (copy) v_u_7, (copy) v_u_2, (copy) v_u_1, (copy) v_u_6, (copy) v_u_3
    local v_u_26 = {}
    local v_u_27 = {}
    local v_u_28 = {}
    for v_u_29 = 1, v_u_5.PLOTS do
        task.spawn(function()
            -- upvalues: (copy) v_u_29, (ref) v_u_10, (copy) v_u_26, (ref) v_u_17, (copy) v_u_27, (copy) v_u_28, (ref) v_u_24
            local v30 = workspace:WaitForChild("Plots"):WaitForChild("Plot" .. v_u_29)
            for _, v31 in v_u_10 do
                local v32 = v30:WaitForChild(v31.name .. "Spot")
                local v33 = v_u_26
                local v34 = {
                    ["at"] = v32.Position + Vector3.new(0, 1, 0) * v32.Size.Y / 2,
                    ["radius"] = v32.Size.X / 2,
                    ["window"] = v31.window
                }
                table.insert(v33, v34)
                local v35, v36 = v_u_17(v30:WaitForChild(v31.name .. "Sign"), v31)
                v_u_27[v35] = v31.aside
                if v36 then
                    local v37 = v_u_28
                    table.insert(v37, v36)
                end
                v_u_24(v30:WaitForChild(v31.name .. "Stall"):WaitForChild("Board"), v31.words)
            end
        end)
    end
    local v_u_38 = nil
    local v_u_39 = nil
    local function v_u_44(p40) -- name: under
        -- upvalues: (copy) v_u_26, (ref) v_u_38
        for _, v41 in v_u_26 do
            local v42 = p40 - v41.at
            local v43 = v41.radius + (v41 == v_u_38 and 1 or -0.5)
            if v42.X * v42.X + v42.Z * v42.Z >= v43 * v43 or v42.Y >= 4.5 and v41 ~= v_u_38 then
                continue
            end
            return v41
        end
        return nil
    end
    v_u_7.onWindow(function(p45)
        -- upvalues: (ref) v_u_39
        if p45 ~= v_u_39 then
            v_u_39 = nil
        end
    end)
    v_u_2.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_1, (copy) v_u_44, (ref) v_u_38, (ref) v_u_39, (ref) v_u_7, (copy) p_u_25
        local v46 = v_u_1.LocalPlayer.Character
        if v46 then
            v46 = v46:FindFirstChild("HumanoidRootPart")
        end
        local v47
        if v46 then
            v47 = v_u_44(v46.Position)
        else
            v47 = nil
        end
        if v47 ~= v_u_38 then
            v_u_38 = v47
            if v_u_39 then
                v_u_7.show(nil)
            end
            if v47 and (p_u_25.mode == "play" and not v_u_7.opened) then
                v_u_7.show(v47.window)
                v_u_39 = v_u_7.opened
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) p_u_25, (ref) v_u_6, (ref) v_u_7, (copy) v_u_28, (ref) v_u_3, (copy) v_u_27
        while true do
            if p_u_25.state then
                local v48 = v_u_6.restock(p_u_25.state.passes)
                local v49 = "New stock in " .. v_u_7.clock(v48 - workspace:GetServerTimeNow() % v48)
                for _, v50 in v_u_28 do
                    v50.Text = v49
                end
            end
            local v51 = workspace.CurrentCamera
            local v52
            if v51 then
                v52 = v51.ViewportSize
            else
                v52 = Vector2.zero
            end
            local v53
            if v_u_3.PreferredInput == Enum.PreferredInput.Touch then
                local v54 = v52.X
                local v55 = v52.Y
                v53 = math.min(v54, v55) <= 500 and 2 or 3
            else
                v53 = 1
            end
            for v56, v57 in v_u_27 do
                v56.StudsOffset = v57[v53]
            end
            task.wait(0.5)
        end
    end)
end
return v9
