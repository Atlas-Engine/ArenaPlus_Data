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
	built = 1797022759,
	builtText = "2026-12-11 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Séntti|spineshatter"] = { 4, 2, 2, 45 },
			["Clivv|spineshatter"] = { 3, 1, 28, 45 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 45 },
			["Gamerpvp|spineshatter"] = { 0, 1, -18, 45 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 4, 3, -34, 101 },
			["Séntti|spineshatter"] = { 4, 2, 2, 45 },
			["Clivv|spineshatter"] = { 3, 1, 28, 45 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 45 },
			["Gamerpvp|spineshatter"] = { 0, 1, -18, 45 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lafaro|thunderstrike"] = { 7, 0, 75, 180 },
			["Skullords|spineshatter"] = { 4, 3, -34, 101 },
			["Séntti|spineshatter"] = { 4, 2, 2, 45 },
			["Clivv|spineshatter"] = { 3, 1, 28, 45 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 45 },
			["Gamerpvp|spineshatter"] = { 0, 1, -18, 45 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lafaro|thunderstrike"] = { 7, 0, 75, 180 },
			["Skullords|spineshatter"] = { 4, 3, -34, 101 },
			["Séntti|spineshatter"] = { 4, 2, 2, 45 },
			["Clivv|spineshatter"] = { 3, 1, 28, 45 },
			["Daisyqt|spineshatter"] = { 3, 1, 28, 45 },
			["Gamerpvp|spineshatter"] = { 0, 1, -18, 45 },
			["Izabelyrg|spineshatter"] = { 0, 1, -17, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 1244 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 1274 },
			["Clivv|spineshatter"] = { 13, 22, -76, 45 },
			["Daisyqt|spineshatter"] = { 13, 22, -76, 45 },
			["Izabelyrg|spineshatter"] = { 18, 15, -18, 45 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1305 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 1343 },
			["Skullords|spineshatter"] = { 14, 4, 100, 101 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 1227 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 1228 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 1270 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1216 },
			["Iogaila|spineshatter"] = { 7, 9, 9, 1400 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 1272 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 1391 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 1271 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 1269 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1229 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1228 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 1270 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 1343 },
			["Lafaro|thunderstrike"] = { 7, 0, 75, 180 },
			["Séntti|spineshatter"] = { 4, 2, 2, 45 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1353 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 1369 },
			["Gamerpvp|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
}

