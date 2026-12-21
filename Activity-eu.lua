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
	built = 1797876025,
	builtText = "2026-12-21 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 8, 0, 39, 46 },
			["Savexx|shekzeer"] = { 0, 8, -41, 46 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 41 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 25 },
			["Sofear|everlook"] = { 0, 4, -21, 46 },
			["Taillung|shekzeer"] = { 4, 0, 21, 10 },
			["Karnex|shekzeer"] = { 1, 1, 0, 46 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 8, 0, 39, 46 },
			["Savexx|shekzeer"] = { 0, 8, -41, 46 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 41 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 25 },
			["Sofear|everlook"] = { 0, 4, -21, 46 },
			["Taillung|shekzeer"] = { 4, 0, 21, 10 },
			["Karnex|shekzeer"] = { 1, 1, 0, 46 },
			["Goagil|shekzeer"] = { 1, 0, 10, 159 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 8, 0, 39, 46 },
			["Savexx|shekzeer"] = { 0, 8, -41, 46 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 41 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 25 },
			["Sofear|everlook"] = { 0, 4, -21, 46 },
			["Taillung|shekzeer"] = { 4, 0, 21, 10 },
			["Karnex|shekzeer"] = { 1, 1, 0, 46 },
			["Goagil|shekzeer"] = { 1, 0, 10, 159 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 8, 0, 39, 46 },
			["Savexx|shekzeer"] = { 0, 8, -41, 46 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 41 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 25 },
			["Sofear|everlook"] = { 0, 4, -21, 46 },
			["Taillung|shekzeer"] = { 4, 0, 21, 10 },
			["Karnex|shekzeer"] = { 1, 1, 0, 46 },
			["Goagil|shekzeer"] = { 1, 0, 10, 159 },
			["Madaurmada|shekzeer"] = { 1, 0, 1, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mythrugun|garalon"] = { 8, 16, -26, 1205 },
			["Tsukuyommi|garalon"] = { 8, 16, -26, 1223 },
			["Santanå|shekzeer"] = { 11, 12, 163, 1085 },
			["Rodnichek|shekzeer"] = { 3, 14, -16, 1306 },
			["Vezir|shekzeer"] = { 3, 12, -43, 1385 },
			["Kream|shekzeer"] = { 5, 7, 12, 1126 },
			["Ilir|everlook"] = { 5, 6, -34, 1126 },
			["Synci|shekzeer"] = { 5, 6, -34, 1299 },
			["Brazqrx|shekzeer"] = { 8, 2, 72, 1262 },
			["Lilrooster|shekzeer"] = { 3, 7, -38, 1085 },
			["Cavitonnee|everlook"] = { 6, 3, -12, 1279 },
			["Fiftyzen|everlook"] = { 6, 3, -12, 1282 },
			["Srtx|shekzeer"] = { 9, 0, 54, 1272 },
			["Commitment|shekzeer"] = { 2, 6, -31, 1207 },
			["Madapasaax|shekzeer"] = { 8, 0, 39, 46 },
			["Savexx|shekzeer"] = { 0, 8, -41, 46 },
			["Савона|flamegor"] = { 2, 6, -7, 1306 },
			["Biggestegoeu|shekzeer"] = { 4, 3, -3, 1275 },
			["Eirh|shekzeer"] = { 4, 3, 75, 1209 },
			["Icantrap|shekzeer"] = { 3, 4, 7, 1227 },
			["Jáakux|shekzeer"] = { 3, 4, -17, 1020 },
			["Klasjohan|shekzeer"] = { 5, 2, 34, 1256 },
			["Omglolno|shekzeer"] = { 5, 2, 34, 1256 },
			["Thepríest|mirage-raceway"] = { 3, 4, -6, 1110 },
			["Alesant|shekzeer"] = { 4, 2, 34, 1416 },
			["Backtobsns|norushen"] = { 6, 0, 142, 1126 },
			["Doublecheese|shekzeer"] = { 4, 2, 31, 1261 },
			["Fünfgizelp|everlook"] = { 4, 2, 72, 1415 },
			["Hoglx|shekzeer"] = { 4, 2, 39, 1306 },
			["Jeffkaplan|shekzeer"] = { 6, 0, 113, 1162 },
			["Moontaro|shekzeer"] = { 4, 2, 39, 1306 },
			["Bozzclqwnx|shekzeer"] = { 3, 2, -3, 1248 },
			["Ivonsa|garalon"] = { 3, 2, 1, 1246 },
			["Madaurmada|shekzeer"] = { 3, 2, -17, 46 },
			["Rv|shekzeer"] = { 2, 3, 12, 1172 },
			["Talbyfirst|shekzeer"] = { 0, 5, -22, 41 },
			["Derxibro|shekzeer"] = { 1, 3, -17, 25 },
			["Gavno|shekzeer"] = { 4, 0, 4, 1002 },
			["Jakamoto|shekzeer"] = { 2, 2, -12, 1204 },
			["Sofear|everlook"] = { 0, 4, -21, 46 },
			["ßonnießlue|shekzeer"] = { 3, 1, 3, 1002 },
			["Sugarbear|shekzeer"] = { 4, 0, 38, 1310 },
			["Taillung|shekzeer"] = { 4, 0, 21, 10 },
			["Tilirao|mirage-raceway"] = { 0, 4, -21, 1126 },
			["Hayvanqt|shekzeer"] = { 1, 2, 10, 1144 },
			["Sírpressheal|auberdine"] = { 2, 1, 18, 1298 },
			["Hapless|everlook"] = { 1, 1, 1, 1310 },
			["Karnex|shekzeer"] = { 1, 1, 0, 46 },
			["Revenânt|shekzeer"] = { 0, 2, 0, 1126 },
			["Cuñadita|garalon"] = { 0, 1, -3, 1126 },
			["Deepfull|shekzeer"] = { 1, 0, 12, 1299 },
			["Goagil|shekzeer"] = { 1, 0, 10, 159 },
			["Sînîster|shekzeer"] = { 0, 1, 0, 1126 },
			["Straviouse|hoptallus"] = { 0, 1, -14, 1244 },
		},
	},
}

