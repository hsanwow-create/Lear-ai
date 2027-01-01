return function(p_u_1, p_u_2)
    local v_u_3 = Instance.new("Frame")
    v_u_3.Name = "Notice"
    v_u_3.ZIndex = 25
    v_u_3.AutomaticSize = Enum.AutomaticSize.X
    v_u_3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    v_u_3.BorderSizePixel = 0
    v_u_3.BackgroundTransparency = 0.1
    v_u_3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    v_u_3.Visible = false
    v_u_3.Parent = p_u_1.widget
    local v4 = Instance.new("UICorner")
    v4.CornerRadius = UDim.new(1, 0)
    v4.Parent = v_u_3
    Instance.new("UIStroke").Parent = v_u_3
    local v_u_5 = Instance.new("TextLabel")
    v_u_5.Name = "NoticeLabel"
    v_u_5.ZIndex = 26
    v_u_5.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_5.AutomaticSize = Enum.AutomaticSize.X
    v_u_5.Size = UDim2.new(1, 0, 1, 0)
    v_u_5.BackgroundTransparency = 1
    v_u_5.Position = UDim2.new(0.5, 0, 0.515, 0)
    v_u_5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    v_u_5.TextSize = 14
    v_u_5.TextColor3 = Color3.fromRGB(0, 0, 0)
    v_u_5.Text = "1"
    v_u_5.TextWrapped = true
    v_u_5.Font = Enum.Font.Arial
    v_u_5.Parent = v_u_3
    local v6 = script.Parent.Parent
    local v7 = v6.Packages
    local v_u_8 = require(v7.Janitor)
    local v_u_9 = require(v7.GoodSignal)
    local v_u_10 = require(v6.Utility)
    p_u_1.noticeChanged:Connect(function(p11)
        -- upvalues: (copy) p_u_1, (copy) v_u_5, (copy) p_u_2, (copy) v_u_10, (copy) v_u_3
        if p11 then
            local v12 = p11 > 99
            local v13 = p_u_1.noticeLabelText
            v_u_5.Text = v13 or (v12 and "99+" or p11)
            if v12 and not v13 then
                v_u_5.TextSize = 11
            end
            local v14 = p11 >= 1
            local v15 = p_u_2.getIconByUID(p_u_1.parentIconUID)
            local v16 = #p_u_1.dropdownIcons > 0 and true or #p_u_1.menuIcons > 0
            if p_u_1.isSelected and v16 then
                v14 = false
            elseif v15 and not v15.isSelected then
                v14 = false
            end
            v_u_10.setVisible(v_u_3, v14, "NoticeHandler")
        end
    end)
    p_u_1.noticeStarted:Connect(function(p17, p18)
        -- upvalues: (copy) p_u_1, (copy) p_u_2, (copy) v_u_8, (copy) v_u_9, (copy) v_u_10
        local v19 = p17 or p_u_1.deselected
        local v20 = p_u_2.getIconByUID(p_u_1.parentIconUID)
        if v20 then
            v20:notify(v19)
        end
        local v_u_21 = p_u_1.janitor:add(v_u_8.new())
        local v_u_22 = v_u_21:add(v_u_9.new())
        v_u_21:add(p_u_1.endNotices:Connect(function()
            -- upvalues: (copy) v_u_22
            v_u_22:Fire()
        end))
        v_u_21:add(v19:Connect(function()
            -- upvalues: (copy) v_u_22
            v_u_22:Fire()
        end))
        local v_u_23 = p18 or v_u_10.generateUID()
        p_u_1.notices[v_u_23] = {
            ["completeSignal"] = v_u_22,
            ["clearNoticeEvent"] = v19
        }
        p_u_1.notified:Fire(v_u_23)
        local v24 = p_u_1
        v24.totalNotices = v24.totalNotices + 1
        p_u_1.noticeChanged:Fire(p_u_1.totalNotices)
        v_u_22:Once(function()
            -- upvalues: (copy) v_u_21, (ref) p_u_1, (ref) v_u_23
            v_u_21:destroy()
            local v25 = p_u_1
            v25.totalNotices = v25.totalNotices - 1
            p_u_1.notices[v_u_23] = nil
            p_u_1.noticeChanged:Fire(p_u_1.totalNotices)
        end)
    end)
    v_u_3:SetAttribute("ClipToJoinedParent", true)
    p_u_1:clipOutside(v_u_3)
    return v_u_3
end
