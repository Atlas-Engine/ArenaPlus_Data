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
	built = 1797418822,
	builtText = "2026-12-16 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 605 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 526 },
			["Savexx|shekzeer"] = { 5, 8, -21, 715 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 579 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 580 },
			["Huanita|shekzeer"] = { 0, 9, -51, 684 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 684 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 580 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 707 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 646 },
			["Nollij|shekzeer"] = { 2, 4, -14, 646 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 707 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 692 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 580 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 526 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 787 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 605 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 785 },
			["Savexx|shekzeer"] = { 6, 13, -39, 715 },
			["Sofear|everlook"] = { 5, 11, -42, 759 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 891 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 817 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 816 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 579 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 580 },
			["Huanita|shekzeer"] = { 0, 9, -51, 684 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 887 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 684 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 887 },
			["Seera|shekzeer"] = { 3, 5, 26, 887 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 580 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1002 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 707 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 646 },
			["Nollij|shekzeer"] = { 2, 4, -14, 646 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 707 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 692 },
			["Taillung|shekzeer"] = { 3, 1, 0, 946 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1077 },
			["Santanå|shekzeer"] = { 0, 3, 0, 740 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 887 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1078 },
			["Commitment|shekzeer"] = { 0, 2, -36, 822 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 580 },
			["Satåna|shekzeer"] = { 2, 0, 6, 942 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 707 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 942 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 776 },
			["Zok|shekzeer"] = { 1, 0, 8, 778 },
		},
	},
}

