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
	built = 1797343114,
	builtText = "2026-12-15 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 19, -39, 411 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 414 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 411 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 492 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 492 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 507 },
			["Couchman|dreamscythe"] = { 5, 8, -26, 469 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 411 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 404 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 426 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 597 },
			["Tycat|nightslayer"] = { 8, 1, 24, 598 },
			["Arpx|nightslayer"] = { 7, 1, -13, 409 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 406 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 591 },
			["Mopz|nightslayer"] = { 2, 3, -2, 609 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 493 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 529 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 528 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 528 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 515 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 524 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 411 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 414 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 411 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 469 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 492 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 597 },
			["Tycat|nightslayer"] = { 15, 1, 49, 598 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 492 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 507 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 411 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 752 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 404 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 426 },
			["Arpx|nightslayer"] = { 7, 1, -13, 409 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 406 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 591 },
			["Mopz|nightslayer"] = { 2, 3, -2, 609 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 493 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 529 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 528 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 528 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 515 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 524 },
		},
	},
}

