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
	built = 1798016431,
	builtText = "2026-12-23 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 523 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 521 },
			["Mix|shekzeer"] = { 7, 10, 118, 407 },
			["Nightstream|hoptallus"] = { 7, 10, 82, 407 },
			["Myk|shekzeer"] = { 8, 8, 24, 642 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 508 },
			["Hayvanqt|shekzeer"] = { 6, 7, 87, 620 },
			["Gavno|shekzeer"] = { 11, 1, 18, 587 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 586 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 695 },
			["Skyráw|shekzeer"] = { 6, 5, 24, 663 },
			["Stopfear|shekzeer"] = { 6, 5, 120, 707 },
			["Jaakúx|shekzeer"] = { 5, 5, -6, 700 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 650 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 587 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 641 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 618 },
			["Biggestegoeu|shekzeer"] = { 4, 0, 17, 720 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 587 },
			["Commitment|shekzeer"] = { 1, 3, 0, 678 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 570 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 567 },
			["Blèsséd|shekzeer"] = { 0, 3, -16, 587 },
			["Makkezi|shekzeer"] = { 0, 3, -17, 587 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 407 },
			["Dkv|garalon"] = { 0, 2, -11, 651 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 587 },
			["Taillung|shekzeer"] = { 1, 1, -14, 680 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 523 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 521 },
			["Myk|shekzeer"] = { 11, 9, 48, 642 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 407 },
			["Mix|shekzeer"] = { 8, 10, 139, 407 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 620 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 700 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 508 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 663 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 707 },
			["Представьте|flamegor"] = { 7, 6, 12, 819 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 831 },
			["Савона|flamegor"] = { 6, 7, -10, 838 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 746 },
			["Gavno|shekzeer"] = { 11, 1, 18, 587 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 586 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 695 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 720 },
			["Ilir|everlook"] = { 6, 3, 6, 767 },
			["Synci|shekzeer"] = { 6, 3, 6, 766 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 650 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 587 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 641 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 618 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 729 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 728 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 587 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 780 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 587 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 587 },
			["Commitment|shekzeer"] = { 1, 3, 0, 678 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 570 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 567 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 777 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 407 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 767 },
			["Dkv|garalon"] = { 0, 2, -11, 651 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 587 },
			["Taillung|shekzeer"] = { 1, 1, -14, 680 },
			["Xúén|shekzeer"] = { 1, 1, 19, 737 },
		},
	},
}

