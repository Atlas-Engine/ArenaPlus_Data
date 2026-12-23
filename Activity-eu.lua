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
	built = 1798034452,
	builtText = "2026-12-23 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 2, 4, 38, 707 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 707 },
			["Mix|shekzeer"] = { 0, 1, 0, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 823 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 821 },
			["Myk|shekzeer"] = { 11, 9, 48, 942 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 707 },
			["Mix|shekzeer"] = { 8, 10, 139, 707 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 921 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 1001 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 808 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 963 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 1007 },
			["Представьте|flamegor"] = { 7, 6, 12, 1119 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1132 },
			["Савона|flamegor"] = { 6, 7, -10, 1139 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 1046 },
			["Gavno|shekzeer"] = { 11, 1, 18, 887 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 886 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 995 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 1020 },
			["Ilir|everlook"] = { 6, 3, 6, 1067 },
			["Synci|shekzeer"] = { 6, 3, 6, 1066 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 951 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 887 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 941 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 919 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 1029 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 1029 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 887 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1081 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 887 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 887 },
			["Commitment|shekzeer"] = { 1, 3, 0, 978 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 870 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 868 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1077 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 707 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1067 },
			["Dkv|garalon"] = { 0, 2, -11, 952 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 887 },
			["Taillung|shekzeer"] = { 1, 1, -14, 981 },
			["Xúén|shekzeer"] = { 1, 1, 19, 1037 },
		},
	},
}

