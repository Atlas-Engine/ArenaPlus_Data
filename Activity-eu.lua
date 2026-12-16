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
	built = 1797404422,
	builtText = "2026-12-16 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 339 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 340 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 286 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 340 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 286 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 365 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 545 },
			["Brazqrx|shekzeer"] = { 8, 10, -45, 547 },
			["Savexx|shekzeer"] = { 5, 8, -21, 475 },
			["Sofear|everlook"] = { 5, 8, -20, 519 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 577 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 576 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 339 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 340 },
			["Huanita|shekzeer"] = { 0, 9, -51, 444 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 444 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 651 },
			["Seera|shekzeer"] = { 3, 5, 26, 647 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 340 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 467 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 406 },
			["Nollij|shekzeer"] = { 2, 4, -14, 406 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 467 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 647 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 452 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 647 },
			["Taillung|shekzeer"] = { 3, 1, 0, 706 },
			["Santanå|shekzeer"] = { 0, 3, 0, 500 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 647 },
			["Commitment|shekzeer"] = { 0, 2, -36, 582 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 340 },
			["Satåna|shekzeer"] = { 2, 0, 6, 702 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 467 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 702 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 536 },
			["Zok|shekzeer"] = { 1, 0, 8, 538 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 286 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 547 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 365 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 545 },
			["Savexx|shekzeer"] = { 6, 13, -39, 475 },
			["Sofear|everlook"] = { 5, 11, -42, 519 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 651 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 577 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 576 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 339 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 340 },
			["Huanita|shekzeer"] = { 0, 9, -51, 444 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 647 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 444 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 647 },
			["Seera|shekzeer"] = { 3, 5, 26, 647 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 340 },
			["Ivonsa|garalon"] = { 2, 5, -12, 762 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 467 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 406 },
			["Nollij|shekzeer"] = { 2, 4, -14, 406 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 467 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 452 },
			["Taillung|shekzeer"] = { 3, 1, 0, 706 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 837 },
			["Santanå|shekzeer"] = { 0, 3, 0, 500 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 647 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 838 },
			["Commitment|shekzeer"] = { 0, 2, -36, 582 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 340 },
			["Satåna|shekzeer"] = { 2, 0, 6, 702 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 467 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 702 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 536 },
			["Zok|shekzeer"] = { 1, 0, 8, 538 },
		},
	},
}

