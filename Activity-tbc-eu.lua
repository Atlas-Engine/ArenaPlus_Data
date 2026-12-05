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
	built = 1796443164,
	builtText = "2026-12-04 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 5, 5, 16, 169 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 105 },
			["Vanty|spineshatter"] = { 0, 2, -20, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 216 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 216 },
			["Primár|spineshatter"] = { 14, 12, -45, 271 },
			["Therín|spineshatter"] = { 14, 12, -36, 271 },
			["Brubru|spineshatter"] = { 11, 10, -23, 344 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 345 },
			["Skullords|spineshatter"] = { 8, 10, -98, 266 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 292 },
			["Clivv|spineshatter"] = { 7, 7, 19, 183 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 169 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 300 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 221 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 323 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 285 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 263 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 105 },
			["Vanty|spineshatter"] = { 0, 2, -20, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 276 },
			["Wooders|spineshatter"] = { 1, 0, 6, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 216 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 216 },
			["Brubru|spineshatter"] = { 15, 17, -90, 344 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 221 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 345 },
			["Mblol|spineshatter"] = { 24, 7, -14, 437 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 426 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 425 },
			["Notagainqt|spineshatter"] = { 21, 7, -13, 408 },
			["Primár|spineshatter"] = { 14, 12, -45, 271 },
			["Therín|spineshatter"] = { 14, 12, -36, 271 },
			["Skullords|spineshatter"] = { 11, 14, -143, 266 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 292 },
			["Quernx|spineshatter"] = { 18, 4, 0, 395 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 394 },
			["Clivv|spineshatter"] = { 7, 7, 19, 183 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 169 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 403 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 300 },
			["Delivers|spineshatter"] = { 6, 4, -1, 512 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 323 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 403 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 285 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 465 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 492 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 645 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 263 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 105 },
			["Vanty|spineshatter"] = { 0, 2, -20, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 276 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 465 },
			["Wooders|spineshatter"] = { 1, 0, 6, 276 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 216 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 216 },
			["Brubru|spineshatter"] = { 15, 18, -105, 344 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 345 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 221 },
			["Mblol|spineshatter"] = { 24, 8, -37, 437 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 408 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 426 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 425 },
			["Primár|spineshatter"] = { 14, 12, -45, 271 },
			["Therín|spineshatter"] = { 14, 12, -36, 271 },
			["Skullords|spineshatter"] = { 11, 14, -143, 266 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 292 },
			["Quernx|spineshatter"] = { 18, 4, 0, 395 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 394 },
			["Clivv|spineshatter"] = { 7, 7, 19, 183 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 169 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 403 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 300 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 465 },
			["Delivers|spineshatter"] = { 6, 4, -1, 512 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 323 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 403 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 285 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 492 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 645 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 263 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 105 },
			["Vanty|spineshatter"] = { 0, 2, -20, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 276 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 465 },
			["Wooders|spineshatter"] = { 1, 0, 6, 276 },
		},
	},
}

