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
	built = 1797994829,
	builtText = "2026-12-22 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 46 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 46 },
			["Mix|shekzeer"] = { 0, 1, 0, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 7, 2, 22, 163 },
			["Вялыйхантер|flamegor"] = { 2, 7, 11, 148 },
			["Цианидвектор|flamegor"] = { 7, 2, 6, 161 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 46 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 46 },
			["Mix|shekzeer"] = { 0, 1, 0, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 163 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 161 },
			["Mix|shekzeer"] = { 7, 10, 118, 46 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 46 },
			["Myk|shekzeer"] = { 8, 8, 24, 282 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 148 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 260 },
			["Gavno|shekzeer"] = { 11, 1, 18, 226 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 226 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 335 },
			["Skyráw|shekzeer"] = { 6, 5, 24, 303 },
			["Stopfear|shekzeer"] = { 6, 5, 120, 347 },
			["Jaakúx|shekzeer"] = { 5, 5, -6, 340 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 290 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 226 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 281 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 258 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 17, 360 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 226 },
			["Commitment|shekzeer"] = { 1, 3, 0, 318 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 210 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 207 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 226 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 226 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 46 },
			["Dkv|garalon"] = { 0, 2, -11, 291 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 226 },
			["Taillung|shekzeer"] = { 1, 1, -14, 320 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 163 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 161 },
			["Myk|shekzeer"] = { 11, 9, 48, 282 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 46 },
			["Mix|shekzeer"] = { 8, 10, 139, 46 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 260 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 340 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 148 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 303 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 347 },
			["Представьте|flamegor"] = { 7, 6, 12, 459 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 471 },
			["Савона|flamegor"] = { 6, 7, -10, 478 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 386 },
			["Gavno|shekzeer"] = { 11, 1, 18, 226 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 226 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 335 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 360 },
			["Ilir|everlook"] = { 6, 3, 6, 406 },
			["Synci|shekzeer"] = { 6, 3, 6, 406 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 290 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 226 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 281 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 258 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 369 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 368 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 226 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 420 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 226 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 226 },
			["Commitment|shekzeer"] = { 1, 3, 0, 318 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 210 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 207 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 417 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 46 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 406 },
			["Dkv|garalon"] = { 0, 2, -11, 291 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 226 },
			["Taillung|shekzeer"] = { 1, 1, -14, 320 },
			["Xúén|shekzeer"] = { 1, 1, 19, 377 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 163 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 161 },
			["Myk|shekzeer"] = { 11, 9, 48, 282 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 46 },
			["Mix|shekzeer"] = { 8, 10, 139, 46 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 260 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 340 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 148 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 303 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 347 },
			["Представьте|flamegor"] = { 7, 6, 12, 459 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 471 },
			["Савона|flamegor"] = { 6, 7, -10, 478 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 386 },
			["Gavno|shekzeer"] = { 11, 1, 18, 226 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 226 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 335 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 360 },
			["Ilir|everlook"] = { 6, 3, 6, 406 },
			["Synci|shekzeer"] = { 6, 3, 6, 406 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 290 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 226 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 281 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 258 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 369 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 368 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 226 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 420 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 226 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 226 },
			["Commitment|shekzeer"] = { 1, 3, 0, 318 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 210 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 207 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 417 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 46 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 406 },
			["Dkv|garalon"] = { 0, 2, -11, 291 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 226 },
			["Taillung|shekzeer"] = { 1, 1, -14, 320 },
			["Xúén|shekzeer"] = { 1, 1, 19, 377 },
		},
	},
}

