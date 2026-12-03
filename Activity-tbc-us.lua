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
	built = 1796270318,
	builtText = "2026-12-02 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 5, 2, 18, 40 },
			["Gzlol|dreamscythe"] = { 5, 2, 2, 40 },
			["Moosedeuce|dreamscythe"] = { 2, 0, 17, 40 },
			["Oracklol|dreamscythe"] = { 2, 0, 10, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 5, 2, 18, 40 },
			["Gzlol|dreamscythe"] = { 5, 2, 2, 40 },
			["Moosedeuce|dreamscythe"] = { 2, 0, 17, 40 },
			["Oracklol|dreamscythe"] = { 2, 0, 10, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 5, 2, 18, 40 },
			["Gzlol|dreamscythe"] = { 5, 2, 2, 40 },
			["Moosedeuce|dreamscythe"] = { 2, 0, 17, 40 },
			["Oracklol|dreamscythe"] = { 2, 0, 10, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dillytree|dreamscythe"] = { 5, 2, 18, 40 },
			["Gzlol|dreamscythe"] = { 5, 2, 2, 40 },
			["Moosedeuce|dreamscythe"] = { 2, 0, 17, 40 },
			["Oracklol|dreamscythe"] = { 2, 0, 10, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 6, 4, -12, 40 },
			["Dillytree|dreamscythe"] = { 6, 3, 20, 40 },
			["Abreez|nightslayer"] = { 5, 0, 18, 1345 },
			["Hotrae|nightslayer"] = { 5, 0, 15, 1411 },
			["Faeriejane|nightslayer"] = { 3, 1, 4, 1386 },
			["Grazmelkan|dreamscythe"] = { 4, 0, 35, 1299 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 34, 1299 },
			["Råe|nightslayer"] = { 3, 1, 7, 1300 },
			["Ariiana|nightslayer"] = { 2, 1, -23, 1255 },
			["Swåcked|nightslayer"] = { 2, 1, 10, 1254 },
			["Moosedeuce|dreamscythe"] = { 2, 0, 17, 40 },
			["Oracklol|dreamscythe"] = { 2, 0, 10, 40 },
			["Notwzbx|dreamscythe"] = { 0, 1, -9, 1300 },
		},
	},
}

