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
	built = 1797461959,
	builtText = "2026-12-16 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 5, 4, -8, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 11, -71, 18 },
			["Aespo|spineshatter"] = { 7, 3, -30, 66 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 66 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 173 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 167 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 167 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 158 },
			["Brubru|spineshatter"] = { 1, 1, -11, 165 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 81 },
			["Skullords|spineshatter"] = { 1, 0, 10, 165 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 74 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 18 },
			["Aespo|spineshatter"] = { 7, 3, -30, 66 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 66 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 173 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 167 },
			["Nutcracky|spineshatter"] = { 4, 2, 10, 167 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 158 },
			["Brubru|spineshatter"] = { 1, 1, -11, 165 },
			["Lôlgroundit|spineshatter"] = { 0, 1, -11, 81 },
			["Skullords|spineshatter"] = { 1, 0, 10, 165 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 74 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 12, 11, -62, 18 },
			["Aespo|spineshatter"] = { 7, 3, -30, 66 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 66 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 173 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 167 },
			["Nutcracky|spineshatter"] = { 5, 3, 9, 167 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 158 },
			["Brubru|spineshatter"] = { 1, 2, -23, 165 },
			["Kugellblitz|spineshatter"] = { 1, 1, -5, 372 },
			["Lôlgroundit|spineshatter"] = { 0, 2, -28, 81 },
			["Skullords|spineshatter"] = { 1, 0, 10, 165 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 74 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 385 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 23, 17, -38, 18 },
			["Clivv|spineshatter"] = { 19, 20, 15, 1364 },
			["Daisyqt|spineshatter"] = { 19, 20, 15, 1362 },
			["Träkniv|spineshatter"] = { 17, 17, -1, 1408 },
			["Vemma|spineshatter"] = { 17, 17, 4, 1404 },
			["Brubru|spineshatter"] = { 18, 9, -31, 165 },
			["Iogaila|spineshatter"] = { 15, 8, 96, 1394 },
			["Sprö|spineshatter"] = { 14, 6, 101, 1360 },
			["ßéstcømp|spineshatter"] = { 14, 6, 78, 1360 },
			["Monstertilin|thunderstrike"] = { 6, 8, 0, 1425 },
			["Lotorx|spineshatter"] = { 9, 2, 43, 1425 },
			["Aespo|spineshatter"] = { 7, 3, -30, 66 },
			["Amahasala|spineshatter"] = { 4, 6, -41, 1425 },
			["Libertyy|thunderstrike"] = { 5, 5, -93, 1425 },
			["Mdmaxlockx|spineshatter"] = { 8, 2, 8, 1245 },
			["Sunodaix|spineshatter"] = { 7, 3, 7, 66 },
			["Nosoxx|thunderstrike"] = { 5, 4, 20, 173 },
			["Nutcracky|spineshatter"] = { 5, 4, -6, 167 },
			["Sonickan|thunderstrike"] = { 5, 4, 17, 167 },
			["Daddybeast|spineshatter"] = { 6, 1, 26, 1425 },
			["Moscuerta|spineshatter"] = { 6, 1, 10, 1425 },
			["Kugellblitz|spineshatter"] = { 2, 4, -53, 372 },
			["Darkmid|spineshatter"] = { 3, 2, -27, 158 },
			["Sákuråßurst|spineshatter"] = { 4, 0, 0, 1344 },
			["Lôlgroundit|spineshatter"] = { 1, 2, -21, 81 },
			["Skullords|spineshatter"] = { 1, 0, 10, 165 },
			["Tomatohead|spineshatter"] = { 0, 1, -19, 74 },
			["Xiaohong|spineshatter"] = { 1, 0, 10, 385 },
		},
		[2] = {
			["Matum|spineshatter"] = { 4, 0, 36, 1431 },
			["Soulfacter|spineshatter"] = { 4, 0, 36, 1432 },
		},
		[3] = {
			["Brubru|spineshatter"] = { 25, 1, 115, 1424 },
			["Lôlgroundit|spineshatter"] = { 25, 1, 87, 1425 },
			["Palabola|spineshatter"] = { 25, 1, 83, 1425 },
			["Libertyy|thunderstrike"] = { 2, 2, -45, 1425 },
			["Vemma|spineshatter"] = { 1, 0, 0, 1425 },
		},
	},
}

