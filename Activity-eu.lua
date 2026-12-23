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
	built = 1798045221,
	builtText = "2026-12-23 12:00 PM",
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
			["Kream|shekzeer"] = { 12, 11, 36, 1003 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1001 },
			["Myk|shekzeer"] = { 11, 9, 48, 1122 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 886 },
			["Mix|shekzeer"] = { 8, 10, 139, 886 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 1100 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 1180 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 988 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 1143 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 1187 },
			["Представьте|flamegor"] = { 7, 6, 12, 1299 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1311 },
			["Савона|flamegor"] = { 6, 7, -10, 1318 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 1226 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1066 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1066 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 1174 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 1200 },
			["Ilir|everlook"] = { 6, 3, 6, 1246 },
			["Synci|shekzeer"] = { 6, 3, 6, 1246 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1130 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1066 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 1120 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1098 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 1209 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 1208 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 1066 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1260 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 1066 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1066 },
			["Commitment|shekzeer"] = { 1, 3, 0, 1158 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1050 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1047 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1256 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 886 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1246 },
			["Dkv|garalon"] = { 0, 2, -11, 1131 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 1066 },
			["Taillung|shekzeer"] = { 1, 1, -14, 1160 },
			["Xúén|shekzeer"] = { 1, 1, 19, 1217 },
		},
	},
}

