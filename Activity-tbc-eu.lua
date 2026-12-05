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
	built = 1796475557,
	builtText = "2026-12-05 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 5, 5, 16, 708 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 645 },
			["Vanty|spineshatter"] = { 0, 2, -20, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 756 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 756 },
			["Brubru|spineshatter"] = { 15, 18, -105, 883 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 885 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 761 },
			["Mblol|spineshatter"] = { 24, 8, -37, 977 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 948 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 966 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 965 },
			["Primár|spineshatter"] = { 14, 12, -45, 811 },
			["Therín|spineshatter"] = { 14, 12, -36, 811 },
			["Skullords|spineshatter"] = { 11, 14, -143, 806 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 832 },
			["Quernx|spineshatter"] = { 18, 4, 0, 935 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 934 },
			["Clivv|spineshatter"] = { 7, 7, 19, 722 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 708 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 943 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 840 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 1005 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1052 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 863 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 943 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 825 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 1032 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1185 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 803 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 645 },
			["Vanty|spineshatter"] = { 0, 2, -20, 645 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 816 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1005 },
			["Wooders|spineshatter"] = { 1, 0, 6, 816 },
		},
	},
}

