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
	built = 1798052429,
	builtText = "2026-12-23 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Keyoo|shekzeer"] = { 0, 1, -5, 22 },
			["Taillung|shekzeer"] = { 1, 0, 5, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Keyoo|shekzeer"] = { 0, 1, -5, 22 },
			["Taillung|shekzeer"] = { 1, 0, 5, 24 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Keyoo|shekzeer"] = { 0, 1, -5, 22 },
			["Taillung|shekzeer"] = { 1, 0, 5, 24 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Keyoo|shekzeer"] = { 0, 1, -5, 22 },
			["Taillung|shekzeer"] = { 1, 0, 5, 24 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 12, 11, 36, 1123 },
			["Цианидвектор|flamegor"] = { 12, 11, 9, 1121 },
			["Myk|shekzeer"] = { 11, 9, 48, 1242 },
			["Nightstream|hoptallus"] = { 10, 10, 129, 1006 },
			["Mix|shekzeer"] = { 8, 10, 139, 1006 },
			["Hayvanqt|shekzeer"] = { 7, 9, 88, 1220 },
			["Jaakúx|shekzeer"] = { 8, 8, 0, 1300 },
			["Вялыйхантер|flamegor"] = { 4, 11, 2, 1108 },
			["Skyráw|shekzeer"] = { 8, 5, 37, 1263 },
			["Stopfear|shekzeer"] = { 8, 5, 157, 1307 },
			["Представьте|flamegor"] = { 7, 6, 12, 1419 },
			["Пристилюк|flamegor"] = { 7, 6, 12, 1431 },
			["Савона|flamegor"] = { 6, 7, -10, 1438 },
			["Сэнжер|flamegor"] = { 5, 8, 33, 1346 },
			["Gavno|shekzeer"] = { 11, 1, 18, 1186 },
			["ßonnießlue|shekzeer"] = { 11, 1, 13, 1186 },
			["Grâdoxo|shekzeer"] = { 5, 6, 73, 1295 },
			["Biggestegoeu|shekzeer"] = { 9, 0, 39, 1320 },
			["Ilir|everlook"] = { 6, 3, 6, 1366 },
			["Synci|shekzeer"] = { 6, 3, 6, 1366 },
			["Cheruz|mirage-raceway"] = { 3, 5, 4, 1250 },
			["Eviltamer|mirage-raceway"] = { 3, 5, 10, 1186 },
			["Frannkytv|shekzeer"] = { 5, 3, 6, 1241 },
			["Jaakùx|shekzeer"] = { 2, 5, 42, 1218 },
			["Brazqr|shekzeer"] = { 2, 4, -23, 1329 },
			["Rofmagex|mirage-raceway"] = { 2, 4, -33, 1328 },
			["Blèsséd|shekzeer"] = { 0, 5, -24, 1186 },
			["Brazqrx|shekzeer"] = { 2, 3, -9, 1380 },
			["Makkezi|shekzeer"] = { 0, 5, -30, 1186 },
			["Coldcofeesux|shekzeer"] = { 0, 4, -19, 1186 },
			["Commitment|shekzeer"] = { 1, 3, 0, 1278 },
			["Qopsz|shekzeer"] = { 1, 3, 19, 1170 },
			["Yrsk|shekzeer"] = { 1, 3, 19, 1167 },
			["Rodnichekx|shekzeer"] = { 0, 3, -22, 1377 },
			["Taillung|shekzeer"] = { 2, 1, -9, 24 },
			["Zirkniaq|shekzeer"] = { 0, 3, -5, 1006 },
			["Вполпинка|flamegor"] = { 0, 3, -22, 1366 },
			["Dkv|garalon"] = { 0, 2, -11, 1251 },
			["Madapasaax|shekzeer"] = { 1, 1, -14, 1186 },
			["Xúén|shekzeer"] = { 1, 1, 19, 1337 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 22 },
		},
	},
}

