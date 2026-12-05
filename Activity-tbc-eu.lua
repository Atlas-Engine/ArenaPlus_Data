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
	built = 1796464758,
	builtText = "2026-12-05 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 576 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 576 },
			["Primár|spineshatter"] = { 14, 12, -45, 631 },
			["Therín|spineshatter"] = { 14, 12, -36, 631 },
			["Brubru|spineshatter"] = { 11, 10, -23, 703 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 705 },
			["Skullords|spineshatter"] = { 8, 10, -98, 626 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 652 },
			["Clivv|spineshatter"] = { 7, 7, 19, 542 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 529 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 660 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 581 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 683 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 645 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 623 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 465 },
			["Vanty|spineshatter"] = { 0, 2, -20, 465 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 636 },
			["Wooders|spineshatter"] = { 1, 0, 6, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 576 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 576 },
			["Brubru|spineshatter"] = { 15, 18, -105, 703 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 705 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 581 },
			["Mblol|spineshatter"] = { 24, 8, -37, 797 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 768 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 786 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 785 },
			["Primár|spineshatter"] = { 14, 12, -45, 631 },
			["Therín|spineshatter"] = { 14, 12, -36, 631 },
			["Skullords|spineshatter"] = { 11, 14, -143, 626 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 652 },
			["Quernx|spineshatter"] = { 18, 4, 0, 755 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 754 },
			["Clivv|spineshatter"] = { 7, 7, 19, 542 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 529 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 763 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 660 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 825 },
			["Delivers|spineshatter"] = { 6, 4, -1, 872 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 683 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 763 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 645 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 852 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1005 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 623 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 465 },
			["Vanty|spineshatter"] = { 0, 2, -20, 465 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 636 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 825 },
			["Wooders|spineshatter"] = { 1, 0, 6, 636 },
		},
	},
}

