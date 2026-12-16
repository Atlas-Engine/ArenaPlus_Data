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
	built = 1797454756,
	builtText = "2026-12-16 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 6, 7, -63, 45 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 53 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 47 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 47 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 38 },
			["Brubru|spineshatter"] = { 1, 1, -11, 45 },
			["Skullords|spineshatter"] = { 1, 0, 10, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 6, 7, -63, 45 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 53 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 47 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 47 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 38 },
			["Brubru|spineshatter"] = { 1, 1, -11, 45 },
			["Skullords|spineshatter"] = { 1, 0, 10, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 7, 7, -54, 45 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 53 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 47 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 47 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 38 },
			["Brubru|spineshatter"] = { 1, 2, -23, 45 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 252 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 312 },
			["Skullords|spineshatter"] = { 1, 0, 10, 45 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 265 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 7, 7, -54, 45 },
			["Brubru|spineshatter"] = { 7, 6, -49, 45 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 53 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 47 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 47 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 38 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 252 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -17, 312 },
			["Skullords|spineshatter"] = { 1, 0, 10, 45 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 265 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 20, 15, 1244 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 1242 },
			["Izabelyrg|spineshatter"] = { 22, 15, -1, 45 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 1288 },
			["Vemma|spineshatter"] = { 17, 17, 4, 1284 },
			["Brubru|spineshatter"] = { 18, 9, -31, 45 },
			["Sonickan|thunderstrike"] = { 14, 10, 23, 47 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1274 },
			["Nosoxx|thunderstrike"] = { 11, 9, 12, 53 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1240 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1240 },
			["Quernx|spineshatter"] = { 7, 9, -52, 1401 },
			["Stupidänimal|spineshatter"] = { 7, 9, -45, 1400 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1370 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1305 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1372 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1372 },
			["Nutcracky|spineshatter"] = { 6, 6, -30, 47 },
			["Aphaneprimë|spineshatter"] = { 9, 2, 4, 1401 },
			["Egirlshealer|spineshatter"] = { 6, 5, 24, 1421 },
			["Gangstuh|spineshatter"] = { 6, 5, 24, 1422 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1305 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1305 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1305 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1125 },
			["Vetó|thunderstrike"] = { 2, 6, -31, 1439 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1305 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1305 },
			["Kugellblitz|spineshatter"] = { 2, 4, -53, 252 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 38 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1224 },
			["Enhbeastx|spineshatter"] = { 1, 2, -26, 1393 },
			["Lôlgroundit|spineshatter"] = { 1, 1, -10, 312 },
			["Skullords|spineshatter"] = { 1, 0, 10, 45 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 265 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1311 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1312 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1304 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1305 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1305 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1305 },
			["Vemma|spineshatter"] = { 1, 0, 0, 1305 },
		},
	},
}

