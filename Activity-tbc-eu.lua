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
	built = 1796461160,
	builtText = "2026-12-05 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 516 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 516 },
			["Primár|spineshatter"] = { 14, 12, -45, 571 },
			["Therín|spineshatter"] = { 14, 12, -36, 571 },
			["Brubru|spineshatter"] = { 11, 10, -23, 643 },
			["Druidcoachx|spineshatter"] = { 14, 7, 35, 521 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 645 },
			["Skullords|spineshatter"] = { 8, 10, -98, 566 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 592 },
			["Clivv|spineshatter"] = { 7, 7, 19, 483 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 469 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 600 },
			["Quernx|spineshatter"] = { 10, 2, -5, 695 },
			["Stupidänimal|spineshatter"] = { 10, 2, -6, 694 },
			["Davedosx|spineshatter"] = { 6, 5, -5, 703 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 623 },
			["Systemhack|spineshatter"] = { 3, 6, -59, 703 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 585 },
			["Notagainqt|spineshatter"] = { 3, 2, -2, 708 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 563 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 405 },
			["Vanty|spineshatter"] = { 0, 2, -20, 405 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 576 },
			["Wooders|spineshatter"] = { 1, 0, 6, 576 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 516 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 516 },
			["Brubru|spineshatter"] = { 15, 18, -105, 643 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 645 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 521 },
			["Mblol|spineshatter"] = { 24, 8, -37, 737 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 708 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 726 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 725 },
			["Primár|spineshatter"] = { 14, 12, -45, 571 },
			["Therín|spineshatter"] = { 14, 12, -36, 571 },
			["Skullords|spineshatter"] = { 11, 14, -143, 566 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 592 },
			["Quernx|spineshatter"] = { 18, 4, 0, 695 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 694 },
			["Clivv|spineshatter"] = { 7, 7, 19, 483 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 469 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 703 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 600 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 765 },
			["Delivers|spineshatter"] = { 6, 4, -1, 812 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 623 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 703 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 585 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 792 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 945 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 563 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 405 },
			["Vanty|spineshatter"] = { 0, 2, -20, 405 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 576 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 765 },
			["Wooders|spineshatter"] = { 1, 0, 6, 576 },
		},
	},
}

