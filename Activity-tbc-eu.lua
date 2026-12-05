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
	built = 1796511563,
	builtText = "2026-12-05 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 11, 7, -19, 18 },
			["Panicspank|spineshatter"] = { 6, 7, -27, 49 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 49 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 50 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 12, 7, -17, 18 },
			["Panicspank|spineshatter"] = { 11, 8, -18, 49 },
			["Skullords|spineshatter"] = { 6, 3, 26, 122 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 49 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 50 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 12, 7, -17, 18 },
			["Panicspank|spineshatter"] = { 11, 8, -18, 49 },
			["Skullords|spineshatter"] = { 7, 3, 31, 122 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 49 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 50 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Aethèl|spineshatter"] = { 12, 7, -17, 18 },
			["Panicspank|spineshatter"] = { 11, 8, -18, 49 },
			["Skullords|spineshatter"] = { 7, 3, 31, 122 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 49 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 50 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1356 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1356 },
			["Primár|spineshatter"] = { 14, 12, -45, 1411 },
			["Therín|spineshatter"] = { 14, 12, -36, 1411 },
			["Panicspank|spineshatter"] = { 12, 13, -83, 49 },
			["Aethèl|spineshatter"] = { 12, 7, -17, 18 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 1432 },
			["Skullords|spineshatter"] = { 11, 4, 53, 122 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1323 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1309 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 1361 },
			["Moscuerta|spineshatter"] = { 6, 0, 58, 49 },
			["Systemhack|spineshatter"] = { 6, 0, 49, 50 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1403 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1245 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1245 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1416 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1416 },
		},
	},
}

