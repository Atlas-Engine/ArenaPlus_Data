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
	built = 1796425166,
	builtText = "2026-12-04 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 11, 10, -23, 44 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 45 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 126 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 125 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 73 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 94 },
			["Brubru|spineshatter"] = { 11, 10, -23, 44 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 45 },
			["Mblol|spineshatter"] = { 11, 7, -27, 137 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 108 },
			["Quernx|spineshatter"] = { 14, 2, 19, 95 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 103 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 91 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 23 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 103 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 165 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 165 },
			["Skullords|spineshatter"] = { 3, 2, -20, 165 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 15, 17, -90, 44 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 45 },
			["Mblol|spineshatter"] = { 24, 7, -14, 137 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 126 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 125 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 73 },
			["Quernx|spineshatter"] = { 18, 4, 0, 95 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 94 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 108 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 103 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 91 },
			["Delivers|spineshatter"] = { 6, 4, -1, 212 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 23 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 103 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 165 },
			["Skullords|spineshatter"] = { 3, 4, -45, 165 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 165 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 192 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 345 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 345 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 15, 18, -105, 44 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 45 },
			["Mblol|spineshatter"] = { 24, 8, -37, 137 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 108 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 126 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 125 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 73 },
			["Quernx|spineshatter"] = { 18, 4, 0, 95 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 94 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 103 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 91 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 165 },
			["Delivers|spineshatter"] = { 6, 4, -1, 212 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 23 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 103 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 165 },
			["Skullords|spineshatter"] = { 3, 4, -45, 165 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 192 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 345 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 345 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 34, 13, -90, 137 },
			["Notagainqt|spineshatter"] = { 34, 13, -89, 108 },
			["Hanmeimei|spineshatter"] = { 21, 15, 14, 126 },
			["Brubru|spineshatter"] = { 15, 18, -105, 44 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 45 },
			["Clivv|spineshatter"] = { 15, 15, 6, 1394 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 1368 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 125 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 73 },
			["Quernx|spineshatter"] = { 18, 4, 0, 95 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 94 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1425 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1413 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1415 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 103 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 91 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 165 },
			["Delivers|spineshatter"] = { 6, 4, -1, 212 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1295 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 23 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1322 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1295 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1322 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 103 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 1425 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 165 },
			["Skullords|spineshatter"] = { 3, 4, -45, 165 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 192 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 345 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1425 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 345 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 165 },
		},
	},
}

