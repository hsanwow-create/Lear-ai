local v_u_1 = {}
local v_u_2 = game:GetService("Players").LocalPlayer
function v_u_1.createStagger(p3, p_u_4, p_u_5) -- name: createStagger
    local v_u_6 = false
    local v_u_7 = false
    local v_u_8 = (not p3 or p3 == 0) and 0.01 or p3
    local function v_u_12(...) -- name: staggeredCallback
        -- upvalues: (ref) v_u_6, (ref) v_u_7, (copy) p_u_5, (ref) v_u_8, (copy) p_u_4, (copy) v_u_12
        if v_u_6 then
            v_u_7 = true
        else
            local v_u_9 = table.pack(...)
            v_u_6 = true
            v_u_7 = false
            task.spawn(function()
                -- upvalues: (ref) p_u_5, (ref) v_u_8, (ref) p_u_4, (copy) v_u_9
                if p_u_5 then
                    task.wait(v_u_8)
                end
                local v10 = v_u_9
                p_u_4(table.unpack(v10))
            end)
            task.delay(v_u_8, function()
                -- upvalues: (ref) v_u_6, (ref) v_u_7, (ref) v_u_12, (copy) v_u_9
                v_u_6 = false
                if v_u_7 then
                    local v11 = v_u_9
                    v_u_12(table.unpack(v11))
                end
            end)
        end
    end
    return v_u_12
end
function v_u_1.round(p13) -- name: round
    local v14 = p13 + 0.5
    return math.floor(v14)
end
function v_u_1.reverseTable(p15) -- name: reverseTable
    local v16 = #p15 / 2
    for v17 = 1, math.floor(v16) do
        local v18 = #p15 - v17 + 1
        local v19 = p15[v18]
        local v20 = p15[v17]
        p15[v17] = v19
        p15[v18] = v20
    end
end
function v_u_1.copyTable(p21) -- name: copyTable
    -- upvalues: (copy) v_u_1
    local v22 = type(p21) == "table"
    assert(v22, "First argument must be a table")
    local v23 = #p21
    local v24 = table.create(v23)
    for v25, v26 in pairs(p21) do
        if type(v26) == "table" then
            v24[v25] = v_u_1.copyTable(v26)
        else
            v24[v25] = v26
        end
    end
    return v24
end
local v_u_27 = {
    "a",
    "b",
    "c",
    "d",
    "e",
    "f",
    "g",
    "h",
    "i",
    "j",
    "k",
    "l",
    "m",
    "n",
    "o",
    "p",
    "q",
    "r",
    "s",
    "t",
    "u",
    "v",
    "w",
    "x",
    "y",
    "z",
    "A",
    "B",
    "C",
    "D",
    "E",
    "F",
    "G",
    "H",
    "I",
    "J",
    "K",
    "L",
    "M",
    "N",
    "O",
    "P",
    "Q",
    "R",
    "S",
    "T",
    "U",
    "V",
    "W",
    "X",
    "Y",
    "Z",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
    "0",
    "<",
    ">",
    "?",
    "@",
    "{",
    "}",
    "[",
    "]",
    "!",
    "(",
    ")",
    "=",
    "+",
    "~",
    "#"
}
function v_u_1.generateUID(p28) -- name: generateUID
    -- upvalues: (copy) v_u_27
    local v29 = v_u_27
    local v30 = #v29
    local v31 = ""
    for _ = 1, p28 or 8 do
        v31 = v31 .. v29[math.random(1, v30)]
    end
    return v31
end
local v_u_32 = {}
function v_u_1.setVisible(p_u_33, p34, p35) -- name: setVisible
    -- upvalues: (copy) v_u_32
    local v36 = v_u_32[p_u_33]
    if not v36 then
        v36 = {}
        v_u_32[p_u_33] = v36
        p_u_33.Destroying:Once(function()
            -- upvalues: (ref) v_u_32, (copy) p_u_33
            v_u_32[p_u_33] = nil
        end)
    end
    if p34 then
        v36[p35] = nil
    else
        v36[p35] = true
    end
    if p34 then
        for _, _ in pairs(v36) do
            p34 = false
        end
    end
    p_u_33.Visible = p34
end
function v_u_1.formatStateName(p37) -- name: formatStateName
    return string.upper((string.sub(p37, 1, 1))) .. string.lower((string.sub(p37, 2)))
end
function v_u_1.isReducedMotion() -- name: isReducedMotion
    local v38, v39 = pcall(function()
        return game:GetService("GuiService").ReducedMotionEnabled
    end)
    if v38 then
        v38 = v39 == true
    end
    return v38
end
function v_u_1.getTweenInfo(p40) -- name: getTweenInfo
    -- upvalues: (copy) v_u_1
    if v_u_1.isReducedMotion() then
        return TweenInfo.new(0)
    else
        return p40
    end
end
function v_u_1.localPlayerRespawned(p41) -- name: localPlayerRespawned
    -- upvalues: (copy) v_u_2
    return v_u_2.CharacterRemoving:Connect(p41)
end
function v_u_1.getClippedContainer(p42) -- name: getClippedContainer
    local v43 = p42:FindFirstChild("ClippedContainer")
    if not v43 then
        v43 = Instance.new("Folder")
        v43.Name = "ClippedContainer"
        v43.Parent = p42
    end
    return v43
end
local v_u_44 = require(script.Parent.Packages.Janitor)
local v_u_45 = game:GetService("GuiService")
function v_u_1.clipOutside(p_u_46, p_u_47) -- name: clipOutside
    -- upvalues: (copy) v_u_44, (copy) v_u_1, (copy) v_u_45
    local v_u_48 = p_u_46.janitor:add(v_u_44.new())
    p_u_47.Destroying:Once(function()
        -- upvalues: (copy) v_u_48
        v_u_48:Destroy()
    end)
    p_u_46.janitor:add(p_u_47)
    local v_u_49 = p_u_47.Parent
    local v_u_50 = v_u_48:add(Instance.new("Frame"))
    v_u_50:SetAttribute("IsAClippedClone", true)
    v_u_50.Name = p_u_47.Name
    v_u_50.AnchorPoint = p_u_47.AnchorPoint
    v_u_50.Size = p_u_47.Size
    v_u_50.Position = p_u_47.Position
    v_u_50.BackgroundTransparency = 1
    v_u_50.LayoutOrder = p_u_47.LayoutOrder
    v_u_50.Parent = v_u_49
    local v51 = Instance.new("ObjectValue")
    v51.Name = "OriginalInstance"
    v51.Value = p_u_47
    v51.Parent = v_u_50
    local v52 = v51:Clone()
    p_u_47:SetAttribute("HasAClippedClone", true)
    v52.Name = "ClippedClone"
    v52.Value = v_u_50
    v52.Parent = p_u_47
    local v_u_53 = nil
    local v_u_54 = require(p_u_46.iconModule)
    local v_u_55 = v_u_54.container
    local function v57() -- name: updateScreenGui
        -- upvalues: (copy) v_u_49, (ref) v_u_53, (copy) v_u_55, (copy) p_u_47, (ref) v_u_1
        local v56 = v_u_49:FindFirstAncestorWhichIsA("ScreenGui")
        if not string.match(v56.Name, "Clipped") then
            v56 = v_u_55[v56.Name .. "Clipped"]
        end
        v_u_53 = v56
        p_u_47.AnchorPoint = Vector2.new(0, 0)
        p_u_47.Parent = v_u_1.getClippedContainer(v_u_53)
    end
    v_u_48:add(p_u_46.alignmentChanged:Connect(v57))
    v57()
    local v_u_58 = v_u_53
    for _, v59 in pairs(p_u_47:GetChildren()) do
        if not v59:IsA("UIAspectRatioConstraint") then
            continue
        end
        v59:Clone().Parent = v_u_50
    end
    local v_u_60 = p_u_46.widget
    local v_u_61 = false
    local v_u_62 = p_u_47:GetAttribute("IgnoreVisibilityUpdater")
    local function v64() -- name: updateVisibility
        -- upvalues: (copy) v_u_62, (copy) v_u_60, (ref) v_u_61, (ref) v_u_1, (copy) p_u_47
        if not v_u_62 then
            local v63 = v_u_60.Visible
            if v_u_61 then
                v63 = false
            end
            v_u_1.setVisible(p_u_47, v63, "ClipHandler")
        end
    end
    v_u_48:add(v_u_60:GetPropertyChangedSignal("Visible"):Connect(v64))
    local v_u_65 = nil
    local function v_u_79() -- name: checkIfOutsideParentXBounds
        -- upvalues: (copy) p_u_46, (copy) p_u_47, (copy) v_u_54, (ref) v_u_61, (copy) v_u_62, (copy) v_u_60, (ref) v_u_1, (ref) v_u_65, (copy) v_u_79, (copy) v_u_48
        task.defer(function()
            -- upvalues: (ref) p_u_46, (ref) p_u_47, (ref) v_u_54, (ref) v_u_61, (ref) v_u_62, (ref) v_u_60, (ref) v_u_1, (ref) v_u_65, (ref) v_u_79, (ref) v_u_48
            local v66 = nil
            local v67 = p_u_46.UID
            local v68
            if p_u_47:GetAttribute("ClipToJoinedParent") then
                v68 = v67
                for _ = 1, 10 do
                    local v69 = v_u_54.getIconByUID(v67)
                    if not v69 then
                        break
                    end
                    local v70 = v69.joinedFrame
                    v67 = v69.parentIconUID
                    if not v70 then
                        break
                    end
                    if v70 and v70.Name == "DropdownScroller" then
                        v66 = v70
                        break
                    end
                    v66 = v70
                end
            else
                v68 = v67
            end
            if v66 then
                local v71 = p_u_47.AbsolutePosition
                local v72 = p_u_47.AbsoluteSize / 2
                local v73 = v66.AbsolutePosition
                local v74 = v66.AbsoluteSize
                local v75 = v71 + v72
                local v76 = v75.X < v73.X or (v75.X > v73.X + v74.X or (v75.Y < v73.Y or v75.Y > v73.Y + v74.Y))
                if v76 ~= v_u_61 then
                    v_u_61 = v76
                    if not v_u_62 then
                        local v77 = v_u_60.Visible
                        if v_u_61 then
                            v77 = false
                        end
                        v_u_1.setVisible(p_u_47, v77, "ClipHandler")
                    end
                end
                if v66:IsA("ScrollingFrame") and v_u_65 ~= v66 then
                    v_u_65 = v66
                    v_u_48:add(v66:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                        -- upvalues: (ref) v_u_79
                        v_u_79()
                    end), "Disconnect", "TrackUtilityScroller-" .. v68)
                end
                return
            else
                v_u_61 = false
                if not v_u_62 then
                    local v78 = v_u_60.Visible
                    if v_u_61 then
                        v78 = false
                    end
                    v_u_1.setVisible(p_u_47, v78, "ClipHandler")
                end
            end
        end)
    end
    local v_u_80 = workspace.CurrentCamera
    local v_u_81 = p_u_47:GetAttribute("AdditionalOffsetX") or 0
    local function v110(p_u_82) -- name: trackProperty
        -- upvalues: (copy) v_u_50, (copy) v_u_80, (copy) p_u_47, (ref) v_u_45, (ref) v_u_58, (copy) v_u_54, (copy) v_u_81, (copy) p_u_46, (ref) v_u_61, (copy) v_u_62, (copy) v_u_60, (ref) v_u_1, (ref) v_u_65, (copy) v_u_79, (copy) v_u_48
        local v_u_83 = "Absolute" .. p_u_82
        local function v107() -- name: updateProperty
            -- upvalues: (ref) v_u_50, (copy) v_u_83, (copy) p_u_82, (ref) v_u_80, (ref) p_u_47, (ref) v_u_45, (ref) v_u_58, (ref) v_u_54, (ref) v_u_81, (ref) p_u_46, (ref) v_u_61, (ref) v_u_62, (ref) v_u_60, (ref) v_u_1, (ref) v_u_65, (ref) v_u_79, (ref) v_u_48
            local v84 = v_u_50[v_u_83]
            local v85 = UDim2.fromOffset(v84.X, v84.Y)
            if p_u_82 == "Position" then
                local v86 = v_u_80.ViewportSize.X - p_u_47.AbsoluteSize.X - 4
                local v87 = v85.X.Offset
                if v87 < 4 then
                    v86 = 4
                elseif v86 >= v87 then
                    v86 = v87
                end
                local v88 = UDim2.fromOffset(v86, v85.Y.Offset)
                local v89 = v_u_45.TopbarInset
                local v90 = workspace.CurrentCamera.ViewportSize.X
                local v91 = v_u_58.AbsoluteSize.X
                local v92 = v_u_58.AbsolutePosition.X
                if not v_u_54.isOldTopbar then
                    v92 = v90 - v91 - 0
                end
                local v93 = v92 - v_u_81
                v85 = v88 + UDim2.fromOffset(-v93, v89.Height)
                task.defer(function()
                    -- upvalues: (ref) p_u_46, (ref) p_u_47, (ref) v_u_54, (ref) v_u_61, (ref) v_u_62, (ref) v_u_60, (ref) v_u_1, (ref) v_u_65, (ref) v_u_79, (ref) v_u_48
                    local v94 = nil
                    local v95 = p_u_46.UID
                    local v96
                    if p_u_47:GetAttribute("ClipToJoinedParent") then
                        v96 = v95
                        for _ = 1, 10 do
                            local v97 = v_u_54.getIconByUID(v95)
                            if not v97 then
                                break
                            end
                            local v98 = v97.joinedFrame
                            v95 = v97.parentIconUID
                            if not v98 then
                                break
                            end
                            if v98 and v98.Name == "DropdownScroller" then
                                v94 = v98
                                break
                            end
                            v94 = v98
                        end
                    else
                        v96 = v95
                    end
                    if v94 then
                        local v99 = p_u_47.AbsolutePosition
                        local v100 = p_u_47.AbsoluteSize / 2
                        local v101 = v94.AbsolutePosition
                        local v102 = v94.AbsoluteSize
                        local v103 = v99 + v100
                        local v104 = v103.X < v101.X or (v103.X > v101.X + v102.X or (v103.Y < v101.Y or v103.Y > v101.Y + v102.Y))
                        if v104 ~= v_u_61 then
                            v_u_61 = v104
                            if not v_u_62 then
                                local v105 = v_u_60.Visible
                                if v_u_61 then
                                    v105 = false
                                end
                                v_u_1.setVisible(p_u_47, v105, "ClipHandler")
                            end
                        end
                        if v94:IsA("ScrollingFrame") and v_u_65 ~= v94 then
                            v_u_65 = v94
                            v_u_48:add(v94:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                                -- upvalues: (ref) v_u_79
                                v_u_79()
                            end), "Disconnect", "TrackUtilityScroller-" .. v96)
                        end
                        return
                    else
                        v_u_61 = false
                        if not v_u_62 then
                            local v106 = v_u_60.Visible
                            if v_u_61 then
                                v106 = false
                            end
                            v_u_1.setVisible(p_u_47, v106, "ClipHandler")
                        end
                    end
                end)
            end
            p_u_47[p_u_82] = v85
        end
        local v_u_108 = v_u_1.createStagger(0.01, v107)
        v_u_48:add(v_u_50:GetPropertyChangedSignal(v_u_83):Connect(v_u_108))
        v_u_48:add(v_u_50:GetAttributeChangedSignal("ForceUpdate"):Connect(function()
            -- upvalues: (copy) v_u_108
            v_u_108()
        end))
        local v109 = v_u_1.createStagger(0.5, v107, true)
        v_u_48:add(v_u_50:GetPropertyChangedSignal(v_u_83):Connect(v109))
        if p_u_82 == "Position" then
            v_u_48:add(v_u_58:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                -- upvalues: (copy) v_u_108
                v_u_108()
            end))
        end
    end
    task.delay(0.1, v_u_79)
    task.defer(function()
        -- upvalues: (copy) p_u_46, (copy) p_u_47, (copy) v_u_54, (ref) v_u_61, (copy) v_u_62, (copy) v_u_60, (ref) v_u_1, (ref) v_u_65, (copy) v_u_79, (copy) v_u_48
        local v111 = nil
        local v112 = p_u_46.UID
        local v113
        if p_u_47:GetAttribute("ClipToJoinedParent") then
            v113 = v112
            for _ = 1, 10 do
                local v114 = v_u_54.getIconByUID(v112)
                if not v114 then
                    break
                end
                local v115 = v114.joinedFrame
                v112 = v114.parentIconUID
                if not v115 then
                    break
                end
                if v115 and v115.Name == "DropdownScroller" then
                    v111 = v115
                    break
                end
                v111 = v115
            end
        else
            v113 = v112
        end
        if v111 then
            local v116 = p_u_47.AbsolutePosition
            local v117 = p_u_47.AbsoluteSize / 2
            local v118 = v111.AbsolutePosition
            local v119 = v111.AbsoluteSize
            local v120 = v116 + v117
            local v121 = v120.X < v118.X or (v120.X > v118.X + v119.X or (v120.Y < v118.Y or v120.Y > v118.Y + v119.Y))
            if v121 ~= v_u_61 then
                v_u_61 = v121
                if not v_u_62 then
                    local v122 = v_u_60.Visible
                    if v_u_61 then
                        v122 = false
                    end
                    v_u_1.setVisible(p_u_47, v122, "ClipHandler")
                end
            end
            if v111:IsA("ScrollingFrame") and v_u_65 ~= v111 then
                v_u_65 = v111
                v_u_48:add(v111:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                    -- upvalues: (ref) v_u_79
                    v_u_79()
                end), "Disconnect", "TrackUtilityScroller-" .. v113)
            end
            return
        else
            v_u_61 = false
            if not v_u_62 then
                local v123 = v_u_60.Visible
                if v_u_61 then
                    v123 = false
                end
                v_u_1.setVisible(p_u_47, v123, "ClipHandler")
            end
        end
    end)
    if not v_u_62 then
        local v124 = v_u_60.Visible
        if v_u_61 then
            v124 = false
        end
        v_u_1.setVisible(p_u_47, v124, "ClipHandler")
    end
    v110("Position")
    v_u_48:add(p_u_47:GetPropertyChangedSignal("Visible"):Connect(function() end))
    if p_u_47:GetAttribute("TrackCloneSize") then
        v110("Size")
    else
        v_u_48:add(p_u_47:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            -- upvalues: (copy) p_u_47, (copy) v_u_50
            local v125 = p_u_47.AbsoluteSize
            v_u_50.Size = UDim2.fromOffset(v125.X, v125.Y)
        end))
    end
    return v_u_50
end
function v_u_1.joinFeature(p_u_126, p_u_127, p_u_128, p129) -- name: joinFeature
    local v130 = p_u_126.joinJanitor
    v130:clean()
    if p129 then
        p_u_126.parentIconUID = p_u_127.UID
        p_u_126.joinedFrame = p129
        v130:add(p_u_127.alignmentChanged:Connect(function() -- name: updateAlignent
            -- upvalues: (copy) p_u_127, (copy) p_u_126
            local v131 = p_u_127.alignment
            p_u_126:setAlignment(v131 == "Center" and "Left" or v131, true)
        end))
        local v132 = p_u_127.alignment
        p_u_126:setAlignment(v132 == "Center" and "Left" or v132, true)
        p_u_126:modifyTheme({ "IconButton", "BackgroundTransparency", 1 }, "JoinModification")
        p_u_126:modifyTheme({ "ClickRegion", "Active", false }, "JoinModification")
        if p_u_127.childModifications then
            task.defer(function()
                -- upvalues: (copy) p_u_126, (copy) p_u_127
                p_u_126:modifyTheme(p_u_127.childModifications, p_u_127.childModificationsUID)
            end)
        end
        local v_u_133 = p_u_126:getInstance("ClickRegion")
        local function v134() -- name: makeSelectable
            -- upvalues: (copy) v_u_133, (copy) p_u_127
            v_u_133.Selectable = p_u_127.isSelected
        end
        v130:add(p_u_127.toggled:Connect(v134))
        task.defer(v134)
        v130:add(function()
            -- upvalues: (copy) v_u_133
            v_u_133.Selectable = true
        end)
        local v_u_135 = p_u_126.UID
        table.insert(p_u_128, v_u_135)
        p_u_127:autoDeselect(false)
        p_u_127.childIconsDict[v_u_135] = true
        if not p_u_127.isEnabled then
            p_u_127:setEnabled(true)
        end
        p_u_126.joinedParent:Fire(p_u_127)
        v130:add(function()
            -- upvalues: (copy) p_u_126, (copy) p_u_128, (copy) v_u_135, (copy) p_u_127
            if p_u_126.joinedFrame then
                for v136, v137 in pairs(p_u_128) do
                    if v137 ~= v_u_135 then
                        continue
                    end
                    table.remove(p_u_128, v136)
                end
                local v138 = require(p_u_126.iconModule).getIconByUID(p_u_126.parentIconUID)
                if v138 then
                    p_u_126:setAlignment(p_u_126.originalAlignment)
                    p_u_126.parentIconUID = false
                    p_u_126.joinedFrame = false
                    p_u_126:removeModification("JoinModification")
                    local v139 = true
                    local v140 = v138.childIconsDict
                    v140[v_u_135] = nil
                    for _, _ in pairs(v140) do
                        v139 = false
                    end
                    if v139 and not v138.isAnOverflow then
                        v138:setEnabled(false)
                    end
                    local v141 = p_u_127.alignment
                    p_u_126:setAlignment(v141 == "Center" and "Left" or v141, true)
                end
            else
                return
            end
        end)
    else
        p_u_126:leave()
    end
end
return v_u_1
