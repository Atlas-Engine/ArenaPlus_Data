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
	built = 1796749226,
	builtText = "2026-12-08 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 26 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 23 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 26 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 23 },
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 71 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 95 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 26 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 23 },
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 71 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 95 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crazyskill|shekzeer"] = { 3, 5, 3, 26 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 23 },
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 71 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 95 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 40 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 601 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 25, 2, 28, 1037 },
			["ßonnießlue|shekzeer"] = { 25, 2, -9, 1045 },
			["Savexx|shekzeer"] = { 11, 12, 35, 1041 },
			["Andysgone|shekzeer"] = { 10, 12, 34, 1125 },
			["Kobra|shekzeer"] = { 10, 12, 34, 1120 },
			["Вялыйхант|flamegor"] = { 13, 8, 38, 1164 },
			["Hitofzaza|shekzeer"] = { 11, 7, 56, 1242 },
			["Ivonsa|garalon"] = { 12, 6, 26, 1111 },
			["Brazqrx|shekzeer"] = { 7, 8, 4, 1185 },
			["Seaudpurin|shekzeer"] = { 7, 5, 47, 1181 },
			["Snairip|shekzeer"] = { 2, 10, 25, 1148 },
			["Ineo|shekzeer"] = { 4, 7, 12, 1247 },
			["Xasos|mirage-raceway"] = { 4, 7, 73, 1247 },
			["Momeny|norushen"] = { 7, 3, 20, 1427 },
			["Zerback|norushen"] = { 7, 3, 14, 1427 },
			["Batix|shekzeer"] = { 3, 6, 9, 1067 },
			["Coldcofeesux|shekzeer"] = { 2, 7, -27, 1067 },
			["Capcarapkin|shekzeer"] = { 5, 3, 58, 1194 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 26 },
			["Dardanët|mirage-raceway"] = { 2, 6, -54, 1067 },
			["Frannkytv|shekzeer"] = { 0, 8, -27, 1045 },
			["Syncix|everlook"] = { 2, 6, -56, 1238 },
			["Rainbôwrider|shekzeer"] = { 1, 6, -51, 1130 },
			["ßlinkd|shekzeer"] = { 2, 5, -23, 1258 },
			["Sumtinrother|shekzeer"] = { 1, 6, -51, 1130 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 23 },
			["Rainbowrïder|shekzeer"] = { 3, 3, -4, 1208 },
			["Вполпинка|flamegor"] = { 5, 1, 44, 1112 },
			["Bakomba|shekzeer"] = { 3, 0, 19, 1334 },
			["Derxibro|shekzeer"] = { 2, 1, 12, 1146 },
			["Idontflinch|garalon"] = { 2, 1, 10, 1067 },
			["Kream|shekzeer"] = { 3, 0, 33, 1427 },
			["Missisclone|shekzeer"] = { 0, 3, 0, 1067 },
			["Zhili|hoptallus"] = { 0, 3, -18, 1067 },
			["Angrycubanx|shekzeer"] = { 2, 0, 9, 71 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 95 },
			["Choroba|mirage-raceway"] = { 0, 2, -2, 1342 },
			["Flárin|shekzeer"] = { 2, 0, 10, 1337 },
			["Healdbyme|shekzeer"] = { 0, 2, -21, 1139 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 40 },
			["Tenex|norushen"] = { 0, 2, -10, 1183 },
			["Flárín|shekzeer"] = { 1, 0, 8, 1364 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 601 },
			["Hopedieslast|shekzeer"] = { 0, 1, -8, 1067 },
			["Lilrooster|shekzeer"] = { 0, 1, -7, 1098 },
			["Tipsons|shekzeer"] = { 0, 1, 0, 1325 },
		},
		[2] = {
			["Frannkytv|shekzeer"] = { 21, 15, 749, 1067 },
			["Ineo|shekzeer"] = { 4, 13, 381, 1067 },
			["Kream|shekzeer"] = { 8, 9, 768, 1313 },
			["Xasos|mirage-raceway"] = { 4, 13, 384, 1134 },
			["Savexx|shekzeer"] = { 11, 3, 31, 1145 },
			["Batix|shekzeer"] = { 6, 7, 110, 1376 },
			["Derxibro|shekzeer"] = { 8, 3, 18, 1146 },
			["Baboonplayér|shekzeer"] = { 8, 1, 768, 1228 },
			["Numanuxna|shekzeer"] = { 3, 5, 71, 1176 },
			["ßenimãru|shekzeer"] = { 3, 0, 143, 1386 },
			["Цианидвектор|flamegor"] = { 0, 2, 0, 1400 },
			["Moonshadow|shekzeer"] = { 1, 0, 8, 1144 },
			["Onlyswaps|shekzeer"] = { 1, 0, 9, 1116 },
			["Pðiððy|shekzeer"] = { 1, 0, 9, 1145 },
		},
	},
}

