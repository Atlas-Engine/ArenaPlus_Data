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
	built = 1797325113,
	builtText = "2026-12-15 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 114 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 111 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 111 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 111 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 104 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 126 },
			["Arpx|nightslayer"] = { 5, 0, 5, 109 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 169 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 19, -39, 111 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 114 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 111 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 192 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 192 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 207 },
			["Couchman|dreamscythe"] = { 5, 8, -26, 169 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 111 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 104 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 126 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 297 },
			["Tycat|nightslayer"] = { 8, 1, 24, 298 },
			["Arpx|nightslayer"] = { 7, 1, -13, 109 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 106 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 291 },
			["Mopz|nightslayer"] = { 2, 3, -2, 309 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 193 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 229 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 228 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 228 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 215 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 111 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 114 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 111 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 169 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 192 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 297 },
			["Tycat|nightslayer"] = { 15, 1, 49, 298 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 192 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 207 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 111 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 451 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 104 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 126 },
			["Arpx|nightslayer"] = { 7, 1, -13, 109 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 106 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 291 },
			["Mopz|nightslayer"] = { 2, 3, -2, 309 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 193 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 229 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 228 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 228 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 215 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 224 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 111 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 114 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 111 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 169 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 192 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 297 },
			["Tycat|nightslayer"] = { 15, 1, 49, 298 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 192 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 207 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 111 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 451 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 104 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 126 },
			["Arpx|nightslayer"] = { 7, 1, -13, 109 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 106 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 291 },
			["Mopz|nightslayer"] = { 2, 3, -2, 309 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 193 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 229 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 228 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 228 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 215 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 224 },
		},
	},
}

