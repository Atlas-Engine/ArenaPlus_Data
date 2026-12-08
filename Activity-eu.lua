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
	built = 1796742033,
	builtText = "2026-12-08 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 481 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 917 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 925 },
			["Savexx|shekzeer"] = { 11, 12, 35, 921 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1005 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1000 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1044 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1122 },
			["Ivonsa|garalon"] = { 12, 6, 26, 991 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1065 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1061 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1028 },
			["Ineo|shekzeer"] = { 4, 7, 12, 1128 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 1128 },
			["Momeny|norushen"] = { 7, 3, 20, 1308 },
			["Zerback|norushen"] = { 7, 3, 14, 1308 },
			["Batix|shekzeer"] = { 3, 6, 9, 948 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 948 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1074 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 948 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 925 },
			["Syncix|everlook"] = { 2, 6, -56, 1118 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1010 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1138 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1010 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1088 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 992 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1214 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1026 },
			["Idontflinch|garalon"] = { 2, 1, 10, 948 },
			["Kream|shekzeer"] = { 3, 0, 33, 1308 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 948 },
			["Zhili|hoptallus"] = { 0, 3, -18, 948 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1322 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1223 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1217 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1020 },
			["Tenex|norushen"] = { 0, 2, -10, 1063 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1244 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 481 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 948 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 978 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1205 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 948 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1280 },
			["Ineo|shekzeer"] = { 4, 13, 381, 948 },
			["Kream|shekzeer"] = { 8, 9, 768, 1194 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 1014 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1266 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1025 },
			["Batix|shekzeer"] = { 6, 7, 110, 1256 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1339 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1026 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1108 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1056 },
			["Bulba|auberdine"] = { 0, 5, 0, 1389 },
			["Tamr|auberdine"] = { 0, 3, 0, 1388 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1025 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 996 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1026 },
		},
	},
}

