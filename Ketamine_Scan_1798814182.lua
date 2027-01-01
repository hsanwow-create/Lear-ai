local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Obby")
local v_u_2 = require(v1:WaitForChild("Config"))
local v_u_3 = require(v1:WaitForChild("Course"))
local v_u_4 = require(v1:WaitForChild("Pieces"))
local v_u_5 = require(v1:WaitForChild("Sim"))
local v_u_6 = require(v1:WaitForChild("Ui"))
local v7 = {}
local v_u_8 = Color3.fromRGB(24, 24, 30)
local v_u_9 = v_u_3.rows(0)
local function v_u_16(p10, p11, p12, p13, p14) -- name: newFace
    -- upvalues: (copy) v_u_6
    local v15 = v_u_6.make("SurfaceGui", {
        ["Name"] = "Shut",
        ["Face"] = nil,
        ["CanvasSize"] = nil,
        ["SizingMode"] = nil,
        ["LightInfluence"] = 0,
        ["MaxDistance"] = 500,
        ["ZIndexBehavior"] = nil,
        ["Face"] = p11,
        ["CanvasSize"] = Vector2.new(p12, p13),
        ["SizingMode"] = Enum.SurfaceGuiSizingMode.FixedSize,
        ["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling
    }, p10)
    v_u_6.outline(v_u_6.box(v15, "Line", p14, p14, p12 - p14 * 2, p13 - p14 * 2), p14, v_u_6.WHITE)
    return v15
end
local function v_u_66(p_u_17, p_u_18, p_u_19) -- name: start
    -- upvalues: (copy) v_u_9, (copy) v_u_6, (copy) v_u_8, (copy) v_u_16, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
    local v_u_20 = p_u_17:WaitForChild("Rows", (1 / 0))
    local v_u_21 = nil
    local v_u_22 = v_u_9
    local v_u_23 = false
    local v_u_24 = {}
    local v_u_25 = nil
    local v_u_26 = nil
    local function v_u_39(p27, p28) -- name: paint
        -- upvalues: (ref) v_u_22, (copy) v_u_24, (ref) v_u_6, (ref) v_u_8, (ref) v_u_16, (ref) v_u_9
        local v29 = p27.Name
        local v30 = string.sub(v29, 4)
        local v31 = tonumber(v30) or 0
        local v32 = v_u_22 < v31
        local v33 = p27:FindFirstChild("Shut")
        v_u_24[p27] = v_u_24[p27] or p27.Color
        local v34 = v_u_6.tween
        local v35 = {}
        local v36
        if v32 then
            v36 = v_u_8
        else
            v36 = v_u_24[p27]
        end
        v35.Color = v36
        v34(p27, p28, v35)
        for _, v37 in p27:GetChildren() do
            if not v37:IsA("Texture") then
                continue
            end
            v_u_6.tween(v37, p28, {
                ["Transparency"] = v32 and 1 or 0
            })
        end
        if v33 and not v32 then
            v33:Destroy()
        elseif v32 and not v33 then
            local v38 = v_u_6.text(v_u_16(p27, Enum.NormalId.Top, 200, 1040, 6), "Rebirth", "REBIRTH " .. v31 - v_u_9, 100, 520, 500, 100, 100, v_u_6.RED)
            v38.AnchorPoint = Vector2.new(0.5, 0.5)
            v38.Rotation = -90
            v_u_6.scaleOf(v38).Scale = 2
        end
    end
    local function v_u_56(p40) -- name: place
        -- upvalues: (ref) v_u_21, (copy) v_u_20, (ref) v_u_22, (ref) v_u_25, (copy) p_u_19, (copy) p_u_18, (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (copy) p_u_17, (ref) v_u_8, (ref) v_u_16, (ref) v_u_26, (ref) v_u_3, (ref) v_u_9
        local v41
        if v_u_21 == 0 then
            v41 = nil
        else
            v41 = v_u_20:FindFirstChild("Row" .. v_u_22 + 1)
        end
        if v41 then
            local v42 = 0
            for _, v43 in not p_u_19.obbies[p_u_18] and {} or p_u_19.obbies[p_u_18].ids do
                v42 = v42 + v_u_4.byId[v43].rise
            end
            local v44 = 0.4 * v_u_5.SPAN * v_u_22 - 16
            local v45 = math.min(v42, v44) + 38
            local v46 = v41.CFrame * CFrame.new(0, v41.Size.Y / 2, -v41.Size.Z / 2)
            local v47 = {}
            local v48 = v45 / 2
            v47.Post1 = {
                ["Size"] = Vector3.new(1, v45, 1),
                ["CFrame"] = v46 * CFrame.new(-44.5, v48, 0)
            }
            local v49 = v45 / 2
            v47.Post2 = {
                ["Size"] = Vector3.new(1, v45, 1),
                ["CFrame"] = v46 * CFrame.new(44.5, v49, 0)
            }
            local v50 = v45 + 12
            v47.Board = {
                ["Size"] = Vector3.new(90, 24, 1),
                ["CFrame"] = nil,
                ["CFrame"] = v46 * CFrame.new(0, v50, 0)
            }
            if not v_u_25 then
                v_u_25 = v_u_6.make("Model", {
                    ["Name"] = "Shut"
                }, p_u_17)
                for v51, v52 in v47 do
                    v_u_6.make("Part", {
                        ["Name"] = nil,
                        ["Size"] = nil,
                        ["CFrame"] = nil,
                        ["Color"] = nil,
                        ["Material"] = nil,
                        ["Anchored"] = true,
                        ["CanCollide"] = false,
                        ["CanQuery"] = false,
                        ["CanTouch"] = false,
                        ["CastShadow"] = false,
                        ["Name"] = v51,
                        ["Size"] = v52.Size,
                        ["CFrame"] = v52.CFrame,
                        ["Color"] = v_u_8,
                        ["Material"] = Enum.Material.SmoothPlastic
                    }, v_u_25)
                end
                local v53 = v_u_16(v_u_25.Board, Enum.NormalId.Front, 630, 168, 8)
                v_u_6.icon(v53, "Lock", "lock", 22, 20, 128)
                v_u_26 = v_u_6.text(v53, "Rebirth", "", 130, 10, 496, 100, 100, v_u_6.RED)
                v_u_6.text(v53, "Room", ("+%* SECTIONS"):format(v_u_3.WIDE), 130, 98, 496, 56, 62)
            end
            v_u_6.say(v_u_26, "REBIRTH " .. v_u_22 + 1 - v_u_9)
            for v54, v55 in v47 do
                v_u_6.tween(v_u_25[v54], p40, v55)
            end
        elseif v_u_25 then
            v_u_25:Destroy()
            v_u_25 = nil
        end
    end
    local function v63() -- name: draw
        -- upvalues: (copy) p_u_17, (ref) v_u_9, (ref) v_u_21, (ref) v_u_23, (ref) v_u_22, (copy) v_u_20, (copy) v_u_39, (copy) v_u_56
        local v57 = p_u_17:GetAttribute("Owner") or 0
        local v58 = p_u_17:GetAttribute("Rows") or v_u_9
        local v59 = v57 == v_u_21 and (v_u_23 and v_u_22 < v58) and 0.5 or 0.01
        local v60 = p_u_17:FindFirstChild("Stand1")
        local v61
        if v60 == nil then
            v61 = false
        else
            v61 = v60:GetAttribute("Open") == true
        end
        v_u_23 = v61
        if v57 ~= v_u_21 or v58 ~= v_u_22 then
            v_u_21 = v57
            v_u_22 = v58
            for _, v62 in v_u_20:GetChildren() do
                v_u_39(v62, v59)
            end
            v_u_56(v59)
        end
    end
    v_u_20.DescendantAdded:Connect(function(p64)
        -- upvalues: (copy) v_u_39, (copy) v_u_56
        if p64:IsA("Texture") then
            p64 = p64.Parent
        end
        if p64 and p64:IsA("BasePart") then
            v_u_39(p64, 0.01)
            v_u_56(0.01)
        end
    end)
    p_u_19.on("obby", function(p65)
        -- upvalues: (copy) p_u_18, (copy) v_u_56
        if p65 == p_u_18 then
            v_u_56(0.5)
        end
    end)
    p_u_17:GetAttributeChangedSignal("Owner"):Connect(v63)
    p_u_17:GetAttributeChangedSignal("Rows"):Connect(v63)
    v63()
    p_u_17:WaitForChild("Stand1", (1 / 0)):GetAttributeChangedSignal("Open"):Connect(v63)
    v63()
end
function v7.start(p_u_67) -- name: start
    -- upvalues: (copy) v_u_2, (copy) v_u_66
    for v_u_68 = 1, v_u_2.PLOTS do
        task.spawn(function()
            -- upvalues: (ref) v_u_66, (copy) v_u_68, (copy) p_u_67
            v_u_66(workspace:WaitForChild("Plots"):WaitForChild("Plot" .. v_u_68), v_u_68, p_u_67)
        end)
    end
end
return v7
