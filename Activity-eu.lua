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
	built = 1798005629,
	builtText = "2026-12-23 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 7, 2, 22, 343 },
			["Вялыйхантер|flamegor"] = { 2, 7, 11, 328 },
			["Цианидвектор|flamegor"] = { 7, 2, 6, 341 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 226 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 226 },
			["Mix|shekzeer"] = { 0, 1, 0, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 343 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 341 },
			["Myk|shekzeer"] = { 11, 9, 48, 462 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 226 },
			["Mix|shekzeer"] = { 8, 10, 139, 226 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 440 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 520 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 328 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 483 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 527 },
			["Представьте|flamegor"] = { 7, 6, 12, 639 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 651 },
			["Савона|flamegor"] = { 6, 7, -10, 658 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 566 },
			["Gavno|shekzeer"] = { 11, 1, 18, 406 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 406 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 515 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 540 },
			["Ilir|everlook"] = { 6, 3, 6, 586 },
			["Synci|shekzeer"] = { 6, 3, 6, 586 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 470 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 406 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 461 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 438 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 549 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 548 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 406 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 600 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 406 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 406 },
			["Commitment|shekzeer"] = { 1, 3, 0, 498 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 390 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 387 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 597 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 226 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 586 },
			["Dkv|garalon"] = { 0, 2, -11, 471 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 406 },
			["Taillung|shekzeer"] = { 1, 1, -14, 500 },
			["Xúén|shekzeer"] = { 1, 1, 19, 557 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 343 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 341 },
			["Myk|shekzeer"] = { 11, 9, 48, 462 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 226 },
			["Mix|shekzeer"] = { 8, 10, 139, 226 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 440 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 520 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 328 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 483 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 527 },
			["Представьте|flamegor"] = { 7, 6, 12, 639 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 651 },
			["Савона|flamegor"] = { 6, 7, -10, 658 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 566 },
			["Gavno|shekzeer"] = { 11, 1, 18, 406 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 406 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 515 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 540 },
			["Ilir|everlook"] = { 6, 3, 6, 586 },
			["Synci|shekzeer"] = { 6, 3, 6, 586 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 470 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 406 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 461 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 438 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 549 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 548 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 406 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 600 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 406 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 406 },
			["Commitment|shekzeer"] = { 1, 3, 0, 498 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 390 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 387 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 597 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 226 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 586 },
			["Dkv|garalon"] = { 0, 2, -11, 471 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 406 },
			["Taillung|shekzeer"] = { 1, 1, -14, 500 },
			["Xúén|shekzeer"] = { 1, 1, 19, 557 },
		},
	},
}

