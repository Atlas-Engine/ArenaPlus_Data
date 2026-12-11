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
	built = 1797026362,
	builtText = "2026-12-11 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gamerpvp|spineshatter"] = { 9, 3, 26, 48 },
			["Skullords|spineshatter"] = { 0, 4, -38, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 48 },
			["Skullords|spineshatter"] = { 4, 7, -72, 21 },
			["Séntti|spineshatter"] = { 4, 2, 2, 105 },
			["Clivv|spineshatter"] = { 3, 1, 28, 105 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 105 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 48 },
			["Skullords|spineshatter"] = { 4, 7, -72, 21 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 240 },
			["Séntti|spineshatter"] = { 4, 2, 2, 105 },
			["Clivv|spineshatter"] = { 3, 1, 28, 105 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 105 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 48 },
			["Skullords|spineshatter"] = { 4, 7, -72, 21 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 240 },
			["Séntti|spineshatter"] = { 4, 2, 2, 105 },
			["Clivv|spineshatter"] = { 3, 1, 28, 105 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 105 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 1304 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 1335 },
			["Clivv|spineshatter"] = { 13, 22, -76, 105 },
			["Daisyqt|spineshatter"] = { 13, 22, -76, 105 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1365 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 1404 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 1287 },
			["Izabelyrg|spineshatter"] = { 11, 6, 36, 105 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 1288 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 1330 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1276 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 1332 },
			["Gamerpvp|spineshatter"] = { 9, 4, 8, 48 },
			["Skullords|spineshatter"] = { 4, 7, -72, 21 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 1331 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 1329 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1289 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1288 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 1331 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 1403 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 240 },
			["Séntti|spineshatter"] = { 4, 2, 2, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1413 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 1429 },
		},
	},
}

