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
	built = 1796183913,
	builtText = "2026-12-01 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 7, -41, 59 },
			["Abreez|nightslayer"] = { 8, 3, 33, 40 },
			["Hotrae|nightslayer"] = { 8, 3, 28, 40 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 40 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 7, -41, 59 },
			["Abreez|nightslayer"] = { 8, 3, 33, 40 },
			["Hotrae|nightslayer"] = { 8, 3, 28, 40 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 40 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 40 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 138 },
			["Shaky|nightslayer"] = { 2, 0, 5, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 7, -41, 59 },
			["Abreez|nightslayer"] = { 8, 3, 33, 40 },
			["Hotrae|nightslayer"] = { 8, 3, 28, 40 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 40 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 40 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 138 },
			["Shaky|nightslayer"] = { 2, 0, 5, 138 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 7, -41, 59 },
			["Abreez|nightslayer"] = { 8, 3, 33, 40 },
			["Hotrae|nightslayer"] = { 8, 3, 28, 40 },
			["Duudah|nightslayer"] = { 10, 0, 16, 612 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 40 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 40 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 138 },
			["Shaky|nightslayer"] = { 2, 0, 5, 138 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 13, -101, 59 },
			["Notwzbx|dreamscythe"] = { 16, 7, -32, 40 },
			["Duudah|nightslayer"] = { 14, 3, -5, 612 },
			["Gzlol|dreamscythe"] = { 4, 9, -50, 40 },
			["Abreez|nightslayer"] = { 8, 3, 33, 40 },
			["Hotrae|nightslayer"] = { 8, 3, 28, 40 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 1173 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 1301 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 1174 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1163 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 1280 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 138 },
			["Shaky|nightslayer"] = { 2, 0, 5, 138 },
			["Cemog|nightslayer"] = { 0, 1, -10, 1301 },
			["Vism|nightslayer"] = { 0, 1, -10, 1301 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 5, 1, 0, 1433 },
			["Ärk|dreamscythe"] = { 5, 1, 6, 1433 },
			["Healtheory|dreamscythe"] = { 5, 1, 1, 1432 },
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 1352 },
			["Windprocs|dreamscythe"] = { 5, 1, 1, 1429 },
		},
	},
}

