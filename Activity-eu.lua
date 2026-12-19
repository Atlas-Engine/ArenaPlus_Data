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
	built = 1797714021,
	builtText = "2026-12-19 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 4, 3, 0, 46 },
			["Santanå|shekzeer"] = { 4, 3, 92, 46 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 39 },
			["Karnex|shekzeer"] = { 1, 5, -32, 46 },
			["Alesant|shekzeer"] = { 1, 3, -23, 58 },
			["Cavitas|everlook"] = { 2, 0, 8, 46 },
			["Hc|shekzeer"] = { 2, 0, 18, 4 },
			["Xuen|everlook"] = { 2, 0, 9, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lilrooster|shekzeer"] = { 4, 3, 0, 46 },
			["Santanå|shekzeer"] = { 4, 3, 92, 46 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 60 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 39 },
			["Karnex|shekzeer"] = { 1, 5, -32, 46 },
			["Alesant|shekzeer"] = { 1, 3, -23, 58 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 84 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 86 },
			["Cavitas|everlook"] = { 2, 0, 8, 46 },
			["Hc|shekzeer"] = { 2, 0, 18, 4 },
			["Xuen|everlook"] = { 2, 0, 9, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 46 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 197 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 46 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 60 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 39 },
			["Karnex|shekzeer"] = { 1, 5, -32, 46 },
			["Alesant|shekzeer"] = { 1, 3, -23, 58 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 84 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 86 },
			["Cavitas|everlook"] = { 2, 0, 8, 46 },
			["Hc|shekzeer"] = { 2, 0, 18, 4 },
			["Xuen|everlook"] = { 2, 0, 9, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Santanå|shekzeer"] = { 4, 9, 75, 46 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 197 },
			["Lilrooster|shekzeer"] = { 4, 3, 0, 46 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 60 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 39 },
			["Karnex|shekzeer"] = { 1, 5, -32, 46 },
			["Alesant|shekzeer"] = { 1, 3, -23, 58 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 84 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 86 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 456 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 457 },
			["Savexx|shekzeer"] = { 0, 3, -20, 443 },
			["Sofear|everlook"] = { 0, 3, -20, 444 },
			["Cavitas|everlook"] = { 2, 0, 8, 46 },
			["Hc|shekzeer"] = { 2, 0, 18, 4 },
			["Xuen|everlook"] = { 2, 0, 9, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 11, 3, 1180 },
			["Biggestegoeu|shekzeer"] = { 15, 3, -23, 1194 },
			["Challedge|garalon"] = { 7, 9, 20, 1343 },
			["Elimia|garalon"] = { 7, 9, 20, 1338 },
			["Lilrooster|shekzeer"] = { 8, 5, -17, 46 },
			["Santanå|shekzeer"] = { 4, 9, 75, 46 },
			["Reginalds|shekzeer"] = { 3, 9, -12, 1335 },
			["Bozzclqwnx|shekzeer"] = { 7, 4, 21, 1335 },
			["Frannkytv|shekzeer"] = { 5, 5, 19, 1179 },
			["Struviouse|hoptallus"] = { 5, 5, 76, 197 },
			["Сэнжер|flamegor"] = { 3, 6, 2, 1336 },
			["Thepríest|mirage-raceway"] = { 3, 5, -28, 1370 },
			["Derxibro|shekzeer"] = { 1, 5, -36, 60 },
			["Injurieux|shekzeer"] = { 1, 5, -23, 39 },
			["Karnex|shekzeer"] = { 1, 5, -32, 46 },
			["Allanaa|mirage-raceway"] = { 0, 5, 0, 1242 },
			["Alesant|shekzeer"] = { 1, 3, -23, 58 },
			["Deepfull|shekzeer"] = { 1, 3, 6, 1343 },
			["Maestrø|shekzeer"] = { 4, 0, 28, 84 },
			["Shlouh|shekzeer"] = { 1, 3, 11, 1306 },
			["ßonnießlue|shekzeer"] = { 4, 0, 25, 86 },
			["Afrai|norushen"] = { 1, 2, 18, 1400 },
			["Angrycubanx|shekzeer"] = { 3, 0, 19, 456 },
			["Qwanya|shekzeer"] = { 3, 0, 19, 457 },
			["Savexx|shekzeer"] = { 0, 3, -20, 443 },
			["Sofear|everlook"] = { 0, 3, -20, 444 },
			["Cavitas|everlook"] = { 2, 0, 8, 46 },
			["Hc|shekzeer"] = { 2, 0, 18, 4 },
			["Twarlx|shekzeer"] = { 0, 2, -4, 1126 },
			["Vercettixx|shekzeer"] = { 2, 0, 6, 1284 },
			["Xuen|everlook"] = { 2, 0, 9, 46 },
			["Satåna|shekzeer"] = { 1, 0, 3, 1322 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 3, 1322 },
		},
		[2] = {
			["Aramorth|mirage-raceway"] = { 13, 6, 19, 1355 },
			["Holylax|garalon"] = { 13, 6, 22, 1354 },
			["Lazinka|norushen"] = { 10, 6, 13, 1306 },
			["Rbgme|norushen"] = { 8, 6, 4, 1306 },
			["Screwedup|norushen"] = { 8, 6, 3, 1306 },
			["Screwella|firemaw"] = { 0, 7, 0, 1306 },
			["Melatonin|everlook"] = { 3, 3, -5, 1437 },
			["Longshen|everlook"] = { 0, 5, 0, 1395 },
			["Doublecheese|shekzeer"] = { 4, 0, 92, 1295 },
			["Frannkytv|shekzeer"] = { 0, 4, 0, 1271 },
			["Helmetboy|shekzeer"] = { 4, 0, 77, 1299 },
			["Srtdrippa|everlook"] = { 4, 0, 384, 1280 },
			["Skorpiys|norushen"] = { 3, 0, 10, 1306 },
			["Exhale|hoptallus"] = { 2, 0, 6, 1374 },
			["Hekpo|norushen"] = { 0, 2, 0, 1306 },
			["Inhale|hoptallus"] = { 0, 2, 0, 1354 },
		},
	},
}

