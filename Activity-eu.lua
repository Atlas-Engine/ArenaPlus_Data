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
	built = 1796238029,
	builtText = "2026-12-02 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 27 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 107 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 97 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 27 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 107 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 97 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 27 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 107 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 97 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 20, -4, 107 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 1007 },
			["Savexx|shekzeer"] = { 13, 18, -25, 1077 },
			["Aquohard|shekzeer"] = { 7, 11, 33, 1408 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 1367 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 1007 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 1187 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 1187 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 1203 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 1187 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1348 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1258 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1357 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1348 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1436 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1436 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 1258 },
			["Flárín|shekzeer"] = { 5, 5, 43, 1254 },
			["Xpa|everlook"] = { 1, 9, -85, 1296 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 1187 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1280 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 27 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1280 },
			["Batix|shekzeer"] = { 1, 6, -19, 1236 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 1287 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1288 },
			["Satåna|garalon"] = { 7, 0, 47, 1246 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1246 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 1187 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1367 },
			["Kream|shekzeer"] = { 4, 1, 55, 1060 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1367 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1367 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1372 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1330 },
			["Yezze|garalon"] = { 1, 4, -32, 1331 },
			["Btix|shekzeer"] = { 1, 3, 21, 1385 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1245 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1426 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1245 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1347 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 97 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1367 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 96 },
			["Betix|shekzeer"] = { 0, 2, -10, 1187 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1187 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1187 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1330 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 1007 },
			["Cavitas|everlook"] = { 0, 1, -10, 1290 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1246 },
			["Xuen|everlook"] = { 0, 1, -9, 1187 },
		},
	},
}

