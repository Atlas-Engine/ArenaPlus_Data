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
	built = 1796756427,
	builtText = "2026-12-08 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Batix|shekzeer"] = { 1, 2, -10, 60 },
			["Betix|shekzeer"] = { 2, 0, 10, 49 },
			["Missisclone|shekzeer"] = { 2, 0, 12, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 146 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 118 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 107 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 143 },
			["Ivonsa|garalon"] = { 2, 3, -13, 91 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 38 },
			["Angrycubanx|shekzeer"] = { 3, 0, 11, 110 },
			["Batix|shekzeer"] = { 1, 2, -10, 60 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 107 },
			["Ineo|shekzeer"] = { 0, 3, -7, 83 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 107 },
			["Betix|shekzeer"] = { 2, 0, 10, 49 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 146 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 118 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 107 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 143 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 110 },
			["Ivonsa|garalon"] = { 2, 3, -13, 91 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 38 },
			["Batix|shekzeer"] = { 1, 2, -10, 60 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 107 },
			["Ineo|shekzeer"] = { 0, 3, -7, 83 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 107 },
			["Betix|shekzeer"] = { 2, 0, 10, 49 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 215 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 146 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 118 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 107 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 143 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 110 },
			["Ivonsa|garalon"] = { 2, 3, -13, 91 },
			["Missisclone|shekzeer"] = { 4, 0, 47, 38 },
			["Batix|shekzeer"] = { 1, 2, -10, 60 },
			["Frannkytv|shekzeer"] = { 0, 3, -9, 107 },
			["Ineo|shekzeer"] = { 0, 3, -7, 83 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 107 },
			["Betix|shekzeer"] = { 2, 0, 10, 49 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 215 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 1157 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 1165 },
			["Ivonsa|garalon"] = { 14, 9, 13, 91 },
			["Savexx|shekzeer"] = { 11, 12, 35, 1161 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1245 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1240 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1284 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1362 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1305 },
			["Batix|shekzeer"] = { 4, 8, -1, 60 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1301 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1268 },
			["Frannkytv|shekzeer"] = { 0, 11, -36, 107 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1187 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1314 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 146 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 1187 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 118 },
			["Syncix|everlook"] = { 2, 6, -56, 1358 },
			["Missisclone|shekzeer"] = { 4, 3, 47, 38 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1250 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1378 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1250 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 107 },
			["Ineo|shekzeer"] = { 3, 3, 27, 83 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 143 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1328 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 1232 },
			["Angrycubanx|shekzeer"] = { 5, 0, 20, 110 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1266 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1187 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 107 },
			["Xasos|mirage-raceway"] = { 3, 0, 57, 1367 },
			["Zhili|hoptallus"] = { 0, 3, -18, 1187 },
			["Betix|shekzeer"] = { 2, 0, 10, 49 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 215 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1259 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 160 },
			["Tenex|norushen"] = { 0, 2, -10, 1303 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 721 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1187 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 1218 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 11, 9, 232, 1187 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1265 },
			["Ineo|shekzeer"] = { 1, 12, 96, 1187 },
			["Xasos|mirage-raceway"] = { 1, 12, 96, 1254 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1266 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1348 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1296 },
			["Kream|shekzeer"] = { 0, 3, 0, 1433 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1264 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 1236 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1266 },
		},
	},
}

