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
	built = 1796760027,
	builtText = "2026-12-08 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Xasos|mirage-raceway"] = { 4, 7, 54, 51 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 39 },
			["Yezze|shekzeer"] = { 5, 3, 22, 39 },
			["Betix|shekzeer"] = { 2, 5, -19, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xasos|mirage-raceway"] = { 4, 7, 54, 51 },
			["Betix|shekzeer"] = { 4, 5, -9, 14 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 39 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 178 },
			["Yezze|shekzeer"] = { 5, 3, 22, 39 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 167 },
			["Ivonsa|garalon"] = { 2, 3, -13, 151 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 98 },
			["Angrycubanx|shekzeer"] = { 3, 0, 11, 170 },
			["Batix|shekzeer"] = { 1, 2, -10, 120 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 167 },
			["Ineo|shekzeer"] = { 0, 3, -7, 143 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xasos|mirage-raceway"] = { 4, 7, 54, 51 },
			["Betix|shekzeer"] = { 4, 5, -9, 14 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 206 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 39 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 178 },
			["Yezze|shekzeer"] = { 5, 3, 22, 39 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 167 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 203 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 170 },
			["Ivonsa|garalon"] = { 2, 3, -13, 151 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 98 },
			["Batix|shekzeer"] = { 1, 2, -10, 120 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 167 },
			["Ineo|shekzeer"] = { 0, 3, -7, 143 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 167 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 275 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xasos|mirage-raceway"] = { 4, 7, 54, 51 },
			["Betix|shekzeer"] = { 4, 5, -9, 14 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 206 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 39 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 178 },
			["Yezze|shekzeer"] = { 5, 3, 22, 39 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 167 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 203 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 170 },
			["Ivonsa|garalon"] = { 2, 3, -13, 151 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 98 },
			["Batix|shekzeer"] = { 1, 2, -10, 120 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 167 },
			["Ineo|shekzeer"] = { 0, 3, -7, 143 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 167 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 275 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 1217 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 1225 },
			["Ivonsa|garalon"] = { 14, 9, 13, 151 },
			["Savexx|shekzeer"] = { 11, 12, 35, 1221 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1305 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1300 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1344 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1422 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1365 },
			["Xasos|mirage-raceway"] = { 7, 7, 111, 51 },
			["Batix|shekzeer"] = { 4, 8, -1, 120 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1361 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1328 },
			["Frannkytv|shekzeer"] = { 0, 11, -36, 167 },
			["Betix|shekzeer"] = { 4, 5, -9, 14 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1247 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1374 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 206 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 1247 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 39 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 178 },
			["Syncix|everlook"] = { 2, 6, -56, 1418 },
			["Yezze|shekzeer"] = { 5, 3, 22, 39 },
			["Missisclone|shekzeer"] = { 4, 3, 47, 98 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1310 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1438 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1310 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 167 },
			["Ineo|shekzeer"] = { 3, 3, 27, 143 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 203 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1388 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 1292 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 170 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1326 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1247 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 167 },
			["Zhili|hoptallus"] = { 0, 3, -18, 1247 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 275 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1319 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 220 },
			["Tenex|norushen"] = { 0, 2, -10, 1363 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 781 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1247 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 1278 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 1247 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1325 },
			["Ineo|shekzeer"] = { 1, 12, 96, 1247 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 1314 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1326 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1408 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1356 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1324 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 1296 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1326 },
		},
	},
}

