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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796752762,
	builtText = "2026-12-08 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 45 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 45 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 45 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 45 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 45 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 45 },
			["Doko|spineshatter"] = { 1, 0, 8, 45 },
			["Walida|spineshatter"] = { 1, 0, 8, 45 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 52 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 7 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 16, 45 },
			["Praysx|spineshatter"] = { 5, 0, 24, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 45 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 107 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 45 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 45 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 45 },
			["Tìes|spineshatter"] = { 5, 2, -7, 155 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 45 },
			["Träkniv|spineshatter"] = { 4, 1, 29, 163 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 45 },
			["Brubru|spineshatter"] = { 0, 1, -8, 75 },
			["Doko|spineshatter"] = { 1, 0, 8, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -8, 99 },
			["Saptain|spineshatter"] = { 0, 1, -10, 75 },
			["Walida|spineshatter"] = { 1, 0, 8, 45 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 52 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 7 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 16, 45 },
			["Praysx|spineshatter"] = { 5, 0, 24, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 45 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 107 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 45 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 45 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 45 },
			["Tìes|spineshatter"] = { 5, 2, -7, 155 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 163 },
			["Vemma|spineshatter"] = { 6, 1, 52, 192 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 45 },
			["Brubru|spineshatter"] = { 0, 4, -30, 75 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 225 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 225 },
			["Saptain|spineshatter"] = { 0, 3, -29, 75 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 99 },
			["Doko|spineshatter"] = { 1, 0, 8, 45 },
			["Walida|spineshatter"] = { 1, 0, 8, 45 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 52 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 7 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 16, 45 },
			["Praysx|spineshatter"] = { 5, 0, 24, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 45 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 107 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 45 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 45 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 45 },
			["Tìes|spineshatter"] = { 5, 2, -7, 155 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 163 },
			["Vemma|spineshatter"] = { 6, 1, 52, 192 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 45 },
			["Brubru|spineshatter"] = { 0, 4, -30, 75 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 225 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 225 },
			["Saptain|spineshatter"] = { 0, 3, -29, 75 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 99 },
			["Doko|spineshatter"] = { 1, 0, 8, 45 },
			["Walida|spineshatter"] = { 1, 0, 8, 45 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 52 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 7 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 16, 45 },
			["Praysx|spineshatter"] = { 5, 0, 24, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 33, 8, -18, 45 },
			["Carrÿ|spineshatter"] = { 20, 20, -89, 45 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 1069 },
			["Nutcracky|spineshatter"] = { 11, 18, -46, 99 },
			["Shadøwsfall|thunderstrike"] = { 15, 13, 35, 1213 },
			["Ellilol|thunderstrike"] = { 11, 12, -4, 1208 },
			["Clivv|spineshatter"] = { 12, 9, 36, 1058 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 1052 },
			["Quernx|spineshatter"] = { 18, 3, -3, 1058 },
			["Tìes|spineshatter"] = { 15, 5, 54, 155 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 1154 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 107 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1305 },
			["Primár|spineshatter"] = { 10, 2, 85, 1305 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1305 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1311 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1261 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 1201 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 45 },
			["Koeter|spineshatter"] = { 6, 4, -25, 1125 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 45 },
			["Tamár|spineshatter"] = { 6, 4, -26, 1125 },
			["Brubru|spineshatter"] = { 4, 5, 6, 75 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 1179 },
			["Premier|spineshatter"] = { 4, 5, -14, 1180 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 1216 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1230 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1436 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1438 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1253 },
			["Visender|spineshatter"] = { 4, 4, 20, 1218 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 1159 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 1163 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 163 },
			["Vemma|spineshatter"] = { 6, 1, 52, 192 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 45 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 1146 },
			["Skullords|spineshatter"] = { 0, 5, -52, 1125 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 225 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1189 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 225 },
			["Saptain|spineshatter"] = { 0, 3, -29, 75 },
			["Weatherboy|spineshatter"] = { 0, 3, -35, 52 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1363 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1387 },
			["Doko|spineshatter"] = { 1, 0, 8, 45 },
			["Walida|spineshatter"] = { 1, 0, 8, 45 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 1052 },
			["Mblol|spineshatter"] = { 4, 0, 21, 1049 },
			["Brubru|spineshatter"] = { 0, 1, -11, 1034 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 7 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 16, 45 },
			["Praysx|spineshatter"] = { 5, 0, 24, 45 },
		},
	},
}

