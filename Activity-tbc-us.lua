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
	built = 1796799513,
	builtText = "2026-12-09 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 58 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 106 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 58 },
			["Gzlol|dreamscythe"] = { 7, 1, 19, 351 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 351 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 106 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 72 },
			["Morepower|nightslayer"] = { 1, 0, 8, 351 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 351 },
			["Yodead|nightslayer"] = { 1, 0, 5, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 6, -38, 58 },
			["Gzlol|dreamscythe"] = { 7, 1, 19, 351 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 351 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 106 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 72 },
			["Morepower|nightslayer"] = { 1, 0, 8, 351 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 351 },
			["Yodead|nightslayer"] = { 1, 0, 5, 351 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 65, 351 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 1360 },
			["Grazmelkan|dreamscythe"] = { 6, 7, -32, 1398 },
			["Quirkydomes|dreamscythe"] = { 6, 7, -33, 1398 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 1300 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 1300 },
			["Duudah|nightslayer"] = { 4, 6, -38, 58 },
			["Thundersháft|nightslayer"] = { 3, 4, -9, 1430 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 351 },
			["Ðade|nightslayer"] = { 3, 3, 2, 1300 },
			["Cutelilgirl|dreamscythe"] = { 5, 0, 10, 106 },
			["Ryanin|dreamscythe"] = { 4, 1, 6, 1438 },
			["Swackedx|dreamscythe"] = { 5, 0, 0, 72 },
			["Floridachico|nightslayer"] = { 2, 1, 11, 1412 },
			["Morepower|nightslayer"] = { 1, 0, 8, 351 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 351 },
			["Yodead|nightslayer"] = { 1, 0, 5, 351 },
		},
	},
}

