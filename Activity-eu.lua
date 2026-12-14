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
	built = 1797256821,
	builtText = "2026-12-14 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mosskobold|shekzeer"] = { 0, 2, 0, 101 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 95 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mosskobold|shekzeer"] = { 0, 2, 0, 101 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 95 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 707 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 707 },
			["Apologies|shekzeer"] = { 2, 3, -52, 707 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 101 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 95 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 707 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 977 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 1029 },
			["Marlk|shekzeer"] = { 7, 13, -24, 1122 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 790 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1138 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1138 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1176 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 841 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1002 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1003 },
			["Mythrugun|garalon"] = { 3, 8, -31, 967 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 962 },
			["Yhwatch|shekzeer"] = { 9, 2, 20, 95 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1045 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1045 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 849 },
			["Mxx|shekzeer"] = { 3, 6, 14, 842 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 707 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1190 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1048 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1067 },
			["Apologies|shekzeer"] = { 2, 4, -63, 707 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1251 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 988 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1067 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 887 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1001 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 850 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1066 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1221 },
			["Zok|shekzeer"] = { 1, 3, -22, 1048 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 887 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 955 },
			["Syncix|everlook"] = { 3, 0, 33, 958 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 992 },
			["Holypal|shekzeer"] = { 0, 2, -26, 867 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 101 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 991 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1020 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1020 },
			["Masdaza|everlook"] = { 0, 1, 0, 1067 },
			["Mists|shekzeer"] = { 1, 0, 6, 887 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1360 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1247 },
			["Satåna|garalon"] = { 1, 0, 6, 815 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 887 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1036 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 821 },
		},
	},
}

