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
	built = 1797004764,
	builtText = "2026-12-11 10:59 AM",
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
			["Carrÿ|spineshatter"] = { 29, 23, 8, 944 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 975 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 915 },
			["Clivv|spineshatter"] = { 10, 21, -104, 934 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 934 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 1044 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1005 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 1185 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 1203 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 969 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 927 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 1100 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 928 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 970 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 916 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 972 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 1091 },
			["Skullords|spineshatter"] = { 10, 1, 134, 1095 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 971 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 1144 },
			["Mblol|spineshatter"] = { 4, 6, -60, 929 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 928 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 971 },
			["Delivers|spineshatter"] = { 3, 6, -35, 1208 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 1069 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 1043 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 1154 },
			["Tìes|spineshatter"] = { 5, 3, -17, 1155 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 1005 },
			["Brubru|spineshatter"] = { 2, 2, -22, 1287 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1053 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 1248 },
		},
	},
}

