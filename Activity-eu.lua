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
	built = 1798009230,
	builtText = "2026-12-23 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 286 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 286 },
			["Mix|shekzeer"] = { 0, 1, 0, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 403 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 401 },
			["Myk|shekzeer"] = { 11, 9, 48, 522 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 286 },
			["Mix|shekzeer"] = { 8, 10, 139, 286 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 500 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 580 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 388 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 543 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 587 },
			["Представьте|flamegor"] = { 7, 6, 12, 699 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 711 },
			["Савона|flamegor"] = { 6, 7, -10, 718 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 626 },
			["Gavno|shekzeer"] = { 11, 1, 18, 466 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 466 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 575 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 600 },
			["Ilir|everlook"] = { 6, 3, 6, 646 },
			["Synci|shekzeer"] = { 6, 3, 6, 646 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 530 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 466 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 521 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 498 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 609 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 608 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 466 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 660 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 466 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 466 },
			["Commitment|shekzeer"] = { 1, 3, 0, 558 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 450 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 447 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 657 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 286 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 646 },
			["Dkv|garalon"] = { 0, 2, -11, 531 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 466 },
			["Taillung|shekzeer"] = { 1, 1, -14, 560 },
			["Xúén|shekzeer"] = { 1, 1, 19, 617 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 403 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 401 },
			["Myk|shekzeer"] = { 11, 9, 48, 522 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 286 },
			["Mix|shekzeer"] = { 8, 10, 139, 286 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 500 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 580 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 388 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 543 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 587 },
			["Представьте|flamegor"] = { 7, 6, 12, 699 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 711 },
			["Савона|flamegor"] = { 6, 7, -10, 718 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 626 },
			["Gavno|shekzeer"] = { 11, 1, 18, 466 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 466 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 575 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 600 },
			["Ilir|everlook"] = { 6, 3, 6, 646 },
			["Synci|shekzeer"] = { 6, 3, 6, 646 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 530 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 466 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 521 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 498 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 609 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 608 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 466 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 660 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 466 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 466 },
			["Commitment|shekzeer"] = { 1, 3, 0, 558 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 450 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 447 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 657 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 286 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 646 },
			["Dkv|garalon"] = { 0, 2, -11, 531 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 466 },
			["Taillung|shekzeer"] = { 1, 1, -14, 560 },
			["Xúén|shekzeer"] = { 1, 1, 19, 617 },
		},
	},
}

