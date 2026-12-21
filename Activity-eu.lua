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
	built = 1797858020,
	builtText = "2026-12-21 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gavno|shekzeer"] = { 3, 0, 3, 702 },
			["ßonnießlue|shekzeer"] = { 2, 1, 2, 702 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 905 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 923 },
			["Santanå|shekzeer"] = { 11, 12, 163, 785 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 1006 },
			["Vezir|shekzeer"] = { 4, 12, -32, 1085 },
			["Kream|shekzeer"] = { 6, 7, 24, 826 },
			["Alesant|shekzeer"] = { 9, 2, 99, 1116 },
			["Ilir|everlook"] = { 5, 6, -34, 826 },
			["Synci|shekzeer"] = { 5, 6, -34, 999 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 962 },
			["Fünfgizelp|everlook"] = { 7, 3, 117, 1115 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 785 },
			["Premanchan|everlook"] = { 5, 5, 47, 1160 },
			["Zabir|everlook"] = { 5, 5, 22, 1160 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 979 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 982 },
			["Srtx|shekzeer"] = { 9, 0, 54, 972 },
			["Commitment|shekzeer"] = { 2, 6, -31, 907 },
			["Савона|flamegor"] = { 2, 6, -7, 1006 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 975 },
			["Eirh|shekzeer"] = { 4, 3, 75, 909 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 927 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 720 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 956 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 956 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 810 },
			["Backtobsns|norushen"] = { 6, 0, 142, 826 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 961 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1006 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 862 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1006 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 947 },
			["Ivonsa|garalon"] = { 3, 2, 1, 946 },
			["Rv|shekzeer"] = { 2, 3, 12, 871 },
			["Gavno|shekzeer"] = { 4, 0, 4, 702 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 1199 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 904 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 826 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 702 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1010 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 826 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 1232 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 844 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 998 },
			["Hapless|everlook"] = { 1, 1, 1, 1010 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 826 },
			["Набрудершафт|flamegor"] = { 0, 2, 0, 1263 },
			["Conservé|shekzeer"] = { 1, 0, 18, 1247 },
			["Cuñadita|garalon"] = { 0, 1, -3, 826 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 999 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 1221 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 1221 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 826 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 944 },
			["Чикинеса|flamegor"] = { 0, 1, 0, 1269 },
		},
	},
}

