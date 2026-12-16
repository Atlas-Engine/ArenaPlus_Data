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
	built = 1797444021,
	builtText = "2026-12-16 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 5 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 22 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 22 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 46 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 46 },
			["Сэнжер|flamegor"] = { 0, 2, -10, 46 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 5 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 22 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 22 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 46 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 46 },
			["Сэнжер|flamegor"] = { 0, 2, -10, 46 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 46 },
			["Rp|shekzeer"] = { 0, 1, -9, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 5 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 22 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 22 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 46 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 46 },
			["Сэнжер|flamegor"] = { 0, 2, -10, 46 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 46 },
			["Rp|shekzeer"] = { 0, 1, -9, 77 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 5 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 22 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 22 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 46 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 46 },
			["Сэнжер|flamegor"] = { 0, 2, -10, 46 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 46 },
			["Rp|shekzeer"] = { 0, 1, -9, 77 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 946 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 1025 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1205 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 1207 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 1311 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 5 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1135 },
			["Sofear|everlook"] = { 5, 8, -20, 1179 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1237 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1236 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 999 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 1000 },
			["Huanita|shekzeer"] = { 0, 9, -51, 1104 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 1104 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 22 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 22 },
			["Seera|shekzeer"] = { 3, 5, 26, 1307 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 1000 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1422 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1127 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 1066 },
			["Nollij|shekzeer"] = { 2, 4, -14, 1066 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1127 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 46 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 1307 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 1112 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1307 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1366 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 46 },
			["Santanå|shekzeer"] = { 0, 3, 0, 1160 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1307 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1242 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 1000 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1361 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1127 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1362 },
			["Сэнжер|flamegor"] = { 0, 2, -10, 46 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 46 },
			["Rp|shekzeer"] = { 0, 1, -9, 77 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1196 },
			["Zok|shekzeer"] = { 1, 0, 8, 1198 },
		},
	},
}

