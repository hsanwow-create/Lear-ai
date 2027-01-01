local v_u_1 = game:GetService("UserInputService")
local v_u_2 = game:GetService("ContentProvider")
local v_u_3 = game:GetService("StarterGui")
local v4 = game:GetService("Players")
require(script.Types)
local v_u_5 = script
local v6 = require(v_u_5.Reference)
local v7 = v6.getObject()
local v8
if v7 then
    v8 = v7.Value
else
    v8 = v7
end
if v8 and v8 ~= v_u_5 then
    return require(v8)
end
if not v7 then
    v6.addToReplicatedStorage()
end
local v_u_9 = require(v_u_5.Packages.GoodSignal)
local v_u_10 = require(v_u_5.Packages.Janitor)
local v_u_11 = require(v_u_5.Utility)
local v_u_12 = require(v_u_5.Features.Themes)
local v13 = require(v_u_5.Features.Gamepad)
local v14 = require(v_u_5.Features.Overflow)
local v_u_15 = {}
v_u_15.__index = v_u_15
local v_u_16 = v4.LocalPlayer
local v17 = v_u_5.Features.Themes
local v_u_18 = {}
local v_u_19 = v_u_9.new()
local v_u_20 = v_u_5.Elements
local v_u_21 = 0
local v_u_22 = {
    ["mobile"] = Enum.PreferredInput.Touch,
    ["desktop"] = Enum.PreferredInput.KeyboardAndMouse,
    ["console"] = Enum.PreferredInput.Gamepad
}
v_u_15.baseDisplayOrderChanged = v_u_9.new()
v_u_15.baseDisplayOrder = 10
v_u_15.baseTheme = require(v17.Default)
v_u_15.isOldTopbar = false
v_u_15.iconsDictionary = v_u_18
v_u_15.insetHeightChanged = v_u_9.new()
v_u_15.container = require(v_u_20.Container)(v_u_15)
v_u_15.topbarEnabled = true
v_u_15.iconAdded = v_u_9.new()
v_u_15.iconRemoved = v_u_9.new()
v_u_15.iconChanged = v_u_9.new()
function v_u_15.getIcons() -- name: getIcons
    -- upvalues: (copy) v_u_15
    return v_u_15.iconsDictionary
end
function v_u_15.getIconByUID(p23) -- name: getIconByUID
    -- upvalues: (copy) v_u_15
    return v_u_15.iconsDictionary[p23] or nil
end
function v_u_15.getIcon(p24) -- name: getIcon
    -- upvalues: (copy) v_u_15, (copy) v_u_18
    local v25 = v_u_15.getIconByUID(p24)
    if v25 then
        return v25
    end
    for _, v26 in pairs(v_u_18) do
        if v26.name ~= p24 then
            continue
        end
        return v26
    end
    return nil
end
function v_u_15.setTopbarEnabled(p27, p28) -- name: setTopbarEnabled
    -- upvalues: (copy) v_u_15
    if typeof(p27) ~= "boolean" then
        p27 = v_u_15.topbarEnabled
    end
    if not p28 then
        v_u_15.topbarEnabled = p27
    end
    for _, v29 in pairs(v_u_15.container) do
        v29.Enabled = p27
    end
end
function v_u_15.modifyBaseTheme(p30) -- name: modifyBaseTheme
    -- upvalues: (copy) v_u_12, (copy) v_u_15, (copy) v_u_18
    v_u_12.checkModifications(p30)
    local v31 = v_u_12.getModifications(p30)
    for _, v32 in pairs(v31) do
        for _, v33 in pairs(v_u_15.baseTheme) do
            v_u_12.merge(v33, v32)
        end
    end
    for _, v34 in pairs(v_u_18) do
        v34:setTheme(v_u_15.baseTheme)
    end
end
function v_u_15.setDisplayOrder(p35) -- name: setDisplayOrder
    -- upvalues: (copy) v_u_15
    v_u_15.baseDisplayOrder = p35
    v_u_15.baseDisplayOrderChanged:Fire(p35)
end
task.defer(v13.start, v_u_15)
task.defer(v14.start, v_u_15)
v_u_1.InputBegan:Connect(function(p36)
    -- upvalues: (copy) v_u_18
    local v37 = p36.UserInputType
    if v37 == Enum.UserInputType.MouseButton1 or v37 == Enum.UserInputType.Touch then
        local v38 = Vector2.new(p36.Position.X, p36.Position.Y)
        for _, v39 in pairs(v_u_18) do
            local v40 = v39.dropdown
            local v41 = v39.isSelected
            if v41 then
                if v40 then
                    v41 = #v39.dropdownIcons > 0
                else
                    v41 = v40
                end
            end
            if not v41 or (not v39.closeOnOutsideClick or v39.locked) then
                continue
            end
            local v42 = v39.widget
            local v43 = v42.AbsolutePosition
            local v44 = v42.AbsoluteSize
            local v45
            if v38.X >= v43.X and (v38.X <= v43.X + v44.X and v38.Y >= v43.Y) then
                v45 = v38.Y <= v43.Y + v44.Y
            else
                v45 = false
            end
            if v45 then
                continue
            end
            local v46 = v40.AbsolutePosition
            local v47 = v40.AbsoluteSize
            local v48
            if v38.X >= v46.X and (v38.X <= v46.X + v47.X and v38.Y >= v46.Y) then
                v48 = v38.Y <= v46.Y + v47.Y
            else
                v48 = false
            end
            if v48 then
                continue
            end
            v39:deselect("OutsideClick", v39)
        end
    end
end)
task.defer(function()
    -- upvalues: (copy) v_u_16, (copy) v_u_15, (copy) v_u_5
    local v49 = v_u_16:WaitForChild("PlayerGui")
    for _, v50 in pairs(v_u_15.container) do
        v50.Parent = v49
    end
    require(v_u_5.Attribute)
end)
function v_u_15.new() -- name: new
    -- upvalues: (copy) v_u_15, (copy) v_u_10, (copy) v_u_11, (copy) v_u_18, (copy) v_u_9, (copy) v_u_5, (copy) v_u_20, (ref) v_u_21, (copy) v_u_1, (copy) v_u_22, (copy) v_u_19, (copy) v_u_3
    local v_u_51 = {}
    local v52 = v_u_15
    setmetatable(v_u_51, v52)
    local v53 = v_u_10.new()
    v_u_51.janitor = v53
    v_u_51.themesJanitor = v53:add(v_u_10.new())
    v_u_51.singleClickJanitor = v53:add(v_u_10.new())
    v_u_51.captionJanitor = v53:add(v_u_10.new())
    v_u_51.joinJanitor = v53:add(v_u_10.new())
    v_u_51.menuJanitor = v53:add(v_u_10.new())
    v_u_51.dropdownJanitor = v53:add(v_u_10.new())
    local v_u_54 = v_u_11.generateUID()
    v_u_18[v_u_54] = v_u_51
    v53:add(function()
        -- upvalues: (ref) v_u_18, (copy) v_u_54
        v_u_18[v_u_54] = nil
    end)
    v_u_51.selected = v53:add(v_u_9.new())
    v_u_51.deselected = v53:add(v_u_9.new())
    v_u_51.toggled = v53:add(v_u_9.new())
    v_u_51.viewingStarted = v53:add(v_u_9.new())
    v_u_51.viewingEnded = v53:add(v_u_9.new())
    v_u_51.stateChanged = v53:add(v_u_9.new())
    v_u_51.notified = v53:add(v_u_9.new())
    v_u_51.noticeStarted = v53:add(v_u_9.new())
    v_u_51.noticeChanged = v53:add(v_u_9.new())
    v_u_51.endNotices = v53:add(v_u_9.new())
    v_u_51.toggleKeyAdded = v53:add(v_u_9.new())
    v_u_51.fakeToggleKeyChanged = v53:add(v_u_9.new())
    v_u_51.alignmentChanged = v53:add(v_u_9.new())
    v_u_51.updateSize = v53:add(v_u_9.new())
    v_u_51.resizingComplete = v53:add(v_u_9.new())
    v_u_51.joinedParent = v53:add(v_u_9.new())
    v_u_51.menuSet = v53:add(v_u_9.new())
    v_u_51.dropdownSet = v53:add(v_u_9.new())
    v_u_51.updateMenu = v53:add(v_u_9.new())
    v_u_51.startMenuUpdate = v53:add(v_u_9.new())
    v_u_51.childThemeModified = v53:add(v_u_9.new())
    v_u_51.indicatorSet = v53:add(v_u_9.new())
    v_u_51.dropdownChildAdded = v53:add(v_u_9.new())
    v_u_51.menuChildAdded = v53:add(v_u_9.new())
    v_u_51.iconModule = v_u_5
    v_u_51.UID = v_u_54
    v_u_51.isEnabled = true
    v_u_51.enabled = v_u_51.isEnabled
    v_u_51.isSelected = false
    v_u_51.isViewing = false
    v_u_51.joinedFrame = false
    v_u_51.parentIconUID = false
    v_u_51.deselectWhenOtherIconSelected = true
    v_u_51.closeOnOutsideClick = true
    v_u_51.destroyOnRespawn = true
    v_u_51.totalNotices = 0
    v_u_51.activeState = "Deselected"
    v_u_51.alignment = ""
    v_u_51.originalAlignment = ""
    v_u_51.appliedTheme = {}
    v_u_51.appearance = {}
    v_u_51.cachedInstances = {}
    v_u_51.cachedNamesToInstances = {}
    v_u_51.cachedCollectives = {}
    v_u_51.bindedToggleKeys = {}
    v_u_51.customBehaviours = {}
    v_u_51.toggleItems = {}
    v_u_51.bindedEvents = {}
    v_u_51.notices = {}
    v_u_51.menuIcons = {}
    v_u_51.dropdownIcons = {}
    v_u_51.childIconsDict = {}
    v_u_51.creationTime = os.clock()
    v_u_51.widget = v53:add(require(v_u_20.Widget)(v_u_51, v_u_15))
    v_u_51:setAlignment()
    v_u_21 = v_u_21 + 1
    local v55 = v_u_21 * 0.01 + 1
    v_u_51:setOrder(v55, "deselected")
    v_u_51:setOrder(v55, "selected")
    v_u_51:setTheme(v_u_15.baseTheme)
    local v56 = v_u_51:getInstance("ClickRegion")
    local v_u_57 = false
    local v_u_58 = 0
    v56.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_57, (copy) v_u_51, (ref) v_u_58
        v_u_57 = true
        if v_u_51.locked then
            return
        else
            local v59 = tick()
            if v59 - v_u_58 < 0.1 then
                return
            else
                v_u_58 = v59
                if v_u_51.isSelected then
                    v_u_51:deselect("User", v_u_51)
                else
                    v_u_51:select("User", v_u_51)
                end
            end
        end
    end)
    v56.TouchTap:Connect(function()
        -- upvalues: (ref) v_u_57, (copy) v_u_51, (ref) v_u_58
        if not v_u_57 then
            if v_u_51.locked then
                return
            end
            local v60 = tick()
            if v60 - v_u_58 < 0.1 then
                return
            end
            v_u_58 = v60
            if v_u_51.isSelected then
                v_u_51:deselect("User", v_u_51)
                return
            end
            v_u_51:select("User", v_u_51)
        end
    end)
    v53:add(v_u_1.InputBegan:Connect(function(p61, p62)
        -- upvalues: (copy) v_u_51, (ref) v_u_58
        if not v_u_51.locked then
            if v_u_51.bindedToggleKeys[p61.KeyCode] and not p62 then
                if v_u_51.locked then
                    return
                end
                local v63 = tick()
                if v63 - v_u_58 < 0.1 then
                    return
                end
                v_u_58 = v63
                if v_u_51.isSelected then
                    v_u_51:deselect("User", v_u_51)
                    return
                end
                v_u_51:select("User", v_u_51)
            end
        end
    end))
    local function v64() -- name: viewingEnded
        -- upvalues: (copy) v_u_51
        if not v_u_51.locked then
            v_u_51.isViewing = false
            v_u_51.viewingEnded:Fire(true)
            v_u_51:setState(nil, "User", v_u_51)
        end
    end
    v_u_51.joinedParent:Connect(function()
        -- upvalues: (copy) v_u_51
        if v_u_51.isViewing then
            if v_u_51.locked then
                return
            end
            v_u_51.isViewing = false
            v_u_51.viewingEnded:Fire(true)
            v_u_51:setState(nil, "User", v_u_51)
        end
    end)
    v56.MouseEnter:Connect(function()
        -- upvalues: (ref) v_u_1, (ref) v_u_22, (copy) v_u_51
        local v65 = v_u_1.PreferredInput ~= v_u_22.desktop
        if not v_u_51.locked then
            v_u_51.isViewing = true
            v_u_51.viewingStarted:Fire(true)
            if not v65 then
                v_u_51:setState("Viewing", "User", v_u_51)
            end
        end
    end)
    local v_u_66 = 0
    v53:add(v_u_1.TouchEnded:Connect(v64))
    v56.MouseLeave:Connect(v64)
    v56.SelectionGained:Connect(function(p67) -- name: viewingStarted
        -- upvalues: (copy) v_u_51
        if not v_u_51.locked then
            v_u_51.isViewing = true
            v_u_51.viewingStarted:Fire(true)
            if not p67 then
                v_u_51:setState("Viewing", "User", v_u_51)
            end
        end
    end)
    v56.SelectionLost:Connect(v64)
    v56.MouseButton1Down:Connect(function()
        -- upvalues: (copy) v_u_51, (ref) v_u_1, (ref) v_u_22, (ref) v_u_66
        if not v_u_51.locked and v_u_1.PreferredInput == v_u_22.mobile then
            v_u_66 = v_u_66 + 1
            local v_u_68 = v_u_66
            task.delay(0.2, function()
                -- upvalues: (copy) v_u_68, (ref) v_u_66, (ref) v_u_51
                if v_u_68 == v_u_66 then
                    if v_u_51.locked then
                        return
                    end
                    v_u_51.isViewing = true
                    v_u_51.viewingStarted:Fire(true)
                    v_u_51:setState("Viewing", "User", v_u_51)
                end
            end)
        end
    end)
    v56.MouseButton1Up:Connect(function()
        -- upvalues: (ref) v_u_66
        v_u_66 = v_u_66 + 1
    end)
    local v_u_69 = v_u_51:getInstance("IconOverlay")
    v_u_51.viewingStarted:Connect(function()
        -- upvalues: (copy) v_u_69, (copy) v_u_51
        v_u_69.Visible = not v_u_51.overlayDisabled
    end)
    v_u_51.viewingEnded:Connect(function()
        -- upvalues: (copy) v_u_69
        v_u_69.Visible = false
    end)
    v53:add(v_u_19:Connect(function(p70)
        -- upvalues: (copy) v_u_51
        if p70 ~= v_u_51 and (v_u_51.deselectWhenOtherIconSelected and p70.deselectWhenOtherIconSelected) then
            v_u_51:deselect("AutoDeselect", p70)
        end
    end))
    local v71 = debug.info(2, "s")
    local v72 = string.split(v71, ".")
    local v73 = game
    local v74 = nil
    for _, v75 in pairs(v72) do
        v73 = v73:FindFirstChild(v75)
        if not v73 then
            break
        end
        if not v73:IsA("ScreenGui") then
            continue
        end
        v74 = v73
    end
    if v73 and (v74 and v74.ResetOnSpawn == true) then
        v_u_51.originsScreenGui = v74
        v53:add(v_u_11.localPlayerRespawned(function()
            -- upvalues: (copy) v_u_51
            if v_u_51.destroyOnRespawn then
                v_u_51:destroy()
            end
        end))
    end
    v_u_51.toggled:Connect(function(p76)
        -- upvalues: (copy) v_u_51, (ref) v_u_15
        v_u_51.noticeChanged:Fire(v_u_51.totalNotices)
        for v77, _ in pairs(v_u_51.childIconsDict) do
            local v78 = v_u_15.getIconByUID(v77)
            v78.noticeChanged:Fire(v78.totalNotices)
            if p76 or not v78.isSelected then
                continue
            end
            for _, _ in pairs(v78.childIconsDict) do
                v78:deselect("HideParentFeature", v_u_51)
            end
        end
    end)
    v_u_51.selected:Connect(function()
        -- upvalues: (copy) v_u_51, (ref) v_u_3
        if #v_u_51.dropdownIcons > 0 then
            if v_u_3:GetCore("ChatActive") and v_u_51.alignment ~= "Right" then
                v_u_51.chatWasPreviouslyActive = true
                v_u_3:SetCore("ChatActive", false)
            end
            if v_u_3:GetCoreGuiEnabled("PlayerList") and v_u_51.alignment ~= "Left" then
                v_u_51.playerlistWasPreviouslyActive = true
                v_u_3:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
            end
        end
    end)
    v_u_51.deselected:Connect(function()
        -- upvalues: (copy) v_u_51, (ref) v_u_3
        if v_u_51.chatWasPreviouslyActive then
            v_u_51.chatWasPreviouslyActive = nil
            v_u_3:SetCore("ChatActive", true)
        end
        if v_u_51.playerlistWasPreviouslyActive then
            v_u_51.playerlistWasPreviouslyActive = nil
            v_u_3:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
        end
    end)
    task.delay(0.1, function()
        -- upvalues: (copy) v_u_51
        if v_u_51.activeState == "Deselected" then
            v_u_51.stateChanged:Fire("Deselected")
            v_u_51:refresh()
        end
    end)
    v_u_15.iconAdded:Fire(v_u_51)
    return v_u_51
end
function v_u_15.setName(p79, p80) -- name: setName
    p79.widget.Name = p80
    p79.name = p80
    return p79
end
function v_u_15.setState(p81, p82, p83, p84) -- name: setState
    -- upvalues: (copy) v_u_11, (copy) v_u_19
    local v85 = p82 or (p81.isSelected and "Selected" or "Deselected")
    local v86 = v_u_11.formatStateName(v85)
    if p81.activeState ~= v86 then
        local v87 = p81.isSelected
        p81.activeState = v86
        if v86 == "Deselected" then
            p81.isSelected = false
            if v87 then
                p81.toggled:Fire(false, p83, p84)
                p81.deselected:Fire(p83, p84)
            end
            p81:_setToggleItemsVisible(false, p83, p84)
        elseif v86 == "Selected" then
            p81.isSelected = true
            if not v87 then
                p81.toggled:Fire(true, p83, p84)
                p81.selected:Fire(p83, p84)
                v_u_19:Fire(p81, p83, p84)
            end
            p81:_setToggleItemsVisible(true, p83, p84)
        end
        p81.stateChanged:Fire(v86, p83, p84)
    end
end
function v_u_15.getInstance(p_u_88, p_u_89) -- name: getInstance
    -- upvalues: (copy) v_u_12
    local v90 = p_u_88.cachedNamesToInstances[p_u_89]
    if v90 then
        return v90
    end
    local function v_u_94(p_u_91, p_u_92) -- name: cacheInstance
        -- upvalues: (copy) p_u_88
        if not p_u_88.cachedInstances[p_u_92] then
            local v93 = p_u_92:GetAttribute("Collective")
            if v93 then
                v93 = p_u_88.cachedCollectives[v93]
            end
            if v93 then
                table.insert(v93, p_u_92)
            end
            p_u_88.cachedNamesToInstances[p_u_91] = p_u_92
            p_u_88.cachedInstances[p_u_92] = true
            p_u_92.Destroying:Once(function()
                -- upvalues: (ref) p_u_88, (copy) p_u_91, (copy) p_u_92
                p_u_88.cachedNamesToInstances[p_u_91] = nil
                p_u_88.cachedInstances[p_u_92] = nil
            end)
        end
    end
    local v95 = p_u_88.widget
    v_u_94("Widget", v95)
    if p_u_89 == "Widget" then
        return v95
    end
    local v_u_96 = nil
    local function v_u_102(p97) -- name: scanChildren
        -- upvalues: (copy) p_u_88, (ref) v_u_12, (copy) v_u_102, (copy) v_u_94, (copy) p_u_89, (ref) v_u_96
        for _, v98 in pairs(p97:GetChildren()) do
            local v99 = v98:GetAttribute("WidgetUID")
            if v99 and v99 ~= p_u_88.UID then
                continue
            end
            local v100 = v_u_12.getRealInstance(v98) or v98
            v_u_102(v100)
            if not (v100:IsA("GuiBase") or (v100:IsA("UIBase") or v100:IsA("ValueBase"))) then
                continue
            end
            local v101 = v100.Name
            v_u_94(v101, v100)
            if v101 ~= p_u_89 then
                continue
            end
            v_u_96 = v100
        end
    end
    v_u_102(v95)
    return v_u_96
end
function v_u_15.getCollective(p103, p104) -- name: getCollective
    local v105 = p103.cachedCollectives[p104]
    if v105 then
        return v105
    end
    local v106 = {}
    for v107, _ in pairs(p103.cachedInstances) do
        if v107:GetAttribute("Collective") ~= p104 then
            continue
        end
        table.insert(v106, v107)
    end
    p103.cachedCollectives[p104] = v106
    return v106
end
function v_u_15.getInstanceOrCollective(p108, p109) -- name: getInstanceOrCollective
    local v110 = {}
    local v111 = p108:getInstance(p109)
    if v111 then
        table.insert(v110, v111)
    end
    if #v110 == 0 then
        v110 = p108:getCollective(p109)
    end
    return v110
end
function v_u_15.getStateGroup(p112, p113) -- name: getStateGroup
    local v114 = p113 or p112.activeState
    local v115 = p112.appearance[v114]
    if not v115 then
        v115 = {}
        p112.appearance[v114] = v115
    end
    return v115
end
function v_u_15.refreshAppearance(p116, p117, p118) -- name: refreshAppearance
    -- upvalues: (copy) v_u_12
    v_u_12.refresh(p116, p117, p118)
    return p116
end
function v_u_15.refresh(p119) -- name: refresh
    p119:refreshAppearance(p119.widget)
    p119.updateSize:Fire()
    return p119
end
function v_u_15.updateParent(p120) -- name: updateParent
    -- upvalues: (copy) v_u_15
    local v121 = v_u_15.getIconByUID(p120.parentIconUID)
    if v121 then
        v121.updateSize:Fire()
    end
end
function v_u_15.setBehaviour(p122, p123, p124, p125, p126) -- name: setBehaviour
    local v127 = p123 .. "-" .. p124
    p122.customBehaviours[v127] = p125
    if p126 then
        local v128 = p122:getInstanceOrCollective(p123)
        for _, v129 in pairs(v128) do
            p122:refreshAppearance(v129, p124)
        end
    end
end
function v_u_15.modifyTheme(p130, p131, p132) -- name: modifyTheme
    -- upvalues: (copy) v_u_12
    return p130, v_u_12.modify(p130, p131, p132)
end
function v_u_15.modifyChildTheme(p133, p134, p135) -- name: modifyChildTheme
    -- upvalues: (copy) v_u_15
    p133.childModifications = p134
    p133.childModificationsUID = p135
    for v136, _ in pairs(p133.childIconsDict) do
        v_u_15.getIconByUID(v136):modifyTheme(p134, p135)
    end
    p133.childThemeModified:Fire()
    return p133
end
function v_u_15.removeModification(p137, p138) -- name: removeModification
    -- upvalues: (copy) v_u_12
    v_u_12.remove(p137, p138)
    return p137
end
function v_u_15.removeModificationWith(p139, p140, p141, p142) -- name: removeModificationWith
    -- upvalues: (copy) v_u_12
    v_u_12.removeWith(p139, p140, p141, p142)
    return p139
end
function v_u_15.setTheme(p143, p144) -- name: setTheme
    -- upvalues: (copy) v_u_12
    v_u_12.set(p143, p144)
    return p143
end
function v_u_15.setEnabled(p145, p146) -- name: setEnabled
    p145.isEnabled = p146
    p145.enabled = p145.isEnabled
    p145.widget.Visible = p146
    p145:updateParent()
    return p145
end
function v_u_15.select(p147, p148, p149) -- name: select
    p147:setState("Selected", p148, p149)
    return p147
end
function v_u_15.deselect(p150, p151, p152) -- name: deselect
    p150:setState("Deselected", p151, p152)
    return p150
end
function v_u_15.notify(p153, p154, p155) -- name: notify
    -- upvalues: (copy) v_u_20, (copy) v_u_15
    if p153.isDestroyed then
        warn("TopbarPlus: notify was called on an icon that has already been destroyed")
        return p153
    end
    if not p153.notice then
        p153.notice = require(v_u_20.Notice)(p153, v_u_15)
    end
    p153.noticeStarted:Fire(p154, p155)
    return p153
end
function v_u_15.clearNotices(p156) -- name: clearNotices
    p156.endNotices:Fire()
    return p156
end
function v_u_15.disableOverlay(p157, p158) -- name: disableOverlay
    p157.overlayDisabled = p158
    return p157
end
v_u_15.disableStateOverlay = v_u_15.disableOverlay
function v_u_15.setImage(p159, p_u_160, p161) -- name: setImage
    -- upvalues: (copy) v_u_2
    p159:modifyTheme({
        "IconImage",
        "Image",
        p_u_160,
        p161
    })
    task.spawn(function()
        -- upvalues: (copy) p_u_160, (ref) v_u_2
        local v162 = p_u_160
        local v163
        if typeof(v162) == "Content" then
            v163 = p_u_160.Uri
        else
            local v164 = p_u_160
            if tonumber(v164) then
                v163 = ("rbxassetid://%*"):format(p_u_160)
            else
                v163 = p_u_160
            end
        end
        if typeof(v163) == "string" and v163 ~= "" then
            if v_u_2:GetAssetFetchStatus(v163) ~= Enum.AssetFetchStatus.Success then
                local v165 = v_u_2.PreloadAsync
                local v166 = v_u_2
                pcall(v165, v166, { v163 })
            end
        end
    end)
    return p159
end
function v_u_15.setLabel(p167, p168, p169) -- name: setLabel
    p167:modifyTheme({
        "IconLabel",
        "Text",
        p168,
        p169
    })
    return p167
end
function v_u_15.setOrder(p170, p171, p172) -- name: setOrder
    local v173 = p171 * 100
    p170:modifyTheme({
        "IconSpot",
        "LayoutOrder",
        v173,
        p172
    })
    p170:modifyTheme({
        "Widget",
        "LayoutOrder",
        v173,
        p172
    })
    return p170
end
function v_u_15.setCornerRadius(p174, p175, p176) -- name: setCornerRadius
    p174:modifyTheme({
        "IconCorners",
        "CornerRadius",
        p175,
        p176
    })
    return p174
end
function v_u_15.align(p177, p178, p179) -- name: align
    -- upvalues: (copy) v_u_15
    local v180 = tostring(p178):lower()
    local v181 = (v180 == "mid" or v180 == "centre") and "center" or v180
    local v182 = v181 ~= "left" and (v181 ~= "center" and v181 ~= "right") and "left" or v181
    local v183 = v182 == "center" and v_u_15.container.TopbarCentered or v_u_15.container.TopbarStandard
    local v184 = v183.Holders
    local v185 = string.upper((string.sub(v182, 1, 1))) .. string.sub(v182, 2)
    if not p179 then
        p177.originalAlignment = v185
    end
    local v186 = p177.joinedFrame
    local v187 = v184[v185]
    p177.screenGui = v183
    p177.alignmentHolder = v187
    if not p177.isDestroyed then
        p177.widget.Parent = v186 or v187
    end
    p177.alignment = v185
    p177.alignmentChanged:Fire(v185)
    v_u_15.iconChanged:Fire(p177)
    return p177
end
v_u_15.setAlignment = v_u_15.align
function v_u_15.setLeft(p188) -- name: setLeft
    p188:setAlignment("Left")
    return p188
end
function v_u_15.setMid(p189) -- name: setMid
    p189:setAlignment("Center")
    return p189
end
function v_u_15.setRight(p190) -- name: setRight
    p190:setAlignment("Right")
    return p190
end
function v_u_15.setWidth(p191, p192, p193) -- name: setWidth
    p191:modifyTheme({
        "Widget",
        "DesiredWidth",
        p192,
        p193
    })
    return p191
end
function v_u_15.setImageScale(p194, p195, p196) -- name: setImageScale
    p194:modifyTheme({
        "IconImageScale",
        "Value",
        p195,
        p196
    })
    return p194
end
function v_u_15.setImageRatio(p197, p198, p199) -- name: setImageRatio
    p197:modifyTheme({
        "IconImageRatio",
        "AspectRatio",
        p198,
        p199
    })
    return p197
end
function v_u_15.setTextSize(p200, p201, p202) -- name: setTextSize
    p200:modifyTheme({
        "IconLabel",
        "TextSize",
        p201,
        p202
    })
    return p200
end
function v_u_15.setTextFont(p203, p204, p205, p206, p207) -- name: setTextFont
    local v208 = p205 or Enum.FontWeight.Regular
    local v209 = p206 or Enum.FontStyle.Normal
    local v210 = nil
    local v211 = typeof(p204)
    if v211 == "number" then
        v210 = Font.fromId(p204, v208, v209)
    elseif v211 == "EnumItem" then
        v210 = Font.fromEnum(p204)
    elseif v211 == "string" and not p204:match("rbxasset") then
        v210 = Font.fromName(p204, v208, v209)
    end
    p203:modifyTheme({
        "IconLabel",
        "FontFace",
        v210 or Font.new(p204, v208, v209),
        p207
    })
    return p203
end
function v_u_15.setTextColor(p212, p213, p214) -- name: setTextColor
    if p213 == nil or (p213 == "" or (type(p213) ~= "userdata" or typeof(p213) ~= "Color3")) then
        if p213 ~= nil and p213 ~= "" then
            warn("setTextColor item must be a Color3 value! Changed the color to white.")
        end
        p213 = Color3.fromRGB(255, 255, 255)
    end
    p212:modifyTheme({
        "IconLabel",
        "TextColor3",
        p213,
        p214
    })
    return p212
end
function v_u_15.bindToggleItem(p215, p216) -- name: bindToggleItem
    if not (p216:IsA("GuiObject") or p216:IsA("LayerCollector")) then
        error("Toggle item must be a GuiObject or LayerCollector!")
    end
    p215.toggleItems[p216] = true
    p215:_updateSelectionInstances()
    return p215
end
function v_u_15.unbindToggleItem(p217, p218) -- name: unbindToggleItem
    p217.toggleItems[p218] = nil
    p217:_updateSelectionInstances()
    return p217
end
function v_u_15._updateSelectionInstances(p219) -- name: _updateSelectionInstances
    for v220, _ in pairs(p219.toggleItems) do
        local v221 = {}
        for _, v222 in pairs(v220:GetDescendants()) do
            if not ((v222:IsA("TextButton") or v222:IsA("ImageButton")) and v222.Active) then
                continue
            end
            table.insert(v221, v222)
        end
        p219.toggleItems[v220] = v221
    end
end
function v_u_15._setToggleItemsVisible(p223, p224, _, p225) -- name: _setToggleItemsVisible
    for v226, _ in pairs(p223.toggleItems) do
        if p225 and (p225 ~= p223 and p225.toggleItems[v226] ~= nil) then
            continue
        end
        v226[v226:IsA("LayerCollector") and "Enabled" or "Visible"] = p224
    end
end
function v_u_15.bindEvent(p_u_227, p228, p_u_229) -- name: bindEvent
    local v230 = p_u_227[p228]
    local v231
    if v230 then
        if typeof(v230) == "table" then
            v231 = v230.Connect
        else
            v231 = false
        end
    else
        v231 = v230
    end
    assert(v231, "argument[1] must be a valid topbarplus icon event name!")
    local v232 = typeof(p_u_229) == "function"
    assert(v232, "argument[2] must be a function!")
    p_u_227.bindedEvents[p228] = v230:Connect(function(...)
        -- upvalues: (copy) p_u_229, (copy) p_u_227
        p_u_229(p_u_227, ...)
    end)
    return p_u_227
end
function v_u_15.unbindEvent(p233, p234) -- name: unbindEvent
    local v235 = p233.bindedEvents[p234]
    if v235 then
        v235:Disconnect()
        p233.bindedEvents[p234] = nil
    end
    return p233
end
function v_u_15.bindToggleKey(p236, p237) -- name: bindToggleKey
    local v238 = typeof(p237) == "EnumItem"
    assert(v238, "argument[1] must be a KeyCode EnumItem!")
    p236.bindedToggleKeys[p237] = true
    p236.toggleKeyAdded:Fire(p237)
    p236:setCaption("_hotkey_")
    return p236
end
function v_u_15.unbindToggleKey(p239, p240) -- name: unbindToggleKey
    local v241 = typeof(p240) == "EnumItem"
    assert(v241, "argument[1] must be a KeyCode EnumItem!")
    p239.bindedToggleKeys[p240] = nil
    return p239
end
function v_u_15.call(p_u_242, p_u_243, ...) -- name: call
    local v_u_244 = table.pack(...)
    task.spawn(function()
        -- upvalues: (copy) p_u_243, (copy) p_u_242, (copy) v_u_244
        local v245 = v_u_244
        p_u_243(p_u_242, table.unpack(v245))
    end)
    return p_u_242
end
function v_u_15.addToJanitor(p246, p247, p248, p249) -- name: addToJanitor
    p246.janitor:add(p247, p248, p249)
    return p246
end
function v_u_15.lock(p250) -- name: lock
    p250:getInstance("ClickRegion").Visible = false
    p250.locked = true
    return p250
end
function v_u_15.unlock(p251) -- name: unlock
    p251:getInstance("ClickRegion").Visible = true
    p251.locked = false
    return p251
end
function v_u_15.debounce(p252, p253) -- name: debounce
    p252:lock()
    task.wait(p253)
    p252:unlock()
    return p252
end
function v_u_15.autoDeselect(p254, p255) -- name: autoDeselect
    p254.deselectWhenOtherIconSelected = p255 == nil and true or p255
    return p254
end
function v_u_15.oneClick(p_u_256, p257) -- name: oneClick
    local v258 = p_u_256.singleClickJanitor
    v258:clean()
    if p257 or p257 == nil then
        v258:add(p_u_256.selected:Connect(function()
            -- upvalues: (copy) p_u_256
            p_u_256:deselect("OneClick", p_u_256)
        end))
    end
    p_u_256.oneClickEnabled = true
    return p_u_256
end
function v_u_15.setCloseOnOutsideClick(p259, p260) -- name: setCloseOnOutsideClick
    p259.closeOnOutsideClick = p260 ~= false
    return p259
end
function v_u_15.setDestroyOnRespawn(p261, p262) -- name: setDestroyOnRespawn
    p261.destroyOnRespawn = p262 ~= false
    return p261
end
function v_u_15.setNoticeLabel(p263, p264) -- name: setNoticeLabel
    p263.noticeLabelText = p264
    p263.noticeChanged:Fire(p263.totalNotices)
    return p263
end
function v_u_15.addInstance(p_u_265, p266, p267) -- name: addInstance
    local v268
    if typeof(p266) == "Instance" then
        v268 = p266:IsA("GuiObject")
    else
        v268 = false
    end
    assert(v268, "argument[1] must be a GuiObject!")
    local v269 = p267 or "Right"
    local v270 = v269 == "Left" and true or v269 == "Right"
    assert(v270, "argument[2] must be \"Left\" or \"Right\"!")
    p266.LayoutOrder = v269 == "Left" and 1 or 6
    p266.Parent = p_u_265:getInstance("Contents")
    p_u_265.janitor:add(p266)
    local function v271() -- name: resize
        -- upvalues: (copy) p_u_265
        p_u_265.updateSize:Fire()
    end
    p_u_265.janitor:add(p266:GetPropertyChangedSignal("AbsoluteSize"):Connect(v271))
    p_u_265.janitor:add(p266:GetPropertyChangedSignal("Visible"):Connect(v271))
    p_u_265:refreshAppearance(p266)
    p_u_265.updateSize:Fire()
    return p_u_265
end
function v_u_15.setCaption(p272, p273) -- name: setCaption
    -- upvalues: (copy) v_u_20
    if p272.isDestroyed then
        warn("TopbarPlus: setCaption was called on an icon that has already been destroyed")
        return p272
    end
    if p273 == "_hotkey_" and p272.captionText then
        return p272
    end
    local v274 = p272.captionJanitor
    p272.captionJanitor:clean()
    if not p273 or p273 == "" then
        p272.caption = nil
        p272.captionText = nil
        return p272
    end
    local v275 = v274:add(require(v_u_20.Caption)(p272))
    v275:SetAttribute("CaptionText", p273)
    p272.caption = v275
    p272.captionText = p273
    return p272
end
function v_u_15.setCaptionHint(p276, p277) -- name: setCaptionHint
    local v278 = typeof(p277) == "EnumItem"
    assert(v278, "argument[1] must be a KeyCode EnumItem!")
    p276.fakeToggleKey = p277
    p276.fakeToggleKeyChanged:Fire(p277)
    p276:setCaption("_hotkey_")
    return p276
end
function v_u_15.leave(p279) -- name: leave
    p279.joinJanitor:clean()
    return p279
end
function v_u_15.joinMenu(p280, p281) -- name: joinMenu
    -- upvalues: (copy) v_u_11
    v_u_11.joinFeature(p280, p281, p281.menuIcons, p281:getInstance("Menu"))
    p281.menuChildAdded:Fire(p280)
    return p280
end
function v_u_15.setMenu(p282, p283) -- name: setMenu
    p282.menuSet:Fire(p283)
    return p282
end
function v_u_15.setFixedMenu(p284, p285) -- name: setFixedMenu
    p284:freezeMenu(p285)
    p284:setMenu(p285)
end
v_u_15.setFrozenMenu = v_u_15.setFixedMenu
function v_u_15.freezeMenu(p_u_286) -- name: freezeMenu
    p_u_286:select("FrozenMenu", p_u_286)
    p_u_286:bindEvent("deselected", function(p287)
        -- upvalues: (copy) p_u_286
        p287:select("FrozenMenu", p_u_286)
    end)
    p_u_286:modifyTheme({ "IconSpot", "Visible", false })
end
function v_u_15.joinDropdown(p288, p289) -- name: joinDropdown
    -- upvalues: (copy) v_u_11
    p289:getDropdown()
    v_u_11.joinFeature(p288, p289, p289.dropdownIcons, p289:getInstance("DropdownScroller"))
    p289.dropdownChildAdded:Fire(p288)
    return p288
end
function v_u_15.getDropdown(p290) -- name: getDropdown
    -- upvalues: (copy) v_u_20
    local v291 = p290.dropdown
    if not v291 then
        v291 = require(v_u_20.Dropdown)(p290)
        p290.dropdown = v291
        p290:clipOutside(v291)
    end
    return v291
end
function v_u_15.setDropdown(p292, p293) -- name: setDropdown
    p292:getDropdown()
    p292.dropdownSet:Fire(p293)
    return p292
end
function v_u_15.clipOutside(p294, p295) -- name: clipOutside
    -- upvalues: (copy) v_u_11
    local v296 = v_u_11.clipOutside(p294, p295)
    p294:refreshAppearance(p295)
    return p294, v296
end
function v_u_15.setIndicator(p297, p298) -- name: setIndicator
    -- upvalues: (copy) v_u_20, (copy) v_u_15
    if not p297.indicator then
        p297.indicator = p297.janitor:add(require(v_u_20.Indicator)(p297, v_u_15))
    end
    p297.indicatorSet:Fire(p298)
end
function v_u_15.convertLabelToNumberSpinner(p_u_299, p_u_300, p_u_301) -- name: convertLabelToNumberSpinner
    task.defer(function()
        -- upvalues: (copy) p_u_299, (copy) p_u_300, (copy) p_u_301
        local v_u_302 = p_u_299:getInstance("IconLabel")
        v_u_302.Transparency = 1
        p_u_300.Parent = v_u_302.Parent
        p_u_300.Size = UDim2.fromScale(1, 1)
        p_u_300.AnchorPoint = Vector2.new(0.5, 0.5)
        p_u_300.Position = UDim2.new(0.5, 0, 0.5, 0)
        p_u_300.TextXAlignment = Enum.TextXAlignment.Center
        p_u_300.ClipsDescendants = false
        for _, v_u_303 in ipairs({
            "FontFace",
            "BorderSizePixel",
            "BorderColor3",
            "Rotation",
            "TextStrokeTransparency",
            "TextStrokeColor3",
            "TextStrokeTransparency",
            "TextColor3"
        }) do
            p_u_300[v_u_303] = v_u_302[v_u_303]
            p_u_299:addToJanitor(v_u_302:GetPropertyChangedSignal(v_u_303):Connect(function()
                -- upvalues: (ref) p_u_300, (copy) v_u_303, (copy) v_u_302
                p_u_300[v_u_303] = v_u_302[v_u_303]
            end))
        end
        local function v_u_308() -- name: getSpinnerSizeAndDigitCount
            -- upvalues: (ref) p_u_300
            local v304 = 0
            local v305 = 0
            for _, v306 in p_u_300.Frame:GetChildren() do
                local v307 = string.lower(v306.Name)
                if v307 == "digit" then
                    v304 = v304 + v306.AbsoluteSize.X
                    v305 = v305 + 1
                else
                    if v307 ~= "prefix" and (v307 ~= "suffix" and v307 ~= "comma") or v306.Text == "" then
                        continue
                    end
                    v304 = v304 + v306.AbsoluteSize.X
                    v305 = v305 + 1
                end
            end
            return v304, v305
        end
        local function v_u_317() -- name: adjustSize
            -- upvalues: (copy) v_u_308, (ref) p_u_299, (ref) p_u_300, (copy) v_u_302
            local v309, v310 = v_u_308()
            if v310 < 18 then
                p_u_299:setLabel(p_u_300.Value)
            end
            local v311 = p_u_300.Frame.AbsoluteSize.X
            while v309 < v311 and p_u_299.isDestroyed ~= true do
                task.wait(0.05)
                if v310 > 0 and v310 < 8 then
                    p_u_300.TextSize = v_u_302.TextSize
                    break
                end
                local v312 = p_u_300
                v312.TextSize = v312.TextSize + 1
                v311 = p_u_300.Frame.AbsoluteSize.X
                v309, v310 = v_u_308()
            end
            local v313 = v_u_302.Parent
            if v313 then
                v313 = v313.Parent
            end
            local v314
            if v313 == nil then
                v314 = 0
            elseif v313.IconImage.Visible == true then
                v314 = p_u_300.Frame.AbsoluteSize.X + v_u_302.Parent.Parent.IconImage.AbsoluteSize.X
            else
                v314 = v313.AbsoluteSize.X
            end
            while v314 < v309 and p_u_299.isDestroyed ~= true do
                task.wait(0.05)
                if v310 < 8 and v310 > 0 then
                    p_u_300.TextSize = v_u_302.TextSize
                    return
                end
                local v315 = p_u_300
                v315.TextSize = v315.TextSize - 1
                local v316 = v_u_302.Parent
                if v316 then
                    v316 = v316.Parent
                end
                if v316 == nil then
                    v314 = 0
                elseif v316.IconImage.Visible == true then
                    v314 = p_u_300.Frame.AbsoluteSize.X + v_u_302.Parent.Parent.IconImage.AbsoluteSize.X
                else
                    v314 = v316.AbsoluteSize.X
                end
                v309, v310 = v_u_308()
            end
        end
        p_u_299:addToJanitor(p_u_300.Frame.ChildAdded:Connect(v_u_317))
        p_u_299:addToJanitor(p_u_300.Frame.ChildRemoved:Connect(v_u_317))
        p_u_299:addToJanitor(p_u_299.iconAdded:Connect(function()
            -- upvalues: (copy) v_u_317
            task.wait(1)
            v_u_317()
        end))
        p_u_299:updateParent()
        p_u_300.Name = "LabelSpinner"
        p_u_300.Prefix = "$"
        p_u_300.Commas = true
        p_u_300.Decimals = 0
        p_u_300.Duration = 0.25
        p_u_300.Value = 10
        task.wait(0.2)
        local v318 = p_u_301
        if typeof(v318) == "function" then
            p_u_301()
        end
    end)
    return p_u_299
end
function v_u_15.destroy(p319) -- name: destroy
    -- upvalues: (copy) v_u_15
    if not p319.isDestroyed then
        p319:clearNotices()
        if p319.parentIconUID then
            p319:leave()
        end
        p319.isDestroyed = true
        p319.janitor:clean()
        v_u_15.iconRemoved:Fire(p319)
    end
end
v_u_15.Destroy = v_u_15.destroy
return v_u_15
