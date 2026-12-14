--================================--
--         ELITE VISION
--================================--

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local function check(name, callback)
    local success, result = pcall(callback)
    print("[ELITE VISION] " .. name .. ": " ..
        (success and "SUPPORTED" or "NOT SUPPORTED"))
end

print("================================")
print("       ELITE VISION V1")
print("================================")

check("Players", function()
    return Players
end)

check("Workspace", function()
    return Workspace
end)

check("RunService", function()
    return RunService
end)

check("Instance.new", function()
    assert(Instance.new)
end)

check("UDim2.new", function()
    assert(UDim2.new)
end)

check("Vector2.new", function()
    assert(Vector2.new)
end)

check("LocalPlayer", function()
    assert(Players.LocalPlayer)
end)

print("================================")
print("       CHECK COMPLETE")
print("================================")
