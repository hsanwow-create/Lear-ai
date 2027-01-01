local v_u_1 = {}
local v_u_2 = {}
local v_u_3 = {}
local v_u_4 = nil
local v_u_5 = workspace.CurrentCamera
local v_u_6 = {}
local v_u_7 = {}
local v_u_8 = require(script.Parent.Parent.Utility)
local v_u_9 = false
local v_u_10 = false
local v_u_11 = nil
function v_u_1.start(p12) -- name: start
    -- upvalues: (ref) v_u_11, (ref) v_u_4, (copy) v_u_2, (copy) v_u_8, (copy) v_u_1, (ref) v_u_9, (copy) v_u_5
    v_u_11 = p12
    v_u_4 = v_u_11.iconsDictionary
    local v13 = nil
    for _, v14 in pairs(v_u_11.container) do
        if v13 == nil then
            if v14.ScreenInsets == Enum.ScreenInsets.TopbarSafeInsets then
                v13 = v14
            end
        end
        for _, v15 in pairs(v14.Holders:GetChildren()) do
            if not v15:GetAttribute("IsAHolder") then
                continue
            end
            v_u_2[v15.Name] = v15
        end
    end
    local v_u_16 = false
    local v_u_18 = v_u_8.createStagger(0.1, function(p17)
        -- upvalues: (ref) v_u_16, (ref) v_u_1
        if v_u_16 then
            if not p17 then
                v_u_1.updateAvailableIcons("Center")
            end
            v_u_1.updateBoundary("Left")
            v_u_1.updateBoundary("Right")
        end
    end)
    task.delay(0.5, function()
        -- upvalues: (ref) v_u_16, (copy) v_u_18
        v_u_16 = true
        v_u_18()
    end)
    task.delay(2, function()
        -- upvalues: (ref) v_u_9, (copy) v_u_18
        v_u_9 = true
        v_u_18()
    end)
    v_u_11.iconAdded:Connect(v_u_18)
    v_u_11.iconRemoved:Connect(v_u_18)
    v_u_11.iconChanged:Connect(v_u_18)
    v_u_5:GetPropertyChangedSignal("ViewportSize"):Connect(function()
        -- upvalues: (copy) v_u_18
        v_u_18(true)
    end)
    v13:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        -- upvalues: (copy) v_u_18
        v_u_18(true)
    end)
    for _, v19 in pairs(v_u_2) do
        v19:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            -- upvalues: (copy) v_u_18
            v_u_18(true)
        end)
        v19:GetPropertyChangedSignal("AbsolutePosition"):Connect(function()
            -- upvalues: (copy) v_u_18
            v_u_18(true)
        end)
    end
end
function v_u_1.getWidth(p20, _) -- name: getWidth
    local v21 = p20.widget
    return v21:GetAttribute("TargetWidth") or v21.AbsoluteSize.X
end
function v_u_1.getAvailableIcons(p22) -- name: getAvailableIcons
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    return v_u_3[p22] or v_u_1.updateAvailableIcons(p22)
end
function v_u_1.updateAvailableIcons(p23) -- name: updateAvailableIcons
    -- upvalues: (ref) v_u_4, (copy) v_u_7, (copy) v_u_3
    local v24 = {}
    local v25 = 0
    for _, v26 in pairs(v_u_4) do
        local v27 = v26.parentIconUID
        local v28 = not v27 or v_u_7[v27]
        local v29 = v_u_7[v26.UID]
        if not v28 or (v26.alignment ~= p23 or (v29 or not v26.isEnabled)) then
            continue
        end
        table.insert(v24, v26)
        v25 = v25 + 1
    end
    if v25 <= 0 then
        return {}
    end
    table.sort(v24, function(p30, p31)
        local v32 = p30.widget.LayoutOrder
        local v33 = p31.widget.LayoutOrder
        local v34 = p30.parentIconUID
        local v35 = p31.parentIconUID
        if v34 == v35 then
            if v32 < v33 then
                return true
            elseif v33 < v32 then
                return false
            else
                return p30.widget.AbsolutePosition.X < p31.widget.AbsolutePosition.X
            end
        elseif v35 then
            return false
        else
            return v34 and true or nil
        end
    end)
    v_u_3[p23] = v24
    return v24
end
function v_u_1.getRealXPositions(p36, p37) -- name: getRealXPositions
    -- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_1
    local v38 = p36 == "Left"
    local v39 = v_u_2[p36]
    local v40 = v39.AbsolutePosition.X
    local v41 = v39.AbsoluteSize.X
    local v42 = v39.UIListLayout.Padding.Offset
    local v43 = v38 and v40 and v40 or v40 + v41
    local v44 = {}
    if v38 then
        v_u_8.reverseTable(p37)
    end
    for v45 = #p37, 1, -1 do
        local v46 = p37[v45]
        local v47 = v_u_1.getWidth(v46)
        if not v38 then
            v43 = v43 - v47
        end
        v44[v46.UID] = v43
        if v38 then
            v43 = v43 + v47
        end
        v43 = v43 + (v38 and v42 and v42 or -v42)
    end
    return v44
end
function v_u_1.updateBoundary(p_u_48) -- name: updateBoundary
    -- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_6, (ref) v_u_11, (copy) v_u_7, (ref) v_u_10, (ref) v_u_9, (copy) v_u_8
    local v49 = v_u_2[p_u_48]
    local v50 = v49.UIListLayout
    local v51 = v49.AbsolutePosition.X
    local v52 = v49.AbsoluteSize.X
    local v_u_53 = v50.Padding.Offset
    local v54 = v50.Padding.Offset
    local v_u_55 = v_u_1.updateAvailableIcons(p_u_48)
    local v56 = 0
    local v57 = 0
    for _, v58 in pairs(v_u_55) do
        v56 = v56 + (v_u_1.getWidth(v58) + v54)
        v57 = v57 + 1
    end
    if v57 > 0 then
        local v59 = p_u_48 == "Center"
        local v_u_60 = p_u_48 == "Left"
        local v_u_61 = not v_u_60
        local v62 = v_u_6[p_u_48]
        if not v62 and (not v59 and #v_u_55 > 0) then
            v62 = v_u_11.new()
            v62:setImage(6069276526, "Deselected")
            v62:setName("Overflow" .. p_u_48)
            v62:setOrder(v_u_60 and -9999999 or 9999999)
            v62:setAlignment(p_u_48)
            v62:autoDeselect(false)
            v62.isAnOverflow = true
            v62:select("OverflowStart", v62)
            v62:setEnabled(false)
            v_u_6[p_u_48] = v62
            v_u_7[v62.UID] = true
            if not v_u_11.closeableOverflowMenus then
                v62:getInstance("IconSpot").Visible = false
            end
        end
        local v63 = p_u_48 == "Left" and "Right" or "Left"
        local v64 = v_u_1.updateAvailableIcons(v63)
        local v65 = v_u_60 and v64[1]
        if not v65 then
            if v_u_61 then
                v65 = v64[#v64]
            else
                v65 = v_u_61
            end
        end
        local v66 = v_u_6[v63]
        local v67
        if v_u_60 then
            v67 = v51 + v52 or v51
        else
            v67 = v51
        end
        if v65 then
            local v68 = v_u_1.getRealXPositions(v63, v64)[v65.UID]
            local v69 = v_u_1.getWidth(v65)
            v67 = v_u_60 and v68 - v_u_53 or v68 + v69 + v_u_53
        end
        local v_u_70 = 0
        local function v_u_79() -- name: checkToShiftCentralIcon
            -- upvalues: (ref) v_u_1, (copy) v_u_60, (ref) v_u_10, (copy) p_u_48, (copy) v_u_55, (copy) v_u_61, (copy) v_u_53, (ref) v_u_9, (ref) v_u_70, (copy) v_u_79
            local v71 = v_u_1.getAvailableIcons("Center")
            local v72 = v71[v_u_60 and 1 or #v71]
            if v72 and not v72.hasRelocatedInOverflow then
                local v73 = not (v_u_60 and v_u_55[#v_u_55]) and v_u_61
                if v73 then
                    v73 = v_u_55[1]
                end
                local v74 = v72.widget.AbsolutePosition.X
                local v75 = v73.widget.AbsolutePosition.X
                local v76 = v_u_1.getWidth(v73)
                local v77 = v_u_60 and v74 - v_u_53 or v74 + v_u_1.getWidth(v72) + v_u_53
                if v_u_60 then
                    v75 = v75 + v76 or v75
                end
                local v78 = false
                if v_u_60 then
                    if v77 < v75 then
                        if not v_u_9 then
                            if not v_u_10 then
                                v_u_10 = true
                                task.delay(3, v_u_1.updateBoundary, p_u_48)
                            end
                            return
                        end
                        v72:align("Left")
                        v72.hasRelocatedInOverflow = true
                        v78 = true
                    end
                elseif v_u_61 and v75 < v77 then
                    if not v_u_9 or v75 < 0 then
                        if not v_u_10 then
                            v_u_10 = true
                            task.delay(3, v_u_1.updateBoundary, p_u_48)
                        end
                        return
                    end
                    v72:align("Right")
                    v72.hasRelocatedInOverflow = true
                    v78 = true
                end
                if v78 then
                    v_u_70 = v_u_70 + 1
                    if v_u_70 <= 4 then
                        v_u_1.updateAvailableIcons("Center")
                        v_u_79()
                    end
                end
            end
        end
        v_u_79()
        if v62 then
            local v80 = v62:getInstance("Menu")
            local v81 = v51 + v52
            if v80 and v66 then
                local v82 = v66.widget.AbsolutePosition.X
                local v83 = v_u_1.getWidth(v66)
                local v84 = v_u_60 and v82 - v_u_53 or v82 + v83 + v_u_53
                local v85 = v66:getInstance("Menu")
                local v86 = v80.AbsoluteCanvasSize.X >= v85.AbsoluteCanvasSize.X
                local v87 = v51 + v52 / 2
                local v88 = v_u_60 and v87 - v_u_53 / 2 or v87 + v_u_53 / 2
                if v86 then
                    v88 = v84
                end
                v52 = v_u_60 and v88 - v51 or v81 - v88
            end
            local v89
            if v80 then
                v89 = v80:GetAttribute("MaxWidth")
            else
                v89 = v80
            end
            local v90 = v_u_8.round(v52)
            if v80 and v89 ~= v90 then
                v80:SetAttribute("MaxWidth", v90)
            end
        end
        local v91 = v_u_1.getRealXPositions(p_u_48, v_u_55)
        local v92 = false
        for v93 = #v_u_55, 1, -1 do
            local v94 = v_u_55[v93]
            local v95 = v_u_1.getWidth(v94)
            local v96 = v91[v94.UID]
            if (not v_u_60 or v67 > v96 + v95) and (not v_u_61 or v96 > v67) then
                continue
            end
            v92 = true
        end
        for v97 = #v_u_55, 1, -1 do
            local v98 = v_u_55[v97]
            if v_u_7[v98.UID] then
                continue
            end
            if v92 and not v98.parentIconUID then
                v98:joinMenu(v62)
            else
                if v92 or not v98.parentIconUID then
                    continue
                end
                v98:leave()
            end
        end
        if v62.isEnabled ~= v92 then
            v62:setEnabled(v92)
        end
        if v62.isEnabled and not v62.overflowAlreadyOpened then
            v62.overflowAlreadyOpened = true
            v62:select()
        end
    end
end
return v_u_1
