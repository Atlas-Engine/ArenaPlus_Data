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
	built = 1797458357,
	builtText = "2026-12-16 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Aespo|spineshatter"] = { 7, 3, -30, 6 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 6 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 21 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 6, 7, -63, 105 },
			["Aespo|spineshatter"] = { 7, 3, -30, 6 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 6 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 113 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 107 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 107 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 98 },
			["Brubru|spineshatter"] = { 1, 1, -11, 105 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 21 },
			["Skullords|spineshatter"] = { 1, 0, 10, 105 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 14 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 7, 7, -54, 105 },
			["Aespo|spineshatter"] = { 7, 3, -30, 6 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 6 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 113 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 107 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 107 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 98 },
			["Brubru|spineshatter"] = { 1, 2, -23, 105 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 312 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 21 },
			["Skullords|spineshatter"] = { 1, 0, 10, 105 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 14 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 325 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 7, 7, -54, 105 },
			["Aespo|spineshatter"] = { 7, 3, -30, 6 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 6 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 113 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 107 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 107 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 98 },
			["Brubru|spineshatter"] = { 1, 2, -23, 105 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 312 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 21 },
			["Skullords|spineshatter"] = { 1, 0, 10, 105 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 14 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 325 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 19, 20, 15, 1304 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 1302 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 1348 },
			["Vemma|spineshatter"] = { 17, 17, 4, 1344 },
			["Izabelyrg|spineshatter"] = { 18, 13, -30, 105 },
			["Brubru|spineshatter"] = { 18, 9, -31, 105 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1334 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1300 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1300 },
			["Bernadotte|thunderstrike"] = { 6, 8, 1, 1430 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1365 },
			["Forksache|spineshatter"] = { 7, 6, 11, 1432 },
			["Nennx|spineshatter"] = { 7, 6, 5, 1432 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1365 },
			["Aespo|spineshatter"] = { 7, 3, -30, 6 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1365 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1365 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1185 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 6 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 113 },
			["Nutcracky|spineshatter"] = { 5, 4, -6, 107 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 107 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1365 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1365 },
			["Kugellblitz|spineshatter"] = { 2, 4, -53, 312 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 98 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1284 },
			["Lôlgroundit|spineshatter"] = { 1, 2, -21, 21 },
			["Skullords|spineshatter"] = { 1, 0, 10, 105 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 14 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 325 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1371 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1372 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1364 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1365 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1365 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1365 },
			["Vemma|spineshatter"] = { 1, 0, 0, 1365 },
		},
	},
}

