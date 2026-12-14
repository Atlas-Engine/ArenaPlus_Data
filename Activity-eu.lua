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
	built = 1797264021,
	builtText = "2026-12-14 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 107 },
			["Mistone|shekzeer"] = { 0, 2, 0, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 107 },
			["Mistone|shekzeer"] = { 0, 2, 0, 107 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 221 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 215 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 2, 0, 8, 107 },
			["Mistone|shekzeer"] = { 0, 2, 0, 107 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 221 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 215 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 29, 11, 88, 107 },
			["Brazqrx|shekzeer"] = { 18, 12, 38, 1097 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 1149 },
			["Marlk|shekzeer"] = { 7, 13, -24, 1242 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 910 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1258 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1258 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1296 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 961 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1122 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1123 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1087 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1082 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1165 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1165 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 969 },
			["Yhwatch|shekzeer"] = { 8, 2, 19, 215 },
			["Mxx|shekzeer"] = { 3, 6, 14, 962 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 827 },
			["Derxibro|shekzeer"] = { 7, 1, 25, 1310 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1168 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1187 },
			["Apologies|shekzeer"] = { 2, 4, -63, 827 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1371 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1108 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1187 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 1007 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1121 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 970 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1186 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1341 },
			["Zok|shekzeer"] = { 1, 3, -22, 1168 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 1007 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1075 },
			["Syncix|everlook"] = { 3, 0, 33, 1078 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1112 },
			["Holypal|shekzeer"] = { 0, 2, -26, 987 },
			["Mistone|shekzeer"] = { 0, 2, 0, 107 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 221 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1111 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1140 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1140 },
			["Masdaza|everlook"] = { 0, 1, 0, 1187 },
			["Mists|shekzeer"] = { 1, 0, 6, 1007 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1367 },
			["Satåna|garalon"] = { 1, 0, 6, 935 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 1007 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1156 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 941 },
		},
	},
}

