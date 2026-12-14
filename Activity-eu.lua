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
	built = 1797253231,
	builtText = "2026-12-14 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mosskobold|shekzeer"] = { 0, 2, 0, 42 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mosskobold|shekzeer"] = { 0, 2, 0, 42 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mosskobold|shekzeer"] = { 0, 2, 0, 42 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 5, 5, -8, 648 },
			["Povjetarac|shekzeer"] = { 2, 6, -12, 648 },
			["Apologies|shekzeer"] = { 2, 3, -52, 648 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 42 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 35 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 27, 11, 80, 648 },
			["Brazqrx|shekzeer"] = { 18, 13, 29, 917 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 969 },
			["Marlk|shekzeer"] = { 7, 13, -24, 1062 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 730 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1078 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1078 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1116 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 781 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 942 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 944 },
			["Mythrugun|garalon"] = { 3, 8, -31, 907 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 902 },
			["Yhwatch|shekzeer"] = { 9, 2, 20, 35 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 985 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 985 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 789 },
			["Mxx|shekzeer"] = { 3, 6, 14, 782 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 648 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1130 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 988 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1008 },
			["Apologies|shekzeer"] = { 2, 4, -63, 648 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1191 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 928 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1008 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 828 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 941 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 790 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1006 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1161 },
			["Zok|shekzeer"] = { 1, 3, -22, 988 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 828 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 895 },
			["Syncix|everlook"] = { 3, 0, 33, 899 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 932 },
			["Holypal|shekzeer"] = { 0, 2, -26, 807 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 42 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 932 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 960 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 960 },
			["Masdaza|everlook"] = { 0, 1, 0, 1008 },
			["Mists|shekzeer"] = { 1, 0, 6, 828 },
			["Pløgzyx|shekzeer"] = { 0, 1, -1, 1300 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1188 },
			["Satåna|garalon"] = { 1, 0, 6, 755 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 828 },
			["Snooty|shekzeer"] = { 0, 1, 0, 976 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 761 },
		},
	},
}

