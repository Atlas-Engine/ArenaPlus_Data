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
	built = 1797314314,
	builtText = "2026-12-15 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zvn|dreamscythe"] = { 9, 10, -20, 12 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 12 },
			["Psilocybé|nightslayer"] = { 11, 1, 43, 27 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 13 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 9, 0, 0, 49 },
			["Healtheory|dreamscythe"] = { 9, 0, 0, 48 },
			["Nashraketh|dreamscythe"] = { 9, 0, 0, 35 },
			["Windprocs|dreamscythe"] = { 9, 0, 0, 44 },
			["Ärk|dreamscythe"] = { 4, 0, 11, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zvn|dreamscythe"] = { 9, 10, -20, 12 },
			["Gzlol|dreamscythe"] = { 7, 9, -59, 111 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 12 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 27 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 108 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 117 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 111 },
			["Tycat|nightslayer"] = { 8, 1, 24, 118 },
			["Couchman|dreamscythe"] = { 2, 6, -42, 140 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 111 },
			["Mopz|nightslayer"] = { 2, 3, -2, 129 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 13 },
			["Arpx|nightslayer"] = { 2, 1, -18, 71 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 69 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 49 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 48 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 48 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 35 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 44 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 111 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 140 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 12 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 117 },
			["Tycat|nightslayer"] = { 15, 1, 49, 118 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 12 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 272 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 108 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 111 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 111 },
			["Mopz|nightslayer"] = { 2, 3, -2, 129 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 13 },
			["Arpx|nightslayer"] = { 2, 1, -18, 71 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 69 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 49 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 48 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 48 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 35 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 44 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 111 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 140 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 12 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 117 },
			["Tycat|nightslayer"] = { 15, 1, 49, 118 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 12 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 272 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 108 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 111 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 111 },
			["Mopz|nightslayer"] = { 2, 3, -2, 129 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 13 },
			["Arpx|nightslayer"] = { 2, 1, -18, 71 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 69 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 49 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 48 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 48 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 35 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 44 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 10, 14, -78, 111 },
			["Couchman|dreamscythe"] = { 8, 11, -27, 140 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 12 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 117 },
			["Quirkydomes|dreamscythe"] = { 8, 8, 41, 108 },
			["Tycat|nightslayer"] = { 15, 1, 49, 118 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 12 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 27 },
			["Grazmelkan|dreamscythe"] = { 6, 6, 13, 111 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 272 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 1337 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 111 },
			["Mopz|nightslayer"] = { 2, 3, -2, 129 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 13 },
			["Arpx|nightslayer"] = { 2, 1, -18, 71 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 69 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 1371 },
			["Triylz|nightslayer"] = { 0, 1, -22, 1371 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 49 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 48 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 48 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 35 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 44 },
		},
	},
}

