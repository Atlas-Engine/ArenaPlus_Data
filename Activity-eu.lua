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
	built = 1796745623,
	builtText = "2026-12-08 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 11 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 11 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 11 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 11 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 35 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 540 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 977 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 985 },
			["Savexx|shekzeer"] = { 11, 12, 35, 981 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1065 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1060 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1104 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1182 },
			["Ivonsa|garalon"] = { 12, 6, 26, 1051 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1125 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1121 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1088 },
			["Ineo|shekzeer"] = { 4, 7, 12, 1187 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 1187 },
			["Momeny|norushen"] = { 7, 3, 20, 1367 },
			["Zerback|norushen"] = { 7, 3, 14, 1367 },
			["Batix|shekzeer"] = { 3, 6, 9, 1007 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1007 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1134 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 1007 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 985 },
			["Syncix|everlook"] = { 2, 6, -56, 1178 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1070 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1198 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1070 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1147 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 1052 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1274 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1086 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1007 },
			["Kream|shekzeer"] = { 3, 0, 33, 1367 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 1007 },
			["Zhili|hoptallus"] = { 0, 3, -18, 1007 },
			["Цианидвектор|flamegor"] = { 3, 0, 23, 1382 },
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 11 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 35 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1282 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1277 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1079 },
			["Tenex|norushen"] = { 0, 2, -10, 1123 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1303 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 540 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1007 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 1038 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1265 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 1007 },
			["Цианидвектор|flamegor"] = { 10, 8, 156, 1340 },
			["Ineo|shekzeer"] = { 4, 13, 381, 1007 },
			["Kream|shekzeer"] = { 8, 9, 768, 1253 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 1074 },
			["ßenimãru|shekzeer"] = { 9, 6, 719, 1326 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1085 },
			["Batix|shekzeer"] = { 6, 7, 110, 1316 },
			["Crazyskill|shekzeer"] = { 6, 7, 503, 1399 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1086 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1168 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1116 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1084 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 1055 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1085 },
		},
	},
}

