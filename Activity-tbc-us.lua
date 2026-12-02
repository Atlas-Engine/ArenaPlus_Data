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
	built = 1796198317,
	builtText = "2026-12-02 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 2, 0, 0, 54 },
			["Swåcked|nightslayer"] = { 2, 0, 10, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 5, 0, 18, 145 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 99 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 99 },
			["Råe|nightslayer"] = { 3, 1, 7, 100 },
			["Ariiana|nightslayer"] = { 2, 1, -23, 54 },
			["Gzlol|dreamscythe"] = { 1, 2, -14, 100 },
			["Swåcked|nightslayer"] = { 2, 1, 10, 54 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 154 },
			["Notwzbx|dreamscythe"] = { 0, 1, -9, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 145 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 211 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 299 },
			["Gzlol|dreamscythe"] = { 3, 8, -52, 100 },
			["Notwzbx|dreamscythe"] = { 4, 2, -6, 100 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 186 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 99 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 99 },
			["Råe|nightslayer"] = { 3, 1, 7, 100 },
			["Ariiana|nightslayer"] = { 2, 1, -23, 54 },
			["Swåcked|nightslayer"] = { 2, 1, 10, 54 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 154 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 145 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 211 },
			["Ryanin|dreamscythe"] = { 6, 7, -41, 299 },
			["Gzlol|dreamscythe"] = { 3, 8, -52, 100 },
			["Notwzbx|dreamscythe"] = { 4, 2, -6, 100 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 186 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 99 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 99 },
			["Råe|nightslayer"] = { 3, 1, 7, 100 },
			["Ariiana|nightslayer"] = { 2, 1, -23, 54 },
			["Swåcked|nightslayer"] = { 2, 1, 10, 54 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 154 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 379 },
			["Shaky|nightslayer"] = { 2, 0, 5, 378 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Abreez|nightslayer"] = { 13, 3, 51, 145 },
			["Hotrae|nightslayer"] = { 13, 3, 43, 211 },
			["Ryanin|dreamscythe"] = { 9, 7, -41, 299 },
			["Gzlol|dreamscythe"] = { 4, 8, -42, 100 },
			["Ariiana|nightslayer"] = { 10, 1, -14, 54 },
			["Swåcked|nightslayer"] = { 10, 1, 60, 54 },
			["Duudah|nightslayer"] = { 10, 0, 16, 852 },
			["Notwzbx|dreamscythe"] = { 5, 3, -21, 100 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 1403 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 186 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 99 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 99 },
			["Råe|nightslayer"] = { 3, 1, 7, 100 },
			["Dillytree|dreamscythe"] = { 1, 1, 2, 154 },
			["Kdawgr|nightslayer"] = { 2, 0, 5, 379 },
			["Shaky|nightslayer"] = { 2, 0, 5, 378 },
		},
	},
}

