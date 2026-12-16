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
	built = 1797451219,
	builtText = "2026-12-16 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 7, 1, 50, 39 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 15, 31 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 5, 35, 39 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 125 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 82 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 142 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 142 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 95 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 15, 31 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 166 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 84 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 5, 35, 39 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 125 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 82 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 142 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 142 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 95 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 15, 31 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 166 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 84 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 166 },
			["Rp|shekzeer"] = { 0, 1, -9, 197 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 5, 35, 39 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 125 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 82 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 142 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 142 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 95 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 15, 31 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 166 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 84 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 166 },
			["Rp|shekzeer"] = { 0, 1, -9, 197 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 1066 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 1145 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1325 },
			["Skyráw|shekzeer"] = { 9, 5, 35, 39 },
			["Brazqrx|shekzeer"] = { 7, 6, -16, 1327 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 125 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1255 },
			["Sofear|everlook"] = { 5, 8, -20, 1299 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 82 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1357 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1356 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 1119 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 1120 },
			["Huanita|shekzeer"] = { 0, 9, -51, 1224 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 1224 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 142 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 142 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 1431 },
			["Seera|shekzeer"] = { 3, 5, 26, 1427 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 1120 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 95 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1247 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 1186 },
			["Nollij|shekzeer"] = { 2, 4, -14, 1186 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1247 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 1427 },
			["Biggestegoeu|shekzeer"] = { 5, 0, 15, 31 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 1232 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1427 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 166 },
			["Santanå|shekzeer"] = { 0, 3, 0, 1280 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1427 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1362 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 1120 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1247 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 84 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 166 },
			["Rp|shekzeer"] = { 0, 1, -9, 197 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1316 },
			["Zok|shekzeer"] = { 1, 0, 8, 1318 },
		},
	},
}

