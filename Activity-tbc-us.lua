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
	built = 1797350313,
	builtText = "2026-12-15 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 19, -39, 531 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 534 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 531 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 612 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 612 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 627 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 531 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 524 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 546 },
			["Tycat|nightslayer"] = { 8, 1, 24, 718 },
			["Arpx|nightslayer"] = { 7, 1, -13, 529 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 526 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 589 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 711 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 613 },
			["Fannypacker|nightslayer"] = { 3, 0, 16, 717 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 649 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 648 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 648 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 635 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 644 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 24, -58, 531 },
			["Grazmelkan|dreamscythe"] = { 17, 18, -26, 534 },
			["Quirkydomes|dreamscythe"] = { 17, 18, -1, 531 },
			["Couchman|dreamscythe"] = { 11, 13, -11, 589 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 612 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 717 },
			["Tycat|nightslayer"] = { 15, 1, 49, 718 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 612 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 627 },
			["Cresyda|dreamscythe"] = { 7, 3, 78, 531 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 871 },
			["Erestala|dreamscythe"] = { 6, 4, 27, 524 },
			["Swackedx|dreamscythe"] = { 7, 3, -15, 546 },
			["Arpx|nightslayer"] = { 7, 1, -13, 529 },
			["Palapapa|nightslayer"] = { 7, 1, 9, 526 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 711 },
			["Mopz|nightslayer"] = { 2, 3, -2, 729 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 613 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 649 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 648 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 648 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 635 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 644 },
		},
	},
}

