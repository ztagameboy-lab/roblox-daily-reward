-- SPDX-License-Identifier: MIT
-- DailyReward: one reward per UTC day, with a streak.
-- Put this in ServerScriptService as a ModuleScript named "DailyReward".

local DailyReward = {}

-- Coins for day 1, day 2, ... The last value repeats for longer streaks.
DailyReward.Rewards = { 50, 75, 100, 150, 200, 300, 500 }
DailyReward.StoreName = "DailyReward_v1"

local SECONDS_PER_DAY = 86400

-- Pure logic, without Roblox services.
-- Returns the new saved data and the reward, or nil if already claimed today.
function DailyReward.evaluate(saved, now, rewards)
	saved = saved or {}
	local today = math.floor(now / SECONDS_PER_DAY)
	local lastDay = saved.lastDay

	if lastDay and lastDay >= today then
		return nil
	end

	local streak = 1
	if lastDay == today - 1 then
		streak = (saved.streak or 0) + 1
	end

	local reward = rewards[math.min(streak, #rewards)]
	return {
		lastDay = today,
		streak = streak,
		coins = (saved.coins or 0) + reward,
	}, reward
end

local function getStore()
	return game:GetService("DataStoreService"):GetDataStore(DailyReward.StoreName)
end

-- Tries to claim today's reward. Call it only from the server.
-- Returns { status = "claimed" | "already_claimed" | "error", ... }.
function DailyReward.claim(player)
	local result
	local ok, message = pcall(function()
		getStore():UpdateAsync(tostring(player.UserId), function(saved)
			-- Roblox may call this function more than once, so start fresh.
			local updated, reward = DailyReward.evaluate(saved, os.time(), DailyReward.Rewards)
			if not updated then
				result = {
					status = "already_claimed",
					streak = saved.streak,
					coins = saved.coins,
				}
				return nil -- cancels the write
			end
			result = {
				status = "claimed",
				reward = reward,
				streak = updated.streak,
				coins = updated.coins,
			}
			return updated
		end)
	end)

	if not ok then
		return { status = "error", message = tostring(message) }
	end
	return result
end

return DailyReward
