local v_u_10 = {
    ["appVersion"] = "v3.5.0",
    ["latestVersion"] = nil,
    ["getLatestVersion"] = function() -- name: getLatestVersion
        -- upvalues: (copy) v_u_10
        local v1 = v_u_10.latestVersion
        if v1 then
            return v1
        end
        while true do
            local v2, v3 = pcall(function()
                return game:GetService("MarketplaceService"):GetProductInfoAsync(117501901079852)
            end)
            if v2 and v3 then
                break
            end
            task.wait(1)
        end
        local v4 = v3.Name
        local v5 = string.match(v4, "(%d+%.%d+%.%d+)")
        local v6
        if v5 then
            v6 = "v" .. v5
        else
            v6 = nil
        end
        v_u_10.latestVersion = v6
        return v6
    end,
    ["getAppVersion"] = function() -- name: getAppVersion
        -- upvalues: (copy) v_u_10
        return v_u_10.appVersion
    end,
    ["isUpToDate"] = function() -- name: isUpToDate
        -- upvalues: (copy) v_u_10
        local v7 = v_u_10.getLatestVersion()
        local v8 = v_u_10.getAppVersion()
        local v9
        if v7 == nil then
            v9 = false
        else
            v9 = v7 == v8
        end
        return v9
    end
}
return v_u_10
