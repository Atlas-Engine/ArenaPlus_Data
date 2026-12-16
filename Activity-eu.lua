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
	built = 1797429652,
	builtText = "2026-12-16 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 1, -1, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 707 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 968 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 785 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 965 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 1071 },
			["Savexx|shekzeer"] = { 5, 8, -21, 896 },
			["Sofear|everlook"] = { 5, 8, -20, 939 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 997 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 997 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 759 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 760 },
			["Huanita|shekzeer"] = { 0, 9, -51, 865 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 1068 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 865 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 1068 },
			["Seera|shekzeer"] = { 3, 5, 26, 1068 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 761 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1183 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 888 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 826 },
			["Nollij|shekzeer"] = { 2, 4, -14, 826 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 888 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 873 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1126 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1257 },
			["Santanå|shekzeer"] = { 0, 3, 0, 920 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1068 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1258 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1002 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 760 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1122 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 888 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1122 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 957 },
			["Zok|shekzeer"] = { 1, 0, 8, 958 },
		},
	},
}

