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
	built = 1796417964,
	builtText = "2026-12-04 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 6 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 5 },
			["Mblol|spineshatter"] = { 11, 7, -27, 17 },
			["Notagainqt|spineshatter"] = { 8, 5, -25, 45 },
			["Druidcoachx|spineshatter"] = { 7, 4, -4, 45 },
			["Stupidänimal|spineshatter"] = { 8, 2, 5, 45 },
			["Iogaila|spineshatter"] = { 4, 3, 20, 45 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 45 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 45 },
			["Skullords|spineshatter"] = { 3, 2, -20, 45 },
			["Quernx|spineshatter"] = { 4, 0, 24, 45 },
			["Davedosx|spineshatter"] = { 1, 0, 9, 45 },
			["Systemhack|spineshatter"] = { 0, 1, -11, 41 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 6 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 5 },
			["Mblol|spineshatter"] = { 11, 7, -27, 17 },
			["Notagainqt|spineshatter"] = { 8, 5, -25, 45 },
			["Druidcoachx|spineshatter"] = { 7, 4, -4, 45 },
			["Delivers|spineshatter"] = { 6, 4, -1, 92 },
			["Quernx|spineshatter"] = { 8, 2, 5, 45 },
			["Stupidänimal|spineshatter"] = { 8, 2, 5, 45 },
			["Brubru|spineshatter"] = { 1, 7, -79, 62 },
			["Lorsh|spineshatter"] = { 1, 7, -86, 95 },
			["Iogaila|spineshatter"] = { 4, 3, 20, 45 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 45 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 45 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 72 },
			["Skullords|spineshatter"] = { 3, 2, -20, 45 },
			["Davedosx|spineshatter"] = { 1, 0, 9, 45 },
			["Systemhack|spineshatter"] = { 0, 1, -11, 41 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 24, 7, -14, 17 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 6 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 5 },
			["Notagainqt|spineshatter"] = { 18, 5, -11, 45 },
			["Brubru|spineshatter"] = { 4, 7, -67, 62 },
			["Druidcoachx|spineshatter"] = { 7, 4, -4, 45 },
			["Lorsh|spineshatter"] = { 4, 7, -77, 95 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 45 },
			["Delivers|spineshatter"] = { 6, 4, -1, 92 },
			["Quernx|spineshatter"] = { 8, 2, 5, 45 },
			["Stupidänimal|spineshatter"] = { 8, 2, 5, 45 },
			["Iogaila|spineshatter"] = { 4, 3, 20, 45 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 45 },
			["Skullords|spineshatter"] = { 3, 4, -45, 45 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 72 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 225 },
			["Davedosx|spineshatter"] = { 1, 0, 9, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 225 },
			["Systemhack|spineshatter"] = { 0, 1, -11, 41 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 24, 8, -37, 17 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 6 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 5 },
			["Notagainqt|spineshatter"] = { 21, 6, -34, 45 },
			["Brubru|spineshatter"] = { 4, 8, -82, 62 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 95 },
			["Druidcoachx|spineshatter"] = { 7, 4, -4, 45 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 45 },
			["Delivers|spineshatter"] = { 6, 4, -1, 92 },
			["Quernx|spineshatter"] = { 8, 2, 5, 45 },
			["Stupidänimal|spineshatter"] = { 8, 2, 5, 45 },
			["Iogaila|spineshatter"] = { 4, 3, 20, 45 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 45 },
			["Skullords|spineshatter"] = { 3, 4, -45, 45 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 72 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 225 },
			["Davedosx|spineshatter"] = { 1, 0, 9, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 225 },
			["Systemhack|spineshatter"] = { 0, 1, -11, 41 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 34, 13, -90, 17 },
			["Notagainqt|spineshatter"] = { 31, 11, -87, 45 },
			["Hanmeimei|spineshatter"] = { 21, 15, 14, 6 },
			["Clivv|spineshatter"] = { 15, 15, 6, 1274 },
			["Daisyqt|spineshatter"] = { 15, 15, 6, 1248 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 5 },
			["Crazymonkeyx|spineshatter"] = { 15, 6, 51, 1305 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 1345 },
			["Amahasala|spineshatter"] = { 9, 10, 18, 1293 },
			["Nudl|spineshatter"] = { 9, 10, -2, 1295 },
			["Nutcracky|spineshatter"] = { 8, 8, 29, 72 },
			["Brubru|spineshatter"] = { 4, 8, -82, 62 },
			["Lorsh|spineshatter"] = { 4, 8, -93, 95 },
			["Druidcoachx|spineshatter"] = { 7, 4, -4, 45 },
			["Alisanne|spineshatter"] = { 6, 4, 44, 1390 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 45 },
			["Delivers|spineshatter"] = { 6, 4, -1, 92 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1175 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 1364 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 1363 },
			["Orcabrina|spineshatter"] = { 2, 8, -36, 1202 },
			["Quernx|spineshatter"] = { 8, 2, 5, 45 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1175 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 1390 },
			["Stupidänimal|spineshatter"] = { 8, 2, 5, 45 },
			["Sustanøn|spineshatter"] = { 2, 8, -37, 1202 },
			["Itsrng|spineshatter"] = { 4, 5, -15, 1305 },
			["Iogaila|spineshatter"] = { 4, 3, 20, 45 },
			["Izabelyrg|spineshatter"] = { 4, 3, -21, 45 },
			["Skullords|spineshatter"] = { 3, 4, -45, 45 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 1435 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 225 },
			["Enlightmee|spineshatter"] = { 1, 2, -45, 1305 },
			["Davedosx|spineshatter"] = { 1, 0, 9, 45 },
			["Panicspank|spineshatter"] = { 0, 1, -11, 225 },
			["Systemhack|spineshatter"] = { 0, 1, -11, 41 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 45 },
		},
	},
}

