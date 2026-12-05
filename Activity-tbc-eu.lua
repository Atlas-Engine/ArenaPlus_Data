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
	built = 1796450362,
	builtText = "2026-12-05 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 5, 5, 16, 303 },
			["Daisyqt|spineshatter"] = { 5, 5, 16, 289 },
			["Orcabrina|spineshatter"] = { 3, 6, -35, 336 },
			["Sustanøn|spineshatter"] = { 3, 6, -35, 336 },
			["Druidcoachx|spineshatter"] = { 5, 1, 37, 341 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 225 },
			["Vanty|spineshatter"] = { 0, 2, -20, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 336 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 336 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 341 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 546 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 545 },
			["Brubru|spineshatter"] = { 12, 17, -102, 464 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 465 },
			["Primár|spineshatter"] = { 14, 12, -45, 391 },
			["Therín|spineshatter"] = { 14, 12, -36, 391 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 412 },
			["Skullords|spineshatter"] = { 11, 12, -118, 386 },
			["Quernx|spineshatter"] = { 18, 4, 0, 515 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 514 },
			["Mblol|spineshatter"] = { 11, 7, -27, 557 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 528 },
			["Clivv|spineshatter"] = { 7, 7, 19, 303 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 289 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 523 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 420 },
			["Delivers|spineshatter"] = { 6, 4, -1, 632 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 443 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 523 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 585 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 612 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 405 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 383 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 225 },
			["Vanty|spineshatter"] = { 0, 2, -20, 225 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 396 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 585 },
			["Wooders|spineshatter"] = { 1, 0, 6, 396 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 336 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 336 },
			["Brubru|spineshatter"] = { 15, 18, -105, 464 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 465 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 341 },
			["Mblol|spineshatter"] = { 24, 8, -37, 557 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 528 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 546 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 545 },
			["Primár|spineshatter"] = { 14, 12, -45, 391 },
			["Therín|spineshatter"] = { 14, 12, -36, 391 },
			["Skullords|spineshatter"] = { 11, 14, -143, 386 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 412 },
			["Quernx|spineshatter"] = { 18, 4, 0, 515 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 514 },
			["Clivv|spineshatter"] = { 7, 7, 19, 303 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 289 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 523 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 420 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 585 },
			["Delivers|spineshatter"] = { 6, 4, -1, 632 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 443 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 523 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 405 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 612 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 765 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 383 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 225 },
			["Vanty|spineshatter"] = { 0, 2, -20, 225 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 396 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 585 },
			["Wooders|spineshatter"] = { 1, 0, 6, 396 },
		},
	},
}

