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
	built = 1798027225,
	builtText = "2026-12-23 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 7, 2, 22, 703 },
			["Вялыйхантер|flamegor"] = { 2, 7, 11, 688 },
			["Цианидвектор|flamegor"] = { 7, 2, 6, 701 },
			["Nightstream|hoptallus"] = { 2, 4, 38, 586 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 586 },
			["Mix|shekzeer"] = { 0, 1, 0, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 703 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 701 },
			["Myk|shekzeer"] = { 11, 9, 48, 822 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 586 },
			["Mix|shekzeer"] = { 8, 10, 139, 586 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 800 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 880 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 688 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 843 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 887 },
			["Представьте|flamegor"] = { 7, 6, 12, 999 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1011 },
			["Савона|flamegor"] = { 6, 7, -10, 1018 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 926 },
			["Gavno|shekzeer"] = { 11, 1, 18, 766 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 766 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 875 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 900 },
			["Ilir|everlook"] = { 6, 3, 6, 946 },
			["Synci|shekzeer"] = { 6, 3, 6, 946 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 830 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 766 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 821 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 798 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 909 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 908 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 766 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 960 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 766 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 766 },
			["Commitment|shekzeer"] = { 1, 3, 0, 858 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 750 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 747 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 957 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 586 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 946 },
			["Dkv|garalon"] = { 0, 2, -11, 831 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 766 },
			["Taillung|shekzeer"] = { 1, 1, -14, 860 },
			["Xúén|shekzeer"] = { 1, 1, 19, 917 },
		},
	},
}

