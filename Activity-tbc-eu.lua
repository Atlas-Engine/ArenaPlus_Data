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
	built = 1796439567,
	builtText = "2026-12-04 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lilvanty|spineshatter"] = { 1, 1, -16, 45 },
			["Vanty|spineshatter"] = { 0, 2, -20, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 5, 5, 16, 123 },
			["Daisyqt|spineshatter"] = { 5, 5, 16, 109 },
			["Orcabrina|spineshatter"] = { 3, 6, -35, 156 },
			["Sustanøn|spineshatter"] = { 3, 6, -35, 156 },
			["Druidcoachx|spineshatter"] = { 5, 1, 37, 162 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 45 },
			["Vanty|spineshatter"] = { 0, 2, -20, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 156 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 156 },
			["Primár|spineshatter"] = { 14, 12, -45, 211 },
			["Therín|spineshatter"] = { 14, 12, -36, 211 },
			["Brubru|spineshatter"] = { 11, 10, -23, 284 },
			["Druidcoachx|spineshatter"] = { 14, 7, 35, 162 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 285 },
			["Skullords|spineshatter"] = { 8, 10, -98, 206 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 232 },
			["Clivv|spineshatter"] = { 7, 7, 19, 123 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 109 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 240 },
			["Quernx|spineshatter"] = { 10, 2, -5, 335 },
			["Stupidänimal|spineshatter"] = { 10, 2, -6, 334 },
			["Davedosx|spineshatter"] = { 6, 5, -5, 343 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 263 },
			["Systemhack|spineshatter"] = { 3, 6, -59, 343 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 225 },
			["Notagainqt|spineshatter"] = { 3, 2, -2, 348 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 203 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 45 },
			["Vanty|spineshatter"] = { 0, 2, -20, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 216 },
			["Wooders|spineshatter"] = { 1, 0, 6, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 156 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 156 },
			["Brubru|spineshatter"] = { 15, 17, -90, 284 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 162 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 285 },
			["Mblol|spineshatter"] = { 24, 7, -14, 377 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 366 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 365 },
			["Notagainqt|spineshatter"] = { 21, 7, -13, 348 },
			["Primár|spineshatter"] = { 14, 12, -45, 211 },
			["Therín|spineshatter"] = { 14, 12, -36, 211 },
			["Skullords|spineshatter"] = { 11, 14, -143, 206 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 232 },
			["Quernx|spineshatter"] = { 18, 4, 0, 335 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 334 },
			["Clivv|spineshatter"] = { 7, 7, 19, 123 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 109 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 343 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 240 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 405 },
			["Delivers|spineshatter"] = { 6, 4, -1, 452 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 263 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 343 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 225 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 432 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 585 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 203 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 45 },
			["Vanty|spineshatter"] = { 0, 2, -20, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 216 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 405 },
			["Wooders|spineshatter"] = { 1, 0, 6, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 156 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 156 },
			["Brubru|spineshatter"] = { 15, 18, -105, 284 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 285 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 162 },
			["Mblol|spineshatter"] = { 24, 8, -37, 377 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 348 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 366 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 365 },
			["Primár|spineshatter"] = { 14, 12, -45, 211 },
			["Therín|spineshatter"] = { 14, 12, -36, 211 },
			["Skullords|spineshatter"] = { 11, 14, -143, 206 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 232 },
			["Quernx|spineshatter"] = { 18, 4, 0, 335 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 334 },
			["Clivv|spineshatter"] = { 7, 7, 19, 123 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 109 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 343 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 240 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 405 },
			["Delivers|spineshatter"] = { 6, 4, -1, 452 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 263 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 343 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 225 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 432 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 585 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 203 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 45 },
			["Vanty|spineshatter"] = { 0, 2, -20, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 216 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 405 },
			["Wooders|spineshatter"] = { 1, 0, 6, 216 },
		},
	},
}

