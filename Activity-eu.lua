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
	built = 1798041630,
	builtText = "2026-12-23 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 943 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 941 },
			["Myk|shekzeer"] = { 11, 9, 48, 1062 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 826 },
			["Mix|shekzeer"] = { 8, 10, 139, 826 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 1040 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 1120 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 928 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 1083 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 1127 },
			["Представьте|flamegor"] = { 7, 6, 12, 1239 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1251 },
			["Савона|flamegor"] = { 6, 7, -10, 1258 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 1166 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1006 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1006 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 1115 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 1140 },
			["Ilir|everlook"] = { 6, 3, 6, 1186 },
			["Synci|shekzeer"] = { 6, 3, 6, 1186 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1070 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1006 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 1061 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1038 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 1149 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 1148 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 1006 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1200 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 1006 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1006 },
			["Commitment|shekzeer"] = { 1, 3, 0, 1098 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 990 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 987 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1197 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 826 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1186 },
			["Dkv|garalon"] = { 0, 2, -11, 1071 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 1006 },
			["Taillung|shekzeer"] = { 1, 1, -14, 1100 },
			["Xúén|shekzeer"] = { 1, 1, 19, 1157 },
		},
	},
}

