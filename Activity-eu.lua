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
	built = 1797267625,
	builtText = "2026-12-14 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 0, 56 },
			["Marlk|shekzeer"] = { 1, 1, -7, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 0, 56 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 167 },
			["Marlk|shekzeer"] = { 1, 1, -7, 44 },
			["Mistone|shekzeer"] = { 0, 2, 0, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 0, 56 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 167 },
			["Marlk|shekzeer"] = { 1, 1, -7, 44 },
			["Mistone|shekzeer"] = { 0, 2, 0, 167 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 282 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 275 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brazqrx|shekzeer"] = { 3, 1, 0, 56 },
			["Madaurmada|shekzeer"] = { 2, 0, 8, 167 },
			["Marlk|shekzeer"] = { 1, 1, -7, 44 },
			["Mistone|shekzeer"] = { 0, 2, 0, 167 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 282 },
			["Yhwatch|shekzeer"] = { 2, 0, 6, 275 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 29, 11, 88, 167 },
			["Brazqrx|shekzeer"] = { 21, 11, 55, 56 },
			["Doublecheese|shekzeer"] = { 14, 13, 5, 1209 },
			["Marlk|shekzeer"] = { 8, 14, -31, 44 },
			["Jakamaestro|shekzeer"] = { 10, 9, -29, 970 },
			["Huanita|shekzeer"] = { 3, 11, -59, 1318 },
			["Tackiella|shekzeer"] = { 3, 11, -59, 1318 },
			["Choroba|mirage-raceway"] = { 9, 4, 46, 1356 },
			["Ròèls|shekzeer"] = { 7, 6, 27, 1021 },
			["Cavitonnee|everlook"] = { 9, 2, 22, 1182 },
			["Fiftyzen|everlook"] = { 9, 2, 21, 1184 },
			["Mythrugun|garalon"] = { 3, 8, -31, 1147 },
			["Tsukuyommi|garalon"] = { 3, 8, -31, 1142 },
			["Cõmbustz|shekzeer"] = { 3, 7, -21, 1225 },
			["Rainbowrider|shekzeer"] = { 3, 7, -27, 1225 },
			["Tpriestlx|shekzeer"] = { 6, 4, 13, 1029 },
			["Yhwatch|shekzeer"] = { 8, 2, 19, 275 },
			["Mxx|shekzeer"] = { 3, 6, 14, 1022 },
			["Povjetarac|shekzeer"] = { 3, 6, 4, 887 },
			["Jakamoto|shekzeer"] = { 6, 2, 41, 1228 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1247 },
			["Apologies|shekzeer"] = { 2, 4, -63, 887 },
			["Hexencheriff|garalon"] = { 0, 6, -53, 1431 },
			["Angrycubanx|shekzeer"] = { 2, 3, -8, 1168 },
			["Biggestegoeu|shekzeer"] = { 3, 2, 8, 1247 },
			["Bláckwarrior|shekzeer"] = { 2, 3, -13, 1067 },
			["Derxibro|shekzeer"] = { 5, 0, 27, 1370 },
			["Jakamstar|shekzeer"] = { 4, 0, 49, 1181 },
			["Luxzys|shekzeer"] = { 2, 2, -12, 1030 },
			["Srtx|shekzeer"] = { 1, 3, -6, 1246 },
			["Tarozjebem|garalon"] = { 1, 3, -2, 1401 },
			["Zok|shekzeer"] = { 1, 3, -22, 1228 },
			["Dardanët|mirage-raceway"] = { 3, 0, 33, 1067 },
			["Holyknightlx|shekzeer"] = { 1, 2, -16, 1135 },
			["Syncix|everlook"] = { 3, 0, 33, 1138 },
			["Gitrdone|shekzeer"] = { 0, 2, -12, 1172 },
			["Holypal|shekzeer"] = { 0, 2, -26, 1047 },
			["Mistone|shekzeer"] = { 0, 2, 0, 167 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 282 },
			["Rainbowrïder|shekzeer"] = { 0, 2, -10, 1172 },
			["Rainbôwrider|shekzeer"] = { 0, 2, -12, 1200 },
			["Sumtinrother|shekzeer"] = { 0, 2, -12, 1200 },
			["Masdaza|everlook"] = { 0, 1, 0, 1247 },
			["Mists|shekzeer"] = { 1, 0, 6, 1067 },
			["Pøøks|shekzeer"] = { 0, 1, 0, 1427 },
			["Satåna|garalon"] = { 1, 0, 6, 995 },
			["Satånaz|shekzeer"] = { 1, 0, 5, 1067 },
			["Snooty|shekzeer"] = { 0, 1, 0, 1216 },
			["Vrctx|shekzeer"] = { 1, 0, 6, 1001 },
		},
	},
}

