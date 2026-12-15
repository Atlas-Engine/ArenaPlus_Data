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
	built = 1797332313,
	builtText = "2026-12-15 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 234 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 231 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 231 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 312 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 312 },
			["Psilocybé|nightslayer"] = { 11, 1, 43, 327 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 231 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 224 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 246 },
			["Arpx|nightslayer"] = { 5, 0, 5, 229 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 289 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 226 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 313 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 9, 0, 0, 349 },
			["Healtheory|dreamscythe"] = { 9, 0, 0, 348 },
			["Nashraketh|dreamscythe"] = { 9, 0, 0, 335 },
			["Windprocs|dreamscythe"] = { 9, 0, 0, 344 },
			["Ärk|dreamscythe"] = { 4, 0, 11, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 231 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 234 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 231 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 289 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 312 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 417 },
			["Tycat|nightslayer"] = { 15, 1, 49, 418 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 312 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 327 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 231 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 571 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 224 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 246 },
			["Arpx|nightslayer"] = { 7, 1, -13, 229 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 226 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 411 },
			["Mopz|nightslayer"] = { 2, 3, -2, 429 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 313 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 349 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 348 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 348 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 335 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 344 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 231 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 234 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 231 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 289 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 312 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 417 },
			["Tycat|nightslayer"] = { 15, 1, 49, 418 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 312 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 327 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 231 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 571 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 224 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 246 },
			["Arpx|nightslayer"] = { 7, 1, -13, 229 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 226 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 411 },
			["Mopz|nightslayer"] = { 2, 3, -2, 429 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 313 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 349 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 348 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 348 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 335 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 344 },
		},
	},
}

