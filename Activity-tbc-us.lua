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
	built = 1797310714,
	builtText = "2026-12-14 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 9, -59, 51 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 48 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 51 },
			["Tycat|nightslayer"] = { 8, 1, 24, 58 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 51 },
			["Fannypacker|nightslayer"] = { 3, 0, 16, 57 },
			["Psilocybé|nightslayer"] = { 2, 1, -18, 51 },
		},
		[3] = {
			["Ärk|dreamscythe"] = { 7, 0, 15, 51 },
			["Analitic|dreamscythe"] = { 2, 0, 0, 51 },
			["Healtheory|dreamscythe"] = { 2, 0, 0, 51 },
			["Nashraketh|dreamscythe"] = { 2, 0, 0, 51 },
			["Windprocs|dreamscythe"] = { 2, 0, 0, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 9, -59, 51 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 48 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 57 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 51 },
			["Tycat|nightslayer"] = { 8, 1, 24, 58 },
			["Couchman|dreamscythe"] = { 2, 6, -42, 80 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 51 },
			["Mopz|nightslayer"] = { 2, 3, -2, 69 },
			["Psilocybé|nightslayer"] = { 2, 1, -18, 51 },
		},
		[3] = {
			["Ärk|dreamscythe"] = { 7, 0, 15, 51 },
			["Analitic|dreamscythe"] = { 2, 0, 0, 51 },
			["Healtheory|dreamscythe"] = { 2, 0, 0, 51 },
			["Nashraketh|dreamscythe"] = { 2, 0, 0, 51 },
			["Windprocs|dreamscythe"] = { 2, 0, 0, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 51 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 80 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 57 },
			["Tycat|nightslayer"] = { 15, 1, 49, 58 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 212 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 48 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 51 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 51 },
			["Mopz|nightslayer"] = { 2, 3, -2, 69 },
			["Psilocybé|nightslayer"] = { 2, 1, -18, 51 },
		},
		[3] = {
			["Ärk|dreamscythe"] = { 7, 0, 15, 51 },
			["Analitic|dreamscythe"] = { 2, 0, 0, 51 },
			["Healtheory|dreamscythe"] = { 2, 0, 0, 51 },
			["Nashraketh|dreamscythe"] = { 2, 0, 0, 51 },
			["Windprocs|dreamscythe"] = { 2, 0, 0, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 51 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 80 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 57 },
			["Tycat|nightslayer"] = { 15, 1, 49, 58 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 212 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 48 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 51 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 51 },
			["Mopz|nightslayer"] = { 2, 3, -2, 69 },
			["Psilocybé|nightslayer"] = { 2, 1, -18, 51 },
		},
		[3] = {
			["Ärk|dreamscythe"] = { 7, 0, 15, 51 },
			["Analitic|dreamscythe"] = { 2, 0, 0, 51 },
			["Healtheory|dreamscythe"] = { 2, 0, 0, 51 },
			["Nashraketh|dreamscythe"] = { 2, 0, 0, 51 },
			["Windprocs|dreamscythe"] = { 2, 0, 0, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 51 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 80 },
			["Grazmelkan|dreamscythe"] = { 11, 6, 47, 51 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 57 },
			["Quirkydomes|dreamscythe"] = { 8, 8, 41, 48 },
			["Tycat|nightslayer"] = { 15, 1, 49, 58 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 212 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 1277 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 51 },
			["Mopz|nightslayer"] = { 2, 3, -2, 69 },
			["Psilocybé|nightslayer"] = { 2, 1, -18, 51 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 1311 },
			["Triylz|nightslayer"] = { 0, 1, -22, 1311 },
		},
		[3] = {
			["Ärk|dreamscythe"] = { 7, 0, 15, 51 },
			["Analitic|dreamscythe"] = { 2, 0, 0, 51 },
			["Healtheory|dreamscythe"] = { 2, 0, 0, 51 },
			["Nashraketh|dreamscythe"] = { 2, 0, 0, 51 },
			["Windprocs|dreamscythe"] = { 2, 0, 0, 51 },
		},
	},
}

