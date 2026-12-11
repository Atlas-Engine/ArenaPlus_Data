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
	built = 1797019172,
	builtText = "2026-12-11 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 4, 6, -40, 34 },
			["Skullords|spineshatter"] = { 4, 3, -34, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 4, 6, -40, 34 },
			["Skullords|spineshatter"] = { 4, 3, -34, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 4, 6, -40, 34 },
			["Skullords|spineshatter"] = { 4, 3, -34, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Panicspank|spineshatter"] = { 4, 6, -40, 34 },
			["Skullords|spineshatter"] = { 4, 3, -34, 41 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 22, 21, -40, 1184 },
			["Kugellblitz|spineshatter"] = { 18, 20, -44, 1215 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 1156 },
			["Clivv|spineshatter"] = { 10, 21, -104, 1174 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 1174 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 1284 },
			["Palabola|spineshatter"] = { 17, 14, 197, 1246 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 1426 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 1210 },
			["Skullords|spineshatter"] = { 14, 4, 100, 41 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 1167 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 1340 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 1168 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 1210 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 1156 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 1212 },
			["Panicspank|spineshatter"] = { 6, 9, -43, 34 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 1331 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 1211 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 1384 },
			["Mblol|spineshatter"] = { 4, 6, -60, 1169 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 1168 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 1211 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 1309 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 1283 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 1394 },
			["Tìes|spineshatter"] = { 5, 3, -17, 1395 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 1293 },
		},
	},
}

