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
	built = 1796194716,
	builtText = "2026-12-02 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 39 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 39 },
			["Råe|nightslayer"] = { 3, 1, 7, 40 },
			["Gzlol|dreamscythe"] = { 1, 2, -14, 40 },
			["Ariiana|nightslayer"] = { 0, 1, -23, 40 },
			["Notwzbx|dreamscythe"] = { 0, 1, -9, 40 },
			["Swåcked|nightslayer"] = { 0, 1, 0, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 5, 0, 18, 85 },
			["Hotrae|nightslayer"] = { 5, 0, 15, 150 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 126 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 39 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 39 },
			["Råe|nightslayer"] = { 3, 1, 7, 40 },
			["Gzlol|dreamscythe"] = { 1, 2, -14, 40 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 94 },
			["Ariiana|nightslayer"] = { 0, 1, -23, 40 },
			["Notwzbx|dreamscythe"] = { 0, 1, -9, 40 },
			["Swåcked|nightslayer"] = { 0, 1, 0, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 85 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 150 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 239 },
			["Gzlol|dreamscythe"] = { 3, 8, -52, 40 },
			["Notwzbx|dreamscythe"] = { 4, 2, -6, 40 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 126 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 39 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 39 },
			["Råe|nightslayer"] = { 3, 1, 7, 40 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 94 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 319 },
			["Shaky|nightslayer"] = { 2, 0, 5, 318 },
			["Ariiana|nightslayer"] = { 0, 1, -23, 40 },
			["Swåcked|nightslayer"] = { 0, 1, 0, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 85 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 150 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 239 },
			["Gzlol|dreamscythe"] = { 3, 8, -52, 40 },
			["Notwzbx|dreamscythe"] = { 4, 2, -6, 40 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 126 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 39 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 39 },
			["Råe|nightslayer"] = { 3, 1, 7, 40 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 94 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 319 },
			["Shaky|nightslayer"] = { 2, 0, 5, 318 },
			["Ariiana|nightslayer"] = { 0, 1, -23, 40 },
			["Swåcked|nightslayer"] = { 0, 1, 0, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 85 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 150 },
			["Ryanin|dreamscythe"] = { 9, 7, -41, 239 },
			["Gzlol|dreamscythe"] = { 4, 8, -42, 40 },
			["Duudah|nightslayer"] = { 10, 0, 16, 792 },
			["Ariiana|nightslayer"] = { 8, 1, -14, 40 },
			["Swåcked|nightslayer"] = { 8, 1, 50, 40 },
			["Notwzbx|dreamscythe"] = { 5, 3, -21, 40 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1343 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 126 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 39 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 39 },
			["Råe|nightslayer"] = { 3, 1, 7, 40 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 94 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 319 },
			["Shaky|nightslayer"] = { 2, 0, 5, 318 },
		},
	},
}

