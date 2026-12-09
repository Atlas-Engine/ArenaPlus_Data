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
	built = 1796777914,
	builtText = "2026-12-08 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 16, 15, -65, 1038 },
			["Quirkydomes|dreamscythe"] = { 16, 15, -67, 1038 },
			["Gzlol|dreamscythe"] = { 24, 6, 169, 940 },
			["Ryanin|dreamscythe"] = { 14, 1, 60, 1078 },
			["Yodead|nightslayer"] = { 12, 3, 83, 1178 },
			["Couchman|dreamscythe"] = { 8, 5, 67, 1000 },
			["Palapapa|nightslayer"] = { 10, 3, 32, 1178 },
			["Oxwm|dreamscythe"] = { 9, 3, 12, 940 },
			["Tsoding|dreamscythe"] = { 9, 3, 54, 940 },
			["Ðade|nightslayer"] = { 5, 6, -27, 940 },
			["Thundersháft|nightslayer"] = { 5, 5, 4, 1070 },
			["Kohhan|nightslayer"] = { 6, 3, 2, 1237 },
			["Triyl|nightslayer"] = { 6, 3, 2, 1243 },
			["Lizzygrey|nightslayer"] = { 5, 2, 14, 1281 },
			["Mopz|nightslayer"] = { 5, 2, 14, 1275 },
			["Duranabolol|nightslayer"] = { 5, 1, -7, 1266 },
			["Floridaboy|nightslayer"] = { 3, 3, -4, 1105 },
			["Shigekazu|nightslayer"] = { 1, 5, -64, 1183 },
			["Wílleh|nightslayer"] = { 1, 5, -64, 1184 },
			["Willinek|nightslayer"] = { 5, 1, 36, 1246 },
			["Floridachico|nightslayer"] = { 3, 2, 15, 1052 },
			["Gnaw|nightslayer"] = { 2, 0, 0, 1347 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 10, 0, 52, 1255 },
			["Quirkydomes|dreamscythe"] = { 10, 0, 52, 1120 },
			["Spicyarmpits|dreamscythe"] = { 9, 1, 28, 1256 },
			["Wzb|dreamscythe"] = { 10, 0, 0, 1120 },
		},
	},
}

