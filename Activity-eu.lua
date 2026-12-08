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
	built = 1796738448,
	builtText = "2026-12-08 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 421 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 858 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 866 },
			["Savexx|shekzeer"] = { 11, 12, 35, 861 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 946 },
			["Kobra|shekzeer"] = { 10, 12, 34, 940 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 984 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1063 },
			["Ivonsa|garalon"] = { 12, 6, 26, 932 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1005 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1001 },
			["Snairip|shekzeer"] = { 2, 10, 25, 968 },
			["Ineo|shekzeer"] = { 4, 7, 12, 1068 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 1068 },
			["Momeny|norushen"] = { 7, 3, 20, 1248 },
			["Zerback|norushen"] = { 7, 3, 14, 1248 },
			["Batix|shekzeer"] = { 3, 6, 9, 888 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 888 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1014 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 888 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 866 },
			["Syncix|everlook"] = { 2, 6, -56, 1058 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 950 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1079 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 951 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1028 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 932 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1155 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 967 },
			["Idontflinch|garalon"] = { 2, 1, 10, 888 },
			["Kream|shekzeer"] = { 3, 0, 33, 1248 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 888 },
			["Zhili|hoptallus"] = { 0, 3, -18, 888 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1262 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1163 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1158 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 960 },
			["Tenex|norushen"] = { 0, 2, -10, 1003 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1184 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 421 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 888 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 918 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1145 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 888 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1220 },
			["Ineo|shekzeer"] = { 4, 13, 381, 888 },
			["Kream|shekzeer"] = { 8, 9, 768, 1134 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 955 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1207 },
			["Savexx|shekzeer"] = { 11, 3, 31, 965 },
			["Batix|shekzeer"] = { 6, 7, 110, 1196 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1279 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 967 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1048 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 997 },
			["Bulba|auberdine"] = { 0, 5, 0, 1329 },
			["Tamr|auberdine"] = { 0, 3, 0, 1328 },
			["Ceendare|auberdine"] = { 0, 2, 0, 1405 },
			["Cendriier|auberdine"] = { 0, 2, 0, 1389 },
			["Sangore|auberdine"] = { 0, 2, 0, 1405 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 965 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 936 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 966 },
		},
	},
}

