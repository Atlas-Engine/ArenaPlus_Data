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
	built = 1796176718,
	builtText = "2026-12-01 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kdawgr|nightslayer"] = { 2, 0, 5, 19 },
			["Shaky|nightslayer"] = { 2, 0, 5, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kdawgr|nightslayer"] = { 2, 0, 5, 19 },
			["Shaky|nightslayer"] = { 2, 0, 5, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kdawgr|nightslayer"] = { 2, 0, 5, 19 },
			["Shaky|nightslayer"] = { 2, 0, 5, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 10, 0, 16, 492 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 19 },
			["Shaky|nightslayer"] = { 2, 0, 5, 18 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 23, 9, -72, 959 },
			["Duudah|nightslayer"] = { 16, 4, -13, 492 },
			["Notwzbx|dreamscythe"] = { 13, 7, -35, 1001 },
			["Gzlol|dreamscythe"] = { 9, 5, -2, 1001 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 1053 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 1181 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 1345 },
			["Mopz|nightslayer"] = { 8, 2, 35, 1335 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 1054 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1043 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 1160 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 19 },
			["Ploh|nightslayer"] = { 1, 1, 13, 1383 },
			["Shaky|nightslayer"] = { 2, 0, 5, 18 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 1361 },
			["Cemog|nightslayer"] = { 0, 1, -10, 1181 },
			["Vism|nightslayer"] = { 0, 1, -10, 1181 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 1313 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 1313 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 1313 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 1232 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 1309 },
		},
	},
}

