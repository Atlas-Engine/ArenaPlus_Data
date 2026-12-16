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
	built = 1797454822,
	builtText = "2026-12-16 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Synci|shekzeer"] = { 7, 8, -9, 22 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 4 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 36 },
			["Ilir|everlook"] = { 6, 6, 3, 46 },
			["Missisclone|shekzeer"] = { 3, 3, -3, 46 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 22 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 25 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 14, 30 },
			["Cavitas|everlook"] = { 1, 0, 7, 15 },
			["Chunglee|everlook"] = { 0, 1, -2, 11 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 37 },
			["Skyráw|shekzeer"] = { 0, 1, -12, 46 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 48 },
			["Xuen|everlook"] = { 1, 0, 7, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Synci|shekzeer"] = { 7, 8, -9, 22 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 4 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 46 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 36 },
			["Ilir|everlook"] = { 6, 6, 3, 46 },
			["Сэнжер|flamegor"] = { 0, 10, -49, 143 },
			["Skyráw|shekzeer"] = { 7, 2, 38, 46 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 30 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 22 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 25 },
			["Aereus|shekzeer"] = { 3, 0, 15, 60 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 144 },
			["Cavitas|everlook"] = { 1, 0, 7, 15 },
			["Chunglee|everlook"] = { 0, 1, -2, 11 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 37 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 48 },
			["Xuen|everlook"] = { 1, 0, 7, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 6, 23, 46 },
			["Synci|shekzeer"] = { 7, 8, -9, 22 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 185 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 4 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 46 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 36 },
			["Ilir|everlook"] = { 6, 6, 3, 46 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 143 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 202 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 202 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 30 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 22 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 25 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 226 },
			["Aereus|shekzeer"] = { 3, 0, 15, 60 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 144 },
			["Cavitas|everlook"] = { 1, 0, 7, 15 },
			["Chunglee|everlook"] = { 0, 1, -2, 11 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 37 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 226 },
			["Rp|shekzeer"] = { 0, 1, -9, 257 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 48 },
			["Xuen|everlook"] = { 1, 0, 7, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 6, 23, 46 },
			["Synci|shekzeer"] = { 7, 8, -9, 22 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 185 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 4 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 46 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 36 },
			["Ilir|everlook"] = { 6, 6, 3, 46 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 143 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 202 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 202 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 30 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 22 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 25 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 226 },
			["Aereus|shekzeer"] = { 3, 0, 15, 60 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 144 },
			["Cavitas|everlook"] = { 1, 0, 7, 15 },
			["Chunglee|everlook"] = { 0, 1, -2, 11 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 37 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 226 },
			["Rp|shekzeer"] = { 0, 1, -9, 257 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 48 },
			["Xuen|everlook"] = { 1, 0, 7, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 1205 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 1126 },
			["Skyráw|shekzeer"] = { 9, 6, 23, 46 },
			["Synci|shekzeer"] = { 7, 8, -9, 22 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 185 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 4 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 46 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 36 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1315 },
			["Sofear|everlook"] = { 5, 8, -20, 1359 },
			["Ilir|everlook"] = { 6, 6, 3, 46 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 143 },
			["Brazqrx|shekzeer"] = { 6, 5, -8, 1387 },
			["Enjoybro|shekzeer"] = { 6, 5, -8, 1385 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 1179 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 1180 },
			["Huanita|shekzeer"] = { 0, 9, -51, 1284 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 1284 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 202 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 202 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 1180 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 30 },
			["Rainbôwrider|shekzeer"] = { 2, 5, -12, 1417 },
			["Sumtinrother|shekzeer"] = { 2, 5, -12, 1416 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1307 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 1246 },
			["Nollij|shekzeer"] = { 2, 4, -14, 1246 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1307 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 22 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 25 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 1292 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 226 },
			["Aereus|shekzeer"] = { 3, 0, 15, 60 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1422 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 1180 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1307 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 144 },
			["Cavitas|everlook"] = { 1, 0, 7, 15 },
			["Chunglee|everlook"] = { 0, 1, -2, 11 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 37 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 226 },
			["Rp|shekzeer"] = { 0, 1, -9, 257 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 48 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1376 },
			["Xuen|everlook"] = { 1, 0, 7, 15 },
			["Zok|shekzeer"] = { 1, 0, 8, 1378 },
		},
	},
}

