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
	built = 1796482757,
	builtText = "2026-12-05 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 876 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 876 },
			["Brubru|spineshatter"] = { 15, 17, -90, 1003 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 881 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 1005 },
			["Mblol|spineshatter"] = { 24, 7, -14, 1097 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1086 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1085 },
			["Notagainqt|spineshatter"] = { 21, 7, -13, 1068 },
			["Primár|spineshatter"] = { 14, 12, -45, 931 },
			["Therín|spineshatter"] = { 14, 12, -36, 931 },
			["Skullords|spineshatter"] = { 11, 14, -143, 926 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 952 },
			["Quernx|spineshatter"] = { 18, 4, 0, 1055 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 1054 },
			["Clivv|spineshatter"] = { 7, 7, 19, 842 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 828 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1063 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 960 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 1125 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1172 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 983 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1063 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 945 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 1152 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1305 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 923 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 765 },
			["Vanty|spineshatter"] = { 0, 2, -20, 765 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 936 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1125 },
			["Wooders|spineshatter"] = { 1, 0, 6, 936 },
		},
	},
}

