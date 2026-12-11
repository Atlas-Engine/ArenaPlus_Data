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
	built = 1797029958,
	builtText = "2026-12-11 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 9, 5, 6, 41 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 23 },
			["Skullords|spineshatter"] = { 0, 1, -8, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 41 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 108 },
			["Séntti|spineshatter"] = { 4, 2, 2, 165 },
			["Skullords|spineshatter"] = { 0, 5, -46, 33 },
			["Clivv|spineshatter"] = { 3, 1, 28, 165 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 165 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 23 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 41 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 108 },
			["Skullords|spineshatter"] = { 4, 8, -80, 33 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 300 },
			["Séntti|spineshatter"] = { 4, 2, 2, 165 },
			["Clivv|spineshatter"] = { 3, 1, 28, 165 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 165 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 23 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 9, 6, -11, 41 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 108 },
			["Skullords|spineshatter"] = { 4, 8, -80, 33 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 300 },
			["Séntti|spineshatter"] = { 4, 2, 2, 165 },
			["Clivv|spineshatter"] = { 3, 1, 28, 165 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 165 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 23 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 1364 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 1394 },
			["Clivv|spineshatter"] = { 13, 22, -76, 165 },
			["Daisyqt|spineshatter"] = { 13, 22, -76, 165 },
			["Izabelyrg|spineshatter"] = { 20, 11, 42, 41 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1425 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 1347 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 1348 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 1390 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1336 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 1392 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 108 },
			["Skullords|spineshatter"] = { 4, 8, -80, 33 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 1391 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 1389 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1349 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1348 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 1390 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 300 },
			["Séntti|spineshatter"] = { 4, 2, 2, 165 },
			["Darkmid|spineshatter"] = { 2, 1, 1, 23 },
		},
	},
}

