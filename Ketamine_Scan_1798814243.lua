local v_u_1 = require(script.Parent:WaitForChild("Store"))
for _, v_u_2 in {
    "Sounds",
    "Music",
    "World",
    "Space",
    "Tops",
    "CloneView",
    "Stands",
    "Times",
    "Stalls",
    "Christmas",
    "BrainStand",
    "Effects",
    "Hud",
    "BuildBar",
    "PieceMenu",
    "Windows",
    "RunHud",
    "Guide",
    "Watch",
    "Build",
    "Run",
    "ChatTag",
    "Presents",
    "Tree",
    "Chest",
    "Report"
} do
    local v4, v5 = pcall(function()
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        local v3 = script.Parent:WaitForChild(v_u_2, 10)
        assert(v3, "missing")
        require(v3).start(v_u_1)
    end)
    if v4 then
        continue
    end
    warn((("[Obby] %* did not start: %*"):format(v_u_2, v5)))
end
v_u_1.listen()
