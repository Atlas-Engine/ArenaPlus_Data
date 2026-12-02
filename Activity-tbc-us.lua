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
	built = 1796191118,
	builtText = "2026-12-02 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 5, 0, 18, 25 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 25 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 91 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 179 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 160 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 160 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 66 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 25 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 91 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 179 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 160 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 160 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 66 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 34 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 259 },
			["Shaky|nightslayer"] = { 2, 0, 5, 258 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 25 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 91 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 179 },
			["Gzlol|dreamscythe"] = { 2, 6, -38, 160 },
			["Notwzbx|dreamscythe"] = { 4, 1, 3, 160 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 66 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 34 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 259 },
			["Shaky|nightslayer"] = { 2, 0, 5, 258 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 13, -101, 179 },
			["Notwzbx|dreamscythe"] = { 16, 7, -32, 160 },
			["Abreez|nightslayer"] = { 13, 3, 51, 25 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 91 },
			["Gzlol|dreamscythe"] = { 4, 9, -50, 160 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 1293 },
			["Duudah|nightslayer"] = { 10, 0, 16, 732 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 1421 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 1294 },
			["Dillytree|dreamscythe"] = { 3, 4, 16, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1283 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 66 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 259 },
			["Shaky|nightslayer"] = { 2, 0, 5, 258 },
			["Cemog|nightslayer"] = { 0, 1, -10, 1421 },
			["Vism|nightslayer"] = { 0, 1, -10, 1421 },
		},
	},
}

