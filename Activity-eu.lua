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
	built = 1797415223,
	builtText = "2026-12-16 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 13, 6, 9, 545 },
			["Madaurmada|shekzeer"] = { 13, 6, 3, 466 },
			["Savexx|shekzeer"] = { 5, 8, -21, 655 },
			["Sofear|everlook"] = { 5, 8, -20, 699 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 519 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 520 },
			["Huanita|shekzeer"] = { 0, 9, -51, 624 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 624 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 520 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 647 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 586 },
			["Nollij|shekzeer"] = { 2, 4, -14, 586 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 647 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 632 },
			["Santanå|shekzeer"] = { 0, 3, 0, 680 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 520 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 647 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 716 },
			["Zok|shekzeer"] = { 1, 0, 8, 718 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 466 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 727 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 545 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 725 },
			["Savexx|shekzeer"] = { 6, 13, -39, 655 },
			["Sofear|everlook"] = { 5, 11, -42, 699 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 831 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 757 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 756 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 519 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 520 },
			["Huanita|shekzeer"] = { 0, 9, -51, 624 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 827 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 624 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 827 },
			["Seera|shekzeer"] = { 3, 5, 26, 827 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 520 },
			["Ivonsa|garalon"] = { 2, 5, -12, 942 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 647 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 586 },
			["Nollij|shekzeer"] = { 2, 4, -14, 586 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 647 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 632 },
			["Taillung|shekzeer"] = { 3, 1, 0, 886 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1017 },
			["Santanå|shekzeer"] = { 0, 3, 0, 680 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 827 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1018 },
			["Commitment|shekzeer"] = { 0, 2, -36, 762 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 520 },
			["Satåna|shekzeer"] = { 2, 0, 6, 882 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 647 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 882 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 716 },
			["Zok|shekzeer"] = { 1, 0, 8, 718 },
		},
	},
}

