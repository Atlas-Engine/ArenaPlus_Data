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
	built = 1796457561,
	builtText = "2026-12-05 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lilvanty|spineshatter"] = { 1, 1, -16, 345 },
			["Vanty|spineshatter"] = { 0, 2, -20, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 456 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 456 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 461 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 666 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 665 },
			["Primár|spineshatter"] = { 14, 12, -45, 511 },
			["Therín|spineshatter"] = { 14, 12, -36, 511 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 532 },
			["Skullords|spineshatter"] = { 11, 12, -118, 506 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 634 },
			["Brubru|spineshatter"] = { 11, 10, -23, 584 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 585 },
			["Mblol|spineshatter"] = { 11, 7, -27, 677 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 648 },
			["Quernx|spineshatter"] = { 14, 2, 19, 635 },
			["Clivv|spineshatter"] = { 7, 7, 19, 423 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 409 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 643 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 540 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 563 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 643 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 705 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 525 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 503 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 345 },
			["Vanty|spineshatter"] = { 0, 2, -20, 345 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 516 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 705 },
			["Wooders|spineshatter"] = { 1, 0, 6, 516 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 456 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 456 },
			["Brubru|spineshatter"] = { 15, 18, -105, 584 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 585 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 461 },
			["Mblol|spineshatter"] = { 24, 8, -37, 677 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 648 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 666 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 665 },
			["Primár|spineshatter"] = { 14, 12, -45, 511 },
			["Therín|spineshatter"] = { 14, 12, -36, 511 },
			["Skullords|spineshatter"] = { 11, 14, -143, 506 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 532 },
			["Quernx|spineshatter"] = { 18, 4, 0, 635 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 634 },
			["Clivv|spineshatter"] = { 7, 7, 19, 423 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 409 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 643 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 540 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 705 },
			["Delivers|spineshatter"] = { 6, 4, -1, 752 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 563 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 643 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 525 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 732 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 885 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 503 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 345 },
			["Vanty|spineshatter"] = { 0, 2, -20, 345 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 516 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 705 },
			["Wooders|spineshatter"] = { 1, 0, 6, 516 },
		},
	},
}

