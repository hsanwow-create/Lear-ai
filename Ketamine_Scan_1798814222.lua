local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(script.Parent:WaitForChild("CloneBody"))
local v_u_4 = require(v2:WaitForChild("Obby"):WaitForChild("Ui"))
local v5 = {}
local v_u_6 = (Vector3.new(0.3, 0.16, -1)).Unit
local v_u_7 = {}
local function v_u_11(p8) -- name: still
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    local v9 = v_u_3.copy(v_u_1.LocalPlayer.UserId, p8)
    if not v9 then
        return nil
    end
    task.wait(0.2)
    local v10 = v9.model:Clone()
    v10:PivotTo(CFrame.new(0, v9.hips.Position.Y, 0))
    v_u_3.destroy(v9)
    return {
        ["model"] = v10,
        ["height"] = v9.height
    }
end
function v5.make(p12, p_u_13, p14, p15, p16, p17) -- name: make
    -- upvalues: (copy) v_u_4, (copy) v_u_7, (copy) v_u_11, (copy) v_u_6
    local v_u_18 = v_u_4.make("ViewportFrame", {
        ["Name"] = "Picture",
        ["Position"] = nil,
        ["Size"] = nil,
        ["BackgroundTransparency"] = 1,
        ["BorderSizePixel"] = 0,
        ["Ambient"] = nil,
        ["LightColor"] = nil,
        ["LightDirection"] = Vector3.new(-0.9, -1.4, 0.9),
        ["Position"] = UDim2.fromOffset(p14, p15),
        ["Size"] = UDim2.fromOffset(p16, p17),
        ["Ambient"] = Color3.fromRGB(176, 178, 190),
        ["LightColor"] = Color3.fromRGB(168, 164, 152)
    }, p12)
    local v_u_19 = v_u_4.make("Camera", {
        ["FieldOfView"] = 20
    }, v_u_18)
    v_u_18.CurrentCamera = v_u_19
    task.spawn(function()
        -- upvalues: (copy) v_u_18, (ref) v_u_7, (copy) p_u_13, (ref) v_u_11, (copy) v_u_19, (ref) v_u_6, (ref) v_u_4
        while v_u_18.Parent and not v_u_7[p_u_13] do
            if v_u_7[p_u_13] == nil then
                v_u_7[p_u_13] = false
                v_u_7[p_u_13] = v_u_11(p_u_13)
            end
            task.wait()
        end
        local v20 = v_u_7[p_u_13]
        if v20 and v_u_18.Parent then
            local v21 = v20.height / 2
            local v22 = Vector3.new(0, v21, 0)
            local v23 = v20.height * 1.16 / 2 / 0.17632698070846498
            v_u_19.CFrame = CFrame.lookAt(v22 + v_u_6 * v23, v22)
            v20.model:Clone().Parent = v_u_4.make("WorldModel", {}, v_u_18)
        end
    end)
    return v_u_18
end
return v5
