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
	built = 1797436833,
	builtText = "2026-12-16 11:00 AM",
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
			["Madaurmada|shekzeer"] = { 18, 7, 12, 827 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 1088 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 905 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1085 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 1191 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1016 },
			["Sofear|everlook"] = { 5, 8, -20, 1059 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1117 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1117 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 879 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 880 },
			["Huanita|shekzeer"] = { 0, 9, -51, 984 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 984 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 1188 },
			["Seera|shekzeer"] = { 3, 5, 26, 1188 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 880 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1302 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1008 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 946 },
			["Nollij|shekzeer"] = { 2, 4, -14, 946 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1008 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 992 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1188 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1246 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1377 },
			["Santanå|shekzeer"] = { 0, 3, 0, 1040 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1188 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1378 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1122 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 880 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1242 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1008 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1242 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1077 },
			["Zok|shekzeer"] = { 1, 0, 8, 1078 },
		},
	},
}

