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
	built = 1796795913,
	builtText = "2026-12-09 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 291 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 291 },
			["Morepower|nightslayer"] = { 1, 0, 8, 291 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 291 },
			["Yodead|nightslayer"] = { 1, 0, 5, 291 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 291 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 291 },
			["Morepower|nightslayer"] = { 1, 0, 8, 291 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 291 },
			["Yodead|nightslayer"] = { 1, 0, 5, 291 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 29, 7, 175, 291 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 1338 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 1338 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 1378 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 1300 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 1240 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 1240 },
			["Ðade|nightslayer"] = { 5, 6, -27, 1240 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 1370 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 291 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 1405 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 1352 },
			["Morepower|nightslayer"] = { 1, 0, 8, 291 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 291 },
			["Yodead|nightslayer"] = { 1, 0, 5, 291 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 1420 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 1420 },
		},
	},
}

