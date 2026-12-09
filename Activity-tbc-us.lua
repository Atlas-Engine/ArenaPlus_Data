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
	built = 1796792312,
	builtText = "2026-12-08 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 231 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 231 },
			["Morepower|nightslayer"] = { 1, 0, 8, 231 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 231 },
			["Yodead|nightslayer"] = { 1, 0, 5, 231 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 231 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 231 },
			["Morepower|nightslayer"] = { 1, 0, 8, 231 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 231 },
			["Yodead|nightslayer"] = { 1, 0, 5, 231 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 29, 7, 175, 231 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 1278 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 1278 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 1318 },
			["Yodead|nightslayer"] = { 11, 3, 82, 231 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 1240 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 1417 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 1180 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 1180 },
			["Ðade|nightslayer"] = { 5, 6, -27, 1180 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 1310 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 231 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 1345 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 1423 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 1424 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 1292 },
			["Morepower|nightslayer"] = { 1, 0, 8, 231 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 231 },
		},
		[3] = {
			["Wzb|dreamscythe"] = { 4, 0, 0, 1360 },
			["Quirkydomes|dreamscythe"] = { 3, 0, 10, 1360 },
		},
	},
}

