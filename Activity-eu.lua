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
	built = 1797883224,
	builtText = "2026-12-21 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Struviouse|hoptallus"] = { 0, 4, 0, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 95 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 166 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 161 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 145 },
			["Sofear|everlook"] = { 0, 4, -21, 166 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 39 },
			["Taillung|shekzeer"] = { 4, 0, 21, 130 },
			["Karnex|shekzeer"] = { 1, 1, 0, 166 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 95 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 166 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 161 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 145 },
			["Sofear|everlook"] = { 0, 4, -21, 166 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 39 },
			["Taillung|shekzeer"] = { 4, 0, 21, 130 },
			["Karnex|shekzeer"] = { 1, 1, 0, 166 },
			["Goagil|shekzeer"] = { 1, 0, 10, 279 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 9, -45, 95 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 166 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 161 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 145 },
			["Sofear|everlook"] = { 0, 4, -21, 166 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 39 },
			["Taillung|shekzeer"] = { 4, 0, 21, 130 },
			["Karnex|shekzeer"] = { 1, 1, 0, 166 },
			["Goagil|shekzeer"] = { 1, 0, 10, 279 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 1325 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1343 },
			["Santanå|shekzeer"] = { 11, 12, 163, 1205 },
			["Kream|shekzeer"] = { 5, 7, 12, 1246 },
			["Ilir|everlook"] = { 5, 6, -34, 1246 },
			["Synci|shekzeer"] = { 5, 6, -34, 1419 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1382 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1205 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1399 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1402 },
			["Savexx|shekzeer"] = { 0, 9, -45, 95 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1327 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 166 },
			["Савона|flamegor"] = { 2, 6, -7, 1426 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1395 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1329 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1347 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1140 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1376 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1376 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1230 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1246 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1381 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1426 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1282 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1426 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1368 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1366 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 166 },
			["Rv|shekzeer"] = { 2, 3, 12, 1291 },
			["Srtx|shekzeer"] = { 5, 0, 33, 1392 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 161 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 145 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1122 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1324 },
			["Sofear|everlook"] = { 0, 4, -21, 166 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 1122 },
			["Struviouse|hoptallus"] = { 0, 4, 0, 39 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1430 },
			["Taillung|shekzeer"] = { 4, 0, 21, 130 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1246 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1264 },
			["Rodnichek|shekzeer"] = { 0, 3, -25, 1426 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1418 },
			["Hapless|everlook"] = { 1, 1, 1, 1430 },
			["Karnex|shekzeer"] = { 1, 1, 0, 166 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1246 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1246 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1419 },
			["Goagil|shekzeer"] = { 1, 0, 10, 279 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1246 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1364 },
		},
	},
}

