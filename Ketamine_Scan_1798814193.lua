local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v4 = v_u_2:WaitForChild("Obby")
local v_u_5 = require(v4:WaitForChild("Funnels"))
local v_u_6 = require(v4:WaitForChild("Ui"))
local v_u_7 = require(script.Parent:WaitForChild("Prices"))
local v8 = {}
local function v_u_29(p_u_9, p_u_10) -- name: listen
    -- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_7, (copy) v_u_1, (copy) v_u_3
    local v_u_11 = p_u_9.mode
    local function v_u_13() -- name: look
        -- upvalues: (ref) v_u_6, (copy) p_u_9, (ref) v_u_11, (copy) p_u_10
        local v12 = v_u_6.opened or p_u_9.mode
        if v12 ~= v_u_11 then
            v_u_11 = v12
            p_u_10:FireServer("screen", v12)
        end
    end
    v_u_6.onWindow(function()
        -- upvalues: (copy) v_u_13
        task.spawn(v_u_13)
    end)
    p_u_9.modeChanged:Connect(v_u_13)
    p_u_9.on("note", function(p14, p15)
        -- upvalues: (ref) v_u_5, (copy) p_u_10
        local v16
        if p15 == "bad" then
            v16 = v_u_5.reason(p14)
        else
            v16 = nil
        end
        if v16 then
            p_u_10:FireServer("no", v16)
        end
    end)
    function v_u_7.pressed(p17)
        -- upvalues: (copy) p_u_10
        p_u_10:FireServer("robux", p17)
    end
    local v18 = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
    local function v20(p_u_19) -- name: watch
        -- upvalues: (ref) v_u_5, (copy) p_u_10
        if v_u_5.BUTTON[p_u_19.Name] and p_u_19:IsA("GuiButton") then
            p_u_19.Activated:Connect(function()
                -- upvalues: (ref) p_u_10, (copy) p_u_19
                p_u_10:FireServer("button", p_u_19.Name)
            end)
        end
    end
    v18.DescendantAdded:Connect(v20)
    for _, v_u_21 in v18:GetDescendants() do
        if not (v_u_5.BUTTON[v_u_21.Name] and v_u_21:IsA("GuiButton")) then
            continue
        end
        v_u_21.Activated:Connect(function()
            -- upvalues: (copy) p_u_10, (copy) v_u_21
            p_u_10:FireServer("button", v_u_21.Name)
        end)
    end
    while not (game:IsLoaded() and p_u_9.state) do
        task.wait(0.1)
    end
    local v22 = "loaded"
    local v23 = v_u_3.PreferredInput
    local v24
    if v23 == Enum.PreferredInput.Touch then
        local v25 = workspace.CurrentCamera.ViewportSize
        local v26 = v25.X
        local v27 = v25.Y
        v24 = math.min(v26, v27) > 500 and "Tablet" or "Phone"
    else
        v24 = v23 == Enum.PreferredInput.Gamepad and "Gamepad" or "PC"
    end
    p_u_10:FireServer(v22, v24)
    task.wait(0.1)
    local v28 = v_u_1.LocalPlayer.Character
    if v28 then
        v28 = v28:FindFirstChildOfClass("Humanoid")
    end
    if not v28 or v28.MoveDirection.Magnitude <= 0 then
        continue
    end
    p_u_10:FireServer("moved")
end
function v8.start(p_u_30) -- name: start
    -- upvalues: (copy) v_u_2, (copy) v_u_29
    task.spawn(function()
        -- upvalues: (ref) v_u_2, (ref) v_u_29, (copy) p_u_30
        local v31 = v_u_2:WaitForChild("ObbyNet"):WaitForChild("Report", 30)
        if v31 then
            v_u_29(p_u_30, v31)
        end
    end)
end
return v8
