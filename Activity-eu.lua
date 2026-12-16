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
	built = 1797393622,
	builtText = "2026-12-15 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 159 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 160 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 106 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 160 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 185 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 106 },
			["Savexx|shekzeer"] = { 5, 8, -21, 295 },
			["Sofear|everlook"] = { 5, 8, -20, 339 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 159 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 160 },
			["Huanita|shekzeer"] = { 0, 9, -51, 264 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 264 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 160 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 287 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 226 },
			["Nollij|shekzeer"] = { 2, 4, -14, 226 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 287 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 272 },
			["Santanå|shekzeer"] = { 0, 3, 0, 320 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 160 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 287 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 356 },
			["Zok|shekzeer"] = { 1, 0, 8, 358 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 106 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 367 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 185 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 365 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 471 },
			["Savexx|shekzeer"] = { 5, 8, -21, 295 },
			["Sofear|everlook"] = { 5, 8, -20, 339 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 397 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 396 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 159 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 160 },
			["Huanita|shekzeer"] = { 0, 9, -51, 264 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 264 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 467 },
			["Seera|shekzeer"] = { 3, 5, 26, 467 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 160 },
			["Ivonsa|garalon"] = { 2, 5, -12, 582 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 287 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 226 },
			["Nollij|shekzeer"] = { 2, 4, -14, 226 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 287 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 272 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 467 },
			["Taillung|shekzeer"] = { 3, 1, 0, 526 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 657 },
			["Santanå|shekzeer"] = { 0, 3, 0, 320 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 467 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 658 },
			["Commitment|shekzeer"] = { 0, 2, -36, 402 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 160 },
			["Satåna|shekzeer"] = { 2, 0, 6, 522 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 287 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 522 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 356 },
			["Zok|shekzeer"] = { 1, 0, 8, 358 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 106 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 367 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 185 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 365 },
			["Savexx|shekzeer"] = { 6, 13, -39, 295 },
			["Sofear|everlook"] = { 5, 11, -42, 339 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 471 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 397 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 396 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 159 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 160 },
			["Huanita|shekzeer"] = { 0, 9, -51, 264 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 467 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 264 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 467 },
			["Seera|shekzeer"] = { 3, 5, 26, 467 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 160 },
			["Ivonsa|garalon"] = { 2, 5, -12, 582 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 287 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 226 },
			["Nollij|shekzeer"] = { 2, 4, -14, 226 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 287 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 272 },
			["Taillung|shekzeer"] = { 3, 1, 0, 526 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 657 },
			["Santanå|shekzeer"] = { 0, 3, 0, 320 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 467 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 658 },
			["Commitment|shekzeer"] = { 0, 2, -36, 402 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 160 },
			["Satåna|shekzeer"] = { 2, 0, 6, 522 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 287 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 522 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 356 },
			["Zok|shekzeer"] = { 1, 0, 8, 358 },
		},
	},
}

