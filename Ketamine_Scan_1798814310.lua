local v1 = {
    ["PLOTS"] = 6,
    ["START_DELAY"] = 0.4,
    ["REST"] = 1.2,
    ["MAX_CLONES"] = 8,
    ["RARITIES"] = {
        {
            ["id"] = "Normal",
            ["learn"] = 1,
            ["pay"] = 1
        },
        {
            ["id"] = "Slime",
            ["learn"] = 1.1,
            ["pay"] = 1.5
        },
        {
            ["id"] = "Golden",
            ["learn"] = 1.25,
            ["pay"] = 2
        },
        {
            ["id"] = "Lava",
            ["learn"] = 1.4,
            ["pay"] = 3
        },
        {
            ["id"] = "Diamond",
            ["learn"] = 1.5,
            ["pay"] = 4
        },
        {
            ["id"] = "Thunder",
            ["learn"] = 1.75,
            ["pay"] = 6
        },
        {
            ["id"] = "Rainbow",
            ["learn"] = 2,
            ["pay"] = 8
        },
        {
            ["id"] = "Shadow",
            ["learn"] = 2.5,
            ["pay"] = 12
        },
        {
            ["id"] = "Galaxy",
            ["learn"] = 3,
            ["pay"] = 20
        },
        {
            ["id"] = "Glitch",
            ["learn"] = 4,
            ["pay"] = 35
        },
        {
            ["id"] = "Hacker",
            ["learn"] = 5,
            ["pay"] = 60
        },
        {
            ["id"] = "Christmas",
            ["learn"] = 3,
            ["pay"] = 1.5,
            ["ofBest"] = true
        }
    },
    ["KIND"] = {}
}
for _, v2 in v1.RARITIES do
    v1.KIND[v2.id] = v2
end
v1.COLORS = {
    ["white"] = Color3.fromRGB(242, 243, 243),
    ["grey"] = Color3.fromRGB(163, 162, 165),
    ["black"] = Color3.fromRGB(40, 40, 46),
    ["red"] = Color3.fromRGB(255, 40, 40),
    ["orange"] = Color3.fromRGB(255, 150, 30),
    ["yellow"] = Color3.fromRGB(255, 221, 40),
    ["green"] = Color3.fromRGB(40, 220, 60),
    ["sky"] = Color3.fromRGB(40, 200, 255),
    ["blue"] = Color3.fromRGB(40, 110, 255),
    ["purple"] = Color3.fromRGB(150, 70, 255),
    ["pink"] = Color3.fromRGB(255, 130, 190)
}
return v1
