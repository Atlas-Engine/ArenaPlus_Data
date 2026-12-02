-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796234422,
	builtText = "2026-12-02 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 47 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 37 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 47 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 37 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 47 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 37 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 47 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 37 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 35 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 20, -4, 47 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 947 },
			["Savexx|shekzeer"] = { 13, 18, -25, 1016 },
			["Aquohard|shekzeer"] = { 7, 11, 33, 1348 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 1307 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 947 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 1127 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 1127 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 1142 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 1127 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1288 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1197 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1297 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1288 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1376 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1376 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 1198 },
			["Flárín|shekzeer"] = { 5, 5, 43, 1193 },
			["Xpa|everlook"] = { 1, 9, -85, 1236 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 1127 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1220 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1220 },
			["Batix|shekzeer"] = { 1, 6, -19, 1176 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 1227 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1228 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1403 },
			["Satåna|garalon"] = { 7, 0, 47, 1186 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1186 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1403 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 1127 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1307 },
			["Kream|shekzeer"] = { 4, 1, 55, 1000 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1307 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1307 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1312 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1270 },
			["Yezze|garalon"] = { 1, 4, -32, 1271 },
			["Btix|shekzeer"] = { 1, 3, 21, 1325 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1185 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1366 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1185 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1287 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 37 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1307 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 35 },
			["Betix|shekzeer"] = { 0, 2, -10, 1127 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1127 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1127 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1270 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 947 },
			["Cavitas|everlook"] = { 0, 1, -10, 1230 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1186 },
			["Xuen|everlook"] = { 0, 1, -9, 1127 },
		},
	},
}

