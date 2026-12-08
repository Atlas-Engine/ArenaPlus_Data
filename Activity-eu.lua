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
	built = 1796752828,
	builtText = "2026-12-08 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shlouh|shekzeer"] = { 3, 5, 3, 58 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 47 },
			["Ivonsa|garalon"] = { 2, 3, -13, 31 },
			["Angrycubanx|shekzeer"] = { 3, 0, 11, 50 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 47 },
			["Ineo|shekzeer"] = { 0, 3, -7, 23 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 47 },
			["Missisclone|shekzeer"] = { 2, 0, 35, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 86 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 58 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 47 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 83 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 50 },
			["Ivonsa|garalon"] = { 2, 3, -13, 31 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 47 },
			["Ineo|shekzeer"] = { 0, 3, -7, 23 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 47 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 155 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 100 },
			["Missisclone|shekzeer"] = { 2, 0, 35, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 86 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 58 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 47 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 83 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 50 },
			["Ivonsa|garalon"] = { 2, 3, -13, 31 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 47 },
			["Ineo|shekzeer"] = { 0, 3, -7, 23 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 47 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 155 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 100 },
			["Missisclone|shekzeer"] = { 2, 0, 35, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 86 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 58 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 47 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 83 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 50 },
			["Ivonsa|garalon"] = { 2, 3, -13, 31 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 47 },
			["Ineo|shekzeer"] = { 0, 3, -7, 23 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 47 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 155 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 100 },
			["Missisclone|shekzeer"] = { 2, 0, 35, 18 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 661 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 1097 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 1105 },
			["Ivonsa|garalon"] = { 14, 9, 13, 31 },
			["Savexx|shekzeer"] = { 11, 12, 35, 1101 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1185 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1180 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1224 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1302 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1245 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1241 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1208 },
			["Frannkytv|shekzeer"] = { 0, 11, -36, 47 },
			["Batix|shekzeer"] = { 3, 6, 9, 1127 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1127 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1254 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 86 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 1127 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 58 },
			["Syncix|everlook"] = { 2, 6, -56, 1298 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1190 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1318 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1190 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 47 },
			["Ineo|shekzeer"] = { 3, 3, 27, 23 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 83 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1268 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 1172 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 50 },
			["Missisclone|shekzeer"] = { 2, 3, 35, 18 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1394 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1206 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1127 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 47 },
			["Xasos|mirage-raceway"] = { 3, 0, 57, 1307 },
			["Zhili|hoptallus"] = { 0, 3, -18, 1127 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 155 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1403 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1397 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1200 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 100 },
			["Tenex|norushen"] = { 0, 2, -10, 1243 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1424 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 661 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1127 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 1158 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1385 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 1127 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1205 },
			["Ineo|shekzeer"] = { 1, 12, 96, 1127 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 1194 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1206 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1288 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1236 },
			["Kream|shekzeer"] = { 0, 3, 0, 1373 },
			["Batix|shekzeer"] = { 0, 1, 0, 1436 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1204 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 1176 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1206 },
		},
	},
}

