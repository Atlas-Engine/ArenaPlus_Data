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
	built = 1798059625,
	builtText = "2026-12-23 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 42 },
			["Brazqrx|shekzeer"] = { 1, 3, -23, 46 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 46 },
			["Savexx|shekzeer"] = { 2, 1, 18, 46 },
			["Karnex|shekzeer"] = { 1, 1, 1, 46 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 46 },
			["Derxibro|shekzeer"] = { 1, 0, 8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 42 },
			["Brazqrx|shekzeer"] = { 1, 3, -23, 46 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 46 },
			["Savexx|shekzeer"] = { 2, 2, 13, 46 },
			["Karnex|shekzeer"] = { 1, 1, 1, 46 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 46 },
			["Taillung|shekzeer"] = { 2, 0, 8, 85 },
			["Derxibro|shekzeer"] = { 1, 0, 8, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 142 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 42 },
			["Brazqrx|shekzeer"] = { 1, 3, -23, 46 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 46 },
			["Savexx|shekzeer"] = { 2, 2, 13, 46 },
			["Karnex|shekzeer"] = { 1, 1, 1, 46 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 46 },
			["Taillung|shekzeer"] = { 2, 0, 8, 85 },
			["Derxibro|shekzeer"] = { 1, 0, 8, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 142 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 42 },
			["Brazqrx|shekzeer"] = { 1, 3, -23, 46 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 46 },
			["Savexx|shekzeer"] = { 2, 2, 13, 46 },
			["Karnex|shekzeer"] = { 1, 1, 1, 46 },
			["Madapasaax|shekzeer"] = { 2, 0, 8, 46 },
			["Taillung|shekzeer"] = { 2, 0, 8, 85 },
			["Derxibro|shekzeer"] = { 1, 0, 8, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 142 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 1243 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1241 },
			["Mix|shekzeer"] = { 7, 10, 118, 1126 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 1126 },
			["Myk|shekzeer"] = { 8, 8, 24, 1362 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 1228 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 1340 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1306 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1306 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 1415 },
			["Skyráw|shekzeer"] = { 6, 5, 24, 1383 },
			["Stopfear|shekzeer"] = { 6, 5, 120, 1427 },
			["Jaakúx|shekzeer"] = { 5, 5, -6, 1420 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1370 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1306 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 1361 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1338 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 42 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 17, 1440 },
			["Brazqrx|shekzeer"] = { 1, 3, -23, 46 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1306 },
			["Commitment|shekzeer"] = { 1, 3, 0, 1398 },
			["Deepfull|shekzeer"] = { 1, 3, -22, 46 },
			["Madapasaax|shekzeer"] = { 3, 1, -6, 46 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1290 },
			["Savexx|shekzeer"] = { 2, 2, 13, 46 },
			["Taillung|shekzeer"] = { 3, 1, -6, 85 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1287 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 1306 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 1306 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1126 },
			["Dkv|garalon"] = { 0, 2, -11, 1371 },
			["Karnex|shekzeer"] = { 1, 1, 1, 46 },
			["Derxibro|shekzeer"] = { 1, 0, 8, 46 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 142 },
		},
	},
}

