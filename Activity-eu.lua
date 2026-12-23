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
	built = 1797998424,
	builtText = "2026-12-22 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 106 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 106 },
			["Mix|shekzeer"] = { 0, 1, 0, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 221 },
			["Kream|shekzeer"] = { 12, 10, 38, 223 },
			["Mix|shekzeer"] = { 7, 10, 118, 106 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 106 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 208 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 320 },
			["Gavno|shekzeer"] = { 11, 1, 18, 286 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 286 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 350 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 286 },
			["Myk|shekzeer"] = { 5, 3, 26, 342 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 318 },
			["Frannkytv|shekzeer"] = { 3, 2, 5, 341 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 286 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 270 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 267 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 286 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 286 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 106 },
			["Dkv|garalon"] = { 0, 2, -11, 351 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 223 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 221 },
			["Myk|shekzeer"] = { 11, 9, 48, 342 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 106 },
			["Mix|shekzeer"] = { 8, 10, 139, 106 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 320 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 400 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 208 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 363 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 407 },
			["Представьте|flamegor"] = { 7, 6, 12, 519 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 531 },
			["Савона|flamegor"] = { 6, 7, -10, 538 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 446 },
			["Gavno|shekzeer"] = { 11, 1, 18, 286 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 286 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 395 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 420 },
			["Ilir|everlook"] = { 6, 3, 6, 466 },
			["Synci|shekzeer"] = { 6, 3, 6, 466 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 350 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 286 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 341 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 318 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 429 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 428 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 286 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 480 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 286 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 286 },
			["Commitment|shekzeer"] = { 1, 3, 0, 378 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 270 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 267 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 477 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 106 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 466 },
			["Dkv|garalon"] = { 0, 2, -11, 351 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 286 },
			["Taillung|shekzeer"] = { 1, 1, -14, 380 },
			["Xúén|shekzeer"] = { 1, 1, 19, 437 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 223 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 221 },
			["Myk|shekzeer"] = { 11, 9, 48, 342 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 106 },
			["Mix|shekzeer"] = { 8, 10, 139, 106 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 320 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 400 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 208 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 363 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 407 },
			["Представьте|flamegor"] = { 7, 6, 12, 519 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 531 },
			["Савона|flamegor"] = { 6, 7, -10, 538 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 446 },
			["Gavno|shekzeer"] = { 11, 1, 18, 286 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 286 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 395 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 420 },
			["Ilir|everlook"] = { 6, 3, 6, 466 },
			["Synci|shekzeer"] = { 6, 3, 6, 466 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 350 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 286 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 341 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 318 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 429 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 428 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 286 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 480 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 286 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 286 },
			["Commitment|shekzeer"] = { 1, 3, 0, 378 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 270 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 267 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 477 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 106 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 466 },
			["Dkv|garalon"] = { 0, 2, -11, 351 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 286 },
			["Taillung|shekzeer"] = { 1, 1, -14, 380 },
			["Xúén|shekzeer"] = { 1, 1, 19, 437 },
		},
	},
}

