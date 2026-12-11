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
	built = 1797011963,
	builtText = "2026-12-11 12:59 PM",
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
			["Carrÿ|spineshatter"] = { 29, 23, 8, 1064 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 1095 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 1035 },
			["Clivv|spineshatter"] = { 10, 21, -104, 1054 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 1054 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 1164 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1125 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 1305 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 1323 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 1089 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 1047 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 1220 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 1048 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 1090 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1036 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 1092 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 1211 },
			["Skullords|spineshatter"] = { 10, 1, 134, 1215 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 1091 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 1264 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1049 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1048 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 1091 },
			["Delivers|spineshatter"] = { 3, 6, -35, 1328 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 1189 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 1163 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 1274 },
			["Tìes|spineshatter"] = { 5, 3, -17, 1275 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 1125 },
			["Brubru|spineshatter"] = { 2, 2, -22, 1407 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1173 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 1368 },
		},
	},
}

