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
	built = 1796453961,
	builtText = "2026-12-05 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 5, 5, 16, 349 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 285 },
			["Vanty|spineshatter"] = { 0, 2, -20, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 396 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 396 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 401 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 606 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 605 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 525 },
			["Brubru|spineshatter"] = { 12, 16, -87, 524 },
			["Primár|spineshatter"] = { 14, 12, -45, 451 },
			["Therín|spineshatter"] = { 14, 12, -36, 451 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 472 },
			["Skullords|spineshatter"] = { 11, 12, -118, 446 },
			["Quernx|spineshatter"] = { 18, 4, 0, 575 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 574 },
			["Mblol|spineshatter"] = { 11, 7, -27, 617 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 588 },
			["Clivv|spineshatter"] = { 7, 7, 19, 363 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 349 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 583 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 480 },
			["Delivers|spineshatter"] = { 6, 4, -1, 692 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 503 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 583 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 645 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 465 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 443 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 285 },
			["Nutcracky|spineshatter"] = { 0, 2, -18, 672 },
			["Vanty|spineshatter"] = { 0, 2, -20, 285 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 456 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 645 },
			["Wooders|spineshatter"] = { 1, 0, 6, 456 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 396 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 396 },
			["Brubru|spineshatter"] = { 15, 18, -105, 524 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 525 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 401 },
			["Mblol|spineshatter"] = { 24, 8, -37, 617 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 588 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 606 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 605 },
			["Primár|spineshatter"] = { 14, 12, -45, 451 },
			["Therín|spineshatter"] = { 14, 12, -36, 451 },
			["Skullords|spineshatter"] = { 11, 14, -143, 446 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 472 },
			["Quernx|spineshatter"] = { 18, 4, 0, 575 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 574 },
			["Clivv|spineshatter"] = { 7, 7, 19, 363 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 349 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 583 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 480 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 645 },
			["Delivers|spineshatter"] = { 6, 4, -1, 692 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 503 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 583 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 465 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 672 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 825 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 443 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 285 },
			["Vanty|spineshatter"] = { 0, 2, -20, 285 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 456 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 645 },
			["Wooders|spineshatter"] = { 1, 0, 6, 456 },
		},
	},
}

