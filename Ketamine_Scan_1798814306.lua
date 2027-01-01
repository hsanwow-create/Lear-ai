task.defer(function()
    local v1 = game:GetService("RunService")
    local v2 = require(script.Parent.VERSION)
    local v3 = v2.getAppVersion()
    local v4 = v2.getLatestVersion()
    local v5 = not v2.isUpToDate()
    if not v1:IsStudio() then
        print((("\240\159\141\141 Running TopbarPlus %* by @ForeverHD & HD Admin"):format(v3)))
    end
    if v5 and v4 then
        warn((("A new version of TopbarPlus (%* -> %*) is available: https://devforum.roblox.com/t/topbarplus/1017485"):format(v3, v4)))
    end
end)
task.defer(function()
    local v6 = game:GetService("RunService")
    local v7 = game:GetService("Players").LocalPlayer
    if v6:IsStudio() and (v7 and v7.UserId > 0) then
        local v8 = game:GetService("BadgeService")
        local v9 = v8.UserHasBadgeAsync
        local v10 = v7.UserId
        local v11, v12 = pcall(v9, v8, v10, 3117667999886969)
        if v11 and not v12 then
            print("[TopbarPlus]: Please consider a one-time donation (from 5 Robux) at https://www.roblox.com/games/start?placeId=106966695720565 to support this project (this message only ever appears to non-donators in-studio)")
        end
    end
end)
return {}
