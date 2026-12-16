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
	built = 1797411626,
	builtText = "2026-12-16 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 485 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 406 },
			["Savexx|shekzeer"] = { 5, 8, -21, 596 },
			["Sofear|everlook"] = { 5, 8, -20, 639 },
			["Brazqrx|shekzeer"] = { 6, 5, -8, 668 },
			["Enjoybro|shekzeer"] = { 6, 5, -8, 665 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 459 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 460 },
			["Huanita|shekzeer"] = { 0, 9, -51, 564 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 564 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 460 },
			["Rainbôwrider|shekzeer"] = { 2, 5, -12, 697 },
			["Sumtinrother|shekzeer"] = { 2, 5, -12, 696 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 587 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 526 },
			["Nollij|shekzeer"] = { 2, 4, -14, 526 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 587 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 572 },
			["Santanå|shekzeer"] = { 0, 3, 0, 620 },
			["Commitment|shekzeer"] = { 0, 2, -36, 702 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 460 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 587 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 656 },
			["Zok|shekzeer"] = { 1, 0, 8, 658 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 406 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 668 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 485 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 665 },
			["Savexx|shekzeer"] = { 6, 13, -39, 596 },
			["Sofear|everlook"] = { 5, 11, -42, 639 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 771 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 697 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 696 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 459 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 460 },
			["Huanita|shekzeer"] = { 0, 9, -51, 564 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 767 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 564 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 767 },
			["Seera|shekzeer"] = { 3, 5, 26, 767 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 460 },
			["Ivonsa|garalon"] = { 2, 5, -12, 882 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 587 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 526 },
			["Nollij|shekzeer"] = { 2, 4, -14, 526 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 587 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 572 },
			["Taillung|shekzeer"] = { 3, 1, 0, 826 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 957 },
			["Santanå|shekzeer"] = { 0, 3, 0, 620 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 767 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 958 },
			["Commitment|shekzeer"] = { 0, 2, -36, 702 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 460 },
			["Satåna|shekzeer"] = { 2, 0, 6, 822 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 587 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 822 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 656 },
			["Zok|shekzeer"] = { 1, 0, 8, 658 },
		},
	},
}

