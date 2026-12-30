# Roblox Daily Reward

A small daily reward module for Roblox games. Players get coins once per day, and more coins for coming back on consecutive days.

## Install

1. In Roblox Studio, add a **ModuleScript** to `ServerScriptService` and name it `DailyReward`.
2. Paste in the contents of `DailyReward.lua`.
3. Add a normal **Script** to `ServerScriptService` and paste in `DailyRewardServer.server.lua`.
4. Publish the game. To test in Studio, turn on **Enable Studio Access to API Services** in the game's security settings.

The reward is claimed when a player joins. Coins and streak appear on the leaderboard.

## Change the rewards

Edit this line in `DailyReward.lua`:

```lua
DailyReward.Rewards = { 50, 75, 100, 150, 200, 300, 500 }
```

The last value repeats for longer streaks.

## How it works

- A day starts at 00:00 UTC. Missing a day resets the streak to 1.
- The server decides everything, so a player cannot change their clock to get more.
- Data is saved with `UpdateAsync`.

## Known limitations

- Only coins from daily rewards are saved. If your game changes `Coins` in other ways, connect the reward to your own save system.
- A player who stays online past midnight gets the next reward after rejoining.

## License

MIT, see [LICENSE](LICENSE).
