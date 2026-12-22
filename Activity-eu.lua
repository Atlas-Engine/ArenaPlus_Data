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
	built = 1797973230,
	builtText = "2026-12-22 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Сэнжер|flamegor"] = { 5, 8, 33, 26 },
			["Ilir|everlook"] = { 6, 3, 6, 46 },
			["Synci|shekzeer"] = { 6, 3, 6, 46 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 9 },
			["Jaakúx|shekzeer"] = { 3, 3, 6, 46 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 8 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 22, 46 },
			["Myk|shekzeer"] = { 3, 1, 24, 46 },
			["Hayvanqt|shekzeer"] = { 1, 2, 1, 46 },
			["Nightstream|hoptallus"] = { 3, 0, 47, 46 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 57 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 46 },
			["Blèsséd|shekzeer"] = { 0, 2, -8, 46 },
			["Makkezi|shekzeer"] = { 0, 2, -13, 46 },
			["Skyráw|shekzeer"] = { 2, 0, 13, 46 },
			["Stopfear|shekzeer"] = { 2, 0, 37, 46 },
			["Xúén|shekzeer"] = { 1, 1, 19, 17 },
			["Mix|shekzeer"] = { 1, 0, 21, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Представьте|flamegor"] = { 7, 6, 12, 99 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 111 },
			["Савона|flamegor"] = { 6, 7, -10, 118 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 26 },
			["Ilir|everlook"] = { 6, 3, 6, 46 },
			["Synci|shekzeer"] = { 6, 3, 6, 46 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 9 },
			["Jaakúx|shekzeer"] = { 3, 3, 6, 46 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 8 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 22, 46 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 60 },
			["Myk|shekzeer"] = { 3, 1, 24, 46 },
			["Hayvanqt|shekzeer"] = { 1, 2, 1, 46 },
			["Nightstream|hoptallus"] = { 3, 0, 47, 46 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 57 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 46 },
			["Blèsséd|shekzeer"] = { 0, 2, -8, 46 },
			["Makkezi|shekzeer"] = { 0, 2, -13, 46 },
			["Skyráw|shekzeer"] = { 2, 0, 13, 46 },
			["Stopfear|shekzeer"] = { 2, 0, 37, 46 },
			["Xúén|shekzeer"] = { 1, 1, 19, 17 },
			["Mix|shekzeer"] = { 1, 0, 21, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Представьте|flamegor"] = { 7, 6, 12, 99 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 111 },
			["Савона|flamegor"] = { 6, 7, -10, 118 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 26 },
			["Ilir|everlook"] = { 6, 3, 6, 46 },
			["Synci|shekzeer"] = { 6, 3, 6, 46 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 9 },
			["Jaakúx|shekzeer"] = { 3, 3, 6, 46 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 8 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 22, 46 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 60 },
			["Myk|shekzeer"] = { 3, 1, 24, 46 },
			["Hayvanqt|shekzeer"] = { 1, 2, 1, 46 },
			["Nightstream|hoptallus"] = { 3, 0, 47, 46 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 57 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 46 },
			["Blèsséd|shekzeer"] = { 0, 2, -8, 46 },
			["Makkezi|shekzeer"] = { 0, 2, -13, 46 },
			["Skyráw|shekzeer"] = { 2, 0, 13, 46 },
			["Stopfear|shekzeer"] = { 2, 0, 37, 46 },
			["Xúén|shekzeer"] = { 1, 1, 19, 17 },
			["Mix|shekzeer"] = { 1, 0, 21, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Представьте|flamegor"] = { 7, 6, 12, 99 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 111 },
			["Савона|flamegor"] = { 6, 7, -10, 118 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 26 },
			["Ilir|everlook"] = { 6, 3, 6, 46 },
			["Synci|shekzeer"] = { 6, 3, 6, 46 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 9 },
			["Jaakúx|shekzeer"] = { 3, 3, 6, 46 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 8 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 22, 46 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 60 },
			["Myk|shekzeer"] = { 3, 1, 24, 46 },
			["Hayvanqt|shekzeer"] = { 1, 2, 1, 46 },
			["Nightstream|hoptallus"] = { 3, 0, 47, 46 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 57 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 46 },
			["Blèsséd|shekzeer"] = { 0, 2, -8, 46 },
			["Makkezi|shekzeer"] = { 0, 2, -13, 46 },
			["Skyráw|shekzeer"] = { 2, 0, 13, 46 },
			["Stopfear|shekzeer"] = { 2, 0, 37, 46 },
			["Xúén|shekzeer"] = { 1, 1, 19, 17 },
			["Mix|shekzeer"] = { 1, 0, 21, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 17, 8, -13, 1243 },
			["Gavno|shekzeer"] = { 15, 8, -12, 1243 },
			["Biggestegoeu|shekzeer"] = { 13, 5, 18, 46 },
			["Madaurmada|shekzeer"] = { 4, 12, -68, 1126 },
			["Jakamaestro|shekzeer"] = { 4, 10, -74, 1316 },
			["Представьте|flamegor"] = { 7, 6, 12, 99 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 111 },
			["Савона|flamegor"] = { 6, 7, -10, 118 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 26 },
			["Ilir|everlook"] = { 6, 3, 6, 46 },
			["Synci|shekzeer"] = { 6, 3, 6, 46 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 9 },
			["Jaakúx|shekzeer"] = { 3, 3, 6, 46 },
			["Mythrugun|garalon"] = { 3, 3, 12, 1395 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 8 },
			["Tsukuyommi|garalon"] = { 3, 3, 12, 1399 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 60 },
			["Derxibro|shekzeer"] = { 2, 3, -2, 1232 },
			["Holyknightlx|shekzeer"] = { 3, 2, 21, 1280 },
			["Karnex|shekzeer"] = { 2, 3, 3, 1126 },
			["Roels|shekzeer"] = { 3, 2, 13, 1280 },
			["Cavitonnee|everlook"] = { 2, 2, -14, 1375 },
			["Fiftyzen|everlook"] = { 2, 2, -14, 1373 },
			["Jakamoto|shekzeer"] = { 2, 2, 5, 1253 },
			["Myk|shekzeer"] = { 3, 1, 24, 46 },
			["Hayvanqt|shekzeer"] = { 1, 2, 1, 46 },
			["Nightstream|hoptallus"] = { 3, 0, 47, 46 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 57 },
			["Savexx|shekzeer"] = { 1, 2, -4, 1436 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 46 },
			["Blèsséd|shekzeer"] = { 0, 2, -8, 46 },
			["Makkezi|shekzeer"] = { 0, 2, -13, 46 },
			["Skyráw|shekzeer"] = { 2, 0, 13, 46 },
			["Stopfear|shekzeer"] = { 2, 0, 37, 46 },
			["Straviouse|hoptallus"] = { 0, 2, -11, 1306 },
			["Xúén|shekzeer"] = { 1, 1, 19, 17 },
			["Mix|shekzeer"] = { 1, 0, 21, 46 },
			["Pizzapizza|shekzeer"] = { 0, 1, -3, 1306 },
		},
	},
}

