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
	built = 1797872424,
	builtText = "2026-12-21 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 99 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Goagil|shekzeer"] = { 1, 0, 10, 99 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 1145 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1163 },
			["Santanå|shekzeer"] = { 11, 12, 163, 1025 },
			["Rodnichek|shekzeer"] = { 4, 15, -9, 1246 },
			["Vezir|shekzeer"] = { 4, 12, -32, 1325 },
			["Kream|shekzeer"] = { 5, 7, 12, 1066 },
			["Ilir|everlook"] = { 5, 6, -34, 1066 },
			["Synci|shekzeer"] = { 5, 6, -34, 1239 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1202 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1025 },
			["Premanchan|everlook"] = { 5, 5, 47, 1400 },
			["Zabir|everlook"] = { 5, 5, 22, 1400 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1219 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1222 },
			["Srtx|shekzeer"] = { 9, 0, 54, 1212 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1147 },
			["Савона|flamegor"] = { 2, 6, -7, 1246 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1215 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1149 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1167 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 960 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1196 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1196 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1050 },
			["Alesant|shekzeer"] = { 4, 2, 34, 1356 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1066 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1201 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 1355 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1246 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1102 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1246 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1188 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1186 },
			["Rv|shekzeer"] = { 2, 3, 12, 1111 },
			["Gavno|shekzeer"] = { 4, 0, 4, 942 },
			["Jâckywhâcky|shekzeer"] = { 4, 0, 11, 1439 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1144 },
			["Madaurmada|shekzeer"] = { 2, 2, -18, 1066 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 942 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1250 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1066 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1084 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1238 },
			["Hapless|everlook"] = { 1, 1, 1, 1250 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1066 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1066 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1239 },
			["Goagil|shekzeer"] = { 1, 0, 10, 99 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1066 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1184 },
		},
	},
}

