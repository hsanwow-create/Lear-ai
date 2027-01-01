local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(script.Parent:WaitForChild("CloneView"))
local v_u_4 = require(script.Parent:WaitForChild("View"))
local v_u_5 = require(script.Parent:WaitForChild("World"))
return {
    ["start"] = function(p_u_6) -- name: start
        -- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2, (copy) v_u_1
        local v_u_7 = nil
        local v_u_8 = nil
        local function v_u_13() -- name: goal
            -- upvalues: (ref) v_u_3, (copy) p_u_6, (ref) v_u_7, (ref) v_u_5, (ref) v_u_8
            local v9 = v_u_3.mine(p_u_6.watched)
            if v9 and (not v_u_7 or v9.state ~= "fall" and v9.state ~= "gone") then
                local v10 = v_u_5.spot(p_u_6.plot, v9.slot)
                local v11 = v9.at + Vector3.new(0, 5, 0)
                local v12
                if v10 then
                    v12 = v10.LookVector
                else
                    v12 = v_u_8
                end
                v_u_7 = v11
                v_u_8 = v12
            end
            return v_u_7, v_u_8
        end
        p_u_6.watchedChanged:Connect(function()
            -- upvalues: (ref) v_u_7
            v_u_7 = nil
        end)
        local v_u_14 = false
        p_u_6.modeChanged:Connect(function(p15, p16)
            -- upvalues: (ref) v_u_7, (ref) v_u_8, (ref) v_u_14, (ref) v_u_4, (copy) v_u_13
            if p15 == "watch" then
                v_u_7 = nil
                v_u_8 = nil
                v_u_14 = false
                v_u_4.follow(v_u_13, 0.3490658503988659, 14, 8, 60, true)
            elseif p16 == "watch" then
                v_u_4.free()
            end
        end)
        v_u_2.Heartbeat:Connect(function()
            -- upvalues: (copy) p_u_6, (ref) v_u_1, (ref) v_u_14
            if p_u_6.mode == "watch" then
                local v17 = v_u_1.LocalPlayer.Character
                if v17 then
                    v17 = v17:FindFirstChildOfClass("Humanoid")
                end
                local v18
                if v17 == nil then
                    v18 = false
                else
                    v18 = v17.MoveDirection.Magnitude > 0 and true or v17.Jump
                end
                if v18 then
                    if v_u_14 then
                        p_u_6.setMode("play")
                    end
                else
                    v_u_14 = true
                end
            else
                return
            end
        end)
    end
}
