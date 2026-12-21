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
	built = 1797868824,
	builtText = "2026-12-21 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 1085 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1103 },
			["Santanå|shekzeer"] = { 11, 12, 163, 965 },
			["Rodnichek|shekzeer"] = { 5, 15, 5, 1186 },
			["Vezir|shekzeer"] = { 4, 12, -32, 1265 },
			["Kream|shekzeer"] = { 6, 7, 24, 1006 },
			["Ilir|everlook"] = { 5, 6, -34, 1006 },
			["Synci|shekzeer"] = { 5, 6, -34, 1179 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1142 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 965 },
			["Premanchan|everlook"] = { 5, 5, 47, 1340 },
			["Zabir|everlook"] = { 5, 5, 22, 1340 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1159 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1162 },
			["Srtx|shekzeer"] = { 9, 0, 54, 1152 },
			["Alesant|shekzeer"] = { 6, 2, 74, 1296 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1087 },
			["Савона|flamegor"] = { 2, 6, -7, 1186 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1155 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1089 },
			["Fünfgizelp|everlook"] = { 5, 2, 94, 1295 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1107 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 900 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1136 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1136 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 990 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1006 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1141 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1186 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1042 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1186 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1128 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1126 },
			["Rv|shekzeer"] = { 2, 3, 12, 1051 },
			["Gavno|shekzeer"] = { 4, 0, 4, 882 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 1379 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1084 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 1006 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 882 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1190 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1006 },
			["Albatrowss|shekzeer"] = { 1, 2, -33, 1412 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1024 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1178 },
			["Hapless|everlook"] = { 1, 1, 1, 1190 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1006 },
			["Conservé|shekzeer"] = { 1, 0, 18, 1427 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1006 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1179 },
			["Goagil|shekzeer"] = { 1, 0, 10, 39 },
			["Ludiwig|shekzeer"] = { 0, 1, -3, 1401 },
			["Luluberg|shekzeer"] = { 0, 1, -3, 1401 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1006 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1124 },
		},
	},
}

