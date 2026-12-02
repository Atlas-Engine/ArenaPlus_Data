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
	built = 1796187519,
	builtText = "2026-12-01 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hotrae|nightslayer"] = { 5, 0, 15, 31 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hotrae|nightslayer"] = { 13, 3, 43, 31 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 119 },
			["Abreez|nightslayer"] = { 8, 3, 33, 100 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 100 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hotrae|nightslayer"] = { 13, 3, 43, 31 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 119 },
			["Abreez|nightslayer"] = { 8, 3, 33, 100 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 100 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 100 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 199 },
			["Shaky|nightslayer"] = { 2, 0, 5, 198 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hotrae|nightslayer"] = { 13, 3, 43, 31 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 119 },
			["Abreez|nightslayer"] = { 8, 3, 33, 100 },
			["Duudah|nightslayer"] = { 10, 0, 16, 672 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 100 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 100 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 199 },
			["Shaky|nightslayer"] = { 2, 0, 5, 198 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 13, -101, 119 },
			["Notwzbx|dreamscythe"] = { 16, 7, -32, 100 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 31 },
			["Gzlol|dreamscythe"] = { 4, 9, -50, 100 },
			["Abreez|nightslayer"] = { 8, 3, 33, 100 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 1233 },
			["Duudah|nightslayer"] = { 10, 0, 16, 672 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 1361 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 1234 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1223 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 1340 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 199 },
			["Shaky|nightslayer"] = { 2, 0, 5, 198 },
			["Cemog|nightslayer"] = { 0, 1, -10, 1361 },
			["Vism|nightslayer"] = { 0, 1, -10, 1361 },
		},
		[3] = {
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 1412 },
		},
	},
}

