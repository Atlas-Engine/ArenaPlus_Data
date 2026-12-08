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
	built = 1796759962,
	builtText = "2026-12-08 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bananagram|spineshatter"] = { 18, 14, -6, 11 },
			["Carrÿ|spineshatter"] = { 12, 6, 61, 10 },
			["Ellilol|thunderstrike"] = { 5, 2, 47, 27 },
			["Jaguár|spineshatter"] = { 4, 3, 7, 8 },
			["Doko|spineshatter"] = { 3, 2, 8, 19 },
			["Walida|spineshatter"] = { 3, 2, 8, 18 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 29 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bananagram|spineshatter"] = { 20, 18, -44, 11 },
			["Carrÿ|spineshatter"] = { 20, 15, 27, 10 },
			["Ellilol|thunderstrike"] = { 13, 6, 104, 27 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 165 },
			["Doko|spineshatter"] = { 6, 4, 3, 19 },
			["Jaguár|spineshatter"] = { 4, 6, -25, 8 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 165 },
			["Walida|spineshatter"] = { 6, 4, 3, 18 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 64 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 165 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 29 },
			["Chevchenko|thunderstrike"] = { 0, 2, -36, 142 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 53 },
			["Praysx|spineshatter"] = { 1, 0, 0, 120 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 172 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 127 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 97 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 64 },
			["Praysx|spineshatter"] = { 10, 0, 49, 120 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bananagram|spineshatter"] = { 20, 18, -44, 11 },
			["Carrÿ|spineshatter"] = { 20, 15, 27, 10 },
			["Ellilol|thunderstrike"] = { 13, 6, 104, 27 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 227 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 165 },
			["Doko|spineshatter"] = { 6, 4, 3, 19 },
			["Jaguár|spineshatter"] = { 4, 6, -25, 8 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 165 },
			["Walida|spineshatter"] = { 6, 4, 3, 18 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 64 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 165 },
			["Tìes|spineshatter"] = { 5, 2, -7, 275 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 283 },
			["Vemma|spineshatter"] = { 6, 1, 52, 312 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 142 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 29 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 345 },
			["Saptain|spineshatter"] = { 0, 3, -29, 195 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 219 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 53 },
			["Brubru|spineshatter"] = { 0, 1, -8, 195 },
			["Praysx|spineshatter"] = { 1, 0, 0, 120 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 172 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 127 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 97 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 64 },
			["Praysx|spineshatter"] = { 10, 0, 49, 120 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bananagram|spineshatter"] = { 20, 18, -44, 11 },
			["Carrÿ|spineshatter"] = { 20, 15, 27, 10 },
			["Ellilol|thunderstrike"] = { 13, 6, 104, 27 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 227 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 165 },
			["Doko|spineshatter"] = { 6, 4, 3, 19 },
			["Jaguár|spineshatter"] = { 4, 6, -25, 8 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 165 },
			["Walida|spineshatter"] = { 6, 4, 3, 18 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 64 },
			["Stupidänimal|spineshatter"] = { 5, 2, -39, 165 },
			["Tìes|spineshatter"] = { 5, 2, -7, 275 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 283 },
			["Vemma|spineshatter"] = { 6, 1, 52, 312 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 142 },
			["Brubru|spineshatter"] = { 0, 4, -30, 195 },
			["Nosoxx|thunderstrike"] = { 1, 3, -29, 29 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 345 },
			["Saptain|spineshatter"] = { 0, 3, -29, 195 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 219 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 53 },
			["Praysx|spineshatter"] = { 1, 0, 0, 120 },
			["Weatherboy|spineshatter"] = { 0, 1, -10, 172 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 127 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 97 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 64 },
			["Praysx|spineshatter"] = { 10, 0, 49, 120 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 32, 26, -28, 10 },
			["Stupidänimal|spineshatter"] = { 33, 8, -18, 165 },
			["Ellilol|thunderstrike"] = { 21, 18, 80, 27 },
			["Bananagram|spineshatter"] = { 20, 18, -44, 11 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 1189 },
			["Nutcracky|spineshatter"] = { 11, 18, -46, 219 },
			["Clivv|spineshatter"] = { 12, 9, 36, 1178 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 1172 },
			["Quernx|spineshatter"] = { 18, 3, -3, 1178 },
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 1333 },
			["Tìes|spineshatter"] = { 15, 5, 54, 275 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 1274 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 227 },
			["Nosoxx|thunderstrike"] = { 8, 7, 1, 29 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1425 },
			["Primár|spineshatter"] = { 10, 2, 85, 1425 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1425 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1431 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 1321 },
			["Bernadotte|thunderstrike"] = { 7, 3, 71, 165 },
			["Doko|spineshatter"] = { 6, 4, 3, 19 },
			["Jaguár|spineshatter"] = { 4, 6, -25, 8 },
			["Koeter|spineshatter"] = { 6, 4, -25, 1245 },
			["Monstertilin|thunderstrike"] = { 7, 3, 68, 165 },
			["Tamár|spineshatter"] = { 6, 4, -26, 1245 },
			["Walida|spineshatter"] = { 6, 4, 3, 18 },
			["Brubru|spineshatter"] = { 4, 5, 6, 195 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 1299 },
			["Premier|spineshatter"] = { 4, 5, -14, 1300 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 1336 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1350 },
			["Mdmaxlockx|spineshatter"] = { 4, 4, 17, 64 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1373 },
			["Visender|spineshatter"] = { 4, 4, 20, 1338 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 1279 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 1283 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 283 },
			["Vemma|spineshatter"] = { 6, 1, 52, 312 },
			["Chevchenko|thunderstrike"] = { 3, 2, -10, 142 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 1266 },
			["Skullords|spineshatter"] = { 0, 5, -52, 1245 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1309 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 345 },
			["Saptain|spineshatter"] = { 0, 3, -29, 195 },
			["Weatherboy|spineshatter"] = { 0, 3, -35, 172 },
			["Skillexe|thunderstrike"] = { 0, 2, -33, 53 },
			["Praysx|spineshatter"] = { 1, 0, 0, 120 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 1172 },
			["Mblol|spineshatter"] = { 4, 0, 21, 1169 },
			["Brubru|spineshatter"] = { 0, 1, -11, 1154 },
		},
		[3] = {
			["Ilushqáswd|spineshatter"] = { 10, 0, 44, 127 },
			["Maasterxd|spineshatter"] = { 5, 5, -86, 97 },
			["Mdmaxlockx|spineshatter"] = { 10, 0, 38, 64 },
			["Praysx|spineshatter"] = { 10, 0, 49, 120 },
		},
	},
}

