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
	built = 1796756362,
	builtText = "2026-12-08 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 4, 57, 9 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 4 },
			["Doko|spineshatter"] = { 2, 2, -13, 52 },
			["Walida|spineshatter"] = { 2, 2, -13, 53 },
			["Praysx|spineshatter"] = { 1, 0, 0, 60 },
		},
		[3] = {
			["Maasterxd|spineshatter"] = { 5, 5, -86, 37 },
			["Mdmaxlockx|spineshatter"] = { 5, 0, 22, 4 },
			["Praysx|spineshatter"] = { 5, 0, 25, 60 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 105 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 167 },
			["Ellilol|thunderstrike"] = { 8, 4, 57, 9 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 105 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 105 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 4 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 105 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 105 },
			["Doko|spineshatter"] = { 3, 2, -5, 52 },
			["Walida|spineshatter"] = { 3, 2, -5, 53 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 105 },
			["Chevchenko|thunderstrike"] = { 0, 2, -36, 82 },
			["Brubru|spineshatter"] = { 0, 1, -8, 135 },
			["Nutcracky|spineshatter"] = { 0, 1, -8, 159 },
			["Praysx|spineshatter"] = { 1, 0, 0, 60 },
			["Saptain|spineshatter"] = { 0, 1, -10, 135 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 112 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 67 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 37 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 4 },
			["Praysx|spineshatter"] = { 10, 0, 49, 60 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 105 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 167 },
			["Ellilol|thunderstrike"] = { 8, 4, 57, 9 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 105 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 105 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 4 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 105 },
			["Tìes|spineshatter"] = { 5, 2, -7, 215 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 223 },
			["Vemma|spineshatter"] = { 6, 1, 52, 252 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 105 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 82 },
			["Doko|spineshatter"] = { 3, 2, -5, 52 },
			["Walida|spineshatter"] = { 3, 2, -5, 53 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 285 },
			["Saptain|spineshatter"] = { 0, 3, -29, 135 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 159 },
			["Brubru|spineshatter"] = { 0, 1, -8, 135 },
			["Praysx|spineshatter"] = { 1, 0, 0, 60 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 112 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 67 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 37 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 4 },
			["Praysx|spineshatter"] = { 10, 0, 49, 60 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 8, 9, -34, 105 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 167 },
			["Ellilol|thunderstrike"] = { 8, 4, 57, 9 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 105 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 105 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 4 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 105 },
			["Tìes|spineshatter"] = { 5, 2, -7, 215 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 223 },
			["Vemma|spineshatter"] = { 6, 1, 52, 252 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 105 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 82 },
			["Doko|spineshatter"] = { 3, 2, -5, 52 },
			["Walida|spineshatter"] = { 3, 2, -5, 53 },
			["Brubru|spineshatter"] = { 0, 4, -30, 135 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 285 },
			["Saptain|spineshatter"] = { 0, 3, -29, 135 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 159 },
			["Praysx|spineshatter"] = { 1, 0, 0, 60 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 112 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 67 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 37 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 4 },
			["Praysx|spineshatter"] = { 10, 0, 49, 60 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 33, 8, -18, 105 },
			["Carrÿ|spineshatter"] = { 20, 20, -89, 105 },
			["Ellilol|thunderstrike"] = { 16, 16, 33, 9 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 1129 },
			["Nutcracky|spineshatter"] = { 11, 18, -46, 159 },
			["Clivv|spineshatter"] = { 12, 9, 36, 1118 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 1112 },
			["Quernx|spineshatter"] = { 18, 3, -3, 1118 },
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 1273 },
			["Tìes|spineshatter"] = { 15, 5, 54, 215 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 1214 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 167 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1365 },
			["Primár|spineshatter"] = { 10, 2, 85, 1365 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1365 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1371 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1321 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 1261 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 105 },
			["Koeter|spineshatter"] = { 6, 4, -25, 1185 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 105 },
			["Tamár|spineshatter"] = { 6, 4, -26, 1185 },
			["Brubru|spineshatter"] = { 4, 5, 6, 135 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 1239 },
			["Premier|spineshatter"] = { 4, 5, -14, 1240 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 1276 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1290 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 4 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1313 },
			["Visender|spineshatter"] = { 4, 4, 20, 1278 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 1219 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 1223 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 223 },
			["Vemma|spineshatter"] = { 6, 1, 52, 252 },
			["Bananagram|spineshatter"] = { 2, 4, -38, 105 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 82 },
			["Doko|spineshatter"] = { 3, 2, -5, 52 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 1206 },
			["Skullords|spineshatter"] = { 0, 5, -52, 1185 },
			["Walida|spineshatter"] = { 3, 2, -5, 53 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1249 },
			["Jaguár|spineshatter"] = { 0, 3, -32, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 285 },
			["Saptain|spineshatter"] = { 0, 3, -29, 135 },
			["Weatherboy|spineshatter"] = { 0, 3, -35, 112 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1423 },
			["Praysx|spineshatter"] = { 1, 0, 0, 60 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 1112 },
			["Mblol|spineshatter"] = { 4, 0, 21, 1109 },
			["Brubru|spineshatter"] = { 0, 1, -11, 1094 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 67 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 37 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 4 },
			["Praysx|spineshatter"] = { 10, 0, 49, 60 },
		},
	},
}

