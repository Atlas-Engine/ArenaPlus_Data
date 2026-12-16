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
	built = 1797447622,
	builtText = "2026-12-16 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Сэнжер|flamegor"] = { 0, 10, -49, 23 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 35 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 65 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 23 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 82 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 82 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 35 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 106 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 106 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 24 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 106 },
			["Rp|shekzeer"] = { 0, 1, -9, 137 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 65 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 23 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 82 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 82 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 35 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 106 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 106 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 24 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 106 },
			["Rp|shekzeer"] = { 0, 1, -9, 137 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 9, 4, 29, 65 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 23 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 82 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 82 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 35 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 106 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 106 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 24 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 106 },
			["Rp|shekzeer"] = { 0, 1, -9, 137 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 1006 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 1085 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1265 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 1267 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 65 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1195 },
			["Sofear|everlook"] = { 5, 8, -20, 1239 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 23 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1297 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1296 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 1059 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 1060 },
			["Huanita|shekzeer"] = { 0, 9, -51, 1164 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 1164 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 82 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 82 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 1371 },
			["Seera|shekzeer"] = { 3, 5, 26, 1367 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 1060 },
			["Missisclone|shekzeer"] = { 5, 2, 8, 35 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1187 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 1126 },
			["Nollij|shekzeer"] = { 2, 4, -14, 1126 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1187 },
			["Skyráw|shekzeer"] = { 2, 4, -15, 106 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 1367 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 1172 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1367 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1426 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 106 },
			["Santanå|shekzeer"] = { 0, 3, 0, 1220 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1367 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1302 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 1060 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1422 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1187 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 24 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1422 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 106 },
			["Rp|shekzeer"] = { 0, 1, -9, 137 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1256 },
			["Zok|shekzeer"] = { 1, 0, 8, 1258 },
		},
	},
}

