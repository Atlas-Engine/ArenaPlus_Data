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
	built = 1796180316,
	builtText = "2026-12-01 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kdawgr|nightslayer"] = { 2, 0, 5, 79 },
			["Shaky|nightslayer"] = { 2, 0, 5, 78 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kdawgr|nightslayer"] = { 2, 0, 5, 79 },
			["Shaky|nightslayer"] = { 2, 0, 5, 78 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 10, 0, 16, 552 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 79 },
			["Shaky|nightslayer"] = { 2, 0, 5, 78 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 17, 9, -91, 1019 },
			["Duudah|nightslayer"] = { 16, 4, -13, 552 },
			["Notwzbx|dreamscythe"] = { 13, 7, -35, 1061 },
			["Gzlol|dreamscythe"] = { 9, 5, -2, 1061 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 1113 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 1241 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 1405 },
			["Mopz|nightslayer"] = { 8, 2, 35, 1395 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 1114 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1103 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 1220 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 79 },
			["Shaky|nightslayer"] = { 2, 0, 5, 78 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 1421 },
			["Cemog|nightslayer"] = { 0, 1, -10, 1241 },
			["Vism|nightslayer"] = { 0, 1, -10, 1241 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 1373 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 1373 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 1372 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 1292 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 1369 },
		},
	},
}

