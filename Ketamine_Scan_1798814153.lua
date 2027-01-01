local v_u_1 = game:GetService("UserInputService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_3 = require(v2:WaitForChild("Offers"))
local v_u_4 = require(v2:WaitForChild("Ui"))
local v_u_5 = require(script.Parent:WaitForChild("CloneView"))
local v_u_6 = require(script.Parent:WaitForChild("Guide"))
local v_u_7 = require(script.Parent:WaitForChild("Presents"))
local v_u_8 = require(script.Parent:WaitForChild("Stands"))
return {
    ["start"] = function(p_u_9) -- name: start
        -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_7, (copy) v_u_6, (copy) v_u_3, (copy) v_u_1
        local v_u_10 = nil
        local v_u_11 = nil
        local v_u_12 = nil
        local v_u_13 = nil
        local v_u_14 = nil
        local v_u_15 = nil
        local function v_u_24(p16) -- name: make
            -- upvalues: (ref) v_u_10, (ref) v_u_13, (ref) v_u_5, (ref) v_u_14, (ref) v_u_15, (ref) v_u_4, (ref) v_u_11, (ref) v_u_8, (ref) v_u_7, (ref) v_u_12
            v_u_10 = p16
            v_u_13 = v_u_5.board("Words", 1, 1, 0, 130)
            local v17 = v_u_13
            local v18 = v_u_13
            local v19 = v_u_13
            local v20 = UDim2.new(7.4, 0, 2.2, 14)
            local v21 = Vector2.zero
            v17.Size = v20
            v18.SizeOffset = v21
            v19.AlwaysOnTop = true
            local v22 = v_u_5.text(v_u_13, 0, 0.5, v_u_4.WHITE, 0.09)
            local v23 = v_u_5.text(v_u_13, 0.5, 0.5, v_u_4.WHITE, 0.09)
            v_u_14 = v22
            v_u_15 = v23
            v_u_13.Parent = p16
            if not v_u_11 then
                v_u_11 = v_u_8.hang("Tree", p16, Vector3.new(0, 1, 0) * (4.9 - p16.Size.Y / 2), 480, 132, v_u_7.open)
                v_u_11.look = nil
                v_u_11.main.paint("green")
                v_u_11.main.say("OPEN A GIFT!")
                v_u_12 = v_u_4.box(v_u_11.main.design, "E", 12, 9, 84, 84, 42, v_u_4.INK)
                v_u_4.outline(v_u_12, 5, v_u_4.WHITE)
                v_u_4.text(v_u_12, "Letter", "E", 0, 0, 84, 84, 56)
            end
        end
        local function v_u_43() -- name: look
            -- upvalues: (copy) p_u_9, (ref) v_u_10, (ref) v_u_6, (copy) v_u_24, (ref) v_u_11, (ref) v_u_3, (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (ref) v_u_4, (ref) v_u_1, (ref) v_u_12
            local v25 = p_u_9.state
            local v26 = workspace:FindFirstChild("Plots")
            if v26 then
                v26 = workspace.Plots:FindFirstChild("Plot" .. p_u_9.plot)
            end
            if v26 then
                v26 = v26:FindFirstChild("Tree")
            end
            if v26 then
                v26 = v26:FindFirstChild("Trunk")
            end
            if v26 and (v26 ~= v_u_10 and (v25 and v_u_6.over(v25))) then
                v_u_24(v26)
            end
            if v_u_11 then
                if v26 then
                    local v27 = workspace:GetServerTimeNow()
                    local v28 = p_u_9.mode == "play"
                    local v29 = v_u_3.ready(v25.tree, v27)
                    local v30
                    if v28 then
                        if v29 then
                            v30 = ((workspace.CurrentCamera.Focus.Position - v26.Position) * Vector3.new(1, 0, 1)).Magnitude < 10
                        else
                            v30 = v29
                        end
                    else
                        v30 = v28
                    end
                    local v31 = v_u_13
                    v_u_11.used = v30
                    v31.Enabled = v28
                    v_u_13.StudsOffsetWorldSpace = Vector3.new(0, 1, 0) * ((v30 and 9.8 or 5.9) - v26.Size.Y / 2)
                    local v32 = v_u_14
                    local v33 = v_u_15
                    local v34 = v29 and "IS READY!" or v_u_4.clock(v_u_3.nextAt(v27) - v27)
                    v32.Text = v29 and "YOUR GIFT" or "NEXT GIFT IN"
                    v33.Text = v34
                    local v35 = v_u_14
                    local v36
                    if v29 then
                        v36 = v_u_4.CASH
                    else
                        v36 = v_u_4.WHITE
                    end
                    v35.TextColor3 = v36
                    v_u_15.TextColor3 = v_u_14.TextColor3
                    local v37 = v_u_1.PreferredInput == Enum.PreferredInput.KeyboardAndMouse
                    local v38 = v37 and 104 or 14
                    v_u_12.Visible = v37
                    local v39 = v_u_11.main.label
                    local v40 = v_u_11.main.label
                    local v41 = UDim2.fromOffset(v38, 0)
                    local v42 = UDim2.fromOffset(466 - v38, 112)
                    v39.Position = v41
                    v40.Size = v42
                else
                    v_u_11.used = false
                end
            else
                return
            end
        end
        v_u_1.InputBegan:Connect(function(p44, p45)
            -- upvalues: (ref) v_u_11, (ref) v_u_4, (ref) v_u_7
            if not p45 and (p44.KeyCode == Enum.KeyCode.E and (v_u_11 and v_u_11.gui.Enabled)) then
                v_u_4.sound("press")
                v_u_7.open()
            end
        end)
        task.spawn(function()
            -- upvalues: (copy) v_u_43
            while true do
                v_u_43()
                task.wait(0.1)
            end
        end)
    end
}
