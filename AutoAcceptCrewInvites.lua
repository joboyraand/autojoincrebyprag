-- Auto Accept Crew Invites Script
-- Works by detecting 'Accept' or 'Join' buttons in PlayerGui

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

print("Auto Crew Invite Acceptor Loaded")

while true do
    task.wait(1)

    for _, gui in pairs(playerGui:GetDescendants()) do
        if gui:IsA("TextButton") then
            local text = string.lower(gui.Text)

            -- Detect accept/join buttons
            if text:find("accept") or text:find("join") then
                print("Invite detected, accepting...")
                pcall(function()
                    gui:Activate()
                end)
            end
        end
    end
end
