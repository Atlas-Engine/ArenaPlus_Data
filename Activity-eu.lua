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
	built = 1797397223,
	builtText = "2026-12-16 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 1, -1, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 245 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 166 },
			["Savexx|shekzeer"] = { 5, 8, -21, 355 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 219 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 220 },
			["Huanita|shekzeer"] = { 0, 9, -51, 324 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 324 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 220 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 347 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 286 },
			["Nollij|shekzeer"] = { 2, 4, -14, 286 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 347 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 332 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 220 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 166 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 427 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 245 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 425 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 531 },
			["Savexx|shekzeer"] = { 5, 8, -21, 355 },
			["Sofear|everlook"] = { 5, 8, -20, 399 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 457 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 456 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 219 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 220 },
			["Huanita|shekzeer"] = { 0, 9, -51, 324 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 324 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 527 },
			["Seera|shekzeer"] = { 3, 5, 26, 527 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 220 },
			["Ivonsa|garalon"] = { 2, 5, -12, 642 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 347 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 286 },
			["Nollij|shekzeer"] = { 2, 4, -14, 286 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 347 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 332 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 527 },
			["Taillung|shekzeer"] = { 3, 1, 0, 586 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 717 },
			["Santanå|shekzeer"] = { 0, 3, 0, 380 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 527 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 718 },
			["Commitment|shekzeer"] = { 0, 2, -36, 462 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 220 },
			["Satåna|shekzeer"] = { 2, 0, 6, 582 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 347 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 582 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 416 },
			["Zok|shekzeer"] = { 1, 0, 8, 418 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 166 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 427 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 245 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 425 },
			["Savexx|shekzeer"] = { 6, 13, -39, 355 },
			["Sofear|everlook"] = { 5, 11, -42, 399 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 531 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 457 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 456 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 219 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 220 },
			["Huanita|shekzeer"] = { 0, 9, -51, 324 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 527 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 324 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 527 },
			["Seera|shekzeer"] = { 3, 5, 26, 527 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 220 },
			["Ivonsa|garalon"] = { 2, 5, -12, 642 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 347 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 286 },
			["Nollij|shekzeer"] = { 2, 4, -14, 286 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 347 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 332 },
			["Taillung|shekzeer"] = { 3, 1, 0, 586 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 717 },
			["Santanå|shekzeer"] = { 0, 3, 0, 380 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 527 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 718 },
			["Commitment|shekzeer"] = { 0, 2, -36, 462 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 220 },
			["Satåna|shekzeer"] = { 2, 0, 6, 582 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 347 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 582 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 416 },
			["Zok|shekzeer"] = { 1, 0, 8, 418 },
		},
	},
}

