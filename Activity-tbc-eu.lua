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
	built = 1796479163,
	builtText = "2026-12-05 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lilvanty|spineshatter"] = { 1, 1, -16, 705 },
			["Vanty|spineshatter"] = { 0, 2, -20, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 816 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 816 },
			["Brubru|spineshatter"] = { 15, 18, -105, 944 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 945 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 821 },
			["Mblol|spineshatter"] = { 24, 8, -37, 1037 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 1008 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1026 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1025 },
			["Primár|spineshatter"] = { 14, 12, -45, 871 },
			["Therín|spineshatter"] = { 14, 12, -36, 871 },
			["Skullords|spineshatter"] = { 11, 14, -143, 866 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 892 },
			["Quernx|spineshatter"] = { 18, 4, 0, 995 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 994 },
			["Clivv|spineshatter"] = { 7, 7, 19, 783 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 769 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1003 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 900 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 1065 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1112 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 923 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1003 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 885 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 1092 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1245 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 863 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 705 },
			["Vanty|spineshatter"] = { 0, 2, -20, 705 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 876 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1065 },
			["Wooders|spineshatter"] = { 1, 0, 6, 876 },
		},
	},
}

