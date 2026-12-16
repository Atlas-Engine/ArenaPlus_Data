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
	built = 1797400825,
	builtText = "2026-12-16 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 279 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 280 },
			["Jakamaestro|shekzeer"] = { 5, 1, 1, 305 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 226 },
			["Nattywarrior|shekzeer"] = { 1, 3, 15, 346 },
			["Nollij|shekzeer"] = { 1, 2, -9, 346 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 280 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 226 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 305 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 485 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 488 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 591 },
			["Savexx|shekzeer"] = { 5, 8, -21, 416 },
			["Sofear|everlook"] = { 5, 8, -20, 459 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 517 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 516 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 279 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 280 },
			["Huanita|shekzeer"] = { 0, 9, -51, 384 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 384 },
			["Seera|shekzeer"] = { 3, 5, 26, 587 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 280 },
			["Ivonsa|garalon"] = { 2, 5, -12, 702 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 407 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 346 },
			["Nollij|shekzeer"] = { 2, 4, -14, 346 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 407 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 587 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 392 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 587 },
			["Taillung|shekzeer"] = { 3, 1, 0, 646 },
			["Santanå|shekzeer"] = { 0, 3, 0, 440 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 587 },
			["Commitment|shekzeer"] = { 0, 2, -36, 522 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 280 },
			["Satåna|shekzeer"] = { 2, 0, 6, 642 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 407 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 642 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 476 },
			["Zok|shekzeer"] = { 1, 0, 8, 478 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 226 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 488 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 305 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 485 },
			["Savexx|shekzeer"] = { 6, 13, -39, 416 },
			["Sofear|everlook"] = { 5, 11, -42, 459 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 591 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 517 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 516 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 279 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 280 },
			["Huanita|shekzeer"] = { 0, 9, -51, 384 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 587 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 384 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 587 },
			["Seera|shekzeer"] = { 3, 5, 26, 587 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 280 },
			["Ivonsa|garalon"] = { 2, 5, -12, 702 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 407 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 346 },
			["Nollij|shekzeer"] = { 2, 4, -14, 346 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 407 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 392 },
			["Taillung|shekzeer"] = { 3, 1, 0, 646 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 777 },
			["Santanå|shekzeer"] = { 0, 3, 0, 440 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 587 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 778 },
			["Commitment|shekzeer"] = { 0, 2, -36, 522 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 280 },
			["Satåna|shekzeer"] = { 2, 0, 6, 642 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 407 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 642 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 476 },
			["Zok|shekzeer"] = { 1, 0, 8, 478 },
		},
	},
}

