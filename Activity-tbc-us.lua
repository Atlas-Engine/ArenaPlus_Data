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
	built = 1797317914,
	builtText = "2026-12-15 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 3, 2, 16, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zvn|dreamscythe"] = { 9, 10, -20, 72 },
			["Gzlol|dreamscythe"] = { 7, 9, -59, 171 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 72 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 87 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 168 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 171 },
			["Tycat|nightslayer"] = { 8, 1, 24, 178 },
			["Couchman|dreamscythe"] = { 3, 2, 16, 49 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 171 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 73 },
			["Arpx|nightslayer"] = { 2, 1, -18, 131 },
			["Fannypacker|nightslayer"] = { 3, 0, 16, 177 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 129 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 109 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 108 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 108 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 95 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 11, 13, -11, 49 },
			["Gzlol|dreamscythe"] = { 10, 14, -78, 171 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 72 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 72 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 87 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 332 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 168 },
			["Fannypacker|nightslayer"] = { 8, 1, 24, 177 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 171 },
			["Tycat|nightslayer"] = { 8, 1, 24, 178 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 171 },
			["Mopz|nightslayer"] = { 2, 3, -2, 189 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 73 },
			["Arpx|nightslayer"] = { 2, 1, -18, 131 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 129 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 109 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 108 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 108 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 95 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 11, 13, -11, 49 },
			["Gzlol|dreamscythe"] = { 10, 14, -78, 171 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 72 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 177 },
			["Tycat|nightslayer"] = { 15, 1, 49, 178 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 72 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 87 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 332 },
			["Quirkydomes|dreamscythe"] = { 6, 4, 35, 168 },
			["Grazmelkan|dreamscythe"] = { 5, 4, 16, 171 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 171 },
			["Mopz|nightslayer"] = { 2, 3, -2, 189 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 73 },
			["Arpx|nightslayer"] = { 2, 1, -18, 131 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 129 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 109 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 108 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 108 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 95 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 11, 13, -11, 49 },
			["Gzlol|dreamscythe"] = { 10, 14, -78, 171 },
			["Zvn|dreamscythe"] = { 9, 10, -20, 72 },
			["Fannypacker|nightslayer"] = { 15, 1, 49, 177 },
			["Quirkydomes|dreamscythe"] = { 8, 8, 41, 168 },
			["Tycat|nightslayer"] = { 15, 1, 49, 178 },
			["Magicb|dreamscythe"] = { 6, 9, -9, 72 },
			["Psilocybé|nightslayer"] = { 13, 2, 25, 87 },
			["Grazmelkan|dreamscythe"] = { 6, 6, 13, 171 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 332 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 1397 },
			["Lizzygrey|nightslayer"] = { 2, 3, -2, 171 },
			["Mopz|nightslayer"] = { 2, 3, -2, 189 },
			["Smeld|dreamscythe"] = { 3, 1, 4, 73 },
			["Arpx|nightslayer"] = { 2, 1, -18, 131 },
			["Palapapa|nightslayer"] = { 2, 1, -14, 129 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 1431 },
			["Triylz|nightslayer"] = { 0, 1, -22, 1431 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 0, 0, 109 },
			["Ärk|dreamscythe"] = { 11, 0, 26, 108 },
			["Healtheory|dreamscythe"] = { 11, 0, 0, 108 },
			["Nashraketh|dreamscythe"] = { 11, 0, 0, 95 },
			["Windprocs|dreamscythe"] = { 11, 0, 0, 104 },
		},
	},
}

