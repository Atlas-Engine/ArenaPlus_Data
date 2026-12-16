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
	built = 1797386312,
	builtText = "2026-12-15 08:58 PM",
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
			["Gzlol|dreamscythe"] = { 21, 19, -39, 1131 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 1134 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 1131 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 1212 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 1212 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 1227 },
			["Couchman|dreamscythe"] = { 5, 8, -26, 1189 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 1131 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 1124 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 1146 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 1317 },
			["Tycat|nightslayer"] = { 8, 1, 24, 1318 },
			["Arpx|nightslayer"] = { 7, 1, -13, 1128 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 1126 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 1311 },
			["Mopz|nightslayer"] = { 2, 3, -2, 1329 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 1213 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 1249 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 1248 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 1248 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 1235 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 1244 },
		},
	},
}

