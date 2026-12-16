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
	built = 1797440422,
	builtText = "2026-12-16 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Rp|shekzeer"] = { 0, 1, -9, 17 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rp|shekzeer"] = { 0, 1, -9, 17 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rp|shekzeer"] = { 0, 1, -9, 17 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rp|shekzeer"] = { 0, 1, -9, 17 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 886 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 1147 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 965 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1145 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 1251 },
			["Savexx|shekzeer"] = { 5, 8, -21, 1075 },
			["Sofear|everlook"] = { 5, 8, -20, 1119 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1177 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1176 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 939 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 940 },
			["Huanita|shekzeer"] = { 0, 9, -51, 1044 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 1044 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 1247 },
			["Seera|shekzeer"] = { 3, 5, 26, 1247 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 940 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1362 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 1067 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 1006 },
			["Nollij|shekzeer"] = { 2, 4, -14, 1006 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 1067 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 1052 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1247 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1306 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1437 },
			["Santanå|shekzeer"] = { 0, 3, 0, 1100 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1247 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1438 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1182 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 940 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1302 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 1067 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1302 },
			["Rp|shekzeer"] = { 0, 1, -9, 17 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1136 },
			["Zok|shekzeer"] = { 1, 0, 8, 1138 },
		},
	},
}

