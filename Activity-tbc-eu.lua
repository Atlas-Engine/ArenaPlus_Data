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
	built = 1796421565,
	builtText = "2026-12-04 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 10, 2, -5, 35 },
			["Stupidänimal|spineshatter"] = { 10, 2, -6, 34 },
			["Davedosx|spineshatter"] = { 6, 5, -5, 43 },
			["Druidcoachx|spineshatter"] = { 6, 5, 8, 13 },
			["Systemhack|spineshatter"] = { 3, 6, -59, 43 },
			["Notagainqt|spineshatter"] = { 3, 2, -2, 48 },
			["Iogaila|spineshatter"] = { 0, 4, -41, 31 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 66 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 65 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 13 },
			["Quernx|spineshatter"] = { 18, 4, 0, 35 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 34 },
			["Mblol|spineshatter"] = { 11, 7, -27, 77 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 48 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 43 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 31 },
			["Delivers|spineshatter"] = { 6, 4, -1, 152 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 43 },
			["Lorsh|spineshatter"] = { 1, 7, -86, 155 },
			["Brubru|spineshatter"] = { 1, 6, -64, 122 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 105 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 105 },
			["Skullords|spineshatter"] = { 3, 2, -20, 105 },
			["Nutcracky|spineshatter"] = { 0, 2, -18, 132 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 24, 7, -14, 77 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 66 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 65 },
			["Notagainqt|spineshatter"] = { 21, 7, -13, 48 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 13 },
			["Quernx|spineshatter"] = { 18, 4, 0, 35 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 34 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 43 },
			["Brubru|spineshatter"] = { 4, 7, -67, 122 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 31 },
			["Lorsh|spineshatter"] = { 4, 7, -77, 155 },
			["Delivers|spineshatter"] = { 6, 4, -1, 152 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 43 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 105 },
			["Skullords|spineshatter"] = { 3, 4, -45, 105 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 105 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 132 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 285 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 285 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 24, 8, -37, 77 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 48 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 66 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 65 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 13 },
			["Quernx|spineshatter"] = { 18, 4, 0, 35 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 34 },
			["Brubru|spineshatter"] = { 4, 8, -82, 122 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 43 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 155 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 31 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 105 },
			["Delivers|spineshatter"] = { 6, 4, -1, 152 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 43 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 105 },
			["Skullords|spineshatter"] = { 3, 4, -45, 105 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 132 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 285 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 285 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 34, 13, -90, 77 },
			["Notagainqt|spineshatter"] = { 34, 13, -89, 48 },
			["Hanmeimei|spineshatter"] = { 21, 15, 14, 66 },
			["Clivv|spineshatter"] = { 15, 15, 6, 1334 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 1308 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 65 },
			["Druidcoachx|spineshatter"] = { 13, 9, 4, 13 },
			["Quernx|spineshatter"] = { 18, 4, 0, 35 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 34 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1365 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1405 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1353 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1355 },
			["Brubru|spineshatter"] = { 4, 8, -82, 122 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 43 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 155 },
			["Iogaila|spineshatter"] = { 4, 7, -21, 31 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 105 },
			["Delivers|spineshatter"] = { 6, 4, -1, 152 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1235 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1424 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1423 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1262 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1235 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1262 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 43 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 1365 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 105 },
			["Skullords|spineshatter"] = { 3, 4, -45, 105 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 132 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 285 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1365 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 285 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 105 },
		},
	},
}

