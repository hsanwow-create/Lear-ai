local v_u_1 = require(script.Parent.Parent.Utility)
local v_u_2 = Color3.fromRGB(39, 41, 48)
return function(p_u_3)
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    local v_u_4 = p_u_3:getInstance("ClickRegion")
    local v_u_5 = Instance.new("CanvasGroup")
    v_u_5.Name = "Caption"
    v_u_5.AnchorPoint = Vector2.new(0.5, 0)
    v_u_5.BackgroundTransparency = 1
    v_u_5.BorderSizePixel = 0
    v_u_5.GroupTransparency = 1
    v_u_5.Position = UDim2.fromOffset(0, 0)
    v_u_5.Visible = true
    v_u_5.ZIndex = 30
    v_u_5.Parent = v_u_4
    local v_u_6 = Instance.new("Frame")
    v_u_6.Name = "Box"
    v_u_6.AutomaticSize = Enum.AutomaticSize.XY
    v_u_6.BackgroundColor3 = v_u_2
    v_u_6.Position = UDim2.fromOffset(4, 7)
    v_u_6.ZIndex = 12
    v_u_6.Parent = v_u_5
    local v7 = Instance.new("TextLabel")
    v7.Name = "Header"
    v7.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    v7.Text = "Caption"
    v7.TextColor3 = Color3.fromRGB(247, 247, 248)
    v7.TextSize = 15
    v7.TextTruncate = Enum.TextTruncate.None
    v7.TextWrapped = false
    v7.AutomaticSize = Enum.AutomaticSize.X
    v7.BackgroundTransparency = 1
    v7.LayoutOrder = 1
    v7.Size = UDim2.fromOffset(0, 16)
    v7.ZIndex = 18
    v7.Parent = v_u_6
    local v8 = Instance.new("UIListLayout")
    v8.Name = "Layout"
    v8.Padding = UDim.new(0, 8)
    v8.SortOrder = Enum.SortOrder.LayoutOrder
    v8.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v8.Parent = v_u_6
    local v9 = Instance.new("UICorner")
    v9.Name = "CaptionCorner"
    v9.Parent = v_u_6
    local v10 = Instance.new("UIPadding")
    v10.Name = "Padding"
    v10.PaddingBottom = UDim.new(0, 12)
    v10.PaddingLeft = UDim.new(0, 12)
    v10.PaddingRight = UDim.new(0, 12)
    v10.PaddingTop = UDim.new(0, 12)
    v10.Parent = v_u_6
    local v_u_11 = Instance.new("Frame")
    v_u_11.Name = "Hotkeys"
    v_u_11.AutomaticSize = Enum.AutomaticSize.Y
    v_u_11.BackgroundTransparency = 1
    v_u_11.LayoutOrder = 3
    v_u_11.Size = UDim2.fromScale(1, 0)
    v_u_11.Visible = false
    v_u_11.Parent = v_u_6
    local v12 = Instance.new("UIListLayout")
    v12.Name = "Layout1"
    v12.Padding = UDim.new(0, 6)
    v12.FillDirection = Enum.FillDirection.Vertical
    v12.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v12.HorizontalFlex = Enum.UIFlexAlignment.None
    v12.ItemLineAlignment = Enum.ItemLineAlignment.Automatic
    v12.VerticalFlex = Enum.UIFlexAlignment.None
    v12.SortOrder = Enum.SortOrder.LayoutOrder
    v12.Parent = v_u_11
    local v13 = Instance.new("ImageLabel")
    v13.Name = "Key1"
    v13.Image = "rbxasset://textures/ui/Controls/key_single.png"
    v13.ImageTransparency = 0.7
    v13.ScaleType = Enum.ScaleType.Slice
    v13.SliceCenter = Rect.new(5, 5, 23, 24)
    v13.AutomaticSize = Enum.AutomaticSize.X
    v13.BackgroundTransparency = 1
    v13.LayoutOrder = 1
    v13.Size = UDim2.fromOffset(0, 30)
    v13.ZIndex = 15
    v13.Parent = v_u_11
    local v14 = Instance.new("UIPadding")
    v14.Name = "Inset"
    v14.PaddingLeft = UDim.new(0, 8)
    v14.PaddingRight = UDim.new(0, 8)
    v14.Parent = v13
    local v_u_15 = Instance.new("TextLabel")
    v_u_15.AutoLocalize = false
    v_u_15.Name = "LabelContent"
    v_u_15.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    v_u_15.Text = ""
    v_u_15.TextColor3 = Color3.fromRGB(189, 190, 190)
    v_u_15.TextSize = 15
    v_u_15.AutomaticSize = Enum.AutomaticSize.X
    v_u_15.BackgroundTransparency = 1
    v_u_15.Position = UDim2.fromOffset(0, -1)
    v_u_15.Size = UDim2.fromScale(1, 1)
    v_u_15.ZIndex = 16
    v_u_15.Parent = v13
    local v_u_16 = Instance.new("ImageLabel")
    v_u_16.Name = "Caret"
    v_u_16.Image = "rbxassetid://101906294438076"
    v_u_16.ImageColor3 = v_u_2
    v_u_16.AnchorPoint = Vector2.new(0, 0.5)
    v_u_16.BackgroundTransparency = 1
    v_u_16.Position = UDim2.new(0, 0, 0, 4)
    v_u_16.Size = UDim2.fromOffset(16, 8)
    v_u_16.ZIndex = 12
    v_u_16.Parent = v_u_5
    local v_u_17 = Instance.new("ImageLabel")
    v_u_17.Visible = true
    v_u_17.Name = "DropShadow"
    v_u_17.Image = "rbxassetid://124920646932671"
    v_u_17.ImageColor3 = Color3.fromRGB(0, 0, 0)
    v_u_17.ImageTransparency = 0.5
    v_u_17.ScaleType = Enum.ScaleType.Slice
    v_u_17.SliceCenter = Rect.new(12, 12, 13, 13)
    v_u_17.BackgroundTransparency = 1
    v_u_17.Position = UDim2.fromOffset(0, 5)
    v_u_17.Size = UDim2.fromOffset(0, 48)
    v_u_17.Parent = v_u_5
    v_u_6:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        -- upvalues: (copy) v_u_17, (copy) v_u_6
        v_u_17.Size = UDim2.fromOffset(v_u_6.AbsoluteSize.X + 8, v_u_6.AbsoluteSize.Y + 8)
    end)
    local v18 = p_u_3.captionJanitor
    local _, v_u_19 = p_u_3:clipOutside(v_u_5)
    v_u_19.AutomaticSize = Enum.AutomaticSize.None
    v18:add(v_u_5:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- name: matchSize
        -- upvalues: (copy) v_u_5, (copy) v_u_19
        local v20 = v_u_5.AbsoluteSize
        v_u_19.Size = UDim2.fromOffset(v20.X, v20.Y)
    end))
    local v21 = v_u_5.AbsoluteSize
    v_u_19.Size = UDim2.fromOffset(v21.X, v21.Y)
    local v_u_22 = false
    local v_u_23 = v_u_5.Box.Header
    local v_u_24 = game:GetService("UserInputService")
    local function v29(p25) -- name: updateHotkey
        -- upvalues: (copy) v_u_24, (copy) v_u_5, (copy) p_u_3, (copy) v_u_23, (copy) v_u_15, (copy) v_u_11
        local v26 = v_u_24.KeyboardEnabled
        local v27 = v_u_5:GetAttribute("CaptionText") or ""
        local v28 = v27 == "_hotkey_"
        if v26 or not v28 then
            v_u_23.Text = v27
            v_u_23.Visible = not v28
            if p25 then
                v_u_15.Text = p25.Name
                v_u_11.Visible = true
            end
            if not v26 then
                v_u_11.Visible = false
            end
        else
            p_u_3:setCaption()
        end
    end
    v_u_5:GetAttributeChangedSignal("CaptionText"):Connect(v29)
    local v30 = Enum.EasingStyle.Quad
    local v_u_31 = TweenInfo.new(0.2, v30, Enum.EasingDirection.In)
    local v_u_32 = TweenInfo.new(0.2, v30, Enum.EasingDirection.Out)
    local v_u_33 = game:GetService("TweenService")
    local v_u_34 = game:GetService("RunService")
    local function v_u_50(p35) -- name: updatePosition
        -- upvalues: (ref) v_u_22, (copy) v_u_16, (copy) v_u_5, (copy) v_u_4, (copy) v_u_19, (copy) v_u_31, (copy) v_u_32, (copy) v_u_33, (ref) v_u_1, (copy) v_u_34
        if v_u_22 then
            if p35 == nil then
                p35 = v_u_22
            end
            local v36 = not p35
            if v36 == nil then
                v36 = v_u_22
            end
            local v37 = UDim2.new(0.5, 0, 1, v36 and 5 or -3)
            local v38
            if p35 == nil then
                v38 = v_u_22
            else
                v38 = p35
            end
            local v39 = UDim2.new(0.5, 0, 1, v38 and 5 or -3)
            if p35 then
                local v40 = v_u_16.Position.Y.Offset
                v_u_16.Position = UDim2.fromOffset(0, v40)
                v_u_5.AutomaticSize = Enum.AutomaticSize.XY
                v_u_5.Size = UDim2.fromOffset(32, 53)
            else
                local v41 = v_u_5.AbsoluteSize
                v_u_5.AutomaticSize = Enum.AutomaticSize.Y
                v_u_5.Size = UDim2.fromOffset(v41.X, v41.Y)
            end
            local v_u_42 = nil
            local function v46() -- name: updateCaret
                -- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_16, (ref) v_u_42
                local v43 = v_u_4.AbsolutePosition.X - v_u_5.AbsolutePosition.X + v_u_4.AbsoluteSize.X / 2 - v_u_16.AbsoluteSize.X / 2
                local v44 = v_u_16.Position.Y.Offset
                local v45 = UDim2.fromOffset(v43, v44)
                if v_u_42 ~= v43 then
                    v_u_42 = v43
                    v_u_16.Position = UDim2.fromOffset(0, v44)
                    task.wait()
                end
                v_u_16.Position = v45
            end
            v_u_19.Position = v37
            v46()
            local v47 = p35 and v_u_31 or v_u_32
            local v48 = v_u_33:Create(v_u_19, v_u_1.getTweenInfo(v47), {
                ["Position"] = v39
            })
            local v_u_49 = v_u_34.Heartbeat:Connect(v46)
            v48:Play()
            v48.Completed:Once(function()
                -- upvalues: (copy) v_u_49
                v_u_49:Disconnect()
            end)
        end
    end
    v18:add(v_u_4:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        -- upvalues: (copy) v_u_50
        v_u_50()
    end))
    v_u_50(false)
    v18:add(p_u_3.toggleKeyAdded:Connect(v29))
    for v51, _ in pairs(p_u_3.bindedToggleKeys) do
        local v52 = v_u_24.KeyboardEnabled
        local v53 = v_u_5:GetAttribute("CaptionText") or ""
        local v54 = v53 == "_hotkey_"
        if v52 or not v54 then
            v_u_23.Text = v53
            v_u_23.Visible = not v54
            if v51 then
                v_u_15.Text = v51.Name
                v_u_11.Visible = true
            end
            if not v52 then
                v_u_11.Visible = false
            end
        else
            p_u_3:setCaption()
        end
    end
    v18:add(p_u_3.fakeToggleKeyChanged:Connect(v29))
    local v55 = p_u_3.fakeToggleKey
    if v55 then
        local v56 = v_u_24.KeyboardEnabled
        local v57 = v_u_5:GetAttribute("CaptionText") or ""
        local v58 = v57 == "_hotkey_"
        if v56 or not v58 then
            v_u_23.Text = v57
            v_u_23.Visible = not v58
            if v55 then
                v_u_15.Text = v55.Name
                v_u_11.Visible = true
            end
            if not v56 then
                v_u_11.Visible = false
            end
        else
            p_u_3:setCaption()
        end
    end
    local function v_u_65(p59) -- name: setCaptionEnabled
        -- upvalues: (ref) v_u_22, (copy) p_u_3, (copy) v_u_31, (copy) v_u_32, (copy) v_u_33, (copy) v_u_5, (ref) v_u_1, (copy) v_u_19, (copy) v_u_50, (copy) v_u_24, (copy) v_u_23, (copy) v_u_11
        if v_u_22 == p59 then
            return
        else
            local v60 = p_u_3.joinedFrame
            if v60 and string.match(v60.Name, "Dropdown") then
                p59 = false
            end
            v_u_22 = p59
            local v61 = v_u_33:Create(v_u_5, p59 and v_u_31 or v_u_32, {
                ["GroupTransparency"] = p59 and 0 or 1
            })
            if p59 then
                v_u_1.setVisible(v_u_5, true, "CaptionFade")
            else
                v61.Completed:Once(function()
                    -- upvalues: (ref) v_u_22, (ref) v_u_1, (ref) v_u_5
                    if not v_u_22 then
                        v_u_1.setVisible(v_u_5, false, "CaptionFade")
                    end
                end)
            end
            v61:Play()
            if p59 then
                v_u_19:SetAttribute("ForceUpdate", true)
            end
            v_u_50()
            local v62 = v_u_24.KeyboardEnabled
            local v63 = v_u_5:GetAttribute("CaptionText") or ""
            local v64 = v63 == "_hotkey_"
            if v62 or not v64 then
                v_u_23.Text = v63
                v_u_23.Visible = not v64
                if not v62 then
                    v_u_11.Visible = false
                end
            else
                p_u_3:setCaption()
            end
        end
    end
    v_u_1.setVisible(v_u_5, false, "CaptionFade")
    local v_u_66 = require(p_u_3.iconModule)
    v18:add(p_u_3.stateChanged:Connect(function(p67)
        -- upvalues: (copy) v_u_66, (copy) p_u_3, (copy) v_u_65
        if p67 == "Viewing" then
            local v68 = v_u_66.captionLastClosedClock
            local v69 = (v68 and os.clock() - v68 or 999) < 0.3 and 0 or 0.5
            task.delay(v69, function()
                -- upvalues: (ref) p_u_3, (ref) v_u_65
                if p_u_3.activeState == "Viewing" then
                    v_u_65(true)
                end
            end)
        else
            v_u_66.captionLastClosedClock = os.clock()
            v_u_65(false)
        end
    end))
    return v_u_5
end
