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
	built = 1797339513,
	builtText = "2026-12-15 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 14, -42, 354 },
			["Quirkydomes|dreamscythe"] = { 11, 14, -36, 351 },
			["Gzlol|dreamscythe"] = { 14, 10, 20, 351 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 344 },
			["Cresyda|dreamscythe"] = { 7, 0, 78, 351 },
			["Arpx|nightslayer"] = { 5, 0, 5, 349 },
			["Palapapa|nightslayer"] = { 5, 0, 23, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 351 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 354 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 351 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 409 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 432 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 432 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 447 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 351 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 691 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 344 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 366 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 537 },
			["Tycat|nightslayer"] = { 8, 1, 24, 538 },
			["Arpx|nightslayer"] = { 7, 1, -13, 349 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 346 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 531 },
			["Mopz|nightslayer"] = { 2, 3, -2, 549 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 433 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 469 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 468 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 468 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 455 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 464 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 351 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 354 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 351 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 409 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 432 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 537 },
			["Tycat|nightslayer"] = { 15, 1, 49, 538 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 432 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 447 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 351 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 691 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 344 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 366 },
			["Arpx|nightslayer"] = { 7, 1, -13, 349 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 346 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 531 },
			["Mopz|nightslayer"] = { 2, 3, -2, 549 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 433 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 469 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 468 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 468 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 455 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 464 },
		},
	},
}

