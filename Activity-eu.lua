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
	built = 1796241627,
	builtText = "2026-12-02 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Enjoybro|shekzeer"] = { 4, 3, 19, 33 },
			["Sofear|everlook"] = { 4, 3, -1, 36 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 19 },
			["Flárín|shekzeer"] = { 5, 1, 29, 18 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 6 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 5 },
			["Zok|shekzeer"] = { 3, 1, 14, 39 },
			["Brazqrx|shekzeer"] = { 1, 1, -7, 30 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 87 },
			["Enjoybro|shekzeer"] = { 4, 3, 19, 33 },
			["Sofear|everlook"] = { 4, 3, -1, 36 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 19 },
			["Flárín|shekzeer"] = { 5, 1, 29, 18 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 6 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 167 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 5 },
			["Zok|shekzeer"] = { 3, 1, 14, 39 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 157 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 156 },
			["Brazqrx|shekzeer"] = { 1, 1, -7, 30 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 29 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 87 },
			["Enjoybro|shekzeer"] = { 4, 3, 19, 33 },
			["Sofear|everlook"] = { 4, 3, -1, 36 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 19 },
			["Flárín|shekzeer"] = { 5, 1, 29, 18 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 6 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 167 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 5 },
			["Zok|shekzeer"] = { 3, 1, 14, 39 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 157 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 156 },
			["Brazqrx|shekzeer"] = { 1, 1, -7, 30 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 29 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rodnichek|shekzeer"] = { 6, 2, 50, 87 },
			["Enjoybro|shekzeer"] = { 4, 3, 19, 33 },
			["Sofear|everlook"] = { 4, 3, -1, 36 },
			["Bakomba|shekzeer"] = { 5, 1, 20, 19 },
			["Flárín|shekzeer"] = { 5, 1, 29, 18 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 6 },
			["Ithildrin|mirage-raceway"] = { 4, 0, 20, 167 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 5 },
			["Zok|shekzeer"] = { 3, 1, 14, 39 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 157 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 156 },
			["Brazqrx|shekzeer"] = { 1, 1, -7, 30 },
			["ßlinkd|shekzeer"] = { 1, 1, -6, 29 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 20, -4, 167 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 1067 },
			["Savexx|shekzeer"] = { 13, 18, -25, 1137 },
			["Hanteryaga|shekzeer"] = { 7, 11, 33, 1427 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 1067 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 1247 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 1247 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 1263 },
			["Bakomba|shekzeer"] = { 10, 6, 44, 19 },
			["Flárín|shekzeer"] = { 10, 6, 72, 18 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 1247 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1408 },
			["ßlinkd|shekzeer"] = { 9, 5, 27, 29 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1318 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1417 },
			["Enjoybro|shekzeer"] = { 5, 5, 27, 33 },
			["Xpa|everlook"] = { 1, 9, -85, 1356 },
			["Brazqrx|shekzeer"] = { 5, 4, 3, 30 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 1247 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1340 },
			["Rodnichek|shekzeer"] = { 6, 2, 50, 87 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1340 },
			["Batix|shekzeer"] = { 1, 6, -19, 1296 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1348 },
			["Satåna|garalon"] = { 7, 0, 47, 1306 },
			["Sofear|everlook"] = { 4, 3, -1, 36 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1306 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 1247 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1427 },
			["Kream|shekzeer"] = { 4, 1, 55, 1120 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1427 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1427 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1432 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1390 },
			["Yezze|garalon"] = { 1, 4, -32, 1391 },
			["Cuckmycoocon|shekzeer"] = { 2, 2, 15, 6 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1305 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1305 },
			["Triplepizza|shekzeer"] = { 2, 2, 8, 5 },
			["Zok|shekzeer"] = { 3, 1, 14, 39 },
			["Froheostern|shekzeer"] = { 3, 0, 11, 157 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1427 },
			["Sugarbear|shekzeer"] = { 3, 0, 45, 156 },
			["Betix|shekzeer"] = { 0, 2, -10, 1247 },
			["Idontflinch|garalon"] = { 2, 0, 19, 1247 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 1247 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1390 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 1067 },
			["Cavitas|everlook"] = { 0, 1, -10, 1350 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1306 },
			["Xuen|everlook"] = { 0, 1, -9, 1247 },
		},
	},
}

