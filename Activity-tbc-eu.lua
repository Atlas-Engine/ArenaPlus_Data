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
	built = 1796471957,
	builtText = "2026-12-05 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 5, 5, 16, 662 },
			["Daisyqt|spineshatter"] = { 5, 5, 16, 648 },
			["Orcabrina|spineshatter"] = { 3, 6, -35, 696 },
			["Sustanøn|spineshatter"] = { 3, 6, -35, 696 },
			["Druidcoachx|spineshatter"] = { 5, 1, 37, 701 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 585 },
			["Vanty|spineshatter"] = { 0, 2, -20, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 696 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 696 },
			["Brubru|spineshatter"] = { 15, 18, -105, 823 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 825 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 701 },
			["Mblol|spineshatter"] = { 24, 8, -37, 917 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 888 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 906 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 905 },
			["Primár|spineshatter"] = { 14, 12, -45, 751 },
			["Therín|spineshatter"] = { 14, 12, -36, 751 },
			["Skullords|spineshatter"] = { 11, 14, -143, 746 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 772 },
			["Quernx|spineshatter"] = { 18, 4, 0, 875 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 874 },
			["Clivv|spineshatter"] = { 7, 7, 19, 662 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 648 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 883 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 780 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 945 },
			["Delivers|spineshatter"] = { 6, 4, -1, 992 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 803 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 883 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 765 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 972 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1125 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 743 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 585 },
			["Vanty|spineshatter"] = { 0, 2, -20, 585 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 756 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 945 },
			["Wooders|spineshatter"] = { 1, 0, 6, 756 },
		},
	},
}

