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
	built = 1797422424,
	builtText = "2026-12-16 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 639 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 640 },
			["Jakamaestro|shekzeer"] = { 5, 1, 1, 665 },
			["Madaurmada|shekzeer"] = { 5, 1, -1, 586 },
			["Nattywarrior|shekzeer"] = { 1, 3, 15, 706 },
			["Nollij|shekzeer"] = { 1, 2, -9, 706 },
			["Angrycubanx|shekzeer"] = { 2, 0, 13, 640 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 19, 7, 19, 586 },
			["Brazqrx|shekzeer"] = { 9, 15, -80, 847 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 665 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 845 },
			["Savexx|shekzeer"] = { 6, 13, -39, 776 },
			["Sofear|everlook"] = { 5, 11, -42, 819 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 951 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 877 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 876 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 639 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 640 },
			["Huanita|shekzeer"] = { 0, 9, -51, 744 },
			["Madapasaax|shekzeer"] = { 7, 2, 9, 947 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 744 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 947 },
			["Seera|shekzeer"] = { 3, 5, 26, 947 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 640 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1062 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 767 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 706 },
			["Nollij|shekzeer"] = { 2, 4, -14, 706 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 767 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 752 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1006 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1137 },
			["Santanå|shekzeer"] = { 0, 3, 0, 800 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 947 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1138 },
			["Commitment|shekzeer"] = { 0, 2, -36, 882 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 640 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1002 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 767 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1002 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 836 },
			["Zok|shekzeer"] = { 1, 0, 8, 838 },
		},
	},
}

