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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1797397112,
	builtText = "2026-12-15 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 1314 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 1311 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 1311 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 1392 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 1392 },
			["Psilocybé|nightslayer"] = { 11, 1, 43, 1407 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 1311 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 1304 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 1326 },
			["Arpx|nightslayer"] = { 5, 0, 5, 1308 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 1369 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 1306 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 1393 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 9, 0, 0, 1429 },
			["Healtheory|dreamscythe"] = { 9, 0, 0, 1428 },
			["Nashraketh|dreamscythe"] = { 9, 0, 0, 1415 },
			["Windprocs|dreamscythe"] = { 9, 0, 0, 1424 },
			["Ärk|dreamscythe"] = { 4, 0, 11, 1428 },
		},
	},
}

