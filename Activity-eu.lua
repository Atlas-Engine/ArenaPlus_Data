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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797865221,
	builtText = "2026-12-21 10:00 AM",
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
			["Mythrugun|garalon"] = { 8, 16, -26, 1025 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1043 },
			["Santanå|shekzeer"] = { 11, 12, 163, 905 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 1126 },
			["Vezir|shekzeer"] = { 4, 12, -32, 1205 },
			["Kream|shekzeer"] = { 6, 7, 24, 946 },
			["Ilir|everlook"] = { 5, 6, -34, 946 },
			["Synci|shekzeer"] = { 5, 6, -34, 1119 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1082 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 905 },
			["Premanchan|everlook"] = { 5, 5, 47, 1280 },
			["Zabir|everlook"] = { 5, 5, 22, 1280 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1099 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1102 },
			["Srtx|shekzeer"] = { 9, 0, 54, 1092 },
			["Alesant|shekzeer"] = { 6, 2, 74, 1236 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1027 },
			["Савона|flamegor"] = { 2, 6, -7, 1126 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1095 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1029 },
			["Fünfgizelp|everlook"] = { 5, 2, 94, 1235 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1047 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 840 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1076 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1076 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 930 },
			["Backtobsns|norushen"] = { 6, 0, 142, 946 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1081 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1126 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 982 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1126 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1067 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1066 },
			["Rv|shekzeer"] = { 2, 3, 12, 991 },
			["Gavno|shekzeer"] = { 4, 0, 4, 822 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 1319 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1024 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 946 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 822 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1130 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 946 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 1352 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 964 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1118 },
			["Hapless|everlook"] = { 1, 1, 1, 1130 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 946 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 1383 },
			["Conservé|shekzeer"] = { 1, 0, 18, 1367 },
			["Cuñadita|garalon"] = { 0, 1, -3, 946 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1119 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 1341 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 1341 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 946 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1064 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 1389 },
		},
	},
}

