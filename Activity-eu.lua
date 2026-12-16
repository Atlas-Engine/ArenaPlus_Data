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
	built = 1797382822,
	builtText = "2026-12-15 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 5, 1, 1, 5 },
			["Nattywarrior|shekzeer"] = { 1, 3, 15, 46 },
			["Nollij|shekzeer"] = { 1, 2, -9, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 5 },
			["Madaurmada|shekzeer"] = { 8, 5, 4, 107 },
			["Savexx|shekzeer"] = { 5, 8, -21, 115 },
			["Sofear|everlook"] = { 5, 8, -20, 159 },
			["Huanita|shekzeer"] = { 0, 9, -51, 84 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 84 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 107 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 46 },
			["Nollij|shekzeer"] = { 2, 4, -14, 46 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 107 },
			["Angrycubanx|shekzeer"] = { 4, 1, 19, 97 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 92 },
			["Santanå|shekzeer"] = { 0, 3, 0, 140 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 107 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 176 },
			["Zok|shekzeer"] = { 1, 0, 8, 178 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 5 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 185 },
			["Madaurmada|shekzeer"] = { 13, 6, 13, 107 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 187 },
			["Savexx|shekzeer"] = { 5, 8, -21, 115 },
			["Sofear|everlook"] = { 5, 8, -20, 159 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 217 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 216 },
			["Huanita|shekzeer"] = { 0, 9, -51, 84 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 84 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 291 },
			["Seera|shekzeer"] = { 3, 5, 26, 287 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 107 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 46 },
			["Nollij|shekzeer"] = { 2, 4, -14, 46 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 107 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 287 },
			["Angrycubanx|shekzeer"] = { 4, 1, 19, 97 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 92 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 287 },
			["Taillung|shekzeer"] = { 3, 1, 0, 346 },
			["Santanå|shekzeer"] = { 0, 3, 0, 140 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 287 },
			["Commitment|shekzeer"] = { 0, 2, -36, 222 },
			["Satåna|shekzeer"] = { 2, 0, 6, 342 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 107 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 342 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 176 },
			["Zok|shekzeer"] = { 1, 0, 8, 178 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 13, -86, 187 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 5 },
			["Madaurmada|shekzeer"] = { 14, 6, 20, 107 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 185 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 291 },
			["Savexx|shekzeer"] = { 5, 8, -21, 115 },
			["Sofear|everlook"] = { 5, 8, -20, 159 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 217 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 216 },
			["Huanita|shekzeer"] = { 0, 9, -51, 84 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 287 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 84 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 287 },
			["Seera|shekzeer"] = { 3, 5, 26, 287 },
			["Ivonsa|garalon"] = { 2, 5, -12, 402 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 107 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 46 },
			["Nollij|shekzeer"] = { 2, 4, -14, 46 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 107 },
			["Angrycubanx|shekzeer"] = { 4, 1, 19, 97 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 92 },
			["Taillung|shekzeer"] = { 3, 1, 0, 346 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 477 },
			["Santanå|shekzeer"] = { 0, 3, 0, 140 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 287 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 478 },
			["Commitment|shekzeer"] = { 0, 2, -36, 222 },
			["Satåna|shekzeer"] = { 2, 0, 6, 342 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 107 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 342 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 176 },
			["Zok|shekzeer"] = { 1, 0, 8, 178 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 17, -13, 115 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 187 },
			["Sofear|everlook"] = { 9, 13, -2, 159 },
			["Madaurmada|shekzeer"] = { 14, 7, 6, 107 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 5 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 185 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 291 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 217 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 216 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 1420 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 1425 },
			["Huanita|shekzeer"] = { 0, 9, -51, 84 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 287 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 84 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 287 },
			["Seera|shekzeer"] = { 3, 5, 26, 287 },
			["Ivonsa|garalon"] = { 2, 5, -12, 402 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 107 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 46 },
			["Nollij|shekzeer"] = { 2, 4, -14, 46 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 107 },
			["Angrycubanx|shekzeer"] = { 4, 1, 19, 97 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 92 },
			["Satåna|shekzeer"] = { 3, 1, -10, 342 },
			["Taillung|shekzeer"] = { 3, 1, 0, 346 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 1367 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 477 },
			["Santanå|shekzeer"] = { 0, 3, 0, 140 },
			["Vêrcêttîx|shekzeer"] = { 3, 0, 8, 342 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 287 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 478 },
			["Commitment|shekzeer"] = { 0, 2, -36, 222 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 107 },
			["Kream|shekzeer"] = { 0, 1, -4, 1434 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 176 },
			["Zok|shekzeer"] = { 1, 0, 8, 178 },
		},
	},
}

