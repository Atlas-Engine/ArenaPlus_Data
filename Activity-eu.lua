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
	built = 1797717627,
	builtText = "2026-12-19 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 2, 0, 17, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 4, 3, 0, 106 },
			["Santanå|shekzeer"] = { 4, 3, 92, 106 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 121 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 99 },
			["Karnex|shekzeer"] = { 1, 5, -32, 106 },
			["Alesant|shekzeer"] = { 1, 3, -23, 118 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 144 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 146 },
			["Cavitas|everlook"] = { 2, 0, 8, 106 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 58 },
			["Hc|shekzeer"] = { 2, 0, 18, 64 },
			["Xuen|everlook"] = { 2, 0, 9, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 106 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 257 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 106 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 121 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 99 },
			["Karnex|shekzeer"] = { 1, 5, -32, 106 },
			["Alesant|shekzeer"] = { 1, 3, -23, 118 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 144 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 146 },
			["Cavitas|everlook"] = { 2, 0, 8, 106 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 58 },
			["Hc|shekzeer"] = { 2, 0, 18, 64 },
			["Xuen|everlook"] = { 2, 0, 9, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 106 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 257 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 106 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 121 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 99 },
			["Karnex|shekzeer"] = { 1, 5, -32, 106 },
			["Alesant|shekzeer"] = { 1, 3, -23, 118 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 144 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 146 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 516 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 517 },
			["Savexx|shekzeer"] = { 0, 3, -20, 503 },
			["Sofear|everlook"] = { 0, 3, -20, 504 },
			["Cavitas|everlook"] = { 2, 0, 8, 106 },
			["Frannkytv|shekzeer"] = { 2, 0, 17, 58 },
			["Hc|shekzeer"] = { 2, 0, 18, 64 },
			["Xuen|everlook"] = { 2, 0, 9, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 1240 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 1254 },
			["Challedge|garalon"] = { 7, 9, 20, 1404 },
			["Elimia|garalon"] = { 7, 9, 20, 1398 },
			["Lilrooster|shekzeer"] = { 8, 5, -17, 106 },
			["Santanå|shekzeer"] = { 4, 9, 75, 106 },
			["Frannkytv|shekzeer"] = { 7, 5, 36, 58 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 1395 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1395 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 257 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1396 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 1430 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 121 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 99 },
			["Karnex|shekzeer"] = { 1, 5, -32, 106 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1302 },
			["Alesant|shekzeer"] = { 1, 3, -23, 118 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1403 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 144 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1366 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 146 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 516 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 517 },
			["Savexx|shekzeer"] = { 0, 3, -20, 503 },
			["Sofear|everlook"] = { 0, 3, -20, 504 },
			["Cavitas|everlook"] = { 2, 0, 8, 106 },
			["Hc|shekzeer"] = { 2, 0, 18, 64 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 1186 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1344 },
			["Xuen|everlook"] = { 2, 0, 9, 106 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1382 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1382 },
		},
		[2] = {
			["Lazinka|norushen"] = { 10, 6, 13, 1366 },
			["Rbgme|norushen"] = { 8, 6, 4, 1366 },
			["Screwedup|norushen"] = { 8, 6, 3, 1366 },
			["Screwella|firemaw"] = { 0, 7, 0, 1366 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1355 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1331 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1359 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1340 },
			["Skorpiys|norushen"] = { 3, 0, 10, 1366 },
			["Aramorth|mirage-raceway"] = { 2, 0, 6, 1416 },
			["Exhale|hoptallus"] = { 2, 0, 6, 1434 },
			["Hekpo|norushen"] = { 0, 2, 0, 1366 },
			["Holylax|garalon"] = { 2, 0, 6, 1415 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1414 },
		},
	},
}

