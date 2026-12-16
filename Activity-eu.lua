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
	built = 1797408022,
	builtText = "2026-12-16 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 1, -1, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 346 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 425 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 605 },
			["Brazqrx|shekzeer"] = { 7, 6, -16, 607 },
			["Savexx|shekzeer"] = { 5, 8, -21, 535 },
			["Sofear|everlook"] = { 5, 8, -20, 579 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 637 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 636 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 399 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 400 },
			["Huanita|shekzeer"] = { 0, 9, -51, 504 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 504 },
			["Seaudpurin|shekzeer"] = { 3, 5, 33, 711 },
			["Seera|shekzeer"] = { 3, 5, 26, 707 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 400 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 527 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 466 },
			["Nollij|shekzeer"] = { 2, 4, -14, 466 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 527 },
			["Abdiwallahi|shekzeer"] = { 1, 4, -29, 707 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 512 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 707 },
			["Santanå|shekzeer"] = { 0, 3, 0, 560 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 707 },
			["Commitment|shekzeer"] = { 0, 2, -36, 642 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 400 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 527 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 596 },
			["Zok|shekzeer"] = { 1, 0, 8, 598 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 346 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 607 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 425 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 605 },
			["Savexx|shekzeer"] = { 6, 13, -39, 535 },
			["Sofear|everlook"] = { 5, 11, -42, 579 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 711 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 637 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 636 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 399 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 400 },
			["Huanita|shekzeer"] = { 0, 9, -51, 504 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 707 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 504 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 707 },
			["Seera|shekzeer"] = { 3, 5, 26, 707 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 400 },
			["Ivonsa|garalon"] = { 2, 5, -12, 822 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 527 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 466 },
			["Nollij|shekzeer"] = { 2, 4, -14, 466 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 527 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 512 },
			["Taillung|shekzeer"] = { 3, 1, 0, 766 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 897 },
			["Santanå|shekzeer"] = { 0, 3, 0, 560 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 707 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 898 },
			["Commitment|shekzeer"] = { 0, 2, -36, 642 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 400 },
			["Satåna|shekzeer"] = { 2, 0, 6, 762 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 527 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 762 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 596 },
			["Zok|shekzeer"] = { 1, 0, 8, 598 },
		},
	},
}

