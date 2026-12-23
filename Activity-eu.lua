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
	built = 1798030826,
	builtText = "2026-12-23 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 646 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 646 },
			["Mix|shekzeer"] = { 0, 1, 0, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 763 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 761 },
			["Myk|shekzeer"] = { 11, 9, 48, 882 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 646 },
			["Mix|shekzeer"] = { 8, 10, 139, 646 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 860 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 940 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 748 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 903 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 947 },
			["Представьте|flamegor"] = { 7, 6, 12, 1059 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1071 },
			["Савона|flamegor"] = { 6, 7, -10, 1078 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 986 },
			["Gavno|shekzeer"] = { 11, 1, 18, 826 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 826 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 935 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 960 },
			["Ilir|everlook"] = { 6, 3, 6, 1006 },
			["Synci|shekzeer"] = { 6, 3, 6, 1006 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 890 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 826 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 881 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 858 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 969 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 968 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 826 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1020 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 826 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 826 },
			["Commitment|shekzeer"] = { 1, 3, 0, 918 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 810 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 807 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1017 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 646 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1006 },
			["Dkv|garalon"] = { 0, 2, -11, 891 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 826 },
			["Taillung|shekzeer"] = { 1, 1, -14, 920 },
			["Xúén|shekzeer"] = { 1, 1, 19, 977 },
		},
	},
}

