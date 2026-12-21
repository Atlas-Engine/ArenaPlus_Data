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
	built = 1797879621,
	builtText = "2026-12-21 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 1, -4, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 35 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 106 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 101 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 85 },
			["Sofear|everlook"] = { 0, 4, -21, 106 },
			["Taillung|shekzeer"] = { 4, 0, 21, 70 },
			["Karnex|shekzeer"] = { 1, 1, 0, 106 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 35 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 106 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 101 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 85 },
			["Sofear|everlook"] = { 0, 4, -21, 106 },
			["Taillung|shekzeer"] = { 4, 0, 21, 70 },
			["Karnex|shekzeer"] = { 1, 1, 0, 106 },
			["Goagil|shekzeer"] = { 1, 0, 10, 219 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 35 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 106 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 101 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 85 },
			["Sofear|everlook"] = { 0, 4, -21, 106 },
			["Taillung|shekzeer"] = { 4, 0, 21, 70 },
			["Karnex|shekzeer"] = { 1, 1, 0, 106 },
			["Goagil|shekzeer"] = { 1, 0, 10, 219 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 1265 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1283 },
			["Santanå|shekzeer"] = { 11, 12, 163, 1145 },
			["Kream|shekzeer"] = { 5, 7, 12, 1186 },
			["Ilir|everlook"] = { 5, 6, -34, 1186 },
			["Synci|shekzeer"] = { 5, 6, -34, 1359 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1322 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1145 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1339 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1342 },
			["Savexx|shekzeer"] = { 0, 9, -45, 35 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1267 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 106 },
			["Савона|flamegor"] = { 2, 6, -7, 1366 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1335 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1269 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1287 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1080 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1316 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1316 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1170 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1186 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1321 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1366 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1222 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1366 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1307 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1306 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 106 },
			["Rv|shekzeer"] = { 2, 3, 12, 1231 },
			["Srtx|shekzeer"] = { 5, 0, 33, 1332 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 101 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 85 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1062 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1264 },
			["Sofear|everlook"] = { 0, 4, -21, 106 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 1062 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1370 },
			["Taillung|shekzeer"] = { 4, 0, 21, 70 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1186 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1204 },
			["Rodnichek|shekzeer"] = { 0, 3, -25, 1366 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1358 },
			["Hapless|everlook"] = { 1, 1, 1, 1370 },
			["Karnex|shekzeer"] = { 1, 1, 0, 106 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1186 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1186 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1359 },
			["Goagil|shekzeer"] = { 1, 0, 10, 219 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1186 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1304 },
		},
	},
}

