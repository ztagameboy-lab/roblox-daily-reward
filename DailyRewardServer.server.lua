-- SPDX-License-Identifier: MIT
-- Example: claims the reward when a player joins and shows it in leaderstats.
-- Put this in ServerScriptService as a normal Script.

local Players = game:GetService("Players")
local ServerScriptService = game:GetService("ServerScriptService")

local DailyReward = require(ServerScriptService:WaitForChild("DailyReward"))

local function onPlayerAdded(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Parent = leaderstats

	local streak = Instance.new("IntValue")
	streak.Name = "Streak"
	streak.Parent = leaderstats

	leaderstats.Parent = player

	local result = DailyReward.claim(player)
	if result.status == "error" then
		warn("Daily reward failed for " .. player.Name .. ": " .. result.message)
		return
	end

	coins.Value = result.coins
	streak.Value = result.streak
	if result.status == "claimed" then
		print(player.Name .. " received " .. result.reward .. " coins")
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
for _, player in Players:GetPlayers() do
	task.spawn(onPlayerAdded, player)
end
