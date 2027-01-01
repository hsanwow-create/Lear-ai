local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Obby")
local v_u_5 = require(v4:WaitForChild("Course"))
local v_u_6 = require(v4:WaitForChild("Lesson"))
local v_u_7 = require(v4:WaitForChild("Pieces"))
local v_u_8 = require(v4:WaitForChild("Sim"))
local v_u_9 = require(script.Parent:WaitForChild("View"))
local v_u_10 = {}
local v_u_11 = v1.LocalPlayer
local v_u_12 = 2 * v_u_8.K
local v_u_13 = v_u_8.PLATFORM / 2
local v_u_14 = 1.4 * v_u_8.SPEED
local v_u_15 = RaycastParams.new()
v_u_15.FilterType = Enum.RaycastFilterType.Include
local v_u_16 = OverlapParams.new()
v_u_16.FilterType = Enum.RaycastFilterType.Include
function v_u_10.feet() -- name: feet
    local v17 = Instance.new("Part")
    v17.Name = "RunBody"
    v17.Size = Vector3.new(1.4, 4.4, 1.2)
    v17.Transparency = 1
    v17.Anchored = true
    v17.CanCollide = false
    v17.CanQuery = false
    v17.CanTouch = false
    v17.Parent = workspace
    return {
        ["floor"] = nil,
        ["was"] = nil,
        ["box"] = nil,
        ["up"] = 0,
        ["thrown"] = 0,
        ["was"] = CFrame.identity,
        ["box"] = v17
    }
end
function v_u_10.carry(p18, p19, p20, p21, p22) -- name: carry
    -- upvalues: (copy) v_u_15
    v_u_15.FilterDescendantsInstances = { p20 }
    local v23 = p18.AssemblyLinearVelocity
    local v24 = p19.HipHeight + p18.Size.Y / 2 + 0.5
    local v25 = -v23.Y * p22
    local v26 = v24 + math.max(0, v25)
    local v27 = workspace:Blockcast(CFrame.new(p18.Position), Vector3.new(0.9, 0.2, 0.9), Vector3.new(0, 1, 0) * -v26, v_u_15)
    if v27 then
        v27 = v27.Instance
    end
    if v27 and (v27 == p21.floor and (v27.CFrame ~= p21.was and not p18.Anchored)) then
        p18.CFrame = v27.CFrame * p21.was:ToObjectSpace(p18.CFrame)
    end
    p21.floor = v27
    local v28 = os.clock() - p21.thrown
    if v27 then
        p21.was = v27.CFrame
        if v27:GetAttribute("Kind") == "bouncy" and (v23.Y < 5 and v28 > 0.15) then
            p19:ChangeState(Enum.HumanoidStateType.Freefall)
            local v29 = v27:GetAttribute("Power")
            local v30 = os.clock()
            p21.up = v29
            p21.thrown = v30
            local v31 = v23.X
            local v32 = p21.up
            local v33 = v23.Z
            p18.AssemblyLinearVelocity = Vector3.new(v31, v32, v33)
            return true
        end
    end
    local v34 = p21.up - workspace.Gravity * v28
    if v28 <= 0.15 and v23.Y < v34 then
        local v35 = v23.X
        local v36 = v23.Z
        p18.AssemblyLinearVelocity = Vector3.new(v35, v34, v36)
    end
    return false
end
function v_u_10.touches(p37, p38, p39, p40) -- name: touches
    -- upvalues: (copy) v_u_16
    v_u_16.FilterDescendantsInstances = { p39 }
    p40.box.CFrame = p37.CFrame - Vector3.new(0, 1, 0) * (p38.HipHeight + p37.Size.Y / 2 - p40.box.Size.Y / 2)
    for _, v41 in workspace:GetPartsInPart(p40.box, v_u_16) do
        if v41:GetAttribute("Kind") ~= "kill" then
            continue
        end
        return true
    end
    return false
end
function v_u_10.ladder(p42) -- name: ladder
    for _, v43 in p42.parts do
        if v43.kind ~= "truss" then
            continue
        end
        return true
    end
    return false
end
function v_u_10.start(p_u_44) -- name: start
    -- upvalues: (copy) v_u_11, (copy) v_u_8, (copy) v_u_14, (copy) v_u_9, (copy) v_u_10, (copy) v_u_5, (copy) v_u_13, (copy) v_u_7, (copy) v_u_6, (copy) v_u_12, (copy) v_u_3
    local v_u_45 = nil
    local v_u_46 = false
    local function v_u_53() -- name: lookHome
        -- upvalues: (ref) v_u_11, (copy) p_u_44, (ref) v_u_9
        local v47 = v_u_11.Character
        local v48
        if v47 then
            v48 = v47:FindFirstChild("HumanoidRootPart")
        else
            v48 = v47
        end
        local v49
        if v47 then
            v49 = v47:FindFirstChildOfClass("Humanoid")
        else
            v49 = v47
        end
        if not v47 or (not v48 or (not v49 or v49.Health <= 0)) then
            v48 = nil
        end
        local v50 = workspace:FindFirstChild("Plots")
        if v50 then
            v50 = v50:FindFirstChild("Plot" .. p_u_44.plot)
        end
        if v50 then
            local v51 = workspace:FindFirstChild("Plots")
            if v51 then
                v51 = v51:FindFirstChild("Plot" .. p_u_44.plot)
            end
            v50 = v51:FindFirstChild("Spawn")
        end
        if v48 and v50 then
            local v52 = v50.CFrame.LookVector
            v48.CFrame = CFrame.lookAlong(v48.Position, v52)
            v_u_9.turn(v52 * 0.9961946980917455 - Vector3.new(0, 0.087155744, 0))
        end
    end
    local function v_u_59() -- name: goHome
        -- upvalues: (ref) v_u_11, (copy) p_u_44, (copy) v_u_53
        local v54 = v_u_11.Character
        local v55
        if v54 then
            v55 = v54:FindFirstChild("HumanoidRootPart")
        else
            v55 = v54
        end
        local v56
        if v54 then
            v56 = v54:FindFirstChildOfClass("Humanoid")
        else
            v56 = v54
        end
        if not v54 or (not v55 or (not v56 or v56.Health <= 0)) then
            v54 = nil
            v55 = nil
        end
        local v57 = workspace:FindFirstChild("Plots")
        if v57 then
            v57 = v57:FindFirstChild("Plot" .. p_u_44.plot)
        end
        if v57 then
            local v58 = workspace:FindFirstChild("Plots")
            if v58 then
                v58 = v58:FindFirstChild("Plot" .. p_u_44.plot)
            end
            v57 = v58:FindFirstChild("Spawn")
        end
        if v54 and (v55 and v57) then
            v55.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            v54:PivotTo(v57.CFrame + Vector3.new(0, 4, 0))
            v_u_53()
        end
    end
    local function v_u_67(p60) -- name: enter
        -- upvalues: (ref) v_u_45, (ref) v_u_10, (ref) v_u_11
        local v61 = v_u_45
        local v62 = v_u_45
        v_u_45.slot = p60
        v61.near = {}
        v62.seen = {}
        local v63 = v_u_10.ladder(v_u_45.pieces[p60])
        local v64 = v_u_11.Character
        local v65
        if v64 then
            v65 = v64:FindFirstChild("HumanoidRootPart")
        else
            v65 = v64
        end
        local v66
        if v64 then
            v66 = v64:FindFirstChildOfClass("Humanoid")
        else
            v66 = v64
        end
        if not v64 or (not v65 or (not v66 or v66.Health <= 0)) then
            v66 = nil
        end
        if v66 then
            v66:SetStateEnabled(Enum.HumanoidStateType.Climbing, v63)
        end
    end
    local function v_u_83() -- name: toStart
        -- upvalues: (ref) v_u_11, (ref) v_u_45, (copy) p_u_44, (ref) v_u_5, (ref) v_u_13, (copy) v_u_67, (ref) v_u_9
        local v68 = v_u_11.Character
        local v69
        if v68 then
            v69 = v68:FindFirstChild("HumanoidRootPart")
        else
            v69 = v68
        end
        local v70
        if v68 then
            v70 = v68:FindFirstChildOfClass("Humanoid")
        else
            v70 = v68
        end
        if not v68 or (not v69 or (not v70 or v70.Health <= 0)) then
            v68 = nil
            v69 = nil
            v70 = nil
        end
        if v68 and (v69 and v70) then
            local v71 = v_u_45.spots[1]
            local v72 = workspace:FindFirstChild("Plots")
            if v72 then
                v72 = v72:FindFirstChild("Plot" .. p_u_44.plot)
            end
            local v73 = (v72:FindFirstChild("Grid").CFrame * CFrame.new(v_u_5.place(v71, 0, 0, -1.5))).Position
            local v74 = workspace:FindFirstChild("Plots")
            if v74 then
                v74 = v74:FindFirstChild("Plot" .. p_u_44.plot)
            end
            local v75 = (v74:FindFirstChild("Grid").CFrame * CFrame.new(v_u_5.place(v71, 0, 0, v_u_13))).Position
            local v76 = Vector3.new(0, 1, 0) * (v70.HipHeight + v69.Size.Y / 2 + 0.05)
            v69.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            v68:PivotTo(CFrame.lookAt(v73 + v76, v75 + v76))
            v69.Anchored = true
            v_u_45.up = nil
            v_u_67(1)
            local v77 = workspace.CurrentCamera.CFrame.LookVector
            local v78 = (v75 - v73).Unit
            local v79 = v77 * Vector3.new(1, 0, 1)
            if v79.Magnitude > 0.01 and v79.Unit:Dot(v78) < 0.9 then
                local v80 = v77.Y
                local v81 = math.clamp(v80, -0.95, 0.95)
                local v82 = math.asin(v81)
                v77 = v78 * math.cos(v82) + Vector3.new(0, 1, 0) * math.sin(v82)
            end
            v_u_9.turn(v77)
        end
    end
    local function v_u_105(p84) -- name: stop
        -- upvalues: (ref) v_u_45, (ref) v_u_10, (ref) v_u_11, (ref) v_u_8, (ref) v_u_14, (copy) p_u_44, (copy) v_u_59
        if v_u_45 then
            local v85 = v_u_45.spots[#v_u_45.spots]
            local v86 = v_u_10
            v_u_45 = nil
            v86.through = nil
            local v87 = v_u_11.Character
            local v88
            if v87 then
                v88 = v87:FindFirstChild("HumanoidRootPart")
            else
                v88 = v87
            end
            local v89
            if v87 then
                v89 = v87:FindFirstChildOfClass("Humanoid")
            else
                v89 = v87
            end
            if not v87 or (not v88 or (not v89 or v89.Health <= 0)) then
                v89 = nil
            end
            if v89 then
                local v90
                if v_u_45 then
                    v90 = v_u_8.SPEED
                else
                    v90 = v_u_14
                end
                v89.WalkSpeed = v90
            end
            local v91 = v_u_11.Character
            local v92
            if v91 then
                v92 = v91:FindFirstChild("HumanoidRootPart")
            else
                v92 = v91
            end
            local v93
            if v91 then
                v93 = v91:FindFirstChildOfClass("Humanoid")
            else
                v93 = v91
            end
            if not v91 or (not v92 or (not v93 or v93.Health <= 0)) then
                v93 = nil
            end
            if v93 then
                v93:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
            end
            local v94 = v_u_11.Character
            local v95
            if v94 then
                v95 = v94:FindFirstChild("HumanoidRootPart")
            else
                v95 = v94
            end
            local v96
            if v94 then
                v96 = v94:FindFirstChildOfClass("Humanoid")
            else
                v96 = v94
            end
            if not v94 or (not v95 or (not v96 or v96.Health <= 0)) then
                v94 = nil
                v95 = nil
                v96 = nil
            end
            if p84 and p84.done then
                local v97 = workspace:FindFirstChild("Plots")
                if v97 then
                    v97 = v97:FindFirstChild("Plot" .. p_u_44.plot)
                end
                local v98 = v97:FindFirstChild("Grid").CFrame
                local v99 = v85.x
                local v100 = v85.y
                local v101 = v85.z
                local v102 = v98 * Vector3.new(v99, v100, v101)
                if v94 and (v95 and (v96 and v95.Position.Y < v102.Y)) then
                    v95.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    v94:PivotTo(v94:GetPivot().Rotation + v102 + Vector3.new(0, 1, 0) * (v96.HipHeight + v95.Size.Y / 2 + 0.05))
                end
                p_u_44.setMode("play")
                task.wait(3)
                if v_u_45 or p_u_44.mode ~= "play" then
                    return
                end
                local v103 = v_u_11.Character
                if v103 then
                    v95 = v103:FindFirstChild("HumanoidRootPart")
                else
                    v95 = v103
                end
                local v104
                if v103 then
                    v104 = v103:FindFirstChildOfClass("Humanoid")
                else
                    v104 = v103
                end
                if not v103 or (not v95 or (not v104 or v104.Health <= 0)) then
                    v103 = nil
                    v95 = nil
                end
                _ = v103
            end
            if v95 then
                v95.Anchored = false
                v_u_59()
            end
            p_u_44.setMode("play")
        end
    end
    local function v107() -- name: go
        -- upvalues: (ref) v_u_46, (copy) p_u_44, (copy) v_u_105
        if not v_u_46 then
            v_u_46 = true
            local v106 = p_u_44.ask("run")
            v_u_46 = false
            if not v106 then
                v_u_105()
            end
        end
    end
    p_u_44.on("run", function(p108)
        -- upvalues: (copy) p_u_44, (ref) v_u_7, (ref) v_u_5, (ref) v_u_45, (ref) v_u_10, (ref) v_u_11, (ref) v_u_8, (ref) v_u_14, (copy) v_u_83
        local v109 = p_u_44.obbies[p_u_44.plot]
        if v109 and v109.version == p108.version then
            local v110 = workspace:FindFirstChild("Plots")
            if v110 then
                v110 = v110:FindFirstChild("Plot" .. p_u_44.plot)
            end
            if v110 then
                local v111 = {}
                local v112 = {}
                for v113, v114 in v109.ids do
                    v111[v113] = v_u_7.byId[v114]
                    v112[v113] = v111[v113].rise
                end
                local v115 = v_u_5.spots(v109.dirs, v112)
                v_u_45 = {
                    ["t0"] = nil,
                    ["version"] = nil,
                    ["spots"] = nil,
                    ["pieces"] = nil,
                    ["slot"] = 1,
                    ["t0"] = p108.t0,
                    ["version"] = p108.version,
                    ["spots"] = v115,
                    ["pieces"] = v111
                }
                v_u_10.through = nil
                local v116 = v_u_11.Character
                local v117
                if v116 then
                    v117 = v116:FindFirstChild("HumanoidRootPart")
                else
                    v117 = v116
                end
                local v118
                if v116 then
                    v118 = v116:FindFirstChildOfClass("Humanoid")
                else
                    v118 = v116
                end
                if not v116 or (not v117 or (not v118 or v118.Health <= 0)) then
                    v118 = nil
                end
                if v118 then
                    local v119
                    if v_u_45 then
                        v119 = v_u_8.SPEED
                    else
                        v119 = v_u_14
                    end
                    v118.WalkSpeed = v119
                end
                p_u_44.setMode("run")
                v_u_83()
                return
            end
        end
    end)
    p_u_44.on("runEnd", v_u_105)
    p_u_44.on("obby", function(p120, p121)
        -- upvalues: (ref) v_u_45, (copy) p_u_44, (copy) v_u_105
        if v_u_45 and (p120 == p_u_44.plot and p121.version ~= v_u_45.version) then
            v_u_105()
        end
    end)
    p_u_44.modeChanged:Connect(function(p122, p123)
        -- upvalues: (copy) p_u_44, (copy) v_u_59, (copy) v_u_53
        if p123 == "build" and p122 == "play" then
            if p_u_44.away then
                v_u_59()
                return
            end
            v_u_53()
        end
    end)
    v_u_10.go = v107
    function v_u_10.leave()
        -- upvalues: (copy) p_u_44, (copy) v_u_105
        p_u_44.ask("leave")
        v_u_105()
    end
    function v_u_10.home()
        -- upvalues: (ref) v_u_45, (copy) v_u_59
        if not v_u_45 then
            v_u_59()
        end
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_11, (copy) p_u_44
        while true do
            local v124 = v_u_11.Character
            local v125
            if v124 then
                v125 = v124:FindFirstChild("HumanoidRootPart")
            else
                v125 = v124
            end
            local v126
            if v124 then
                v126 = v124:FindFirstChildOfClass("Humanoid")
            else
                v126 = v124
            end
            if not v124 or (not v125 or (not v126 or v126.Health <= 0)) then
                v125 = nil
            end
            local v127 = workspace:FindFirstChild("Plots")
            if v127 then
                v127 = v127:FindFirstChild("Plot" .. p_u_44.plot)
            end
            if v127 then
                local v128 = workspace:FindFirstChild("Plots")
                if v128 then
                    v128 = v128:FindFirstChild("Plot" .. p_u_44.plot)
                end
                v127 = v128:FindFirstChild("Looks")
            end
            if v127 then
                v127 = v127:FindFirstChild("Floor")
            end
            if v125 and v127 then
                local v129 = v127.CFrame:PointToObjectSpace(v125.Position)
                local v130 = v127.Size / 2
                local v131 = p_u_44.setAway
                local v132 = v129.X
                local v133
                if math.abs(v132) > v130.X + 20 then
                    v133 = true
                else
                    local v134 = v129.Z
                    v133 = math.abs(v134) > v130.Z + 20
                end
                v131(v133)
            end
            task.wait(0.5)
        end
    end)
    local function v_u_136() -- name: fail
        -- upvalues: (ref) v_u_45, (copy) v_u_83, (ref) v_u_46, (copy) p_u_44, (copy) v_u_105
        if v_u_45 and not v_u_45.failing then
            v_u_45.failing = true
            v_u_83()
            if v_u_46 then
                return
            end
            v_u_46 = true
            local v135 = p_u_44.ask("run")
            v_u_46 = false
            if not v135 then
                v_u_105()
            end
        end
    end
    local function v_u_154(p137, p138) -- name: where
        -- upvalues: (ref) v_u_45, (copy) p_u_44, (ref) v_u_5, (ref) v_u_8, (ref) v_u_13, (copy) v_u_67
        local v139 = p137.Position - Vector3.new(0, 1, 0) * (p138.HipHeight + p137.Size.Y / 2)
        local v140 = v_u_45.slot
        local v141 = workspace:FindFirstChild("Plots")
        if v141 then
            v141 = v141:FindFirstChild("Plot" .. p_u_44.plot)
        end
        local v142 = v141:FindFirstChild("Grid").CFrame:PointToObjectSpace(v139)
        local v143, v144, v145 = v_u_5.unplace(v_u_45.spots[v140], v142.X, v142.Y, v142.Z)
        while v_u_45.slot < #v_u_45.pieces do
            local v146 = v_u_45.slot + 1
            local v147 = workspace:FindFirstChild("Plots")
            if v147 then
                v147 = v147:FindFirstChild("Plot" .. p_u_44.plot)
            end
            local v148 = v147:FindFirstChild("Grid").CFrame:PointToObjectSpace(v139)
            local v149, _, v150 = v_u_5.unplace(v_u_45.spots[v146], v148.X, v148.Y, v148.Z)
            if (v_u_8.SPAN - v_u_13 / 2 >= v145 or (math.abs(v143) >= v_u_13 + 2 or v_u_45.pieces[v_u_45.slot].rise - 1.5 >= v144)) and (v_u_13 >= v150 or (math.abs(v149) >= v_u_13 + 2 or v_u_8.SPAN / 2 >= v145)) then
                break
            end
            v_u_67(v_u_45.slot + 1)
            local v151 = v_u_45.slot
            local v152 = workspace:FindFirstChild("Plots")
            if v152 then
                v152 = v152:FindFirstChild("Plot" .. p_u_44.plot)
            end
            local v153 = v152:FindFirstChild("Grid").CFrame:PointToObjectSpace(v139)
            v143, v144, v145 = v_u_5.unplace(v_u_45.spots[v151], v153.X, v153.Y, v153.Z)
        end
        return v143, v144, v145
    end
    local function v_u_167(p155) -- name: landed
        -- upvalues: (ref) v_u_45, (copy) p_u_44, (ref) v_u_5, (ref) v_u_6
        local v156 = v_u_45.up
        if v156 then
            v_u_45.up = nil
            local v157 = v156.slot
            local v158 = p155.Position
            local v159 = workspace:FindFirstChild("Plots")
            if v159 then
                v159 = v159:FindFirstChild("Plot" .. p_u_44.plot)
            end
            local v160 = v159:FindFirstChild("Grid").CFrame:PointToObjectSpace(v158)
            local v161, _, v162 = v_u_5.unplace(v_u_45.spots[v157], v160.X, v160.Y, v160.Z)
            local v163, v164, v165, v166 = v_u_6.jump(v_u_45.pieces[v156.slot], v156.act, v156.x, v156.f, v156.t, v161, v162, workspace:GetServerTimeNow())
            if v163 then
                p_u_44.show(v156.slot, v163, v164, v165, v166, 0)
            end
        end
    end
    local function v_u_179(p168) -- name: newBody
        -- upvalues: (ref) v_u_45, (ref) v_u_8, (ref) v_u_14, (ref) v_u_11, (copy) v_u_154, (copy) v_u_167, (copy) p_u_44, (copy) v_u_53
        local v_u_169 = p168:WaitForChild("Humanoid")
        v_u_169.UseJumpPower = false
        local v170
        if v_u_45 then
            v170 = v_u_8.SPEED
        else
            v170 = v_u_14
        end
        local v171 = v_u_8.JUMP ^ 2 / (2 * v_u_8.GRAVITY)
        v_u_169.WalkSpeed = v170
        v_u_169.JumpHeight = v171
        v_u_169.AutoJumpEnabled = false
        v_u_169.StateChanged:Connect(function(_, p172)
            -- upvalues: (ref) v_u_11, (ref) v_u_45, (copy) v_u_169, (ref) v_u_154, (ref) v_u_167
            local v173 = v_u_11.Character
            local v174
            if v173 then
                v174 = v173:FindFirstChild("HumanoidRootPart")
            else
                v174 = v173
            end
            local v175
            if v173 then
                v175 = v173:FindFirstChildOfClass("Humanoid")
            else
                v175 = v173
            end
            if not v173 or (not v174 or (not v175 or v175.Health <= 0)) then
                v174 = nil
            end
            if v_u_45 and v174 then
                if p172 == Enum.HumanoidStateType.Jumping then
                    local v176, _, v177 = v_u_154(v174, v_u_169)
                    v_u_45.up = {
                        ["act"] = "jump",
                        ["slot"] = nil,
                        ["x"] = nil,
                        ["f"] = nil,
                        ["t"] = nil,
                        ["slot"] = v_u_45.slot,
                        ["x"] = v176,
                        ["f"] = v177,
                        ["t"] = workspace:GetServerTimeNow()
                    }
                    return
                end
                if p172 == Enum.HumanoidStateType.Landed then
                    v_u_167(v174)
                end
            end
        end)
        p168:WaitForChild("HumanoidRootPart")
        while not p_u_44.obbies[p_u_44.plot] do
            task.wait()
        end
        for _ = 1, 30 do
            if p_u_44.mode == "play" and v_u_11.Character == p168 then
                v_u_53()
                task.wait(0.1)
                local v178 = workspace.CurrentCamera.CFrame.LookVector.Y + 0.08715574274765817
                if math.abs(v178) >= 0.02 then
                    continue
                end
            end
        end
    end
    v_u_11.CharacterAdded:Connect(function(p180)
        -- upvalues: (copy) p_u_44, (ref) v_u_45, (ref) v_u_10, (copy) v_u_179
        p_u_44.setMode("play")
        if v_u_45 then
            local v181 = v_u_10
            v_u_45 = nil
            v181.through = nil
            p_u_44.ask("leave")
        end
        v_u_179(p180)
    end)
    if v_u_11.Character then
        task.spawn(v_u_179, v_u_11.Character)
    end
    local function v_u_194(p182, p183, p184) -- name: walks
        -- upvalues: (ref) v_u_45, (ref) v_u_8, (ref) v_u_12, (copy) p_u_44
        local v185 = v_u_45.pieces[v_u_45.slot]
        for v186, v187 in v185.route do
            local v188 = v187.act == "wait"
            if not v188 and (not v187.hard or v187.act ~= "run" and v187.act ~= "climb") then
                continue
            end
            local v189 = v187.x
            local v190 = v187.f
            if v187.on then
                local v191, _, v192 = v_u_8.motion(v185.parts[v187.on], p184)
                v189 = v189 + v191
                v190 = v190 + v192
            end
            local v193 = (p182 - v189) ^ 2 + (p183 - v190) ^ 2 < v_u_12 ^ 2
            if v188 and (v_u_45.near[v186] and not v193) then
                p_u_44.show(v_u_45.slot, v186, 0, 0, 0, (p184 - v_u_12 / v_u_8.SPEED) / v187.period % 1)
            elseif not v188 and (v193 and not v_u_45.seen[v186]) then
                v_u_45.seen[v186] = true
                p_u_44.show(v_u_45.slot, v186, 0, 0, 0, 0)
            end
            v_u_45.near[v186] = v193
        end
    end
    local v_u_195 = v_u_10.feet()
    v_u_3.PreSimulation:Connect(function(p196)
        -- upvalues: (ref) v_u_11, (ref) v_u_10, (copy) v_u_195, (ref) v_u_45, (copy) v_u_167, (copy) v_u_154, (ref) v_u_8, (ref) v_u_13, (copy) p_u_44, (copy) v_u_136, (copy) v_u_194
        local v197 = v_u_11.Character
        local v198
        if v197 then
            v198 = v197:FindFirstChild("HumanoidRootPart")
        else
            v198 = v197
        end
        local v199
        if v197 then
            v199 = v197:FindFirstChildOfClass("Humanoid")
        else
            v199 = v197
        end
        if not v197 or (not v198 or (not v199 or v199.Health <= 0)) then
            v198 = nil
            v199 = nil
        end
        local v200 = workspace:FindFirstChild("Obbies")
        if v198 and (v199 and v200) then
            local v201 = v_u_10.carry(v198, v199, v200, v_u_195, p196)
            if v_u_45 then
                local v202 = workspace:GetServerTimeNow()
                if v202 >= v_u_45.t0 and not v_u_45.failing then
                    v198.Anchored = false
                    if v201 then
                        v_u_167(v198)
                        local v203, _, v204 = v_u_154(v198, v199)
                        v_u_45.up = {
                            ["act"] = "bounce",
                            ["slot"] = nil,
                            ["x"] = nil,
                            ["f"] = nil,
                            ["t"] = nil,
                            ["slot"] = v_u_45.slot,
                            ["x"] = v203,
                            ["f"] = v204,
                            ["t"] = workspace:GetServerTimeNow()
                        }
                    end
                    local v205, v206, v207 = v_u_154(v198, v199)
                    local v208 = v_u_45.pieces[v_u_45.slot].rise
                    if v_u_45.slot == #v_u_45.pieces then
                        local v209 = math.abs(v205)
                        local v210 = v207 - v_u_8.SPAN
                        local v211 = math.abs(v210)
                        if math.max(v209, v211) < v_u_13 + 1 and (v208 - 2 < v206 and (v206 < v208 + 8 and not v_u_45.through)) then
                            local v212 = v_u_10
                            v_u_45.through = v202
                            v212.through = v202
                            p_u_44.show(#v_u_45.pieces + 1, 0, v202, 0, 0, 0)
                        end
                    end
                    if (v206 < math.min(0, v208) - v_u_8.FALL or v_u_10.touches(v198, v199, v200, v_u_195)) and (not v_u_45.through or v202 - v_u_45.through >= 3) then
                        return v_u_136()
                    end
                    v_u_194(v205, v207, v202)
                end
            else
                return
            end
        else
            return
        end
    end)
end
function v_u_10.go() end
function v_u_10.leave() end
function v_u_10.home() end
v_u_10.through = nil
return v_u_10
