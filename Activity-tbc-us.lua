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
	built = 1797321513,
	builtText = "2026-12-15 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 54 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 51 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 51 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 44 },
			["Cresyda|dreamscythe"] = { 7, 0, 78, 51 },
			["Arpx|nightslayer"] = { 5, 0, 5, 49 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 54 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 51 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 51 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 132 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 132 },
			["Psilocybé|nightslayer"] = { 11, 1, 43, 147 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 51 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 44 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 66 },
			["Arpx|nightslayer"] = { 5, 0, 5, 49 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 109 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 46 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 133 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 9, 0, 0, 169 },
			["Healtheory|dreamscythe"] = { 9, 0, 0, 168 },
			["Nashraketh|dreamscythe"] = { 9, 0, 0, 155 },
			["Windprocs|dreamscythe"] = { 9, 0, 0, 164 },
			["Ärk|dreamscythe"] = { 4, 0, 11, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 19, -39, 51 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 54 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 51 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 132 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 132 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 147 },
			["Couchman|dreamscythe"] = { 5, 8, -26, 109 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 51 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 44 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 66 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 237 },
			["Tycat|nightslayer"] = { 8, 1, 24, 238 },
			["Arpx|nightslayer"] = { 7, 1, -13, 49 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 46 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 231 },
			["Mopz|nightslayer"] = { 2, 3, -2, 249 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 133 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 169 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 168 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 168 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 155 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 51 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 54 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 51 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 109 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 132 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 237 },
			["Tycat|nightslayer"] = { 15, 1, 49, 238 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 132 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 147 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 51 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 391 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 44 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 66 },
			["Arpx|nightslayer"] = { 7, 1, -13, 49 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 46 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 231 },
			["Mopz|nightslayer"] = { 2, 3, -2, 249 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 133 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 169 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 168 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 168 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 155 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 51 },
			["Quirkydomes|dreamscythe"] = { 18, 20, 3, 51 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 54 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 109 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 132 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 237 },
			["Tycat|nightslayer"] = { 15, 1, 49, 238 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 132 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 147 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 51 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 391 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 44 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 66 },
			["Arpx|nightslayer"] = { 7, 1, -13, 49 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 46 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 231 },
			["Mopz|nightslayer"] = { 2, 3, -2, 249 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 133 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 169 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 168 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 168 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 155 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 164 },
		},
	},
}

