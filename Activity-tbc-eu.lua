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
	built = 1796428768,
	builtText = "2026-12-04 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 16, 13, 17, 45 },
			["Sustanøn|spineshatter"] = { 16, 13, 17, 45 },
			["Primár|spineshatter"] = { 14, 12, -45, 31 },
			["Therín|spineshatter"] = { 14, 12, -36, 31 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 53 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 45 },
			["Skullords|spineshatter"] = { 4, 1, 22, 27 },
			["Clivv|spineshatter"] = { 2, 2, 3, 45 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 45 },
			["Druidcoachx|spineshatter"] = { 3, 1, -10, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 36 },
			["Wooders|spineshatter"] = { 1, 0, 6, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 16, 13, 17, 45 },
			["Sustanøn|spineshatter"] = { 16, 13, 17, 45 },
			["Primár|spineshatter"] = { 14, 12, -45, 31 },
			["Therín|spineshatter"] = { 14, 12, -36, 31 },
			["Brubru|spineshatter"] = { 11, 10, -23, 104 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 105 },
			["Skullords|spineshatter"] = { 8, 10, -98, 27 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 53 },
			["Druidcoachx|spineshatter"] = { 9, 6, -2, 45 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 60 },
			["Quernx|spineshatter"] = { 10, 2, -5, 155 },
			["Stupidänimal|spineshatter"] = { 10, 2, -6, 154 },
			["Davedosx|spineshatter"] = { 6, 5, -5, 163 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 83 },
			["Systemhack|spineshatter"] = { 3, 6, -59, 163 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 45 },
			["Notagainqt|spineshatter"] = { 3, 2, -2, 168 },
			["Clivv|spineshatter"] = { 2, 2, 3, 45 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 36 },
			["Wooders|spineshatter"] = { 1, 0, 6, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 186 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 185 },
			["Brubru|spineshatter"] = { 12, 17, -102, 104 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 105 },
			["Orcabrina|spineshatter"] = { 16, 13, 17, 45 },
			["Sustanøn|spineshatter"] = { 16, 13, 17, 45 },
			["Druidcoachx|spineshatter"] = { 16, 10, -6, 45 },
			["Primár|spineshatter"] = { 14, 12, -45, 31 },
			["Therín|spineshatter"] = { 14, 12, -36, 31 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 53 },
			["Skullords|spineshatter"] = { 11, 12, -118, 27 },
			["Quernx|spineshatter"] = { 18, 4, 0, 155 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 154 },
			["Mblol|spineshatter"] = { 11, 7, -27, 197 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 168 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 163 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 60 },
			["Delivers|spineshatter"] = { 6, 4, -1, 272 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 83 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 163 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 225 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 252 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 45 },
			["Clivv|spineshatter"] = { 2, 2, 3, 45 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 36 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 225 },
			["Wooders|spineshatter"] = { 1, 0, 6, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 15, 18, -105, 104 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 105 },
			["Mblol|spineshatter"] = { 24, 8, -37, 197 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 168 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 186 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 185 },
			["Orcabrina|spineshatter"] = { 16, 13, 17, 45 },
			["Sustanøn|spineshatter"] = { 16, 13, 17, 45 },
			["Druidcoachx|spineshatter"] = { 16, 10, -6, 45 },
			["Primár|spineshatter"] = { 14, 12, -45, 31 },
			["Therín|spineshatter"] = { 14, 12, -36, 31 },
			["Skullords|spineshatter"] = { 11, 14, -143, 27 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 53 },
			["Quernx|spineshatter"] = { 18, 4, 0, 155 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 154 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 163 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 60 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 225 },
			["Delivers|spineshatter"] = { 6, 4, -1, 272 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 83 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 163 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 45 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 252 },
			["Clivv|spineshatter"] = { 2, 2, 3, 45 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 405 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 36 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 225 },
			["Wooders|spineshatter"] = { 1, 0, 6, 36 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 33, 13, -92, 197 },
			["Notagainqt|spineshatter"] = { 33, 13, -91, 168 },
			["Orcabrina|spineshatter"] = { 18, 21, -19, 45 },
			["Sustanøn|spineshatter"] = { 18, 21, -20, 45 },
			["Brubru|spineshatter"] = { 15, 18, -105, 104 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 105 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 186 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 185 },
			["Druidcoachx|spineshatter"] = { 16, 10, -6, 45 },
			["Primár|spineshatter"] = { 14, 12, -45, 31 },
			["Therín|spineshatter"] = { 14, 12, -36, 31 },
			["Skullords|spineshatter"] = { 11, 14, -143, 27 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 53 },
			["Quernx|spineshatter"] = { 18, 4, 0, 155 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 154 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 163 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 60 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 225 },
			["Delivers|spineshatter"] = { 6, 4, -1, 272 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1355 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 83 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1355 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 163 },
			["Daisyqt|spineshatter"] = { 6, 2, 37, 45 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 45 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 252 },
			["Clivv|spineshatter"] = { 2, 2, 3, 45 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 405 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 36 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 225 },
			["Wooders|spineshatter"] = { 1, 0, 6, 36 },
		},
	},
}

