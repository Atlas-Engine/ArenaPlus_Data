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
	built = 1798048826,
	builtText = "2026-12-23 01:00 PM",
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
			["Kream|shekzeer"] = { 12, 11, 36, 1063 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1061 },
			["Myk|shekzeer"] = { 11, 9, 48, 1182 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 946 },
			["Mix|shekzeer"] = { 8, 10, 139, 946 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 1160 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 1240 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 1048 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 1203 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 1247 },
			["Представьте|flamegor"] = { 7, 6, 12, 1359 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1371 },
			["Савона|flamegor"] = { 6, 7, -10, 1378 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 1286 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1126 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1126 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 1235 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 1260 },
			["Ilir|everlook"] = { 6, 3, 6, 1306 },
			["Synci|shekzeer"] = { 6, 3, 6, 1306 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1190 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1126 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 1181 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1158 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 1269 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 1268 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 1126 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1320 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 1126 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1126 },
			["Commitment|shekzeer"] = { 1, 3, 0, 1218 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1110 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1107 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1317 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 946 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1306 },
			["Dkv|garalon"] = { 0, 2, -11, 1191 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 1126 },
			["Taillung|shekzeer"] = { 1, 1, -14, 1220 },
			["Xúén|shekzeer"] = { 1, 1, 19, 1277 },
		},
	},
}

