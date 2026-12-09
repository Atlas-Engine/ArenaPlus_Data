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
	built = 1796781515,
	builtText = "2026-12-08 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 51 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 51 },
			["Morepower|nightslayer"] = { 1, 0, 8, 51 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 51 },
			["Yodead|nightslayer"] = { 1, 0, 5, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 51 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 51 },
			["Morepower|nightslayer"] = { 1, 0, 8, 51 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 51 },
			["Yodead|nightslayer"] = { 1, 0, 5, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 51 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 51 },
			["Morepower|nightslayer"] = { 1, 0, 8, 51 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 51 },
			["Yodead|nightslayer"] = { 1, 0, 5, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 1, 19, 51 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 51 },
			["Morepower|nightslayer"] = { 1, 0, 8, 51 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 51 },
			["Yodead|nightslayer"] = { 1, 0, 5, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 31, 7, 188, 51 },
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 1098 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 1098 },
			["Yodead|nightslayer"] = { 13, 3, 88, 51 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 1138 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 1060 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 1238 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 1000 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 1000 },
			["Ðade|nightslayer"] = { 5, 6, -27, 1000 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 1130 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 1297 },
			["Triyl|nightslayer"] = { 5, 3, 0, 1303 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 1341 },
			["Mopz|nightslayer"] = { 5, 2, 14, 1335 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 51 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 1326 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 1165 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 1243 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 1244 },
			["Willinek|nightslayer"] = { 5, 1, 36, 1306 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 1112 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 1407 },
			["Morepower|nightslayer"] = { 1, 0, 8, 51 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 51 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 1315 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 1180 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 1316 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 1180 },
		},
	},
}

