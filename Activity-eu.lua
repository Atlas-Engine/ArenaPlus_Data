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
	built = 1798002024,
	builtText = "2026-12-23 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 166 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 166 },
			["Mix|shekzeer"] = { 0, 1, 0, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Цианидвектор|flamegor"] = { 12, 11, 9, 281 },
			["Kream|shekzeer"] = { 12, 8, 48, 283 },
			["Mix|shekzeer"] = { 7, 10, 118, 166 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 166 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 268 },
			["Gavno|shekzeer"] = { 11, 1, 18, 346 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 346 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 346 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 346 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 330 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 327 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 346 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 346 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 166 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 283 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 281 },
			["Myk|shekzeer"] = { 11, 9, 48, 402 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 166 },
			["Mix|shekzeer"] = { 8, 10, 139, 166 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 380 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 460 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 268 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 423 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 467 },
			["Представьте|flamegor"] = { 7, 6, 12, 579 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 591 },
			["Савона|flamegor"] = { 6, 7, -10, 598 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 506 },
			["Gavno|shekzeer"] = { 11, 1, 18, 346 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 346 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 455 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 480 },
			["Ilir|everlook"] = { 6, 3, 6, 526 },
			["Synci|shekzeer"] = { 6, 3, 6, 526 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 410 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 346 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 401 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 378 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 489 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 488 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 346 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 540 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 346 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 346 },
			["Commitment|shekzeer"] = { 1, 3, 0, 438 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 330 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 327 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 537 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 166 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 526 },
			["Dkv|garalon"] = { 0, 2, -11, 411 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 346 },
			["Taillung|shekzeer"] = { 1, 1, -14, 440 },
			["Xúén|shekzeer"] = { 1, 1, 19, 497 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 283 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 281 },
			["Myk|shekzeer"] = { 11, 9, 48, 402 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 166 },
			["Mix|shekzeer"] = { 8, 10, 139, 166 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 380 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 460 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 268 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 423 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 467 },
			["Представьте|flamegor"] = { 7, 6, 12, 579 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 591 },
			["Савона|flamegor"] = { 6, 7, -10, 598 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 506 },
			["Gavno|shekzeer"] = { 11, 1, 18, 346 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 346 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 455 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 480 },
			["Ilir|everlook"] = { 6, 3, 6, 526 },
			["Synci|shekzeer"] = { 6, 3, 6, 526 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 410 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 346 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 401 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 378 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 489 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 488 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 346 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 540 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 346 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 346 },
			["Commitment|shekzeer"] = { 1, 3, 0, 438 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 330 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 327 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 537 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 166 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 526 },
			["Dkv|garalon"] = { 0, 2, -11, 411 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 346 },
			["Taillung|shekzeer"] = { 1, 1, -14, 440 },
			["Xúén|shekzeer"] = { 1, 1, 19, 497 },
		},
	},
}

