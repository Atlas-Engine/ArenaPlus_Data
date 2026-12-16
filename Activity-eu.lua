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
	built = 1797386424,
	builtText = "2026-12-15 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 39 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 40 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 40 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 65 },
			["Madaurmada|shekzeer"] = { 8, 5, 4, 167 },
			["Savexx|shekzeer"] = { 5, 8, -21, 176 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 39 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 40 },
			["Huanita|shekzeer"] = { 0, 9, -51, 144 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 144 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 40 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 167 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 106 },
			["Nollij|shekzeer"] = { 2, 4, -14, 106 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 167 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 152 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 40 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 65 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 245 },
			["Madaurmada|shekzeer"] = { 13, 6, 13, 167 },
			["Brazqrx|shekzeer"] = { 7, 6, -16, 247 },
			["Savexx|shekzeer"] = { 5, 8, -21, 176 },
			["Sofear|everlook"] = { 5, 8, -20, 219 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 277 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 276 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 39 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 40 },
			["Huanita|shekzeer"] = { 0, 9, -51, 144 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 144 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 351 },
			["Seera|shekzeer"] = { 3, 5, 26, 347 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 40 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 167 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 106 },
			["Nollij|shekzeer"] = { 2, 4, -14, 106 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 167 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 347 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 152 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 347 },
			["Santanå|shekzeer"] = { 0, 3, 0, 200 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 347 },
			["Commitment|shekzeer"] = { 0, 2, -36, 282 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 40 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 167 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 236 },
			["Zok|shekzeer"] = { 1, 0, 8, 238 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 8, 13, -86, 247 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 65 },
			["Madaurmada|shekzeer"] = { 14, 6, 20, 167 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 245 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 351 },
			["Savexx|shekzeer"] = { 5, 8, -21, 176 },
			["Sofear|everlook"] = { 5, 8, -20, 219 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 277 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 276 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 39 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 40 },
			["Huanita|shekzeer"] = { 0, 9, -51, 144 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 347 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 144 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 347 },
			["Seera|shekzeer"] = { 3, 5, 26, 347 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 40 },
			["Ivonsa|garalon"] = { 2, 5, -12, 462 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 167 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 106 },
			["Nollij|shekzeer"] = { 2, 4, -14, 106 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 167 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 152 },
			["Taillung|shekzeer"] = { 3, 1, 0, 406 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 537 },
			["Santanå|shekzeer"] = { 0, 3, 0, 200 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 347 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 538 },
			["Commitment|shekzeer"] = { 0, 2, -36, 282 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 40 },
			["Satåna|shekzeer"] = { 2, 0, 6, 402 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 167 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 402 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 236 },
			["Zok|shekzeer"] = { 1, 0, 8, 238 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 9, 15, -80, 247 },
			["Madaurmada|shekzeer"] = { 14, 7, 6, 167 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 65 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 245 },
			["Savexx|shekzeer"] = { 6, 13, -39, 176 },
			["Sofear|everlook"] = { 5, 11, -42, 219 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 351 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 277 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 276 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 39 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 40 },
			["Huanita|shekzeer"] = { 0, 9, -51, 144 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 347 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 144 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 347 },
			["Seera|shekzeer"] = { 3, 5, 26, 347 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 40 },
			["Ivonsa|garalon"] = { 2, 5, -12, 462 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 167 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 106 },
			["Nollij|shekzeer"] = { 2, 4, -14, 106 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 167 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 152 },
			["Taillung|shekzeer"] = { 3, 1, 0, 406 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 1427 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 537 },
			["Santanå|shekzeer"] = { 0, 3, 0, 200 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 347 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 538 },
			["Commitment|shekzeer"] = { 0, 2, -36, 282 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 40 },
			["Satåna|shekzeer"] = { 2, 0, 6, 402 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 167 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 402 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 236 },
			["Zok|shekzeer"] = { 1, 0, 8, 238 },
		},
	},
}

