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
	built = 1797346711,
	builtText = "2026-12-15 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 19, -39, 471 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 474 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 471 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 552 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 552 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 567 },
			["Couchman|dreamscythe"] = { 5, 8, -26, 529 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 471 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 464 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 486 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 657 },
			["Tycat|nightslayer"] = { 8, 1, 24, 658 },
			["Arpx|nightslayer"] = { 7, 1, -13, 468 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 466 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 651 },
			["Mopz|nightslayer"] = { 2, 3, -2, 669 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 553 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 589 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 588 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 588 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 575 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 584 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 471 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 474 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 471 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 529 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 552 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 657 },
			["Tycat|nightslayer"] = { 15, 1, 49, 658 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 552 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 567 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 471 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 811 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 464 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 486 },
			["Arpx|nightslayer"] = { 7, 1, -13, 468 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 466 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 651 },
			["Mopz|nightslayer"] = { 2, 3, -2, 669 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 553 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 589 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 588 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 588 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 575 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 584 },
		},
	},
}

