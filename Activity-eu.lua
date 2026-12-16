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
	built = 1797433226,
	builtText = "2026-12-16 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 18, 7, 12, 766 },
			["Brazqrx|shekzeer"] = { 8, 13, -86, 1028 },
			["Jakamaestro|shekzeer"] = { 13, 7, 4, 845 },
			["Enjoybro|shekzeer"] = { 9, 10, -36, 1025 },
			["Seaudpurin|shekzeer"] = { 5, 10, 26, 1131 },
			["Savexx|shekzeer"] = { 5, 8, -21, 956 },
			["Sofear|everlook"] = { 5, 8, -20, 999 },
			["Rainbôwrider|shekzeer"] = { 4, 6, 13, 1057 },
			["Sumtinrother|shekzeer"] = { 4, 6, 13, 1056 },
			["Talbyfirst|shekzeer"] = { 3, 7, -6, 819 },
			["Twarlx|shekzeer"] = { 3, 7, -11, 820 },
			["Huanita|shekzeer"] = { 0, 9, -51, 924 },
			["Tackiella|shekzeer"] = { 0, 9, -49, 924 },
			["Abdiwallahi|shekzeer"] = { 1, 7, -71, 1127 },
			["Seera|shekzeer"] = { 3, 5, 26, 1127 },
			["Angrycubanx|shekzeer"] = { 6, 1, 32, 820 },
			["Ivonsa|garalon"] = { 2, 5, -12, 1242 },
			["Cavitaas|ook-ook"] = { 6, 0, 38, 947 },
			["Nattywarrior|shekzeer"] = { 2, 4, 29, 886 },
			["Nollij|shekzeer"] = { 2, 4, -14, 886 },
			["Sixtyzen|everlook"] = { 6, 0, 38, 947 },
			["Sugarbear|shekzeer"] = { 4, 1, 49, 932 },
			["Madapasaax|shekzeer"] = { 3, 1, 4, 1127 },
			["Taillung|shekzeer"] = { 3, 1, 0, 1186 },
			["Crazyskill|shekzeer"] = { 3, 0, 51, 1317 },
			["Santanå|shekzeer"] = { 0, 3, 0, 980 },
			["Vercettixx|shekzeer"] = { 3, 0, 9, 1127 },
			["Цианидвектор|flamegor"] = { 3, 0, 54, 1318 },
			["Commitment|shekzeer"] = { 0, 2, -36, 1062 },
			["Noneedrof|shekzeer"] = { 2, 0, 46, 820 },
			["Satåna|shekzeer"] = { 2, 0, 6, 1182 },
			["Tilirao|mirage-raceway"] = { 0, 2, 0, 947 },
			["Vêrcêttîx|shekzeer"] = { 2, 0, 6, 1182 },
			["Srtwhippa|everlook"] = { 1, 0, 10, 1016 },
			["Zok|shekzeer"] = { 1, 0, 8, 1018 },
		},
	},
}

